-- Replace S3 Jueves #3 (GEMELOS-ELEVACION DE GEMELOS POSTURA SENTADA, D2/N18)
-- with ISQUIOS/GLUTEOS-PUENTE DE GLÚTEOS CON MANCUERNA (GLUTEOS_PIERNAS-TGYO/N4)
-- Scope: ONLY Semana 3 Jueves #3 in plan_padel.

BEGIN;

UPDATE v2.plan_workouts pw
SET exercises = (
  SELECT jsonb_agg(
    CASE
      WHEN (elem->>'order')::int = 3 AND elem->>'video_code' = 'D2/N18'
      THEN jsonb_build_object(
        'rpe', NULL,
        'name', 'ISQUIOS/GLUTEOS-PUENTE DE GLÚTEOS CON MANCUERNA',
        'reps', NULL,
        'notes', 'Priorizá la técnica y el control de la fase excéntrica antes de subir de carga.',
        'order', 3,
        'series', NULL,
        'category', 'TREN INFERIOR',
        'video_code', 'GLUTEOS_PIERNAS-TGYO/N4',
        'video_path', '/isquios-gluteos-puente-de-gluteos-con-mancuerna_gluteos_piernas-tgyo_n4.mp4',
        'thumbnail_url', 'https://vteamfit-oct-26.b-cdn.net/thumbnails/isquios-gluteos-puente-de-gluteos-con-mancuerna_gluteos_piernas-tgyo_n4.jpg'
      )
      ELSE elem
    END
    ORDER BY ord
  )
  FROM jsonb_array_elements(pw.exercises) WITH ORDINALITY AS t(elem, ord)
),
    updated_at = NOW()
WHERE pw.plan_id = 'plan_padel'
  AND pw.week_number = 3
  AND pw.day_number = 4;

COMMIT;
