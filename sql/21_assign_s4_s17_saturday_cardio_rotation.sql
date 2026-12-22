-- ==============================================================================
-- VTeamFit 2026: Alternar videos/thumbnails de cardio en S4–S17 Sábado (#2)
-- Solo afecta filas category='CARDIO' sin video/thumbnail en plan_padel (S4–S17 D6).
-- Rotación iniciando en bicicleta (porque S2 y S3 ya tienen cinta-1):
--   (week_number - 4) % 3 = 0 -> bicicleta (D3/N140)
--   (week_number - 4) % 3 = 1 -> eliptica  (D3/N142)
--   (week_number - 4) % 3 = 2 -> cinta-1   (PLAN_PADEL-TGYO/N11)
-- ==============================================================================

BEGIN;

UPDATE v2.plan_workouts
SET
  exercises = (
    SELECT jsonb_agg(
      CASE
        WHEN (elem->>'order')::int = 2
         AND elem->>'category' = 'CARDIO'
         AND COALESCE(elem->>'video_path', '') = ''
        THEN elem || CASE ((week_number - 4) % 3)
          WHEN 0 THEN jsonb_build_object(
            'video_path', '/cardio-o-calentamiento-bicicleta_d3_n140.mp4',
            'video_code', 'D3/N140',
            'thumbnail_url', 'https://vteamfit-oct-26.b-cdn.net/thumbnails/cardio-o-calentamiento-bicicleta_d3_n140.jpg'
          )
          WHEN 1 THEN jsonb_build_object(
            'video_path', '/cardio-o-calentamiento-eliptica_d3_n142.mp4',
            'video_code', 'D3/N142',
            'thumbnail_url', 'https://vteamfit-oct-26.b-cdn.net/thumbnails/cardio-o-calentamiento-eliptica_d3_n142.jpg'
          )
          ELSE jsonb_build_object(
            'video_path', '/cardio-o-calentamiento-cinta-1_plan_padel-tgyo_n11.mp4',
            'video_code', 'PLAN_PADEL-TGYO/N11',
            'thumbnail_url', 'https://vteamfit-oct-26.b-cdn.net/thumbnails/cardio-o-calentamiento-cinta-1_plan_padel-tgyo_n11.jpg'
          )
        END
        ELSE elem
      END
      ORDER BY ord
    )
    FROM jsonb_array_elements(exercises) WITH ORDINALITY AS t(elem, ord)
  ),
  updated_at = NOW()
WHERE plan_id = 'plan_padel'
  AND day_number = 6
  AND week_number BETWEEN 4 AND 17;

COMMIT;
