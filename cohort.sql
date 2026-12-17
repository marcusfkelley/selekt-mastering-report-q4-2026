-- Use only beneath the aggregate SELECTs in build-pack.mjs.
-- The private cohort is an internal CTE. Never export it.
WITH private_cohort AS MATERIALIZED (
  SELECT c.member_id, m.user_id IS NOT NULL AS signed_in, c.measurements, c.created_at
  FROM public.community_measurements c
  JOIN public.community_members m ON m.id = c.member_id
  LEFT JOIN public.users u ON u.id = m.user_id
  WHERE c.tool = 'mastering'
    AND c.created_at >= TIMESTAMPTZ '2026-10-01 00:00 America/New_York'
    AND c.created_at < TIMESTAMPTZ '2026-12-16 00:00 America/New_York'
    AND c.created_at > transaction_timestamp() - INTERVAL '365 days'
    AND c.research AND m.research AND c.epoch = m.epoch
    AND c.created_at >= m.changed_at AND NOT c.is_test
    AND COALESCE(u.tier::text, 'FREE') <> 'ADMIN'
    AND c.measurements ?| ARRAY['durationSeconds','bpm','selectedBpm','lufsIn','inputRmsDbfs','inferredBpm','sonicVector','noteCount','chordCount','sliceCount']
), measured AS MATERIALIZED (
  SELECT member_id, signed_in, measurements, created_at,
    CASE WHEN jsonb_typeof(measurements->'lufsIn') = 'number' AND (measurements->>'lufsIn')::numeric > -70
      THEN (measurements->>'lufsIn')::numeric END AS input_lufs,
    CASE WHEN jsonb_typeof(measurements->'lufsOut') = 'number' AND (measurements->>'lufsOut')::numeric > -70
      THEN (measurements->>'lufsOut')::numeric END AS output_lufs,
    CASE WHEN measurements->>'peakMethod' = 'itu-bs1770-5-4x-v1'
      AND jsonb_typeof(measurements->'peakInDb') = 'number' THEN (measurements->>'peakInDb')::numeric END AS input_true_peak,
    CASE WHEN measurements->>'peakMethod' = 'itu-bs1770-5-4x-v1'
      AND jsonb_typeof(measurements->'peakOutDb') = 'number' THEN (measurements->>'peakOutDb')::numeric END AS output_true_peak
  FROM private_cohort
)
