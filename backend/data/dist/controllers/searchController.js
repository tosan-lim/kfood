"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.searchEntities = void 0;
const pool_1 = __importDefault(require("../db/pool"));
const searchEntities = async (req, res) => {
    const query = req.query.q || '';
    const category = req.query.category || 'all';
    if (!query.trim()) {
        return res.status(400).json({ error: 'Search query is required' });
    }
    const searchValue = `%${query}%`;
    const result = await pool_1.default.query(`SELECT entity_type, entity_id, title, description FROM search_index WHERE title LIKE ? OR description LIKE ? LIMIT 12`, [searchValue, searchValue]);
    return res.json({ query, category, hits: result[0] });
};
exports.searchEntities = searchEntities;
