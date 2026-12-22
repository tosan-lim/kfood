"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.deleteProductMedia = exports.serveProductMedia = exports.listProductMedia = exports.uploadProductMedia = void 0;
const promises_1 = __importDefault(require("fs/promises"));
const path_1 = __importDefault(require("path"));
const crypto_1 = require("crypto");
const sharp_1 = __importDefault(require("sharp"));
const apiResponse_1 = require("../lib/apiResponse");
const shopCatalogService_1 = require("../services/shopCatalogService");
const directory = path_1.default.join(shopCatalogService_1.SHOP_DATA_DIR, 'product-media');
const validName = /^[a-f0-9-]+\.(png|jpg|webp)$/;
const mediaUrl = (name) => `/api/v1/shop/media/${name}`;
const format = (buffer) => {
    if (buffer.length >= 24 && buffer.subarray(0, 8).equals(Buffer.from([137, 80, 78, 71, 13, 10, 26, 10])) && buffer.toString('ascii', 12, 16) === 'IHDR')
        return 'png';
    if (buffer.length >= 12 && buffer[0] === 255 && buffer[1] === 216 && buffer[2] === 255 && buffer[buffer.length - 2] === 255 && buffer[buffer.length - 1] === 217)
        return 'jpg';
    if (buffer.length >= 20 && buffer.toString('ascii', 0, 4) === 'RIFF' && buffer.toString('ascii', 8, 12) === 'WEBP' && buffer.readUInt32LE(4) === buffer.length - 8)
        return 'webp';
    return null;
};
const uploadProductMedia = async (req, res) => {
    if (!Buffer.isBuffer(req.body) || !req.body.length)
        return (0, apiResponse_1.fail)(res, 400, 'INVALID_IMAGE', 'Select a PNG, JPEG or WebP image');
    const extension = format(req.body);
    const expected = extension === 'jpg' ? 'image/jpeg' : `image/${extension}`;
    if (!extension || req.get('content-type')?.split(';')[0] !== expected)
        return (0, apiResponse_1.fail)(res, 400, 'INVALID_IMAGE', 'The file contents must match a PNG, JPEG or WebP image');
    let image;
    try {
        image = await (0, sharp_1.default)(req.body, { limitInputPixels: 40000000, animated: false }).rotate().resize({ width: 2048, height: 2048, fit: 'inside', withoutEnlargement: true }).webp({ quality: 85 }).toBuffer();
    }
    catch {
        return (0, apiResponse_1.fail)(res, 400, 'INVALID_IMAGE', 'Image could not be decoded. Select a valid PNG, JPEG or WebP file');
    }
    const filename = `${(0, crypto_1.randomUUID)()}.webp`;
    await promises_1.default.mkdir(directory, { recursive: true });
    await promises_1.default.writeFile(path_1.default.join(directory, filename), image, { flag: 'wx' });
    return (0, apiResponse_1.ok)(res, { filename, url: mediaUrl(filename), size: image.length });
};
exports.uploadProductMedia = uploadProductMedia;
const listProductMedia = async (_req, res) => {
    await promises_1.default.mkdir(directory, { recursive: true });
    const files = (await promises_1.default.readdir(directory)).filter((name) => validName.test(name));
    const items = await Promise.all(files.map(async (filename) => {
        const stat = await promises_1.default.stat(path_1.default.join(directory, filename));
        return { filename, url: mediaUrl(filename), size: stat.size, createdAt: stat.birthtime.toISOString() };
    }));
    return (0, apiResponse_1.ok)(res, items.sort((a, b) => b.createdAt.localeCompare(a.createdAt)));
};
exports.listProductMedia = listProductMedia;
const serveProductMedia = async (req, res) => {
    const name = String(req.params.filename || '');
    if (!validName.test(name))
        return (0, apiResponse_1.fail)(res, 404, 'NOT_FOUND', 'Image not found');
    res.setHeader('X-Content-Type-Options', 'nosniff');
    res.setHeader('Cache-Control', 'public, max-age=31536000, immutable');
    res.sendFile(name, { root: directory }, (error) => {
        if (error && !res.headersSent)
            (0, apiResponse_1.fail)(res, 404, 'NOT_FOUND', 'Image not found');
    });
};
exports.serveProductMedia = serveProductMedia;
const deleteProductMedia = async (req, res) => {
    const name = String(req.params.filename || '');
    if (!validName.test(name))
        return (0, apiResponse_1.fail)(res, 404, 'NOT_FOUND', 'Image not found');
    const url = mediaUrl(name);
    const products = await (0, shopCatalogService_1.listShopProducts)();
    if (products.some((product) => product.image === url || product.gallery.includes(url)))
        return (0, apiResponse_1.fail)(res, 409, 'IMAGE_IN_USE', 'Remove this image from saved products before deleting it');
    try {
        await promises_1.default.unlink(path_1.default.join(directory, name));
    }
    catch (error) {
        if (error.code === 'ENOENT')
            return (0, apiResponse_1.fail)(res, 404, 'NOT_FOUND', 'Image not found');
        throw error;
    }
    return (0, apiResponse_1.ok)(res, { deleted: true });
};
exports.deleteProductMedia = deleteProductMedia;
