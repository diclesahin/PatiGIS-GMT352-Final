BEGIN;

-- Safety check: prevent duplicate data generation
DO $$
BEGIN
    IF (SELECT COUNT(*) FROM service_zones) <> 200
       OR EXISTS (SELECT 1 FROM animals)
       OR EXISTS (SELECT 1 FROM citizen_reports)
       OR EXISTS (SELECT 1 FROM interventions)
       OR EXISTS (SELECT 1 FROM medical_records)
       OR EXISTS (SELECT 1 FROM adoption_applications)
    THEN
        RAISE EXCEPTION 'Unexpected existing data. Check tables first.';
    END IF;
END $$;

-- ==========================================
-- 1. ANIMALS: 300 synthetic records
-- ==========================================

INSERT INTO animals (
    species,
    sex,
    estimated_age_years,
    health_status,
    care_status,
    registration_date
)
SELECT
    CASE WHEN n % 3 = 0 THEN 'Dog'
         ELSE 'Cat' END,
    CASE WHEN n % 2 = 0 THEN 'Female'
         ELSE 'Male' END,
    (0.5 + (n % 120) / 10.0),
    CASE
        WHEN n <= 40 THEN 'Healthy'
        WHEN n % 5 = 0 THEN 'Injured'
        WHEN n % 7 = 0 THEN 'Under Treatment'
        ELSE 'Healthy'
    END,
    CASE
        WHEN n <= 40 THEN 'Adopted'
        WHEN n % 3 = 0 THEN 'Awaiting Care'
        ELSE 'In Care'
    END,
    DATE '2026-09-01' + (n % 60)
FROM generate_series(1, 300) AS g(n);

-- ==========================================
-- 2. CITIZEN REPORTS: 500 synthetic records
-- ==========================================

WITH zones AS (
    SELECT
        zone_id,
        geom,
        ROW_NUMBER() OVER (ORDER BY zone_id) AS zn
    FROM service_zones
),

generated_points AS (
    SELECT
        z.zone_id,
        p.path,
        ST_Transform(p.geom, 4326) AS geom
    FROM zones z
    CROSS JOIN LATERAL ST_Dump(
        ST_GeneratePoints(
            ST_Transform(z.geom, 32636),
            CASE WHEN z.zn <= 100 THEN 3 ELSE 2 END,
            z.zone_id + 1000
        )
    ) AS p
),

numbered_reports AS (
    SELECT
        zone_id,
        geom,
        ROW_NUMBER() OVER (
            ORDER BY md5(zone_id::text || ':' || path::text),
                     zone_id, path
        ) AS n
    FROM generated_points
),

animal_list AS (
    SELECT animal_id,
           ROW_NUMBER() OVER (ORDER BY animal_id) AS an
    FROM animals
),

report_data AS (
    SELECT
        r.n,
        r.zone_id,
        r.geom,
        CASE WHEN r.n % 7 = 0 THEN NULL
             ELSE a.animal_id END AS animal_id,
        CASE r.n % 7
            WHEN 0 THEN 'Injury'
            WHEN 1 THEN 'Illness'
            WHEN 2 THEN 'Vaccination Need'
            WHEN 3 THEN 'Care Request'
            WHEN 4 THEN 'Rescue Request'
            WHEN 5 THEN 'Shelter Request'
            ELSE 'General Welfare'
        END AS report_type,
        CASE r.n % 7
            WHEN 0 THEN 5
            WHEN 1 THEN 4
            WHEN 4 THEN 4
            WHEN 6 THEN 1
            ELSE 3
        END AS priority_level,
        CASE
            WHEN r.n <= 240 THEN 'Resolved'
            WHEN r.n <= 300 THEN 'In Progress'
            WHEN r.n <= 350 THEN 'Assigned'
            WHEN r.n <= 400 THEN 'Under Review'
            WHEN r.n <= 450 THEN 'Submitted'
            ELSE 'Rejected'
        END AS status,
        TIMESTAMP '2026-11-01 08:00:00'
        + (r.n % 20) * INTERVAL '1 day'
        + (r.n % 12) * INTERVAL '1 hour'
        AS reported_at
    FROM numbered_reports r
    LEFT JOIN animal_list a
        ON a.an = ((r.n - 1) % 300) + 1
)

INSERT INTO citizen_reports (
    animal_id,
    zone_id,
    report_type,
    description,
    priority_level,
    status,
    reported_at,
    resolved_at,
    geom
)
SELECT
    animal_id,
    zone_id,
    report_type,
    'Synthetic PatiGIS welfare report ' || n,
    priority_level,
    status,
    reported_at,
    CASE
        WHEN status = 'Resolved'
        THEN reported_at
             + (2 + n % 46) * INTERVAL '1 hour'
        ELSE NULL
    END,
    geom
