-- ==============================================================================
-- VTeamFit 2026: Asignar video de cinta a Semana 3 · Sábado (CARDIO)
-- Objetivo: Asignar '/cardio-o-calentamiento-cinta-1_plan_padel-tgyo_n11.mp4'
-- al ejercicio #2 (CARDIO-CARRERA CONTINUA O GYM) en S3 D6 (plan_padel).
-- ==============================================================================

-- Forward:
UPDATE v2.plan_workouts
SET
  exercises = (
    SELECT jsonb_agg(
      CASE
        WHEN (elem->>'order')::int = 2 AND elem->>'name' = 'CARDIO-CARRERA CONTINUA O GYM'
        THEN elem
          || jsonb_build_object(
            'video_path', '/cardio-o-calentamiento-cinta-1_plan_padel-tgyo_n11.mp4',
            'video_code', 'PLAN_PADEL-TGYO/N11',
            'thumbnail_url', 'https://vteamfit-oct-26.b-cdn.net/thumbnails/cardio-o-calentamiento-cinta-1_plan_padel-tgyo_n11.jpg'
          )
        ELSE elem
      END
      ORDER BY ord
    )
    FROM jsonb_array_elements(exercises) WITH ORDINALITY AS t(elem, ord)
  ),
  updated_at = now()
WHERE plan_id = 'plan_padel' AND week_number = 3 AND day_number = 6;

-- Rollback:
-- Devolver video_path='', video_code='' y quitar thumbnail_url en order=2 de S3 D6 (plan_padel).
