"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.reviewManpower = exports.listManpower = exports.applyForManpower = void 0;
const pool_1 = __importDefault(require("../db/pool"));
const apiResponse_1 = require("../lib/apiResponse");
const applyForManpower = async (req, res) => {
    const role = String(req.body.role || '').trim();
    const experience = String(req.body.experience || '').trim();
    if (!['Event crew', 'Content & creative', 'Operations'].includes(role) || experience.length < 20 || experience.length > 5000)
        return (0, apiResponse_1.fail)(res, 400, 'VALIDATION_ERROR', 'Choose a role and describe your experience in 20–5000 characters');
    const [result] = await pool_1.default.query('INSERT INTO manpower_applications (user_id, role_interest, experience) VALUES (?, ?, ?)', [req.user.id, role, experience]);
    return (0, apiResponse_1.created)(res, { id: result.insertId, status: 'submitted' });
};
exports.applyForManpower = applyForManpower;
const listManpower = async (_req, res) => {
    const [rows] = await pool_1.default.query(`SELECT a.*, u.full_name, u.email, u.phone, u.city, u.state, u.country FROM manpower_applications a JOIN users u ON u.id = a.user_id ORDER BY a.created_at DESC, a.id DESC`);
    return (0, apiResponse_1.ok)(res, rows);
};
exports.listManpower = listManpower;
const reviewManpower = async (req, res) => {
    const id = Number(req.params.id);
    const status = String(req.body.status || '');
    const note = String(req.body.review_note || '').trim();
    if (!Number.isSafeInteger(id) || id <= 0 || !['submitted', 'reviewing', 'accepted', 'rejected'].includes(status) || note.length > 3000)
        return (0, apiResponse_1.fail)(res, 400, 'VALIDATION_ERROR', 'A valid application, review status and note under 3000 characters are required');
    const [result] = await pool_1.default.query('UPDATE manpower_applications SET status = ?, review_note = ?, reviewed_by = ?, updated_at = NOW() WHERE id = ?', [status, note, req.user.id, id]);
    if (!result.affectedRows)
        return (0, apiResponse_1.fail)(res, 404, 'NOT_FOUND', 'Application not found');
    return (0, apiResponse_1.ok)(res, { id, status });
};
exports.reviewManpower = reviewManpower;
