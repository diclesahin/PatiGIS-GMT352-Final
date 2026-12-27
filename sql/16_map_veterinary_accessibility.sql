-- PATIGIS MAP 03
-- Veterinary Accessibility Map

CREATE OR REPLACE VIEW vw_veterinary_accessibility AS

SELECT
    r.report_id,
    r.zone_id,
    r.report_type,
    v.facility_name,
    v.distance_m,

    CASE
        WHEN EXISTS (
            SELECT 1
            FROM veterinary_facilities f
            WHERE ST_DWithin(
                r.geom::geography,
                f.geom::geography,
                1000
            )
        )
        THEN 'Within 1 km'
        ELSE 'Beyond 1 km'
    END AS accessibility_class,

    r.geom

FROM citizen_reports r

JOIN vw_nearest_veterinary v
    ON r.report_id = v.report_id;


-- Verify results

SELECT
    accessibility_class,
    COUNT(*) AS total_reports
FROM vw_veterinary_accessibility
GROUP BY accessibility_class;