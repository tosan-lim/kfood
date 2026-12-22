import type { Response } from 'express';
import type { AuthRequest } from '../middleware/auth';
import pool from '../db/pool';
import { created, fail, ok } from '../lib/apiResponse';
import { INDIA_PRE_SELECTION_EMAIL_CC } from '../config';
import { sendAdminEmail } from '../services/mailer';
export const applyForManpower = async (req: AuthRequest, res: Response) => {
  const role = String(req.body.role || '').trim();
  const experience = String(req.body.experience || '').trim();
  const guestName = String(req.body.name || '').trim();
  const guestEmail = String(req.body.email || '').trim().toLowerCase();
  const guestPhone = String(req.body.phone || '').trim();
  const details = req.body.details && typeof req.body.details === 'object' ? req.body.details : {};
  if (!['Event', 'Finance', 'Translator', 'Driver', 'Maid', 'Event crew', 'Content & creative', 'Operations'].includes(role) || experience.length < 20 || experience.length > 5000) return fail(res, 400, 'VALIDATION_ERROR', 'Choose a role and describe your experience in 20–5000 characters');
  if (!req.user && (!guestName || !guestEmail || !/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(guestEmail))) return fail(res, 400, 'VALIDATION_ERROR', 'Name and a valid email are required for guest applications');
  const [result] = await pool.query('INSERT INTO manpower_applications (user_id, guest_name, guest_email, guest_phone, role_interest, experience, application_details) VALUES (?, ?, ?, ?, ?, ?, ?)', [req.user?.id || null, req.user ? null : guestName, req.user ? null : guestEmail, req.user ? null : guestPhone || null, role, experience, JSON.stringify(details)]);
  const applicantName = req.user ? 'K-CUBE member' : guestName;
  const detailLines = Object.entries(details).map(([key, value]) => `${key}: ${String(value || 'Not provided')}`);
  try { await sendAdminEmail({ to: INDIA_PRE_SELECTION_EMAIL_CC, subject: `New manpower application: ${role} — ${applicantName}`, body: ['A new K-CUBE manpower application was submitted.', `Name: ${applicantName}`, `Email: ${req.user ? 'Logged-in member' : guestEmail}`, `Phone: ${req.user ? 'Account phone' : guestPhone || 'Not provided'}`, `Role: ${role}`, '', ...detailLines, '', `Experience: ${experience}`, `Submitted: ${new Date().toISOString()}`].join('\n') }); } catch (error) { console.warn('[email:manpower-application] notification failed', error); }
  return created(res, { id: (result as any).insertId, status: 'submitted' });
};
export const listManpower = async (_req: AuthRequest, res: Response) => {
  const [rows] = await pool.query(`SELECT a.*, COALESCE(u.full_name, a.guest_name) AS full_name, COALESCE(u.email, a.guest_email) AS email, COALESCE(u.phone, a.guest_phone) AS phone, u.city, u.state, u.country FROM manpower_applications a LEFT JOIN users u ON u.id = a.user_id ORDER BY a.created_at DESC, a.id DESC`);
  return ok(res, rows);
};
export const reviewManpower = async (req: AuthRequest, res: Response) => {
  const id = Number(req.params.id);
  const status = String(req.body.status || '');
  const note = String(req.body.review_note || '').trim();
  if (!Number.isSafeInteger(id) || id <= 0 || !['submitted', 'reviewing', 'accepted', 'rejected'].includes(status) || note.length > 3000) return fail(res, 400, 'VALIDATION_ERROR', 'A valid application, review status and note under 3000 characters are required');
  const [result] = await pool.query('UPDATE manpower_applications SET status = ?, review_note = ?, reviewed_by = ?, updated_at = NOW() WHERE id = ?', [status, note, req.user!.id, id]);
  if (!(result as any).affectedRows) return fail(res, 404, 'NOT_FOUND', 'Application not found');
  return ok(res, { id, status });
};
