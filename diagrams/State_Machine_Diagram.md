# PatiGIS – State Machine Diagram

## Citizen Report Lifecycle

The state machine diagram represents the lifecycle
of an animal welfare report, from its initial
submission to its final resolution or rejection.

```mermaid
stateDiagram-v2

    [*] --> Submitted

    Submitted --> Under_Review : Officer reviews report

    Under_Review --> Assigned : Valid report
    Under_Review --> Rejected : Invalid or duplicate report

    Assigned --> In_Progress : Intervention starts

    In_Progress --> Resolved : Intervention completed
    In_Progress --> Assigned : Additional resources required

    Resolved --> [*]
    Rejected --> [*]
```

## State Descriptions

| State | Description |
|---|---|
| Submitted | Citizen report is registered with its location |
| Under Review | Municipal officer evaluates the report |
| Assigned | An authorized intervention team is assigned |
| In Progress | The intervention is being performed |
| Resolved | The required intervention is completed |
| Rejected | The report is invalid or duplicated |

## Transition Rules

- Every report starts in the Submitted state.
- Reports must be reviewed before assignment.
- Invalid or duplicate reports may be rejected.
- Valid reports are assigned according to their priority.
- Reports requiring additional resources may be reassigned.
- Resolved reports must have a resolution timestamp.
- Rejected and resolved reports represent final states.

## Database Integration

The current state of each report is stored in the
status attribute of the Citizen Reports entity.

Intervention activities are recorded in the
Interventions entity.

The reported_at and resolved_at attributes support
the calculation of report resolution times.

## Spatial Decision Support

Report locations and service zones support spatial
prioritization during the review and assignment stages.

The Animal Welfare Priority Index provides additional
decision support for municipal resource allocation.

Final intervention decisions remain under the
responsibility of authorized municipal personnel
and veterinary professionals.

## Design Purpose

This diagram supports consistent report management,
traceable intervention processes and reliable
database status information.
