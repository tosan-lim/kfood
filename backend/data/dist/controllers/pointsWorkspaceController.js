"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.listPointBalances = void 0;
const pool_1 = __importDefault(require("../db/pool"));
const apiResponse_1 = require("../lib/apiResponse");
const listPointBalances = async (req, res) => {
    const pageValue = Number(req.query.page);
    const page = Number.isSafeInteger(pageValue) ? Math.max(1, Math.min(1000000, pageValue)) : 1;
    const size = 40;
    const search = String(req.query.q || '').trim().slice(0, 200);
    const where = "status <> 'deleted' AND role NOT IN ('admin', 'manager')" + (search ? ' AND (full_name LIKE ? OR email LIKE ? OR id = ?)' : '');
    const values = search ? [`%${search}%`, `%${search}%`, Number(search) || 0] : [];
    const [counts] = await pool_1.default.query(`SELECT COUNT(*) AS total, COALESCE(SUM(points),0) AS totalPoints FROM users WHERE ${where}`, values);
    const [rows] = await pool_1.default.query(`SELECT id, full_name, email, points, status, city, state, country FROM users WHERE ${where} ORDER BY points DESC, id ASC LIMIT ? OFFSET ?`, [...values, size, (page - 1) * size]);
    return (0, apiResponse_1.ok)(res, { users: rows, ...counts[0], page, pageSize: size });
};
exports.listPointBalances = listPointBalances;
