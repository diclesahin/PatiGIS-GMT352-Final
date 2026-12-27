
# PatiGIS 🐾

### Smart Animal Welfare & Spatial Decision Support System

*Mapping Compassion, Planning Better Cities.*

---

## 1. Project Information

- **University:** Hacettepe University
- **Department:** Geomatics Engineering
- **Course:** GMT 352 – Geographical Information Systems
- **Project:** Complex Engineering Final Project
- **Student:** Dicle Berivan Şahin
- **Student ID:** 2220674030
- **Academic Year:** 2026–2027
- **Study Area:** Çankaya, Ankara, Türkiye

## 2. Project Overview

PatiGIS is a GIS-based spatial decision support system developed to support stray animal welfare and urban service planning.

The project integrates animal registrations, citizen reports, veterinary facilities, medical records, adoption applications and municipal interventions within a relational spatial database.

The main purpose is to investigate how geographic information systems can support animal welfare services, identify accessibility gaps and improve the spatial allocation of limited resources.

Rather than simply displaying animal locations on a map, PatiGIS combines database management, spatial analysis, thematic mapping and scenario-based decision support.

## 3. Problem Definition

Animal welfare services require coordination between municipalities, citizens, veterinary facilities and animal welfare organizations.

Without an integrated spatial information system, identifying urgent cases, evaluating service accessibility and determining priority areas can be difficult.

PatiGIS provides a prototype solution through a structured spatial database and reproducible analytical methods.

## 4. Project Objectives

- Design a relational spatial database for animal welfare management.
- Integrate real-world geographic datasets with synthetic operational records.
- Analyse the spatial distribution of citizen reports.
- Evaluate veterinary accessibility.
- Monitor intervention, vaccination and adoption records.
- Identify priority areas for animal welfare services.
- Develop an Animal Welfare Priority Index (AWPI).
- Evaluate a hypothetical additional veterinary service location.
- Produce thematic maps supporting spatial decision-making.

## 5. Sustainable Development Goals

### SDG 3 – Good Health and Well-being

The project supports the evaluation of veterinary accessibility, vaccination records and animal health-related interventions within a One Health perspective.

### SDG 11 – Sustainable Cities and Communities

PatiGIS demonstrates how spatial information can contribute to more organized, accessible and responsible urban animal welfare services.

These contributions represent potential applications of the prototype rather than measured improvements in real municipal conditions.

## 6. Scientific Background

The scientific motivation of PatiGIS is based on the following study:

Melo, S. N., et al. (2020). Effects of Gender, Sterilization, and Environment on the Spatial Distribution of Free-Roaming Dogs: An Intervention Study in an Urban Setting. Frontiers in Veterinary Science, 7, 289.

**DOI:** https://doi.org/10.3389/fvets.2020.00289

The study investigated the spatial distribution of free-roaming dogs and identified a relationship between urban environmental characteristics, food availability and animal aggregation.

This research inspired the spatial approach of PatiGIS, particularly:

- Spatial distribution analysis
- Density-based mapping
- Distance-based analysis
- Evaluation of animal welfare service locations
- Geographic prioritization of intervention areas

PatiGIS extends this general spatial perspective into a relational database and decision support prototype.

The original study's field observations were not used as PatiGIS input data. The proposed priority index and facility location scenario were developed specifically for this project.

## 7. Stakeholders and System Requirements

Potential stakeholders include:

- Municipal veterinary departments
- Veterinary facilities
- Citizens
- Animal welfare organizations
- Municipal intervention teams
- GIS specialists
- System administrators

The system is designed to support animal registration, report management, medical record monitoring, intervention tracking, adoption management and spatial analysis.

Detailed system requirements and ethical considerations are provided in the documentation folder.

## 8. System Design

Four system design diagrams were prepared:

1. Entity-Relationship Diagram
2. Use Case Diagram
3. State Machine Diagram
4. Sequence Diagram

The diagrams describe the relational database structure, stakeholder interactions, report status transitions and system workflows.

[View system design diagrams](diagrams/)

[View project documentation](documentation/)

## 9. Technologies

| Technology | Purpose |
|---|---|
| PostgreSQL 15 | Relational database management |
| PostGIS 3.4.2 | Spatial database operations |
| SQL | Database queries and analysis |
| QGIS | Spatial visualization and mapping |
| QuickOSM | Geographic data acquisition |
| OpenStreetMap | Real-world geographic data |
| Draw.io | System design diagrams |
| GitHub | Version control and documentation |

## 10. Study Area and Data Sources

Çankaya, Ankara, was selected as the geographic study area.

The project combines real geographic information with artificial operational records.

### Real Geographic Data

