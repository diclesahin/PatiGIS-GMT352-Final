
-- PATIGIS QUERY 9
-- Animal Welfare Priority Index (AWPI)

CREATE OR REPLACE VIEW vw_zone_priority AS

WITH report_stats AS (

    SELECT
        r.zone_id,

        COUNT(*) AS total_reports,

        COUNT(*) FILTER (
            WHERE r.status NOT IN ('Resolved', 'Rejected')
        ) AS unresolved_reports,

        COUNT(*) FILTER (
            WHERE r.report_type IN ('Injury', 'Illness')
              AND r.status NOT IN ('Resolved', 'Rejected')
        ) AS urgent_health_reports,

        COUNT(*) FILTER (
            WHERE r.report_type IN (
                'Care Request',
                'Shelter Request',
                'Vaccination Need'
            )
            AND r.status NOT IN ('Resolved', 'Rejected')
        ) AS pending_care_reports,

        AVG(v.distance_m) AS avg_distance_m

    FROM citizen_reports r

    LEFT JOIN vw_nearest_veterinary v
        ON r.report_id = v.report_id

    GROUP BY r.zone_id
),

zone_metrics AS (

    SELECT
        z.zone_id,
        z.zone_code,
        z.zone_name,

        (ST_Area(
            ST_Transform(z.geom, 32636)
        ) / 1000000.0)::numeric AS area_km2,

        COALESCE(s.total_reports, 0)
            AS total_reports,

        COALESCE(s.unresolved_reports, 0)
            AS unresolved_reports,

        COALESCE(s.urgent_health_reports, 0)
            AS urgent_health_reports,

        COALESCE(s.pending_care_reports, 0)
            AS pending_care_reports,

        s.avg_distance_m

    FROM service_zones z

    LEFT JOIN report_stats s
        ON z.zone_id = s.zone_id
),

density_metrics AS (

    SELECT *,

        urgent_health_reports /
            NULLIF(area_km2, 0)
            AS urgent_density,

        unresolved_reports /
            NULLIF(area_km2, 0)
            AS unresolved_density

    FROM zone_metrics
),

normalized AS (

    SELECT *,

        COALESCE(
            100.0 * urgent_density /
            NULLIF(MAX(urgent_density) OVER (), 0),
            0
        ) AS health_score,

        100.0 * avg_distance_m /
            NULLIF(MAX(avg_distance_m) OVER (), 0)
            AS distance_score,

        COALESCE(
            100.0 * unresolved_density /
            NULLIF(MAX(unresolved_density) OVER (), 0),
            0
        ) AS unresolved_score,

        COALESCE(
            100.0 * pending_care_reports /
            NULLIF(MAX(pending_care_reports) OVER (), 0),
            0
        ) AS care_score

    FROM density_metrics
),

scored AS (

    SELECT *,

        ROUND(
            0.40 * health_score +
            0.25 * distance_score +
            0.20 * unresolved_score +
            0.15 * care_score,
            2
        ) AS priority_score

    FROM normalized
)

SELECT
    s.zone_id,
    s.zone_code,
    s.zone_name,

    ROUND(s.area_km2, 3) AS area_km2,

    s.total_reports,
    s.unresolved_reports,
    s.urgent_health_reports,
    s.pending_care_reports,

    ROUND(s.avg_distance_m, 2)
        AS avg_distance_m,

    ROUND(s.health_score, 2)
        AS health_score,

    ROUND(s.distance_score, 2)
        AS distance_score,

    ROUND(s.unresolved_score, 2)
        AS unresolved_score,

    ROUND(s.care_score, 2)
        AS care_score,

    s.priority_score,

    CASE
        WHEN s.priority_score IS NULL THEN 'Not Assessed'
        WHEN s.priority_score >= 75 THEN 'High Priority'
        WHEN s.priority_score >= 50 THEN 'Medium Priority'
        ELSE 'Low Priority'
    END AS priority_class,

    z.geom

FROM scored s

JOIN service_zones z
    ON s.zone_id = z.zone_id;


-- DISPLAY THE TOP 10 PRIORITY ZONES

SELECT
    zone_code,
    total_reports,
    urgent_health_reports,
    unresolved_reports,
    pending_care_reports,
    avg_distance_m,
    priority_score,
    priority_class

FROM vw_zone_priority

ORDER BY priority_score DESC NULLS LAST,
         zone_id

LIMIT 10;