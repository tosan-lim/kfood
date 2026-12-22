"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.getAnalyticsSummary = void 0;
const pool_1 = __importDefault(require("../db/pool"));
const getAnalyticsSummary = async (req, res) => {
    const [userCountRows] = await pool_1.default.query('SELECT COUNT(*) as totalUsers FROM users');
    const [activeCountRows] = await pool_1.default.query("SELECT COUNT(*) as activeUsers FROM users WHERE status = 'active'");
    const [chapterCountRows] = await pool_1.default.query('SELECT COUNT(*) as chapters FROM chapters WHERE status = ?', ['approved']);
    const [sessionRows] = await pool_1.default.query('SELECT COUNT(*) as activeSessions FROM session_logs WHERE created_at > DATE_SUB(NOW(), INTERVAL 1 DAY)');
    return res.json({
        summary: {
            totalUsers: userCountRows[0].totalUsers,
            activeUsers: activeCountRows[0].activeUsers,
            chapters: chapterCountRows[0].chapters,
            activeSessions: sessionRows[0].activeSessions,
        },
    });
};
exports.getAnalyticsSummary = getAnalyticsSummary;
