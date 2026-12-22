"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const express_rate_limit_1 = __importDefault(require("express-rate-limit"));
const jsonwebtoken_1 = __importDefault(require("jsonwebtoken"));
const config_1 = require("../config");
const publicLimiter = (0, express_rate_limit_1.default)({
    windowMs: config_1.RATE_LIMIT_WINDOW_MS,
    max: config_1.RATE_LIMIT_MAX,
    standardHeaders: true,
    legacyHeaders: false,
    message: { error: 'Too many requests, please try again later.' },
});
// Only signed admin credentials on workspace reads get this separate quota.
// Authentication, public traffic and all mutations retain the original limit.
const adminIds = new WeakMap();
const adminReadLimiter = (0, express_rate_limit_1.default)({
    windowMs: config_1.RATE_LIMIT_WINDOW_MS,
    max: config_1.ADMIN_READ_RATE_LIMIT_MAX,
    keyGenerator: (req) => `admin-read:${adminIds.get(req)}`,
    standardHeaders: true,
    legacyHeaders: false,
    message: { error: 'Too many admin requests. Please wait before refreshing.' },
});
const rateLimiter = (req, res, next) => {
    const workspaceRead = (req.method === 'GET' || req.method === 'HEAD') &&
        /^\/(?:admin(?:\/|$)|users\/?$|learning\/(?:admin(?:\/|$)|cms\/pages(?:\/|$)))/.test(req.path);
    if (workspaceRead && req.headers.authorization?.startsWith('Bearer ')) {
        try {
            const payload = jsonwebtoken_1.default.verify(req.headers.authorization.slice(7), config_1.JWT_SECRET);
            if (typeof payload !== 'string' && payload.role === 'admin' &&
                Number.isSafeInteger(payload.id) && payload.id > 0) {
                adminIds.set(req, payload.id);
                return adminReadLimiter(req, res, next);
            }
        }
        catch {
            // Forged or expired tokens never grant a different quota.
        }
    }
    return publicLimiter(req, res, next);
};
exports.default = rateLimiter;
