-- PATIGIS MAP 02
-- Spatial Report Density View

CREATE OR REPLACE VIEW vw_report_density AS

SELECT
    z.zone_id,
    z.zone_code,

    COUNT(r.report_id) AS total_reports,

    ROUND(
        (ST_Area(
            ST_Transform(z.geom, 32636)
        ) / 1000000.0)::numeric,
        3
    ) AS area_km2,

    ROUND(
        (
            COUNT(r.report_id) /
            NULLIF(
                ST_Area(
                    ST_Transform(z.geom, 32636)
                ) / 1000000.0,
                0
            )
        )::numeric,
        2
    ) AS reports_per_km2,

    z.geom

FROM service_zones z

LEFT JOIN citizen_reports r
    ON ST_Intersects(z.geom, r.geom)

GROUP BY
    z.zone_id,
    z.zone_code,
    z.geom;

-- Verify the results

SELECT
    COUNT(*) AS total_zones,
    SUM(total_reports) AS total_reports,
    MIN(reports_per_km2) AS min_density,
    MAX(reports_per_km2) AS max_density
FROM vw_report_density;