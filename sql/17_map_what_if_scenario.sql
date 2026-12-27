-- PATIGIS MAP 04
-- What-if Scenario Coverage Map

CREATE OR REPLACE VIEW vw_scenario_coverage AS

WITH best_site AS MATERIALIZED (
    SELECT geom
    FROM vw_scenario_best_site
)

SELECT
    r.report_id,
    r.zone_id,
    r.report_type,

    CASE
        WHEN r.accessibility_class = 'Within 1 km'
        THEN 'Previously Covered'

        WHEN ST_DWithin(
            r.geom::geography,
            s.geom::geography,
            1000
        )
        THEN 'Newly Covered'

        ELSE 'Still Uncovered'
    END AS scenario_class,

    r.geom

FROM vw_veterinary_accessibility r
CROSS JOIN best_site s;


-- Verify scenario results

SELECT
    scenario_class,
    COUNT(*) AS total_reports
FROM vw_scenario_coverage
GROUP BY scenario_class
ORDER BY scenario_class;