| Dataset | Records |
|---|---:|
| Çankaya administrative boundary | 1 |
| OSM-derived veterinary facility points | 34 |

Geographic data were obtained from OpenStreetMap using QGIS and QuickOSM.

Data preparation included geometry processing, coordinate reference system checks and spatial database integration.

### Synthetic Data

| Database Table | Records |
|---|---:|
| animals | 300 |
| service_zones | 200 |
| citizen_reports | 500 |
| medical_records | 400 |
| adoption_applications | 200 |
| interventions | 300 |
| **Total** | **1,900** |

The animal dataset consists of 200 cats and 100 dogs.

The 200 service zones were generated as analytical Voronoi partitions. They do not represent official administrative neighbourhood boundaries.

All operational records were generated for academic demonstration. They do not represent actual animal locations, medical histories or municipal activities.

## 11. Database Implementation

The spatial database was implemented using PostgreSQL and PostGIS.

The database includes:

- Primary and foreign key relationships
- Spatial geometry columns
- Relational integrity constraints
- Coordinate reference system definitions
- Spatial SQL queries
- Analytical database views
- Data quality checks

EPSG:4326 was used for the main spatial data. Metric analyses used geographic distance calculations or an appropriate projected coordinate system.

Data quality checks were performed to investigate geometry validity, record consistency and relational integrity.

[View SQL scripts](sql/)

[Download database backup](database/)

## 12. SQL and Spatial Analysis

Ten analytical queries were developed.

| No. | Analysis |
|---:|---|
| 01 | Citizen Report Status |
| 02 | Spatial Report Density |
| 03 | Nearest Veterinary Facility |
| 04 | Veterinary Accessibility |
| 05 | Vaccination Record Analysis |
| 06 | Intervention Completion Time |
| 07 | Urgent Citizen Reports |
| 08 | Adoption Application Analysis |
| 09 | Animal Welfare Priority Index |
| 10 | What-If Facility Location Scenario |

The spatial analyses make use of PostGIS functions including ST_Intersects, ST_DWithin, ST_Distance, ST_Area and ST_Transform.

## 13. Main Analytical Results

The following results were obtained from the synthetic operational dataset.

| Indicator | Result |
|---|---:|
| Total citizen reports | 500 |
| Resolved reports | 240 |
| Active reports | 210 |
| High-priority active reports | 90 |
| Reports within 1 km of a facility | 63 |
| Reports beyond 1 km | 437 |
| Baseline veterinary coverage | 12.6% |
| Animals with completed vaccination records | 92 |
| Total adoption applications | 200 |
| Approved adoption applications | 40 |
| Pending adoption applications | 120 |
| Rejected adoption applications | 40 |

A missing completed vaccination record does not necessarily indicate that an animal is unvaccinated.

Intervention duration was calculated from report registration to intervention completion rather than initial response time.

## 14. Animal Welfare Priority Index (AWPI)

An original multi-criteria priority index was developed to identify service zones that may require greater attention within the simulated dataset.

The index combines four normalized indicators:

| Criterion | Weight |
|---|---:|
| Urgent health-related report density | 40% |
| Veterinary accessibility disadvantage | 25% |
| Unresolved report density | 20% |
| Pending care-related requests | 15% |
| **Total** | **100%** |

AWPI = 0.40H + 0.25V + 0.20U + 0.15C

Each component was normalized relative to its maximum observed value.

### Priority Classification

| AWPI Score | Priority |
|---|---|
| Below 50 | Low |
| 50 to below 75 | Medium |
| 75 and above | High |

ZONE_195 obtained the highest priority score of 82.85.

The weights and thresholds are project-specific assumptions. They have not been calibrated against real municipal service outcomes.

## 15. What-If Scenario Analysis

A hypothetical additional veterinary service point was evaluated to investigate potential improvements in accessibility.

One candidate location was generated within each of the 200 service zones.

Candidate locations were compared using the 500 synthetic citizen reports.

ZONE_050 was selected because it provided the greatest additional coverage within the adopted 1 km threshold, with distance reduction used as a secondary selection criterion.

| Indicator | Baseline | Scenario |
|---|---:|---:|
| Covered reports | 63 | 73 |
| Coverage rate | 12.60% | 14.60% |
| Average nearest facility distance | 8,320.59 m | 8,066.49 m |

### Scenario Improvement

- 10 additional reports covered
- 2 percentage point increase in coverage
- 254.10 m reduction in average nearest facility distance

The scenario illustrates the potential of spatial decision support in service planning.

The highest AWPI zone and the selected facility location are different because they represent different decision objectives.

This result is a hypothetical planning exercise, not a verified real-world construction recommendation.

## 16. Thematic Maps

Four thematic maps were produced using QGIS.

