"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.getChapterDetails = exports.getChapters = void 0;
const pool_1 = __importDefault(require("../db/pool"));
const getChapters = async (req, res) => {
    const [rows] = await pool_1.default.query('SELECT id, name, city, state, country, description, leader_id, member_count, latitude, longitude, created_at, status FROM chapters WHERE status = ? ORDER BY member_count DESC', ['approved']);
    return res.json({ chapters: rows });
};
exports.getChapters = getChapters;
const getChapterDetails = async (req, res) => {
    const chapterId = req.params.id;
    const [rows] = await pool_1.default.query('SELECT * FROM chapters WHERE id = ? LIMIT 1', [chapterId]);
    const chapter = rows[0];
    if (!chapter)
        return res.status(404).json({ error: 'Chapter not found' });
    return res.json({ chapter });
};
exports.getChapterDetails = getChapterDetails;
