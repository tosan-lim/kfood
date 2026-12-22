"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = require("express");
const auth_1 = require("../middleware/auth");
const petpoojaController_1 = require("../controllers/petpoojaController");
const router = (0, express_1.Router)();
router.post('/petpooja/webhook', petpoojaController_1.receivePetpoojaWebhook);
router.get('/petpooja/status', (0, auth_1.requireAuth)(['admin']), (0, auth_1.requireAdminScope)(['commerce']), petpoojaController_1.getPetpoojaStatus);
exports.default = router;