FROM report_data
ORDER BY n;

-- ==========================================
-- 3. INTERVENTIONS: 300 synthetic records
-- ==========================================

INSERT INTO interventions (
    report_id,
    intervention_type,
    team_code,
    started_at,
    completed_at,
    status,
    outcome
)
SELECT
    report_id,
    CASE
        WHEN report_type IN ('Injury', 'Illness')
            THEN 'Veterinary Assessment'
        WHEN report_type = 'Vaccination Need'
            THEN 'Vaccination Assistance'
        WHEN report_type = 'Rescue Request'
            THEN 'Authorized Rescue'
        ELSE 'Welfare Assessment'
    END,
    'TEAM_' || LPAD((1 + report_id % 12)::text, 2, '0'),
    reported_at + INTERVAL '1 hour',
    resolved_at,
    CASE WHEN status = 'Resolved'
         THEN 'Completed'
         ELSE 'In Progress' END,
    CASE WHEN status = 'Resolved'
         THEN 'Synthetic intervention completed'
         ELSE 'Further assessment pending' END
FROM citizen_reports
WHERE status IN ('Resolved', 'In Progress')
ORDER BY report_id;

-- ==========================================
-- 4. MEDICAL RECORDS: 400 synthetic records
-- ==========================================

WITH animal_list AS (
    SELECT
        animal_id,
        ROW_NUMBER() OVER (ORDER BY animal_id) AS an
    FROM animals
)
INSERT INTO medical_records (
    animal_id,
    record_type,
    treatment_description,
    recorded_at,
    outcome
)
SELECT
    a.animal_id,
    CASE n % 7
        WHEN 0 THEN 'Vaccination'
        WHEN 1 THEN 'Health Examination'
        WHEN 2 THEN 'Parasite Treatment'
        WHEN 3 THEN 'Wound Care'
        WHEN 4 THEN 'Vaccination'
        WHEN 5 THEN 'General Treatment'
        ELSE 'Follow-up Examination'
    END,
    'Synthetic veterinary record ' || n,
    TIMESTAMP '2026-11-23 09:00:00'
        + (n % 7) * INTERVAL '1 day'
        + (n % 8) * INTERVAL '1 hour',
    CASE WHEN n % 5 = 0
         THEN 'Follow-up Required'
         ELSE 'Completed' END
FROM generate_series(1, 400) AS g(n)
JOIN animal_list a
    ON a.an = ((n - 1) % 300) + 1;

-- ==========================================
-- 5. ADOPTION APPLICATIONS: 200 records
-- ==========================================

WITH animal_list AS (
    SELECT
        animal_id,
        ROW_NUMBER() OVER (ORDER BY animal_id) AS an
    FROM animals
)
INSERT INTO adoption_applications (
    animal_id,
    applicant_code,
    application_date,
    application_status,
    decision_date
)
SELECT
    animal_id,
    'APPLICANT_' || LPAD(an::text, 4, '0'),
    DATE '2026-12-01' + (an % 10)::int,
    CASE
        WHEN an <= 40 THEN 'Approved'
        WHEN an % 4 = 0 THEN 'Rejected'
        ELSE 'Pending'
    END,
    CASE
        WHEN an <= 40 OR an % 4 = 0
        THEN DATE '2026-12-01' + (an % 10)::int + 5
        ELSE NULL
    END
FROM animal_list
WHERE an <= 200;

-- ==========================================
-- VALIDATE RECORD COUNTS BEFORE COMMIT
-- ==========================================

DO $$
BEGIN
    IF (SELECT COUNT(*) FROM animals) <> 300
       OR (SELECT COUNT(*) FROM citizen_reports) <> 500
       OR (SELECT COUNT(*) FROM interventions) <> 300
       OR (SELECT COUNT(*) FROM medical_records) <> 400
       OR (SELECT COUNT(*) FROM adoption_applications) <> 200
    THEN
        RAISE EXCEPTION 'Record count validation failed.';
    END IF;
END $$;

COMMIT;

-- ==========================================
-- FINAL RECORD COUNT
-- ==========================================

WITH counts AS (
    SELECT 'animals' AS table_name,
           COUNT(*) AS records FROM animals
    UNION ALL
    SELECT 'service_zones',
           COUNT(*) FROM service_zones
    UNION ALL
    SELECT 'citizen_reports',
           COUNT(*) FROM citizen_reports
    UNION ALL
    SELECT 'interventions',
           COUNT(*) FROM interventions
    UNION ALL
    SELECT 'medical_records',
           COUNT(*) FROM medical_records
    UNION ALL
    SELECT 'adoption_applications',
           COUNT(*) FROM adoption_applications
)
SELECT table_name, records FROM counts
UNION ALL
SELECT 'TOTAL', SUM(records) FROM counts;