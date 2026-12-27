-- PATIGIS DATA QUALITY VALIDATION

SELECT
    '01. Invalid service zone geometries' AS quality_check,
    COUNT(*) AS error_count
FROM service_zones
WHERE NOT ST_IsValid(geom)
   OR ST_IsEmpty(geom)

UNION ALL

SELECT
    '02. Invalid report geometries',
    COUNT(*)
FROM citizen_reports
WHERE NOT ST_IsValid(geom)
   OR ST_IsEmpty(geom)

UNION ALL

SELECT
    '03. Reports outside Cankaya',
    COUNT(*)
FROM citizen_reports r
WHERE NOT EXISTS (
    SELECT 1
    FROM cankaya_boundary b
    WHERE ST_Covers(b.geom, r.geom)
)

UNION ALL

SELECT
    '04. Reports outside assigned zone',
    COUNT(*)
FROM citizen_reports r
JOIN service_zones z
    ON r.zone_id = z.zone_id
WHERE NOT ST_Covers(z.geom, r.geom)

UNION ALL

SELECT
    '05. Invalid report resolution times',
    COUNT(*)
FROM citizen_reports
WHERE resolved_at < reported_at

UNION ALL

SELECT
    '06. Invalid intervention times',
    COUNT(*)
FROM interventions i
JOIN citizen_reports r
    ON i.report_id = r.report_id
WHERE i.started_at < r.reported_at
   OR i.completed_at < i.started_at

UNION ALL

SELECT
    '07. Invalid adoption decision dates',
    COUNT(*)
FROM adoption_applications
WHERE decision_date < application_date

UNION ALL

SELECT
    '08. Resolved reports without intervention',
    COUNT(*)
FROM citizen_reports r
WHERE r.status = 'Resolved'
AND NOT EXISTS (
    SELECT 1
    FROM interventions i
    WHERE i.report_id = r.report_id
    AND i.status = 'Completed'
)

ORDER BY quality_check;