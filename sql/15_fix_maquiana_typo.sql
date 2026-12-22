-- ==============================================================================
-- VTeamFit 2026: Corregir typo "MAQUIANA" -> "MAQUINA" en display name
-- Mantiene intactos id, video_path y thumbnail_url para no romper Bunny CDN.
-- ==============================================================================

-- 1. Catálogo maestro v2.exercises
UPDATE v2.exercises
SET
  name = replace(name, 'MAQUIANA', 'MAQUINA'),
  updated_at = now()
WHERE id = 'cuadriceps-extension-de-cuadriceps-maquiana_d2_n16'
  AND name LIKE '%MAQUIANA%';

-- 2. Rutinas v2.plan_workouts (10 apariciones en plan_padel: S1, S3, S6, S9, S11, S12, S15, S17, S18, S20)
UPDATE v2.plan_workouts
SET
  exercises = (
    SELECT jsonb_agg(
      CASE
        WHEN elem->>'name' LIKE '%MAQUIANA%'
        THEN jsonb_set(elem, '{name}', to_jsonb(replace(elem->>'name', 'MAQUIANA', 'MAQUINA')))
        ELSE elem
      END
    )
    FROM jsonb_array_elements(exercises) AS elem
  ),
  updated_at = now()
WHERE plan_id = 'plan_padel'
  AND EXISTS (
    SELECT 1 FROM jsonb_array_elements(exercises) AS elem
    WHERE elem->>'name' LIKE '%MAQUIANA%'
  );

-- Rollback:
-- Revertir 'MAQUINA' -> 'MAQUIANA' únicamente en id/video_code 'D2/N16'.
