-- ==============================================================================
-- VTeamFit 2026: Agregar DOMINGO (DESCANSO) en las 24 semanas de plan_padel
-- ==============================================================================

-- Forward (idempotente):
INSERT INTO v2.plan_workouts (
  plan_id, week_number, day_number, day_name, focus,
  warmup_instructions, is_rest_day, exercises
)
SELECT
  'plan_padel',
  wk,
  7,
  'DOMINGO',
  'DESCANSO',
  NULL,
  true,
  '[]'::jsonb
FROM generate_series(1, 24) AS wk
WHERE NOT EXISTS (
  SELECT 1 FROM v2.plan_workouts pw
  WHERE pw.plan_id = 'plan_padel'
    AND pw.week_number = wk
    AND pw.day_number = 7
);

-- Rollback:
-- DELETE FROM v2.plan_workouts
-- WHERE plan_id = 'plan_padel' AND day_number = 7;
