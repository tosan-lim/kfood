"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.sendIndiaPreSelectionDecisionEmail = exports.sendIndiaPreSelectionSubmissionEmail = exports.sendUserRegistrationNotificationEmail = exports.sendVerificationEmail = exports.hashVerificationToken = exports.createVerificationToken = exports.buildVerificationUrl = exports.sendAdminEmail = void 0;
const nodemailer_1 = __importDefault(require("nodemailer"));
const crypto_1 = __importDefault(require("crypto"));
const config_1 = require("../config");
let transporter = null;
// A local placeholder sender breaks Gmail/domain alignment and often lands in spam.
const getFromAddress = () => config_1.SMTP_FROM.includes('@k-cube.local') ? config_1.SMTP_USER : (config_1.SMTP_FROM || config_1.SMTP_USER);
const getTransporter = () => {
    if (transporter)
        return transporter;
    if (!config_1.SMTP_HOST || !config_1.SMTP_USER || !config_1.SMTP_PASSWORD) {
        return null;
    }
    transporter = nodemailer_1.default.createTransport({
        host: config_1.SMTP_HOST,
        port: config_1.SMTP_PORT,
        secure: config_1.SMTP_SECURE,
        auth: {
            user: config_1.SMTP_USER,
            pass: config_1.SMTP_PASSWORD,
        },
    });
    return transporter;
};
const escapeHtml = (value) => value
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#039;');
const sendAdminEmail = async (message) => {
    const mailer = getTransporter();
    if (!mailer)
        throw new Error('SMTP is not configured for admin email delivery');
    const from = getFromAddress();
    const body = String(message.body || '').trim();
    await mailer.sendMail({
        from,
        replyTo: config_1.SMTP_USER || from,
        to: message.to,
        cc: message.cc?.length ? message.cc : undefined,
        bcc: message.bcc?.length ? message.bcc : undefined,
        subject: message.subject,
        text: body,
        html: `<div style="font-family:Arial,sans-serif;line-height:1.6;color:#111827;white-space:pre-wrap">${escapeHtml(body)}</div>`,
    });
    return { skipped: false };
};
exports.sendAdminEmail = sendAdminEmail;
const buildVerificationUrl = (token) => {
    const url = new URL('/verify-email', config_1.APP_URL);
    url.searchParams.set('token', token);
    return url.toString();
};
exports.buildVerificationUrl = buildVerificationUrl;
const createVerificationToken = () => crypto_1.default.randomBytes(32).toString('hex');
exports.createVerificationToken = createVerificationToken;
const hashVerificationToken = (token) => crypto_1.default.createHash('sha256').update(token).digest('hex');
exports.hashVerificationToken = hashVerificationToken;
const sendVerificationEmail = async (to, fullName, verificationUrl) => {
    const mailer = getTransporter();
    const from = getFromAddress();
    if (!mailer) {
        const error = new Error('SMTP is not configured for verification email delivery');
        if (config_1.NODE_ENV !== 'production') {
            console.log('[email:verification]', { to, verificationUrl });
            return { skipped: true, error };
        }
        throw error;
    }
    await mailer.sendMail({
        from,
        replyTo: config_1.SMTP_USER || from,
        to,
        subject: 'Verify your K-CUBE account',
        headers: {
            'X-Auto-Response-Suppress': 'All',
            'Auto-Submitted': 'auto-generated',
        },
        text: `Hi ${fullName},\n\nPlease verify your K-CUBE account by opening this link:\n${verificationUrl}\n\nIf you did not sign up, you can ignore this email.`,
        html: `
      <div style="font-family:Arial,sans-serif;line-height:1.6;color:#111827">
        <h2 style="margin:0 0 16px">Verify your K-CUBE account</h2>
        <p style="margin:0 0 16px">Hi ${fullName},</p>
        <p style="margin:0 0 20px">Please confirm your email address to activate your account and continue to sign in.</p>
        <p style="margin:0 0 24px"><a href="${verificationUrl}" style="display:inline-block;background:#ffc400;color:#111827;padding:12px 20px;border-radius:8px;text-decoration:none;font-weight:700">Verify email</a></p>
        <p style="margin:0 0 8px;font-size:14px;color:#6b7280">If the button does not work, copy this link:</p>
        <p style="margin:0;font-size:14px;color:#2563eb;word-break:break-all">${verificationUrl}</p>
      </div>
    `,
    });
    return { skipped: false };
};
exports.sendVerificationEmail = sendVerificationEmail;
const sendUserRegistrationNotificationEmail = async (user) => {
    const mailer = getTransporter();
    if (!mailer || !config_1.REGISTRATION_NOTIFICATION_EMAIL) {
        console.warn('[email:user-registration] SMTP or recipient is not configured; notification skipped');
        return { skipped: true };
    }
    await mailer.sendMail({
        from: getFromAddress(),
        to: config_1.REGISTRATION_NOTIFICATION_EMAIL,
        replyTo: user.email,
        subject: `New K-CUBE user registered: ${user.full_name}`,
        text: [
            'A new user registered on K-CUBE.',
            `Name: ${user.full_name}`,
            `Username: ${user.username}`,
            `Email: ${user.email}`,
            `Phone: ${user.phone || 'Not provided'}`,
            `Category: ${user.category_access || 'Not provided'}`,
            `Registered at: ${user.registered_at || new Date().toISOString()}`,
        ].join('\n'),
    });
    return { skipped: false };
};
exports.sendUserRegistrationNotificationEmail = sendUserRegistrationNotificationEmail;
const sendIndiaPreSelectionSubmissionEmail = async (application) => {
    const mailer = getTransporter();
    if (!mailer) {
        console.warn('[email:india-pre-selection] SMTP is not configured; notification skipped', {
            smtpHostConfigured: Boolean(config_1.SMTP_HOST),
            smtpUserConfigured: Boolean(config_1.SMTP_USER),
            smtpPasswordConfigured: Boolean(config_1.SMTP_PASSWORD),
            recipients: config_1.INDIA_PRE_SELECTION_EMAIL_CC,
        });
        return { skipped: true };
    }
    await mailer.sendMail({
        from: config_1.SMTP_FROM,
        to: config_1.INDIA_PRE_SELECTION_EMAIL_CC,
        replyTo: application.email,
        subject: `India Pre-Selection application received: ${application.full_name}`,
        text: [
            `A new India Pre-Selection application was submitted by ${application.full_name}.`,
            `Applicant email: ${application.email}`,
            `Category: ${application.performance_category}`,
            `City: ${application.current_city || 'Not provided'}`,
            `Video link: ${application.video_link}`,
            `Submitted at: ${application.submitted_at || new Date().toISOString()}`,
        ].join('\n'),
        html: `
      <div style="font-family:Arial,sans-serif;line-height:1.6;color:#111827">
        <h2 style="margin:0 0 16px">India Pre-Selection application received</h2>
        <p><strong>Applicant:</strong> ${application.full_name}</p>
        <p><strong>Email:</strong> ${application.email}</p>
        <p><strong>Category:</strong> ${application.performance_category}</p>
        <p><strong>City:</strong> ${application.current_city || 'Not provided'}</p>
        <p><strong>Video:</strong> <a href="${application.video_link}">${application.video_link}</a></p>
        <p><strong>Submitted:</strong> ${application.submitted_at || new Date().toISOString()}</p>
      </div>
    `,
    });
    return { skipped: false };
};
exports.sendIndiaPreSelectionSubmissionEmail = sendIndiaPreSelectionSubmissionEmail;
const sendIndiaPreSelectionDecisionEmail = async (decision) => {
    const mailer = getTransporter();
    if (!mailer) {
        console.warn('[email:india-pre-selection-decision] SMTP is not configured; notification skipped');
        return { skipped: true };
    }
    const approved = decision.status === 'approved';
    const reason = decision.reviewNote || (approved ? 'Your application met the current review requirements.' : 'The application did not meet the current review requirements.');
    const subject = approved
        ? 'K-CUBE India Pre-Selection application approved'
        : 'K-CUBE India Pre-Selection application update';
    const text = approved
        ? `Hi ${decision.fullName},\n\nYour ITAEWON World Music Spirit 2026 India Pre-Selection application has been approved. ${decision.pointsAwarded || 200} points have been added to your K-CUBE account.\n\nReview note: ${reason}\n\nRegards,\nK-CUBE Admin`
        : `Hi ${decision.fullName},\n\nThank you for applying for the ITAEWON World Music Spirit 2026 India Pre-Selection. We are sorry to inform you that your application was not approved at this stage.\n\nReason: ${reason}\n\nRegards,\nK-CUBE Admin`;
    await mailer.sendMail({
        from: getFromAddress(),
        to: decision.to,
        replyTo: config_1.SMTP_USER || getFromAddress(),
        subject,
        text,
        html: `<div style="font-family:Arial,sans-serif;line-height:1.6;color:#111827"><h2>${approved ? 'Application approved' : 'Application update'}</h2><p>Hi ${decision.fullName},</p><p>${approved ? `Your ITAEWON World Music Spirit 2026 India Pre-Selection application has been approved. <strong>${decision.pointsAwarded || 200} points</strong> have been added to your K-CUBE account.` : 'Thank you for applying for the ITAEWON World Music Spirit 2026 India Pre-Selection. We are sorry to inform you that your application was not approved at this stage.'}</p><p><strong>${approved ? 'Review note' : 'Reason'}:</strong> ${reason}</p><p>Regards,<br>K-CUBE Admin</p></div>`,
    });
    return { skipped: false };
};
exports.sendIndiaPreSelectionDecisionEmail = sendIndiaPreSelectionDecisionEmail;
