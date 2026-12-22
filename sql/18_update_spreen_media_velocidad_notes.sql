-- Update description for VELOCIDAD-SPREEN MEDIA VELOCIDAD (D3/N120)
-- Applied across v2.exercises and all 11 occurrences in v2.plan_workouts (plan_padel).

BEGIN;

UPDATE v2.exercises
SET instructions = 'Acelera de forma controlada hasta velocidad media (70–80%). 4 a 6 repeticiones, descanso de 45 segundos.',
    updated_at = NOW()
WHERE id = 'velocidad-spreen-media-velocidad_d3_n120';

UPDATE v2.plan_workouts pw
SET exercises = (
  SELECT jsonb_agg(
    CASE
      WHEN (elem->>'video_code' = 'D3/N120' OR elem->>'video_path' ILIKE '%spreen-media-velocidad%')
      THEN jsonb_set(
        elem,
        '{notes}',
        to_jsonb('Acelera de forma controlada hasta velocidad media (70–80%). 4 a 6 repeticiones, descanso de 45 segundos.'::text)
      )
      ELSE elem
    END
    ORDER BY ord
  )
  FROM jsonb_array_elements(pw.exercises) WITH ORDINALITY AS t(elem, ord)
),
    updated_at = NOW()
WHERE pw.plan_id = 'plan_padel'
  AND EXISTS (
    SELECT 1
    FROM jsonb_array_elements(pw.exercises) AS elem
    WHERE elem->>'video_code' = 'D3/N120'
       OR elem->>'video_path' ILIKE '%spreen-media-velocidad%'
  );

COMMIT;
