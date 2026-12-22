"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.syncIndiaPreSelectionApplicationToSheets = void 0;
const crypto_1 = __importDefault(require("crypto"));
const config_1 = require("../config");
const SHEETS_SCOPE = 'https://www.googleapis.com/auth/spreadsheets';
const TOKEN_URL = 'https://oauth2.googleapis.com/token';
const SHEET_HEADERS = [
    'Submitted At',
    'Application ID',
    'User ID',
    'Full Name',
    'Email',
    'Phone',
    'Nationality',
    'Current City',
    'Date of Birth',
    'Performance Category',
    'Biography',
    'Video Link',
    'Message',
    'Status',
    'Points Awarded',
    'Updated At',
];
let tokenCache = null;
const normalizePrivateKey = (value) => value.replace(/\\n/g, '\n').trim();
const base64Url = (input) => Buffer.from(input).toString('base64').replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/g, '');
const buildJwt = () => {
    const privateKey = normalizePrivateKey(config_1.GOOGLE_SHEETS_PRIVATE_KEY);
    if (!config_1.GOOGLE_SHEETS_SERVICE_ACCOUNT_EMAIL || !config_1.GOOGLE_SHEETS_SPREADSHEET_ID || !privateKey) {
        return null;
    }
    const issuedAt = Math.floor(Date.now() / 1000);
    const header = base64Url(JSON.stringify({ alg: 'RS256', typ: 'JWT' }));
    const payload = base64Url(JSON.stringify({
        iss: config_1.GOOGLE_SHEETS_SERVICE_ACCOUNT_EMAIL,
        scope: SHEETS_SCOPE,
        aud: TOKEN_URL,
        iat: issuedAt,
        exp: issuedAt + 3600,
    }));
    const signer = crypto_1.default.createSign('RSA-SHA256');
    signer.update(`${header}.${payload}`);
    signer.end();
    const signature = base64Url(signer.sign(privateKey));
    return `${header}.${payload}.${signature}`;
};
const getAccessToken = async () => {
    if (tokenCache && tokenCache.expiresAt - 60000 > Date.now()) {
        return tokenCache.accessToken;
    }
    const assertion = buildJwt();
    if (!assertion)
        return null;
    const response = await fetch(TOKEN_URL, {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: new URLSearchParams({
            grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer',
            assertion,
        }),
        signal: AbortSignal.timeout(10000),
    });
    if (!response.ok) {
        const payload = await response.text();
        throw new Error(`Google Sheets token exchange failed: ${response.status} ${payload}`);
    }
    const data = await response.json();
    if (!data.access_token)
        return null;
    tokenCache = {
        accessToken: data.access_token,
        expiresAt: Date.now() + Number(data.expires_in || 3600) * 1000,
    };
    return data.access_token;
};
const toCellValue = (value) => {
    if (value === null || value === undefined)
        return '';
    if (value instanceof Date)
        return value.toISOString();
    return typeof value === 'string' ? value : String(value);
};
const ensureSheetHeaders = async (accessToken, sheetName) => {
    const headerRange = encodeURIComponent(`${sheetName}!A1:P1`);
    const readResponse = await fetch(`https://sheets.googleapis.com/v4/spreadsheets/${config_1.GOOGLE_SHEETS_SPREADSHEET_ID}/values/${headerRange}`, {
        headers: { Authorization: `Bearer ${accessToken}` },
        signal: AbortSignal.timeout(10000),
    });
    if (!readResponse.ok) {
        throw new Error(`Google Sheets header read failed: ${readResponse.status} ${await readResponse.text()}`);
    }
    const current = await readResponse.json();
    if (current.values?.[0]?.length === SHEET_HEADERS.length && current.values[0].every((value, index) => value === SHEET_HEADERS[index])) {
        return;
    }
    const writeResponse = await fetch(`https://sheets.googleapis.com/v4/spreadsheets/${config_1.GOOGLE_SHEETS_SPREADSHEET_ID}/values/${headerRange}?valueInputOption=RAW`, {
        method: 'PUT',
        headers: {
            Authorization: `Bearer ${accessToken}`,
            'Content-Type': 'application/json',
        },
        body: JSON.stringify({ majorDimension: 'ROWS', values: [SHEET_HEADERS] }),
        signal: AbortSignal.timeout(10000),
    });
    if (!writeResponse.ok) {
        throw new Error(`Google Sheets header write failed: ${writeResponse.status} ${await writeResponse.text()}`);
    }
};
const syncIndiaPreSelectionApplicationToSheets = async (application) => {
    if (!config_1.GOOGLE_SHEETS_SYNC_ENABLED)
        return;
    if (!config_1.GOOGLE_SHEETS_SERVICE_ACCOUNT_EMAIL || !config_1.GOOGLE_SHEETS_PRIVATE_KEY || !config_1.GOOGLE_SHEETS_SPREADSHEET_ID)
        return;
    const accessToken = await getAccessToken();
    if (!accessToken)
        return;
    const sheetName = config_1.GOOGLE_SHEETS_TAB_NAME || 'Applications';
    await ensureSheetHeaders(accessToken, sheetName);
    const submittedAt = toCellValue(application.submitted_at || application.updated_at || new Date());
    const updatedAt = toCellValue(application.updated_at || application.submitted_at || new Date());
    const row = [
        submittedAt,
        toCellValue(application.id ?? ''),
        toCellValue(application.user_id),
        toCellValue(application.full_name),
        toCellValue(application.email),
        toCellValue(application.phone),
        toCellValue(application.nationality),
        toCellValue(application.current_city),
        toCellValue(application.date_of_birth),
        toCellValue(application.performance_category),
        toCellValue(application.biography),
        toCellValue(application.video_link),
        toCellValue(application.message),
        toCellValue(application.status),
        toCellValue(application.points_awarded),
        updatedAt,
    ];
    const range = encodeURIComponent(`${sheetName}!A1`);
    const response = await fetch(`https://sheets.googleapis.com/v4/spreadsheets/${config_1.GOOGLE_SHEETS_SPREADSHEET_ID}/values/${range}:append?valueInputOption=USER_ENTERED&insertDataOption=INSERT_ROWS`, {
        method: 'POST',
        headers: {
            Authorization: `Bearer ${accessToken}`,
            'Content-Type': 'application/json',
        },
        body: JSON.stringify({
            majorDimension: 'ROWS',
            values: [row],
        }),
        signal: AbortSignal.timeout(10000),
    });
    if (!response.ok) {
        const payload = await response.text();
        throw new Error(`Google Sheets append failed: ${response.status} ${payload}`);
    }
};
exports.syncIndiaPreSelectionApplicationToSheets = syncIndiaPreSelectionApplicationToSheets;
