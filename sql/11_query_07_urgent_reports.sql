-- QUERY 7: Unresolved High-Priority Reports

SELECT
    r.report_id,
    z.zone_code,
    r.report_type,
    r.priority_level,
    r.status,
    v.facility_name,
    v.distance_m,
    COUNT(*) OVER () AS total_urgent_reports

FROM citizen_reports r

JOIN service_zones z
    ON r.zone_id = z.zone_id

JOIN vw_nearest_veterinary v
    ON r.report_id = v.report_id

WHERE r.priority_level >= 4
AND r.status NOT IN ('Resolved', 'Rejected')

ORDER BY
    r.priority_level DESC,
    v.distance_m DESC,
    r.report_id

LIMIT 15;