-- 2027 YKS hedefleri: mevcut öğrenci ve görev kayıtlarını değiştirmez.
-- Supabase projesi: vzscxwhtqbiqlisfsdji
-- Canlı veritabanına uygulanmıştır; bu dosya tekrar uygulanabilir.
BEGIN;
ALTER TABLE public.user_state
  ADD COLUMN IF NOT EXISTS goals_json jsonb NOT NULL DEFAULT '{}'::jsonb;
COMMENT ON COLUMN public.user_state.goals_json IS
  'Student-specific editable YKS monthly TYT/AYT net targets and focus notes';
COMMIT;

-- Kontrol:
-- SELECT student_id, goals_json FROM public.user_state;
-- SELECT id, jsonb_array_length(payload->'steps') AS video_count
-- FROM public.yks_camp_catalog WHERE id = 'import-trig21';
