-- QUERY 3: Nearest Veterinary Facility

CREATE OR REPLACE VIEW vw_nearest_veterinary AS

SELECT
    r.report_id,
    r.zone_id,
    r.report_type,
    r.priority_level,
    r.status,
    v.id AS facility_id,
    v.facility_name,
    ROUND(v.distance_m::numeric, 2) AS distance_m,
    r.geom

FROM citizen_reports r

CROSS JOIN LATERAL (
    SELECT
        f.id,
        COALESCE(f.name, 'Unnamed facility') AS facility_name,
        ST_Distance(
            r.geom::geography,
            f.geom::geography
        ) AS distance_m

    FROM veterinary_facilities f

    ORDER BY distance_m, f.id
    LIMIT 1
) v;

SELECT
    report_id,
    report_type,
    facility_name,
    distance_m
FROM vw_nearest_veterinary
ORDER BY distance_m DESC
LIMIT 10;