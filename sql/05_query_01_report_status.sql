-- QUERY 1: Citizen Report Status Analysis

SELECT
    status,
    COUNT(*) AS total_reports,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM citizen_reports),
        2
    ) AS percentage
FROM citizen_reports
GROUP BY status
ORDER BY total_reports DESC;