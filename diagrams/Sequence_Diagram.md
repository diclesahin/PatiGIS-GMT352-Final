# PatiGIS – Sequence Diagram

## Animal Welfare Reporting and Intervention

The sequence diagram illustrates the interactions
between citizens, the PatiGIS system, the spatial
database and authorized municipal personnel during
an animal welfare reporting and intervention process.

```mermaid
sequenceDiagram

    actor C as Citizen
    participant S as PatiGIS System
    participant DB as PostGIS Database
    actor M as Municipal Officer
    actor T as Intervention Team
    actor V as Veterinarian

    C->>S: Submit welfare report with location
    S->>DB: Validate coordinates and identify service zone
    DB-->>S: Spatial validation result

    alt Valid location
        S->>DB: Insert citizen report
        DB-->>S: Return report ID
        S-->>C: Confirm report registration

        M->>S: Request report information
        S->>DB: Retrieve report and spatial information
        DB-->>S: Report details

        alt Valid report
            S->>DB: Calculate zone priority and facility distance
            DB-->>S: Spatial analysis results
            S-->>M: Display decision support information

            M->>S: Approve intervention assignment
            S->>DB: Update status to Assigned
            M->>T: Assign authorized intervention

            T->>S: Start intervention
            S->>DB: Insert intervention record
            S->>DB: Update status to In Progress

            opt Veterinary care required
                T->>V: Request veterinary assessment
                V->>S: Submit medical record
                S->>DB: Save medical information
            end

            T->>S: Submit intervention outcome
            S->>DB: Update intervention record

            alt Intervention completed
                S->>DB: Update report status to Resolved
                S->>DB: Save resolution timestamp
                S-->>M: Display resolution summary
            else Additional resources required
                S->>DB: Update report status to Assigned
                S-->>M: Request reassignment
            end

        else Invalid or duplicate report
            S->>DB: Update status to Rejected
        end

    else Invalid location
        S-->>C: Request location correction
    end
```

## Participants

| Participant | Responsibility |
|---|---|
| Citizen | Submit geographically referenced reports |
| PatiGIS System | Coordinate proposed system operations |
| PostGIS Database | Store and analyse spatial data |
| Municipal Officer | Review and authorize interventions |
| Intervention Team | Perform and document field operations |
| Veterinarian | Provide professional medical assessments |

## Spatial Database Operations

The proposed workflow includes:

- Geographic coordinate validation
- Spatial assignment to service zones
- Distance calculation to care facilities
- Spatial priority assessment
- Registration of intervention activities
- Medical record management
- Report status updates

## Alternative Scenarios

Invalid coordinates require correction before
a citizen report can be registered.

Invalid or duplicate reports may be rejected
during the municipal review process.

Reports requiring additional resources may
be reassigned for further intervention.

## Integration with Other Diagrams

The sequence diagram complements the Entity
Relationship Diagram, Use Case Diagram and
State Machine Diagram.

The workflow uses the database entities and
report lifecycle states defined in the
previous system design stages.

## Implementation Scope

This diagram represents the proposed interaction
model of an academic GIS prototype.

The underlying database operations and spatial
analyses will be demonstrated through PostgreSQL,
PostGIS, SQL queries and QGIS.
