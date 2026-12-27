-- QUERY 5: Vaccination Record Analysis

SELECT
    a.species,
    COUNT(*) AS total_animals,

    COUNT(*) FILTER (
        WHERE v.animal_id IS NOT NULL
    ) AS with_vaccination_record,

    COUNT(*) FILTER (
        WHERE v.animal_id IS NULL
    ) AS without_vaccination_record,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE v.animal_id IS NOT NULL
        ) / COUNT(*),
        2
    ) AS recorded_coverage_pct

FROM animals a

LEFT JOIN (
    SELECT DISTINCT animal_id
    FROM medical_records
    WHERE record_type = 'Vaccination'
      AND outcome = 'Completed'
) v ON a.animal_id = v.animal_id

GROUP BY a.species
ORDER BY a.species;