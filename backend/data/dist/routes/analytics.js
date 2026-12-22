"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = require("express");
const auth_1 = require("../middleware/auth");
const analyticsController_1 = require("../controllers/analyticsController");
const router = (0, express_1.Router)();
router.get('/summary', (0, auth_1.requireAuth)(['admin', 'manager']), (0, auth_1.requireAdminScope)(['analytics']), analyticsController_1.getAnalyticsSummary);
exports.default = router;
