"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.requireAdminScope = exports.requireAuth = void 0;
const jsonwebtoken_1 = __importDefault(require("jsonwebtoken"));
const apiResponse_1 = require("../lib/apiResponse");
const config_1 = require("../config");
const requireAuth = (allowedAccess = []) => {
    return (req, res, next) => {
        const authHeader = req.headers.authorization;
        if (!authHeader || !authHeader.startsWith('Bearer ')) {
            return (0, apiResponse_1.fail)(res, 401, 'UNAUTHORIZED', 'Unauthorized');
        }
        const token = authHeader.split(' ')[1];
        try {
            const payload = jsonwebtoken_1.default.verify(token, config_1.JWT_SECRET);
            req.user = payload;
            if (allowedAccess.length) {
                const hasRole = allowedAccess.includes(payload.role);
                const hasCategory = allowedAccess.includes(payload.category_access);
                if (!hasRole && !hasCategory) {
                    return (0, apiResponse_1.fail)(res, 403, 'FORBIDDEN', 'Forbidden');
                }
            }
            next();
        }
        catch (error) {
            return (0, apiResponse_1.fail)(res, 401, 'INVALID_TOKEN', 'Invalid token');
        }
    };
};
exports.requireAuth = requireAuth;
const requireAdminScope = (allowedScopes = []) => {
    return (req, res, next) => {
        const user = req.user;
        if (!user)
            return (0, apiResponse_1.fail)(res, 401, 'UNAUTHORIZED', 'Unauthorized');
        if (user.role === 'manager')
            return next();
        if (user.role !== 'admin')
            return (0, apiResponse_1.fail)(res, 403, 'FORBIDDEN', 'Admin access required');
        if (!allowedScopes.length || user.admin_scope === 'super_admin' || allowedScopes.includes(user.admin_scope || '')) {
            return next();
        }
        return (0, apiResponse_1.fail)(res, 403, 'FORBIDDEN', 'This admin account does not have access to this workspace');
    };
};
exports.requireAdminScope = requireAdminScope;
