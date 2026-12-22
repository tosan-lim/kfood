"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = require("express");
const auth_1 = require("../middleware/auth");
const indiaPreSelectionController_1 = require("../controllers/indiaPreSelectionController");
const router = (0, express_1.Router)();
router.get('/applications/me', (0, auth_1.requireAuth)(), indiaPreSelectionController_1.getMyIndiaPreSelectionApplication);
router.post('/applications', (0, auth_1.requireAuth)(), indiaPreSelectionController_1.submitIndiaPreSelectionApplication);
exports.default = router;
