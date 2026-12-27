-- PATIGIS QUERY 10
-- What-if Scenario Analysis
-- New Animal Care Facility Location

CREATE OR REPLACE VIEW vw_scenario_best_site AS

WITH baseline AS MATERIALIZED (

    SELECT
        r.report_id,
        r.geom,

        (
            SELECT MIN(
                ST_Distance(
                    r.geom::geography,
                    f.geom::geography
                )
            )
            FROM veterinary_facilities f
        ) AS baseline_m

    FROM citizen_reports r
),

candidates AS MATERIALIZED (

    SELECT
        zone_id,
        zone_code,

        ST_Transform(
            ST_PointOnSurface(
                ST_Transform(geom, 32636)
            ),
            4326
        )::geometry(Point, 4326) AS geom

    FROM service_zones
),

distances AS MATERIALIZED (

    SELECT
        c.zone_id,
        b.report_id,
        b.baseline_m,

        ST_Distance(
            b.geom::geography,
            c.geom::geography
        ) AS candidate_m

    FROM candidates c

    CROSS JOIN baseline b
),

evaluation AS (

    SELECT
        zone_id,

        COUNT(*) AS total_reports,

        COUNT(*) FILTER (
            WHERE baseline_m <= 1000
        ) AS baseline_covered,

        COUNT(*) FILTER (
            WHERE baseline_m > 1000
              AND candidate_m <= 1000
        ) AS new_covered_reports,

        COUNT(*) FILTER (
            WHERE LEAST(
                baseline_m,
                candidate_m
            ) <= 1000
        ) AS scenario_covered,

        AVG(baseline_m)
            AS avg_baseline_m,

        AVG(
            LEAST(baseline_m, candidate_m)
        ) AS avg_scenario_m,

        AVG(
            baseline_m -
            LEAST(baseline_m, candidate_m)
        ) AS avg_reduction_m

    FROM distances

    GROUP BY zone_id
)

SELECT
    c.zone_id,
    c.zone_code,
    e.total_reports,
    e.baseline_covered,
    e.new_covered_reports,
    e.scenario_covered,

    ROUND(
        100.0 * e.baseline_covered /
        e.total_reports, 2
    ) AS baseline_coverage_pct,

    ROUND(
        100.0 * e.scenario_covered /
        e.total_reports, 2
    ) AS scenario_coverage_pct,

    ROUND(
        100.0 * e.new_covered_reports /
        e.total_reports, 2
    ) AS improvement_pct_points,

    ROUND(
        e.avg_baseline_m::numeric, 2
    ) AS avg_baseline_distance_m,

    ROUND(
        e.avg_scenario_m::numeric, 2
    ) AS avg_scenario_distance_m,

    ROUND(
        e.avg_reduction_m::numeric, 2
    ) AS avg_distance_reduction_m,

    c.geom

FROM evaluation e

JOIN candidates c
    ON e.zone_id = c.zone_id

ORDER BY
    e.new_covered_reports DESC,
    e.avg_reduction_m DESC,
    e.zone_id

LIMIT 1;


-- DISPLAY THE BEST CANDIDATE

SELECT
    zone_code,
    total_reports,
    baseline_covered,
    new_covered_reports,
    scenario_covered,
    baseline_coverage_pct,
    scenario_coverage_pct,
    improvement_pct_points,
    avg_baseline_distance_m,
    avg_scenario_distance_m,
    avg_distance_reduction_m

FROM vw_scenario_best_site;