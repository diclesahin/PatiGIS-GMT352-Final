# PatiGIS – System Design and Requirements

## 1. Mini-World Definition

The mini-world of PatiGIS represents urban stray
animal welfare services within the Çankaya district
of Ankara, Türkiye.

The system integrates animal records, citizen
reports, spatial service zones, municipal interventions,
medical records and adoption applications.

Publicly available geographic datasets will represent
the physical environment, while synthetic operational
records will be used to demonstrate system functionality.

## 2. Stakeholders and Actors

| Actor | Responsibility |
|---|---|
| Citizen | Submit animal welfare reports |
| Municipal Officer | Review and prioritize reports |
| Veterinarian | Manage medical and vaccination records |
| Intervention Team | Perform authorized field operations |
| GIS Specialist | Conduct spatial analysis |
| Municipal Manager | Plan services and allocate resources |
| Adoption Officer | Manage adoption applications |

## 3. Functional Requirements

FR01: Register animal information.

FR02: Create geographically referenced citizen reports.

FR03: Assign reports to spatial service zones.

FR04: Identify nearby animal care facilities.

FR05: Record authorized municipal interventions.

FR06: Monitor medical and vaccination records.

FR07: Manage adoption applications and their status.

FR08: Calculate average intervention times.

FR09: Identify areas with insufficient service accessibility.

FR10: Calculate an Animal Welfare Priority Index.

FR11: Generate spatial maps and statistical summaries.

FR12: Monitor unresolved animal welfare reports.

## 4. Non-Functional Requirements

NFR01: Maintain spatial and relational data integrity.

NFR02: Prevent unauthorized access to sensitive data.

NFR03: Use consistent coordinate reference systems.

NFR04: Ensure reproducible database operations.

NFR05: Provide understandable analytical outputs.

NFR06: Clearly distinguish real geographic data
from synthetic operational records.

NFR07: Support efficient spatial queries through indexing.

## 5. Legal Considerations

The proposed system considers the following Turkish
legislation:

- Animal Protection Law No. 5199.
- Amendment Law No. 7527.
- Regulation on the Implementation of Animal Protection.
- Personal Data Protection Law No. 6698.

PatiGIS is designed to support authorized municipal
animal welfare services, including care, treatment,
rehabilitation and adoption processes.

The system does not replace official procedures or
professional veterinary decisions.

## 6. Ethical Considerations

- Protect animal welfare and public health.
- Avoid publishing sensitive animal locations.
- Do not use real citizen identities in test records.
- Clearly identify synthetic operational data.
- Avoid interpreting report density as actual
  animal population density.
- Consider possible spatial reporting biases.
- Ensure human oversight of priority assessments.
- Respect geographic data licenses and attribution.

## 7. System Scope

The project is an academic GIS prototype.

It focuses on spatial database design, spatial
queries, geographic data integration and decision
support analysis.

It does not require a fully operational mobile
application or real-time animal tracking.

## 8. Proposed Spatial Analysis Methods

- Spatial joins
- Buffer analysis
- Distance analysis
- Report density mapping
- Service accessibility analysis
- Weighted spatial priority assessment

## 9. Legal References

Animal Protection Law No. 5199:
https://www.mevzuat.gov.tr/MevzuatMetin/1.5.5199.htm

Amendment Law No. 7527:
https://resmigazete.gov.tr/eskiler/2024/08/20240802-5.htm

Personal Data Protection Authority:
https://www.kvkk.gov.tr/
