"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.RAZORPAY_WEBHOOK_SECRET = exports.RAZORPAY_KEY_SECRET = exports.RAZORPAY_KEY_ID = exports.PETPOOJA_WEBHOOK_SECRET = exports.PETPOOJA_API_KEY = exports.PETPOOJA_API_BASE_URL = exports.REGISTRATION_NOTIFICATION_EMAIL = exports.SMTP_FROM = exports.SMTP_PASSWORD = exports.SMTP_USER = exports.SMTP_SECURE = exports.SMTP_PORT = exports.SMTP_HOST = exports.INDIA_PRE_SELECTION_EMAIL_CC = exports.GOOGLE_SHEETS_SYNC_ENABLED = exports.GOOGLE_SHEETS_PRIVATE_KEY = exports.GOOGLE_SHEETS_SERVICE_ACCOUNT_EMAIL = exports.GOOGLE_SHEETS_TAB_NAME = exports.GOOGLE_SHEETS_SPREADSHEET_ID = exports.GOOGLE_CALENDAR_SYNC_MODE = exports.GOOGLE_WORKSPACE_DELEGATED_ADMIN_EMAIL = exports.GOOGLE_CALENDAR_PRIVATE_KEY = exports.GOOGLE_CALENDAR_SERVICE_ACCOUNT_EMAIL = exports.GOOGLE_CALENDAR_ID = exports.GOOGLE_ALLOWED_WORKSPACE_DOMAIN = exports.GOOGLE_AUTH_REDIRECT_URI = exports.GOOGLE_CLIENT_SECRET = exports.GOOGLE_CLIENT_ID = exports.ADMIN_READ_RATE_LIMIT_MAX = exports.RATE_LIMIT_MAX = exports.RATE_LIMIT_WINDOW_MS = exports.MYSQL_PASSWORD = exports.MYSQL_USER = exports.MYSQL_DATABASE = exports.MYSQL_PORT = exports.MYSQL_HOST = exports.JWT_REFRESH_SECRET = exports.JWT_SECRET = exports.CORS_ORIGINS = exports.APP_URL = exports.KCUBE_SERVE_FRONTEND = exports.API_PREFIX = exports.PORT = exports.NODE_ENV = void 0;
const dotenv_1 = __importDefault(require("dotenv"));
const fs_1 = __importDefault(require("fs"));
const path_1 = __importDefault(require("path"));
const envPath = path_1.default.resolve(__dirname, '../.env');
const exampleEnvPath = path_1.default.resolve(__dirname, '../.env.example');
const runtimeNodeEnv = process.env.NODE_ENV || 'development';
dotenv_1.default.config({ path: envPath });
// Example files are documentation only in production. Loading them there can
// inject placeholder database credentials and silently replace platform env
// values during a Hostinger restart.
if (runtimeNodeEnv !== 'production' && !fs_1.default.existsSync(envPath) && fs_1.default.existsSync(exampleEnvPath)) {
    dotenv_1.default.config({ path: exampleEnvPath });
}
const requiredEnv = (key, fallback) => {
    const value = process.env[key];
    if (value) {
        return value;
    }
    if (fallback !== undefined) {
        return fallback;
    }
    throw new Error(`${key} environment variable is required`);
};
exports.NODE_ENV = process.env.NODE_ENV || 'development';
exports.PORT = Number(process.env.PORT || 4000);
exports.API_PREFIX = process.env.API_PREFIX || '/api/v1';
exports.KCUBE_SERVE_FRONTEND = process.env.KCUBE_SERVE_FRONTEND || 'false';
exports.APP_URL = process.env.APP_URL || process.env.FRONTEND_URL || 'http://localhost:3000';
exports.CORS_ORIGINS = (process.env.CORS_ORIGINS || 'https://seashell-salamander-110599.hostingersite.com')
    .split(',')
    .map((origin) => origin.trim())
    .filter(Boolean);
