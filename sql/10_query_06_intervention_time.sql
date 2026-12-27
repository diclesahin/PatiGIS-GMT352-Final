-- QUERY 6: Intervention Completion Time

SELECT
    r.report_type,

    COUNT(i.intervention_id)
        AS completed_interventions,

    ROUND(
        AVG(
            EXTRACT(EPOCH FROM
                (i.completed_at - r.reported_at)
            ) / 3600.0
        )::numeric,
        2
    ) AS avg_completion_hours,

    ROUND(
        MAX(
            EXTRACT(EPOCH FROM
                (i.completed_at - r.reported_at)
            ) / 3600.0
        )::numeric,
        2
    ) AS max_completion_hours

FROM citizen_reports r

JOIN interventions i
    ON r.report_id = i.report_id

WHERE i.status = 'Completed'
  AND i.completed_at IS NOT NULL

GROUP BY r.report_type

ORDER BY avg_completion_hours DESC;