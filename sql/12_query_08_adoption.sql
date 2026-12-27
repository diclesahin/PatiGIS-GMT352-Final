-- QUERY 8: Adoption Application Analysis

SELECT
    a.species,

    COUNT(ad.application_id)
        AS total_applications,

    COUNT(*) FILTER (
        WHERE ad.application_status = 'Approved'
    ) AS approved,

    COUNT(*) FILTER (
        WHERE ad.application_status = 'Pending'
    ) AS pending,

    COUNT(*) FILTER (
        WHERE ad.application_status = 'Rejected'
    ) AS rejected,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE ad.application_status = 'Approved'
        ) / NULLIF(COUNT(ad.application_id), 0),
        2
    ) AS approval_rate_pct

FROM adoption_applications ad

JOIN animals a
    ON ad.animal_id = a.animal_id

GROUP BY a.species

ORDER BY a.species;