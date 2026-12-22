"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const promise_1 = __importDefault(require("mysql2/promise"));
const config_1 = require("../config");
const pool = promise_1.default.createPool({
    host: config_1.MYSQL_HOST,
    port: config_1.MYSQL_PORT,
    user: config_1.MYSQL_USER,
    password: config_1.MYSQL_PASSWORD,
    database: config_1.MYSQL_DATABASE,
    waitForConnections: true,
    connectionLimit: 15,
    // Never allow an unbounded request backlog to build up during a traffic
    // spike. Callers get a fast failure instead of keeping Node processes and
    // sockets alive until the host reaches its process limit.
    queueLimit: 50,
    connectTimeout: 10000,
    enableKeepAlive: true,
    keepAliveInitialDelay: 0,
    maxIdle: 10,
    idleTimeout: 60000,
    decimalNumbers: true,
});
exports.default = pool;
