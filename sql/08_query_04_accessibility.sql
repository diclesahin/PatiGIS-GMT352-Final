-- QUERY 4: Veterinary Accessibility Analysis

WITH accessibility AS (
    SELECT
        r.report_id,
        EXISTS (
            SELECT 1
            FROM veterinary_facilities f
            WHERE ST_DWithin(
                r.geom::geography,
                f.geom::geography,
                1000
            )
        ) AS within_1km
    FROM citizen_reports r
)

SELECT
    CASE
        WHEN within_1km
        THEN 'Within 1 km'
        ELSE 'Beyond 1 km'
    END AS accessibility_status,

    COUNT(*) AS total_reports,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM citizen_reports),
        2
    ) AS percentage

FROM accessibility
GROUP BY within_1km
ORDER BY within_1km DESC;