-- ============================================================
-- MeetingBrand — standalone-project layout (schema public); the live project uses the twin shared-cc/mb-014-funnel-stats-private.sql.
-- NEVER run this file on the shared project: there, public.funnel_stats belongs to CompanyCard.
-- ============================================================
-- MeetingBrand — 014: product-wide funnel totals are private (2026-12-22). Requires 003-events.sql. Idempotent.
-- ROLLBACK:
--   grant execute on function public.funnel_stats(integer) to public, anon, authenticated;
--   notify pgrst, 'reload schema';
-- ============================================================
revoke execute on function public.funnel_stats(integer) from public, anon, authenticated;
notify pgrst, 'reload schema';
