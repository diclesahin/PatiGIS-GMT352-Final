# PatiGIS – Entity Relationship Diagram

## Database Design

The PatiGIS spatial database consists of six core
entities designed to support urban animal welfare
management and spatial decision-making.

```mermaid
erDiagram

    SERVICE_ZONES ||--o{ CITIZEN_REPORTS : contains
    ANIMALS |o--o{ CITIZEN_REPORTS : concerns
    CITIZEN_REPORTS ||--o{ INTERVENTIONS : triggers
    ANIMALS ||--o{ MEDICAL_RECORDS : receives
    ANIMALS ||--o{ ADOPTION_APPLICATIONS : has

    ANIMALS {
        int animal_id PK
        string species
        string sex
        float estimated_age_years
        string health_status
        string care_status
        date registration_date
    }

    SERVICE_ZONES {
        int zone_id PK
        string zone_code
        string zone_name
        geometry geom
    }

    CITIZEN_REPORTS {
        int report_id PK
        int animal_id FK
        int zone_id FK
        string report_type
        string description
        int priority_level
        string status
        timestamp reported_at
        timestamp resolved_at
        geometry geom
    }

    INTERVENTIONS {
        int intervention_id PK
        int report_id FK
        string intervention_type
        string team_code
        timestamp started_at
        timestamp completed_at
        string status
        string outcome
    }

    MEDICAL_RECORDS {
        int medical_id PK
        int animal_id FK
        string record_type
        string treatment_description
        timestamp recorded_at
        string outcome
    }

    ADOPTION_APPLICATIONS {
        int application_id PK
        int animal_id FK
        string applicant_code
        date application_date
        string application_status
        date decision_date
    }
```

## Entity Descriptions

### Animals
Stores basic animal identification, health and care
information.

### Service Zones
Represents polygon-based spatial units used for
aggregated analysis and municipal service planning.

### Citizen Reports
Stores geographically referenced animal welfare
reports and their current status.

### Interventions
Records authorized municipal responses to reports.

### Medical Records
Stores veterinary treatments, vaccination and
animal care information.

### Adoption Applications
Manages adoption applications and their status
using anonymous applicant identifiers.

## Relationship Cardinalities

- One service zone may contain multiple reports.
- One animal may be associated with multiple reports.
- A report may refer to an unidentified animal.
- One report may trigger multiple interventions.
- One animal may have multiple medical records.
- One animal may receive multiple adoption applications.

## Spatial Data Model

- Citizen Reports: Point geometry
- Service Zones: Polygon geometry
- Geographic CRS: EPSG:4326
- Projected CRS for distance analysis: EPSG:32636

Real-world geographic reference datasets will be
integrated separately from synthetic operational data.

## Data Integrity

Primary keys, foreign keys, validation constraints
and spatial indexes will be implemented in PostgreSQL
and PostGIS.

## Planned Synthetic Records

| Entity | Records |
|---|---:|
| Animals | 300 |
| Service Zones | 200 |
| Citizen Reports | 500 |
| Interventions | 300 |
| Medical Records | 400 |
| Adoption Applications | 200 |
| Total | 1900 |
```