### Map 01 – Animal Welfare Priority

![Animal Welfare Priority](maps/Map_01_Animal_Welfare_Priority.png)

[Download PDF](maps/Map_01_Animal_Welfare_Priority.pdf)

### Map 02 – Report Density

![Report Density](maps/Map_02_Report_Density.png)

[Download PDF](maps/Map_02_Report_Density.pdf)

### Map 03 – Veterinary Accessibility

![Veterinary Accessibility](maps/Map_03_Veterinary_Accessibility.png)

[Download PDF](maps/Map_03_Veterinary_Accessibility.pdf)

### Map 04 – What-If Scenario

![What-If Scenario](maps/Map_04_What_If_Scenario.png)

[Download PDF](maps/Map_04_What_If_Scenario.pdf)

## 17. Repository Structure

| Directory | Contents |
|---|---|
| database/ | PostgreSQL database backup |
| diagrams/ | Four system design diagrams |
| documentation/ | Requirements and system documentation |
| maps/ | Four thematic maps in PDF and PNG formats |
| qgis/ | QGIS project and GeoPackage |
| sql/ | Database implementation and analysis scripts |
| README.md | Project overview and instructions |

## 18. Reproducing the Project

### Requirements

- PostgreSQL with PostGIS
- pgAdmin or another PostgreSQL client
- QGIS

### Database Restoration

1. Download or clone this repository.
2. Create a PostgreSQL database named patigis.
3. Enable the PostGIS extension.
4. Restore PatiGIS_Database.backup using pgAdmin's Restore function.
5. Check the imported tables and spatial views.
6. Review the SQL scripts and execute the required analyses.

The backup contains the developed database. Data generation scripts should not be executed again on the restored dataset without checking their behaviour.

### QGIS Visualization

1. Open PatiGIS_Final.qgz in QGIS.
2. Configure a PostgreSQL connection to the restored patigis database.
3. Update missing database or local file connections if necessary.
4. Use the supplied GeoPackage for the available geographic layers.
5. Open the print layouts to review the thematic maps.

The exported PDF and PNG maps can also be viewed directly without installing QGIS or PostgreSQL.

Database restoration and project portability have not been independently tested on a second computer.

## 19. Legal and Ethical Considerations

The project considers animal welfare, responsible geographic data use and the protection of personal information.

Relevant legal frameworks include Türkiye's Animal Protection Law No. 5199 and Personal Data Protection Law No. 6698.

No real citizen identities or confidential animal medical records were intentionally used in the synthetic dataset.

The system is intended to support humane animal welfare services and responsible urban planning.

## 20. Limitations

- Operational data are synthetic.
- Service zones are analytical partitions.
- OpenStreetMap facility data may be incomplete or outdated.
- Facility locations require independent verification.
- Accessibility is based on geographic distance rather than road network travel time.
- Veterinary capacity and opening hours are not considered.
- AWPI weights are based on project assumptions.
- The hypothetical facility location does not consider land ownership, construction feasibility or zoning permissions.

The findings should therefore be interpreted as demonstrations of GIS methodology rather than actual measurements of animal welfare conditions in Çankaya.

## 21. Future Development

Potential improvements include:

- Integration of verified municipal animal welfare records
- Road network-based accessibility analysis
- Veterinary facility capacity modelling
- Mobile citizen reporting applications
- Real-time intervention monitoring
- Web-based GIS dashboards
- Validation of priority index weights using actual observations

## 22. Conclusion

PatiGIS demonstrates how relational database design, spatial SQL, geographic data integration and thematic mapping can be combined within an animal welfare decision support system.

The project goes beyond basic visualization by introducing a multi-criteria priority index and a comparative facility location scenario.

Although the operational dataset is simulated, the implemented methodology provides a foundation for future applications using verified real-world animal welfare information.

## 23. References

1. Melo, S. N., et al. (2020). Effects of Gender, Sterilization, and Environment on the Spatial Distribution of Free-Roaming Dogs: An Intervention Study in an Urban Setting. Frontiers in Veterinary Science, 7, 289. https://doi.org/10.3389/fvets.2020.00289

2. OpenStreetMap Contributors. https://www.openstreetmap.org/copyright

3. United Nations Sustainable Development Goals. https://sdgs.un.org/goals

4. PostGIS Documentation. https://postgis.net/documentation/

5. QGIS Documentation. https://docs.qgis.org/

6. PostgreSQL Documentation. https://www.postgresql.org/docs/

## Author

**Dicle Berivan Şahin**

Geomatics Engineering Department

Hacettepe University

GMT 352 – Complex Engineering Final Project

---

*PatiGIS — Mapping Compassion, Planning Better Cities.*
