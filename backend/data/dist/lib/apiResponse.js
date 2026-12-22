"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.fail = exports.created = exports.ok = void 0;
const ok = (res, data = {}) => res.json({ success: true, data });
exports.ok = ok;
const created = (res, data = {}) => res.status(201).json({ success: true, data });
exports.created = created;
const fail = (res, status, code, message) => res.status(status).json({ success: false, error: { code, message } });
exports.fail = fail;
