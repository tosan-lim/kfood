"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.sendAdminEmailMessage = exports.getAdminEmailRecipientCount = exports.listSentAdminEmails = void 0;
const pool_1 = __importDefault(require("../db/pool"));
const apiResponse_1 = require("../lib/apiResponse");
const mailer_1 = require("../services/mailer");
const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/i;
const parseEmails = (value) => String(value || '')
    .split(/[;,\n]/)
    .map((email) => email.trim().toLowerCase())
    .filter(Boolean);
const uniqueEmails = (emails) => [...new Set(emails)];
const validateEmails = (emails) => emails.every((email) => emailPattern.test(email));
const readStoredList = (value) => {
    if (Array.isArray(value))
        return value.map((entry) => String(entry)).filter(Boolean);
    try {
        const parsed = JSON.parse(String(value || '[]'));
        return Array.isArray(parsed) ? parsed.map((entry) => String(entry)).filter(Boolean) : [];
    }
    catch {
        return [];
    }
};
const readStoredEmails = (value) => readStoredList(value).map((email) => email.toLowerCase());
const recordEmail = async (payload) => {
    const [result] = await pool_1.default.query(`INSERT INTO admin_sent_emails
      (created_by, delivery_mode, recipient_count, recipients_json, cc_addresses, subject, body, status, error_message, sent_at)
     VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`, [
        payload.createdBy,
        payload.mode,
        payload.recipients.length,
        JSON.stringify(payload.recipients),
        payload.cc.length ? payload.cc.join(', ') : null,
        payload.subject,
        payload.body,
        payload.status,
        payload.errorMessage || null,
        payload.status === 'sent' ? new Date() : null,
    ]);
    return Number(result.insertId || 0);
};
const updateRecipientNames = async (id, names) => {
    await pool_1.default.query('UPDATE admin_sent_emails SET recipient_names_json = ? WHERE id = ?', [JSON.stringify(names), id]);
};
const listSentAdminEmails = async (_req, res) => {
    const [rows] = await pool_1.default.query(`
    SELECT id, delivery_mode, recipient_count, recipients_json, recipient_names_json, cc_addresses, subject, body, status, error_message, sent_at, created_at
    FROM admin_sent_emails
    ORDER BY created_at DESC, id DESC
    LIMIT 300
  `);
    const emailRows = rows;
    const addresses = uniqueEmails(emailRows.flatMap((row) => readStoredEmails(row.recipients_json)));
    const namesByEmail = new Map();
    if (addresses.length) {
        const placeholders = addresses.map(() => '?').join(', ');
        const [userRows] = await pool_1.default.query(`SELECT LOWER(email) AS email, full_name FROM users WHERE LOWER(email) IN (${placeholders})`, addresses);
        for (const userRow of userRows) {
            if (userRow.full_name)
                namesByEmail.set(userRow.email, userRow.full_name);
        }
    }
    return (0, apiResponse_1.ok)(res, emailRows.map((row) => {
        const storedNames = readStoredList(row.recipient_names_json);
        const recipientEmails = readStoredEmails(row.recipients_json);
        return {
            ...row,
            recipient_names_json: storedNames.length
                ? storedNames
                : recipientEmails.map((email) => namesByEmail.get(email) || email),
        };
    }));
};
exports.listSentAdminEmails = listSentAdminEmails;
const getAdminEmailRecipientCount = async (_req, res) => {
    const [rows] = await pool_1.default.query(`
    SELECT COUNT(DISTINCT LOWER(TRIM(email))) AS count
    FROM users
    WHERE email IS NOT NULL AND TRIM(email) <> '' AND status <> 'deleted'
  `);
    return (0, apiResponse_1.ok)(res, { count: Number(rows[0]?.count || 0) });
};
exports.getAdminEmailRecipientCount = getAdminEmailRecipientCount;
const sendAdminEmailMessage = async (req, res) => {
    const mode = req.body?.mode === 'bulk' ? 'bulk' : 'single';
    const subject = String(req.body?.subject || '').trim();
    const body = String(req.body?.body || '').trim();
    const cc = uniqueEmails(parseEmails(req.body?.cc));
    if (!subject || subject.length > 255 || !body) {
        return (0, apiResponse_1.fail)(res, 400, 'VALIDATION_ERROR', 'Subject and message are required. Subject must be 255 characters or less.');
    }
    if (!validateEmails(cc)) {
        return (0, apiResponse_1.fail)(res, 400, 'VALIDATION_ERROR', 'One or more CC email addresses are invalid.');
    }
    let recipients;
    let recipientNames;
    if (mode === 'bulk') {
        const [rows] = await pool_1.default.query(`
      SELECT LOWER(TRIM(email)) AS email, MAX(full_name) AS full_name
      FROM users
      WHERE email IS NOT NULL AND TRIM(email) <> '' AND status <> 'deleted'
      GROUP BY LOWER(TRIM(email))
    `);
        const recipientRows = rows;
        recipients = uniqueEmails(recipientRows.map((row) => row.email).filter(Boolean));
        const nameByEmail = new Map(recipientRows.map((row) => [row.email, row.full_name || row.email]));
        recipientNames = recipients.map((email) => nameByEmail.get(email) || email);
        if (!recipients.length)
            return (0, apiResponse_1.fail)(res, 400, 'NO_RECIPIENTS', 'No non-deleted users with an email address were found.');
    }
    else {
        recipients = uniqueEmails(parseEmails(req.body?.to));
        const [userRows] = await pool_1.default.query('SELECT full_name FROM users WHERE LOWER(email) = ? LIMIT 1', [recipients[0] || '']);
        recipientNames = [String(userRows[0]?.full_name || recipients[0] || '')];
        if (recipients.length !== 1 || !validateEmails(recipients)) {
            return (0, apiResponse_1.fail)(res, 400, 'VALIDATION_ERROR', 'Enter exactly one valid recipient email address.');
        }
    }
    if (mode === 'single' && cc.includes(recipients[0])) {
        return (0, apiResponse_1.fail)(res, 400, 'VALIDATION_ERROR', 'The recipient cannot also be in CC.');
    }
    try {
        if (mode === 'bulk') {
            const batchSize = 75;
            for (let index = 0; index < recipients.length; index += batchSize) {
                const batch = recipients.slice(index, index + batchSize);
                await (0, mailer_1.sendAdminEmail)({ to: process.env.SMTP_USER || recipients[0], bcc: batch, subject, body });
            }
        }
        else {
            await (0, mailer_1.sendAdminEmail)({ to: recipients[0], cc, subject, body });
        }
        const emailId = await recordEmail({ createdBy: req.user?.id || null, mode, recipients, recipientNames, cc, subject, body, status: 'sent' });
        if (emailId)
            await updateRecipientNames(emailId, recipientNames);
        return (0, apiResponse_1.ok)(res, { mode, recipient_count: recipients.length, sent: true });
    }
    catch (error) {
        const message = error instanceof Error ? error.message : 'Email delivery failed';
        const emailId = await recordEmail({ createdBy: req.user?.id || null, mode, recipients, recipientNames, cc, subject, body, status: 'failed', errorMessage: message }).catch(() => 0);
        if (emailId)
            await updateRecipientNames(emailId, recipientNames).catch(() => undefined);
        return (0, apiResponse_1.fail)(res, 502, 'EMAIL_DELIVERY_FAILED', message);
    }
};
exports.sendAdminEmailMessage = sendAdminEmailMessage;
