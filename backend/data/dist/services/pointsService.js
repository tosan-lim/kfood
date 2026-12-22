"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.awardPoints = void 0;
const pool_1 = __importDefault(require("../db/pool"));
const awardPoints = async ({ userId, sourceType, sourceSlug, points, status = 'approved', metadata = {}, createdBy = null, once = false, requireSufficientBalance = false, }) => {
    if (!Number.isFinite(points) || points === 0) {
        throw new Error('Points must be a non-zero number');
    }
    const connection = await pool_1.default.getConnection();
    try {
        await connection.beginTransaction();
        // Serialize awards for the same member so the balance read, idempotency
        // check, and ledger insert cannot race during duplicate check-in clicks.
        const [userRows] = await connection.query('SELECT id, points FROM users WHERE id = ? LIMIT 1 FOR UPDATE', [userId]);
        if (!userRows.length) {
            throw new Error('User not found');
        }
        if (requireSufficientBalance && points < 0 && Number(userRows[0].points) + points < 0) {
            throw Object.assign(new Error('Deduction exceeds the current points balance'), { code: 'INSUFFICIENT_POINTS' });
        }
        if (once) {
            const [existing] = await connection.query('SELECT id FROM point_transactions WHERE user_id = ? AND source_type = ? AND source_slug = ? LIMIT 1 FOR UPDATE', [userId, sourceType, sourceSlug]);
            if (existing.length) {
                await connection.rollback();
                return { awarded: false };
            }
        }
        const shouldApplyBalance = status === 'approved';
        if (shouldApplyBalance) {
            await connection.query('UPDATE users SET points = GREATEST(points + ?, 0), xp = GREATEST(xp + ?, 0), korea_score = GREATEST(korea_score + ?, 0) WHERE id = ?', [
                points,
                Math.max(points, 0),
                Math.max(points, 0),
                userId,
            ]);
        }
        const [rows] = await connection.query('SELECT points FROM users WHERE id = ? LIMIT 1', [userId]);
        const balance = Number(rows[0]?.points ?? 0);
        await connection.query(`INSERT INTO point_transactions
        (user_id, source_type, source_slug, points_delta, balance_after, status, metadata, created_by, created_at)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW())`, [userId, sourceType, sourceSlug, points, balance, status, JSON.stringify(metadata), createdBy]);
        await connection.commit();
        return { awarded: true, balance };
    }
    catch (error) {
        await connection.rollback();
        throw error;
    }
    finally {
        connection.release();
    }
};
exports.awardPoints = awardPoints;
