# PatiGIS – Use Case Diagram

## System Actors and Functional Interactions

The use case diagram represents the interactions
between system actors and the proposed PatiGIS
functionalities.

```mermaid
flowchart LR

    C["Citizen"]
    MO["Municipal Officer"]
    IT["Intervention Team"]
    V["Veterinarian"]
    AO["Adoption Officer"]
    GIS["GIS Specialist"]
    MM["Municipal Manager"]

    subgraph PatiGIS["PatiGIS Spatial Decision Support System"]

        UC1([Submit Welfare Report])
        UC2([Review Citizen Reports])
        UC3([Assign Intervention Priority])
        UC4([Record Field Intervention])
        UC5([Manage Medical Records])
        UC6([Monitor Vaccination Records])
        UC7([Manage Adoption Applications])
        UC8([Identify Nearby Care Facilities])
        UC9([Perform Spatial Analysis])
        UC10([Calculate Welfare Priority Index])
        UC11([Generate Thematic Maps])
        UC12([Plan Municipal Services])
        UC13([Monitor Report Resolution])

    end

    C --- UC1

    MO --- UC2
    MO --- UC3
    MO --- UC13

    IT --- UC4
    IT --- UC8

    V --- UC5
    V --- UC6

    AO --- UC7

    GIS --- UC8
    GIS --- UC9
    GIS --- UC10
    GIS --- UC11

    MM --- UC12
    MM --- UC13

    UC3 -.->|uses| UC10
    UC9 -.->|uses| UC8
    UC11 -.->|uses| UC9
    UC12 -.->|uses| UC10

    classDef actor fill:#e8edf5,stroke:#526b91,color:#20334d
    classDef usecase fill:#e3f2eb,stroke:#42856d,color:#204c3c

    class C,MO,IT,V,AO,GIS,MM actor
    class UC1,UC2,UC3,UC4,UC5,UC6,UC7,UC8,UC9,UC10,UC11,UC12,UC13 usecase
```

## Actor Responsibilities

| Actor | Main Responsibility |
|---|---|
| Citizen | Submit geographically referenced reports |
| Municipal Officer | Review and prioritize reports |
| Intervention Team | Record authorized interventions |
| Veterinarian | Manage medical and vaccination records |
| Adoption Officer | Manage adoption applications |
| GIS Specialist | Perform spatial analysis and mapping |
| Municipal Manager | Allocate resources and plan services |

## Example Use Case: Submit Welfare Report

- Primary actor: Citizen
- Input: Report type, description and geographic location
- Process: Validate information and assign a service zone
- Output: A registered animal welfare report
- Related entities: Citizen Reports and Service Zones

## Example Use Case: Calculate Welfare Priority Index

- Primary actor: GIS Specialist
- Input: Report density, service distance and care needs
- Process: Spatial analysis and weighted scoring
- Output: Priority score for each service zone
- Purpose: Support municipal resource allocation

## Design Considerations

The proposed functionalities represent the conceptual
design of an academic GIS prototype.

Spatial database operations will be demonstrated
through SQL queries and QGIS analyses rather than
a fully developed end-user application.
