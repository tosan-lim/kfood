"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.upsertCmsPage = exports.getPublicCmsPage = exports.listCmsPages = exports.adminDeleteLearningQuestion = exports.adminUpsertLearningQuestion = exports.adminListLearningQuestions = exports.adminDeleteLearningTrack = exports.adminUpsertLearningTrack = exports.adminListLearningTracks = exports.listMyLearningProgress = exports.getLearningTrack = exports.listLearningTracks = void 0;
const pool_1 = __importDefault(require("../db/pool"));
const apiResponse_1 = require("../lib/apiResponse");
const asArray = (value, fallback = []) => {
    if (Array.isArray(value))
        return value;
    if (typeof value === 'string') {
        try {
            const parsed = JSON.parse(value);
            return Array.isArray(parsed) ? parsed : fallback;
        }
        catch {
            return fallback;
        }
    }
    return fallback;
};
const parseJson = (value, fallback) => {
    if (value === null || value === undefined || value === '')
        return fallback;
    if (typeof value === 'string') {
        try {
            return JSON.parse(value);
        }
        catch {
            return fallback;
        }
    }
    return value;
};
const parseJsonColumn = (value) => {
    if (typeof value !== 'string')
        return value;
    try {
        const parsed = JSON.parse(value);
        if (typeof parsed === 'string') {
            try {
                return JSON.parse(parsed);
            }
            catch {
                return parsed;
            }
        }
        return parsed;
    }
    catch {
        return value;
    }
};
const mapQuestion = (row) => ({
    id: Number(row.id),
    questionKey: row.question_key,
    type: row.type,
    tag: row.tag,
    prompt: row.prompt,
    korean: row.korean,
    answer: row.answer,
    options: asArray(row.options, []),
    words: asArray(row.words, []),
    cards: asArray(row.cards, []),
    pairs: asArray(row.pairs, []),
    hint: row.hint,
    points: Number(row.points || 0),
    active: Boolean(row.active),
    sortOrder: Number(row.sort_order || 0),
});
const mapTrack = (row, questions = []) => ({
    id: Number(row.id),
    slug: row.slug,
    title: row.title,
    eyebrow: row.eyebrow,
    intro: row.intro,
    accent: row.accent,
    rewardPoints: Number(row.reward_points || 0),
    bankSize: Number(row.bank_size || questions.length || 0),
    stepSize: Number(row.step_size || 10),
    overview: asArray(row.overview, []),
    loginCopy: asArray(row.login_copy, []),
    active: Boolean(row.active),
    sortOrder: Number(row.sort_order || 0),
    questionPool: questions,
});
const loadTrackBySlug = async (slug) => {
    const [trackRows] = await pool_1.default.query('SELECT * FROM learning_tracks WHERE slug = ? LIMIT 1', [slug]);
    const track = trackRows[0];
    if (!track)
        return null;
    const [questionRows] = await pool_1.default.query('SELECT * FROM learning_questions WHERE track_id = ? AND active = TRUE ORDER BY sort_order ASC, id ASC', [track.id]);
    return mapTrack(track, questionRows.map(mapQuestion));
};
const listLearningTracks = async (_req, res) => {
    const [rows] = await pool_1.default.query(`
    SELECT t.*, COUNT(q.id) AS question_count
    FROM learning_tracks t
    LEFT JOIN learning_questions q ON q.track_id = t.id AND q.active = TRUE
    GROUP BY t.id
    ORDER BY t.sort_order ASC, t.id ASC
  `);
    return (0, apiResponse_1.ok)(res, rows.map((row) => ({
        ...mapTrack(row),
        bankSize: Number(row.question_count || row.bank_size || 0),
        questionPool: undefined,
    })));
};
exports.listLearningTracks = listLearningTracks;
const getLearningTrack = async (req, res) => {
    const track = await loadTrackBySlug(String(req.params.slug));
    if (!track)
        return (0, apiResponse_1.fail)(res, 404, 'NOT_FOUND', 'Learning track not found');
    return (0, apiResponse_1.ok)(res, track);
};
exports.getLearningTrack = getLearningTrack;
const listMyLearningProgress = async (req, res) => {
    const userId = req.user?.id;
    if (!userId)
        return (0, apiResponse_1.fail)(res, 401, 'UNAUTHORIZED', 'Unauthorized');
    const [rows] = await pool_1.default.query(`
      SELECT p.*, t.slug, t.title, t.eyebrow, t.accent
      FROM user_learning_progress p
      JOIN learning_tracks t ON t.id = p.track_id
      WHERE p.user_id = ?
      ORDER BY p.updated_at DESC
    `, [userId]);
    const [sessions] = await pool_1.default.query(`
      SELECT s.*, t.slug, t.title
      FROM learning_sessions s
      JOIN learning_tracks t ON t.id = s.track_id
      WHERE s.user_id = ?
      ORDER BY s.completed_at DESC
      LIMIT 50
    `, [userId]);
    return (0, apiResponse_1.ok)(res, {
        progress: rows.map((row) => ({
            trackSlug: row.slug,
            trackTitle: row.title,
            eyebrow: row.eyebrow,
            accent: row.accent,
            currentStreak: Number(row.current_streak || 0),
            bestStreak: Number(row.best_streak || 0),
            lastCompletedAt: row.last_completed_at,
            totalSessions: Number(row.total_sessions || 0),
            totalCorrect: Number(row.total_correct || 0),
            totalPoints: Number(row.total_points || 0),
        })),
        sessions: sessions.map((row) => ({
            id: Number(row.id),
            trackSlug: row.slug,
            trackTitle: row.title,
            totalQuestions: Number(row.total_questions || 0),
            correctAnswers: Number(row.correct_answers || 0),
            sessionPoints: Number(row.session_points || 0),
            accuracy: Number(row.accuracy || 0),
            streakBefore: Number(row.streak_before || 0),
            streakAfter: Number(row.streak_after || 0),
            completedAt: row.completed_at,
        })),
    });
};
exports.listMyLearningProgress = listMyLearningProgress;
const adminListLearningTracks = async (_req, res) => {
    const [rows] = await pool_1.default.query(`
    SELECT t.*, COUNT(q.id) AS question_count
    FROM learning_tracks t
    LEFT JOIN learning_questions q ON q.track_id = t.id
    GROUP BY t.id
    ORDER BY t.sort_order ASC, t.id ASC
  `);
    return (0, apiResponse_1.ok)(res, rows.map((row) => ({
        ...mapTrack(row),
        bankSize: Number(row.question_count || row.bank_size || 0),
        questionPool: undefined,
    })));
};
exports.adminListLearningTracks = adminListLearningTracks;
const adminUpsertLearningTrack = async (req, res) => {
    const { id, slug, title, eyebrow, intro, accent = '#19c37d', rewardPoints = 0, stepSize = 10, overview = [], loginCopy = [], active = true, sortOrder = 0 } = req.body;
    if (!slug || !title || !eyebrow || !intro) {
        return (0, apiResponse_1.fail)(res, 400, 'VALIDATION_ERROR', 'slug, title, eyebrow and intro are required');
    }
    const createPayload = [
        slug,
        title,
        eyebrow,
        intro,
        accent,
        Number(rewardPoints || 0),
        Number(stepSize || 10),
        JSON.stringify(asArray(overview, [])),
        JSON.stringify(asArray(loginCopy, [])),
        Boolean(active) ? 1 : 0,
        Number(sortOrder || 0),
        req.user?.id || null,
        req.user?.id || null,
    ];
    if (id) {
        const updatePayload = [
            slug,
            title,
            eyebrow,
            intro,
            accent,
            Number(rewardPoints || 0),
            Number(stepSize || 10),
            JSON.stringify(asArray(overview, [])),
            JSON.stringify(asArray(loginCopy, [])),
            Boolean(active) ? 1 : 0,
            Number(sortOrder || 0),
            req.user?.id || null,
            id,
        ];
        await pool_1.default.query(`
        UPDATE learning_tracks
        SET slug = ?, title = ?, eyebrow = ?, intro = ?, accent = ?, reward_points = ?, step_size = ?,
            overview = ?, login_copy = ?, active = ?, sort_order = ?, updated_by = ?, updated_at = NOW()
        WHERE id = ?
      `, updatePayload);
        return (0, apiResponse_1.ok)(res, { id: Number(id) });
    }
    const [result] = await pool_1.default.query(`
      INSERT INTO learning_tracks
        (slug, title, eyebrow, intro, accent, reward_points, step_size, overview, login_copy, active, sort_order, created_by, updated_by, created_at, updated_at)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
    `, createPayload);
    return (0, apiResponse_1.created)(res, { id: result.insertId });
};
exports.adminUpsertLearningTrack = adminUpsertLearningTrack;
const adminDeleteLearningTrack = async (req, res) => {
    await pool_1.default.query('DELETE FROM learning_tracks WHERE id = ?', [req.params.id]);
    return (0, apiResponse_1.ok)(res, { id: Number(req.params.id) });
};
exports.adminDeleteLearningTrack = adminDeleteLearningTrack;
const adminListLearningQuestions = async (req, res) => {
    const { trackId } = req.query;
    const params = [];
    let sql = `
    SELECT q.*, t.slug AS track_slug, t.title AS track_title
    FROM learning_questions q
    JOIN learning_tracks t ON t.id = q.track_id
  `;
    if (trackId) {
        sql += ' WHERE q.track_id = ?';
        params.push(String(trackId));
    }
    sql += ' ORDER BY q.sort_order ASC, q.id ASC LIMIT 500';
    const [rows] = await pool_1.default.query(sql, params);
    return (0, apiResponse_1.ok)(res, rows.map((row) => ({
        id: Number(row.id),
        trackId: Number(row.track_id),
        trackSlug: row.track_slug,
        trackTitle: row.track_title,
        questionKey: row.question_key,
        type: row.type,
        tag: row.tag,
        prompt: row.prompt,
        korean: row.korean,
        answer: row.answer,
        options: asArray(row.options, []),
        words: asArray(row.words, []),
        cards: asArray(row.cards, []),
        pairs: asArray(row.pairs, []),
        hint: row.hint,
        points: Number(row.points || 0),
        sortOrder: Number(row.sort_order || 0),
        active: Boolean(row.active),
    })));
};
exports.adminListLearningQuestions = adminListLearningQuestions;
const adminUpsertLearningQuestion = async (req, res) => {
    const { id, trackId, questionKey, type, tag, prompt, korean, answer, options = [], words = [], cards = [], pairs = [], hint, points = 0, sortOrder = 0, active = true, } = req.body;
    if (!trackId || !questionKey || !type || !tag || !prompt || !korean || !answer || !hint) {
        return (0, apiResponse_1.fail)(res, 400, 'VALIDATION_ERROR', 'trackId, questionKey, type, tag, prompt, korean, answer and hint are required');
    }
    const values = [
        Number(trackId),
        String(questionKey),
        type,
        tag,
        prompt,
        korean,
        answer,
        JSON.stringify(asArray(options, [])),
        JSON.stringify(asArray(words, [])),
        JSON.stringify(asArray(cards, [])),
        JSON.stringify(asArray(pairs, [])),
        hint,
        Number(points || 0),
        Number(sortOrder || 0),
        Boolean(active) ? 1 : 0,
        req.user?.id || null,
        req.user?.id || null,
    ];
    if (id) {
        const updateValues = [
            Number(trackId),
            String(questionKey),
            type,
            tag,
            prompt,
            korean,
            answer,
            JSON.stringify(asArray(options, [])),
            JSON.stringify(asArray(words, [])),
            JSON.stringify(asArray(cards, [])),
            JSON.stringify(asArray(pairs, [])),
            hint,
            Number(points || 0),
            Number(sortOrder || 0),
            Boolean(active) ? 1 : 0,
            req.user?.id || null,
            id,
        ];
        await pool_1.default.query(`
        UPDATE learning_questions
        SET track_id = ?, question_key = ?, type = ?, tag = ?, prompt = ?, korean = ?, answer = ?,
            options = ?, words = ?, cards = ?, pairs = ?, hint = ?, points = ?, sort_order = ?, active = ?,
            updated_by = ?, updated_at = NOW()
        WHERE id = ?
      `, updateValues);
        return (0, apiResponse_1.ok)(res, { id: Number(id) });
    }
    const [result] = await pool_1.default.query(`
      INSERT INTO learning_questions
        (track_id, question_key, type, tag, prompt, korean, answer, options, words, cards, pairs, hint, points, sort_order, active, created_by, updated_by, created_at, updated_at)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
    `, values);
    await pool_1.default.query('UPDATE learning_tracks SET bank_size = (SELECT COUNT(*) FROM learning_questions WHERE track_id = ? AND active = TRUE), updated_by = ?, updated_at = NOW() WHERE id = ?', [
        Number(trackId),
        req.user?.id || null,
        Number(trackId),
    ]);
    return (0, apiResponse_1.created)(res, { id: result.insertId });
};
exports.adminUpsertLearningQuestion = adminUpsertLearningQuestion;
const adminDeleteLearningQuestion = async (req, res) => {
    const [rows] = await pool_1.default.query('SELECT track_id FROM learning_questions WHERE id = ? LIMIT 1', [req.params.id]);
    const question = rows[0];
    await pool_1.default.query('DELETE FROM learning_questions WHERE id = ?', [req.params.id]);
    if (question?.track_id) {
        await pool_1.default.query('UPDATE learning_tracks SET bank_size = (SELECT COUNT(*) FROM learning_questions WHERE track_id = ? AND active = TRUE), updated_at = NOW() WHERE id = ?', [question.track_id, question.track_id]);
    }
    return (0, apiResponse_1.ok)(res, { id: Number(req.params.id) });
};
exports.adminDeleteLearningQuestion = adminDeleteLearningQuestion;
const listCmsPages = async (_req, res) => {
    const [rows] = await pool_1.default.query('SELECT * FROM cms_pages ORDER BY page_type ASC, created_at DESC');
    return (0, apiResponse_1.ok)(res, rows.map((row) => ({
        id: Number(row.id),
        slug: row.slug,
        pageType: row.page_type,
        titleEn: row.title_en,
        titleKo: row.title_ko,
        titleHi: row.title_hi,
        seoTitle: row.seo_title,
        seoDescription: row.seo_description,
        status: row.status,
        publishedAt: row.published_at,
        updatedAt: row.updated_at,
    })));
};
exports.listCmsPages = listCmsPages;
const getPublicCmsPage = async (req, res) => {
    const [rows] = await pool_1.default.query(`SELECT id, slug, page_type, title_en, title_ko, title_hi, seo_title, seo_description, status
     FROM cms_pages
     WHERE slug = ? AND status = 'published'
     LIMIT 1`, [req.params.slug]);
    const page = rows[0];
    if (!page)
        return (0, apiResponse_1.fail)(res, 404, 'NOT_FOUND', 'Published CMS page not found');
    const [blockRows] = await pool_1.default.query(`SELECT block_key, block_type, content_en, content_ko, content_hi
     FROM cms_blocks
     WHERE page_id = ? AND status = 'published'
     ORDER BY sort_order ASC, id ASC`, [page.id]);
    return (0, apiResponse_1.ok)(res, {
        id: Number(page.id),
        slug: page.slug,
        pageType: page.page_type,
        titleEn: page.title_en,
        titleKo: page.title_ko,
        titleHi: page.title_hi,
        seoTitle: page.seo_title,
        seoDescription: page.seo_description,
        status: page.status,
        blocks: blockRows.map((block) => ({
            blockKey: block.block_key,
            blockType: block.block_type,
            contentEn: parseJsonColumn(block.content_en),
            contentKo: parseJsonColumn(block.content_ko),
            contentHi: parseJsonColumn(block.content_hi),
        })),
    });
};
exports.getPublicCmsPage = getPublicCmsPage;
const upsertCmsPage = async (req, res) => {
    const { id, slug, pageType, titleEn, titleKo = null, titleHi = null, seoTitle = null, seoDescription = null, status = 'draft' } = req.body;
    if (!slug || !pageType || !titleEn) {
        return (0, apiResponse_1.fail)(res, 400, 'VALIDATION_ERROR', 'slug, pageType and titleEn are required');
    }
    if (id) {
        await pool_1.default.query(`
        UPDATE cms_pages
        SET slug = ?, page_type = ?, title_en = ?, title_ko = ?, title_hi = ?, seo_title = ?, seo_description = ?, status = ?, updated_by = ?, published_at = CASE WHEN ? = 'published' THEN COALESCE(published_at, NOW()) ELSE published_at END, updated_at = NOW()
        WHERE id = ?
      `, [slug, pageType, titleEn, titleKo, titleHi, seoTitle, seoDescription, status, req.user?.id || null, status, id]);
        return (0, apiResponse_1.ok)(res, { id: Number(id) });
    }
    const [result] = await pool_1.default.query(`
      INSERT INTO cms_pages
        (slug, page_type, title_en, title_ko, title_hi, seo_title, seo_description, status, created_by, updated_by, published_at, created_at, updated_at)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, CASE WHEN ? = 'published' THEN NOW() ELSE NULL END, NOW(), NOW())
    `, [slug, pageType, titleEn, titleKo, titleHi, seoTitle, seoDescription, status, req.user?.id || null, req.user?.id || null, status]);
    return (0, apiResponse_1.created)(res, { id: result.insertId });
};
exports.upsertCmsPage = upsertCmsPage;