exports.JWT_SECRET = requiredEnv('JWT_SECRET');
exports.JWT_REFRESH_SECRET = requiredEnv('JWT_REFRESH_SECRET');
exports.MYSQL_HOST = process.env.MYSQL_HOST || '127.0.0.1';
exports.MYSQL_PORT = Number(process.env.MYSQL_PORT || 3306);
exports.MYSQL_DATABASE = process.env.MYSQL_DATABASE || 'kcube';
exports.MYSQL_USER = process.env.MYSQL_USER || 'root';
exports.MYSQL_PASSWORD = process.env.MYSQL_PASSWORD || '';
exports.RATE_LIMIT_WINDOW_MS = Number(process.env.RATE_LIMIT_WINDOW_MS || 60000);
exports.RATE_LIMIT_MAX = Number(process.env.RATE_LIMIT_MAX || 100);
exports.ADMIN_READ_RATE_LIMIT_MAX = Number(process.env.ADMIN_READ_RATE_LIMIT_MAX || 600);
exports.GOOGLE_CLIENT_ID = process.env.GOOGLE_CLIENT_ID || '';
exports.GOOGLE_CLIENT_SECRET = process.env.GOOGLE_CLIENT_SECRET || '';
exports.GOOGLE_AUTH_REDIRECT_URI = process.env.GOOGLE_AUTH_REDIRECT_URI || '';
exports.GOOGLE_ALLOWED_WORKSPACE_DOMAIN = process.env.GOOGLE_ALLOWED_WORKSPACE_DOMAIN || '';
exports.GOOGLE_CALENDAR_ID = process.env.GOOGLE_CALENDAR_ID || 'primary';
exports.GOOGLE_CALENDAR_SERVICE_ACCOUNT_EMAIL = process.env.GOOGLE_CALENDAR_SERVICE_ACCOUNT_EMAIL || '';
exports.GOOGLE_CALENDAR_PRIVATE_KEY = process.env.GOOGLE_CALENDAR_PRIVATE_KEY || '';
exports.GOOGLE_WORKSPACE_DELEGATED_ADMIN_EMAIL = process.env.GOOGLE_WORKSPACE_DELEGATED_ADMIN_EMAIL || '';
exports.GOOGLE_CALENDAR_SYNC_MODE = process.env.GOOGLE_CALENDAR_SYNC_MODE || 'admin_oauth';
exports.GOOGLE_SHEETS_SPREADSHEET_ID = process.env.GOOGLE_SHEETS_SPREADSHEET_ID || '';
exports.GOOGLE_SHEETS_TAB_NAME = process.env.GOOGLE_SHEETS_TAB_NAME || 'Applications';
exports.GOOGLE_SHEETS_SERVICE_ACCOUNT_EMAIL = process.env.GOOGLE_SHEETS_SERVICE_ACCOUNT_EMAIL || '';
exports.GOOGLE_SHEETS_PRIVATE_KEY = process.env.GOOGLE_SHEETS_PRIVATE_KEY || '';
exports.GOOGLE_SHEETS_SYNC_ENABLED = String(process.env.GOOGLE_SHEETS_SYNC_ENABLED || '').toLowerCase() === 'true';
exports.INDIA_PRE_SELECTION_EMAIL_CC = (process.env.INDIA_PRE_SELECTION_EMAIL_CC || 'kcubeadm@gmail.com,taehwanlim@gmail.com,lkmallshop@gmail.com')
    .split(',')
    .map((value) => value.trim())
    .filter(Boolean);
exports.SMTP_HOST = process.env.SMTP_HOST || '';
exports.SMTP_PORT = Number(process.env.SMTP_PORT || 587);
exports.SMTP_SECURE = String(process.env.SMTP_SECURE || '').toLowerCase() === 'true';
exports.SMTP_USER = process.env.SMTP_USER || '';
exports.SMTP_PASSWORD = process.env.SMTP_PASSWORD || '';
exports.SMTP_FROM = process.env.SMTP_FROM || 'K-CUBE <no-reply@k-cube.local>';
exports.REGISTRATION_NOTIFICATION_EMAIL = process.env.REGISTRATION_NOTIFICATION_EMAIL || exports.SMTP_USER;
exports.PETPOOJA_API_BASE_URL = process.env.PETPOOJA_API_BASE_URL || '';
exports.PETPOOJA_API_KEY = process.env.PETPOOJA_API_KEY || '';
exports.PETPOOJA_WEBHOOK_SECRET = process.env.PETPOOJA_WEBHOOK_SECRET || '';
exports.RAZORPAY_KEY_ID = process.env.RAZORPAY_KEY_ID || '';
exports.RAZORPAY_KEY_SECRET = process.env.RAZORPAY_KEY_SECRET || '';
exports.RAZORPAY_WEBHOOK_SECRET = process.env.RAZORPAY_WEBHOOK_SECRET || '';
