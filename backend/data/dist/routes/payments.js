"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = require("express");
const auth_1 = require("../middleware/auth");
const paymentController_1 = require("../controllers/paymentController");
const router = (0, express_1.Router)();
router.post('/orders', (0, auth_1.requireAuth)(), paymentController_1.createPaymentOrder);
router.post('/verify', (0, auth_1.requireAuth)(), paymentController_1.verifyPaymentOrder);
exports.default = router;
