"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.app = void 0;
const express_1 = __importDefault(require("express"));
const helmet_1 = __importDefault(require("helmet"));
const cors_1 = __importDefault(require("cors"));
const cookie_parser_1 = __importDefault(require("cookie-parser"));
const rateLimiter_1 = __importDefault(require("./middleware/rateLimiter"));
const auth_1 = __importDefault(require("./routes/auth"));
const users_1 = __importDefault(require("./routes/users"));
const map_1 = __importDefault(require("./routes/map"));
const analytics_1 = __importDefault(require("./routes/analytics"));
const search_1 = __importDefault(require("./routes/search"));
const admin_1 = __importDefault(require("./routes/admin"));
const learning_1 = __importDefault(require("./routes/learning"));
const engagement_1 = __importDefault(require("./routes/engagement"));
const events_1 = __importDefault(require("./routes/events"));
const indiaPreSelection_1 = __importDefault(require("./routes/indiaPreSelection"));
const integrations_1 = __importDefault(require("./routes/integrations"));
const shop_1 = __importDefault(require("./routes/shop"));
const payments_1 = __importDefault(require("./routes/payments"));
const bootstrap_1 = __importDefault(require("./db/bootstrap"));
const geography_1 = require("./services/geography");
const manpowerController_1 = require("./controllers/manpowerController");
const auth_2 = require("./middleware/auth");
const config_1 = require("./config");
exports.app = (0, express_1.default)();
// The production app is behind Nginx. Trust the single proxy hop so
// express-rate-limit can safely evaluate forwarded client IPs.
exports.app.set('trust proxy', 1);
const normalizeOrigin = (value) => {
    try {
        return new URL(value).origin;
    }
    catch {
        return value;
    }
};
const allowedOrigins = new Set([
    config_1.APP_URL,
    process.env.FRONTEND_URL,
    ...config_1.CORS_ORIGINS,
    'http://localhost:3000',
    'http://127.0.0.1:3000',
    'http://localhost:3100',
    'http://127.0.0.1:3100',
    'http://localhost:3001',
    'http://127.0.0.1:3001',
]
    .filter((origin) => Boolean(origin))
    .map(normalizeOrigin));
exports.app.use((0, helmet_1.default)({
    contentSecurityPolicy: {
        useDefaults: true,
        directives: {
            defaultSrc: ["'self'"],
            imgSrc: ["'self'", 'data:', 'blob:', 'https:'],
            scriptSrc: ["'self'", "'unsafe-inline'"],
            styleSrc: ["'self'", "'unsafe-inline'"],
            fontSrc: ["'self'", 'data:'],
        },
    },
}));
exports.app.use((0, cors_1.default)({
    credentials: true,
    origin(origin, callback) {
        if (!origin) {
            callback(null, true);
            return;
        }
        const normalizedOrigin = normalizeOrigin(origin);
        if (allowedOrigins.has(normalizedOrigin) || config_1.NODE_ENV !== 'production') {
            callback(null, true);
            return;
        }
        // Do not turn a browser policy rejection into an application error or
        // fill the platform logs. The browser will reject responses without CORS
        // headers, while configured origins continue to work normally.
        callback(null, false);
    },
}));
exports.app.use(express_1.default.json({ limit: '2mb' }));
exports.app.use(express_1.default.urlencoded({ extended: true, limit: '2mb' }));
exports.app.use((0, cookie_parser_1.default)());
exports.app.use(config_1.API_PREFIX, rateLimiter_1.default);
exports.app.post(`${config_1.API_PREFIX}/manpower/apply`, (0, auth_2.requireAuth)(), manpowerController_1.applyForManpower);
exports.app.get(`${config_1.API_PREFIX}/locations`, (req, res) => {
    res.setHeader('Cache-Control', 'public, max-age=86400');
    res.json({ data: (0, geography_1.locationOptions)(String(req.query.country || ''), String(req.query.state || '')) });
});
exports.app.use(`${config_1.API_PREFIX}/auth`, auth_1.default);
exports.app.use(`${config_1.API_PREFIX}/users`, users_1.default);
exports.app.use(`${config_1.API_PREFIX}/map`, map_1.default);
exports.app.use(`${config_1.API_PREFIX}/analytics`, analytics_1.default);
exports.app.use(`${config_1.API_PREFIX}/search`, search_1.default);
exports.app.use(`${config_1.API_PREFIX}/learning`, learning_1.default);
exports.app.use(`${config_1.API_PREFIX}/admin`, admin_1.default);
exports.app.use(`${config_1.API_PREFIX}/engagement`, engagement_1.default);
exports.app.use(`${config_1.API_PREFIX}/events`, events_1.default);
exports.app.use(`${config_1.API_PREFIX}/india-pre-selection`, indiaPreSelection_1.default);
exports.app.use(`${config_1.API_PREFIX}/integrations`, integrations_1.default);
exports.app.use(`${config_1.API_PREFIX}/shop`, shop_1.default);
exports.app.use(`${config_1.API_PREFIX}/payments`, payments_1.default);
if (config_1.KCUBE_SERVE_FRONTEND !== 'true') {
    exports.app.get('/', (req, res) => {
        res.json({ status: 'ok', service: 'k-cube-backend', health: `${config_1.API_PREFIX}/health` });
    });
}
exports.app.get('/health', (req, res) => {
    res.json({ status: 'ok', service: 'k-cube-backend' });
});
exports.app.get(`${config_1.API_PREFIX}/health`, (req, res) => {
    res.json({ status: 'ok', service: 'k-cube-backend' });
});
exports.app.use((err, req, res, next) => {
    console.error(err);
    res.status(err.status || 500).json({ success: false, error: { code: err.code || 'INTERNAL_ERROR', message: err.message || 'Internal Server Error' } });
});
const config_2 = require("./config");
if (require.main === module) {
    // Bind the HTTP port before running migrations. A temporary database outage
    // must not make the container disappear and cause nginx to return 503 for
    // the whole site. Existing requests will receive the normal API error until
    // the database is available, while health checks and the frontend stay up.
    exports.app.listen(config_2.PORT, () => {
        console.log(`K-CUBE backend running on http://localhost:${config_2.PORT}${config_1.API_PREFIX}`);
    });
    (0, bootstrap_1.default)().catch((error) => {
        console.error('Database bootstrap failed; backend remains online:', error);
    });
}
exports.default = exports.app;
