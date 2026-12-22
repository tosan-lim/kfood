"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = require("express");
const auth_1 = require("../middleware/auth");
const mapController_1 = require("../controllers/mapController");
const router = (0, express_1.Router)();
router.get('/chapters', (0, auth_1.requireAuth)(['category_a', 'category_b']), mapController_1.getChapters);
router.get('/chapter/:id', (0, auth_1.requireAuth)(['category_a']), mapController_1.getChapterDetails);
exports.default = router;
