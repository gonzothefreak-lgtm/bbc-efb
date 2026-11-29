# Source register and authority

The owner confirmed the Codex Source authority cutover on 23 November 2026. Use [Decisions and Readiness](08_DECISIONS_AND_READINESS.md#current-first-build-scope) for current scope and [Status and Evidence](07_STATUS_AND_EVIDENCE.md) for implementation and test results. Retain the original masters for approved details, illustrations and history, including the shared aircraft profile library in the illustrated masters and the clean-build and performance regression policy in Project Development Record §17. Later approved decisions govern earlier historical wording. The owner resolves substantive discrepancies.

## How to read the migration records

The [migration handoff](../reference/BBC_EFB_CODEX_MASTER_HANDOFF.md), [chat decision excerpts](../reference/CHAT_DECISIONS_AVAILABLE.md) and migration-era master addenda describe the project during the transfer to Codex. The following decisions changed after those records were prepared.

| Earlier wording | Current owner decision |
|---|---|
| Implementation halted during migration | The hold applied to the transfer. The Codex Sources became authoritative on 23 November 2026. Use [AGENTS.md](../AGENTS.md) and the owner’s current instructions for task approvals. |
| First-build order unsettled or manual-first | After the migration snapshot, the owner initially selected a manual-first internal concept. The 24 November decision set the first whole-EFB build to the full approved Logbook with automatic Flight Logging from read-only MSFS 2020 telemetry. |
| Split Core before integrating it with the EFB | Core runs inside the first EFB build. The standalone process follows the owner’s first-build review. |
| Module work parked | The first build uses In-Flight placeholders. Functional modules follow the first build, with drop-in modules planned for the second release. Aircraft-specific integrations remain deferred under the [extension boundaries](06_AIRCRAFT_AND_EXTENSIONS.md). |

## Preserved masters

| Preserved original | Revision | Clean coverage |
|---|---|---|
| BBC_EFB_Project_Development_Record.txt | v1.10 | Charter, architecture, readiness |
| BBC_EFB_Development_Chat_Register.txt | v1.10 | Readiness and coordination |
| BBC_EFB_NEW_C0.1_Scope_and_Readiness_Plan.txt | v0.3 | Charter, readiness |
| BBC_EFB_UI_Design_Standards.docx | v1.2 | EFB UI and illustrations |
| BBC_EFB_Logbook_Design_Record.docx | v1.2 | Logbook Q1-Q14 and illustrations |
| BBC_EFB_SimConnect_Integration_Development_Record.txt | v0.8 | Core and status |
| BBC_EFB_SimConnect_Data_Requirements_Register.txt | v0.4 | Core data candidate catalog |
| BBC_EFB_Aircraft_Plugin_Development_Framework.txt | v0.5 | Aircraft and extensions |
| VATSIM_Integrated_Pilot_Workstation_Project_Master_Prompt.txt | Founding original | Historical product vision |

The illustrated [Logbook Design Record](BBC_EFB_Logbook_Design_Record.docx) and [UI Design Standards](BBC_EFB_UI_Design_Standards.docx) are in `sources/`. The seven text masters remain under `reference/00_CURRENT_PROJECT_SOURCE_MASTERS/`. Preserve illustrations and consult them for detailed design. `reference/` also holds the migration handoff, original instruction excerpts, chat decisions, dependency notes and test reports. The preserved 22 November Project Instructions have not been independently compared with the old Project Settings; review any later verbatim copy with the owner. Full old chat exports are optional where they add no unique decisions.

The owner reaffirmed the [Dashboard layout reference](<../reference/04_REFERENCE_ASSETS/BBC EFB Logbook Dashboard and main UI idea 1.png>) on 25 November 2026. The workspace copy matches the image supplied in chat. Apply its layout to the Logbook Dashboard with the current styling, navigation and footer decisions.

The verified preservation ZIP remains the transfer record for source candidates, raw test evidence, historical archives, and reference assets. This clean documentation set does not duplicate executable dependencies or move the working Core candidate.

The nine masters in the previous workspace's `handoff/CODEX_NEW_PROJECT_STARTER` match this workspace's preserved copies by SHA-256. The separate `project sources/01_CURRENT_PROJECT_SOURCE_MASTERS` folder in that workspace contains eight superseded revisions and the unchanged founding prompt. Use the current revisions listed above for the fresh Core design.

The [SimConnect function dictionary](10_SIMCONNECT_FUNCTION_DICTIONARY.md) is a generated inventory and developer reference for the installed MSFS 2020 SDK. The preserved Data Requirements Register remains the wider variable and event research record. The function dictionary records header and export evidence separately from runtime validation.
