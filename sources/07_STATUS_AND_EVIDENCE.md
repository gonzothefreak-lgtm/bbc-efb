# Development status and evidence

| Evidence | Result |
|---|---|
| R3 initial simulated suite | 8/8 passed. |
| R3 extended simulated suite | 21 passed and 2 failed out of 23. |
| R3.1 simulated suite | 31/31 passed on Windows CPython 3.12.14 x64, 0 failures/errors/skips. Fixed early CONNECTED, repeated teardown diagnostics and unread disconnect notices across fast reconnect. |
| Windows wrapper API | Actual supplied v0.7.2 wheel imported. Datatypes, signatures and closed-client paths verified without DLL. |
| R3.1 SDK DLL load-only | SDK 0.24.6.0 x64 DLL loaded and all 12 former wrapper-declared exports resolved. No SimConnect functions called. |
| R3.1 wrapper preload | BLOCKED. The wheel and source distribution omit `find_simconnect_dll` and `is_untrusted_simconnect_dll` imports in `simconnect_native/client.py`. Explicit DLL path still hits `NameError` on the latter at line 215. |
| R3.1 checkpoint before the fresh Core and EFB work | At this checkpoint, no live session, implemented Flight Recorder, runnable EFB shell or packaged build had been demonstrated. |
| Fresh Core offline suite | 14/14 passed on Windows CPython 3.12.14 x64. Eleven simulated Core checks and three checks of the initial declarations against the installed SDK header. No SimConnect DLL was loaded. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_first_offline_2026-11-24/REPORT.md) |
| First direct adapter offline suite | 28/28 passed on Windows CPython 3.12.14 x64, including 14 injected-SDK adapter cases. No DLL or simulator was used. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_native_adapter_offline_2026-11-24/REPORT.md) |
| Direct adapter SDK DLL preflight | PASS. The new loader resolved 13/13 exports from the SHA-256-verified SDK 0.24.6.0 x64 DLL. Zero SimConnect function calls and zero guard violations. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_sdk_dll_preflight_2026-11-24/REPORT.md) |
| Expanded Core write paths | 32/32 passed on Windows x64, including four new guarded fake-SDK cases for typed SimVar writes and extended event commands. No DLL loading or simulator connection. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_expanded_writes_offline_2026-11-24/REPORT.md) |
| SimConnect function dictionary | Static PASS. 91 unique dictionary entries match 91 declarations and 91 x64 DLL export names read from disk. The inventory checkpoint recorded 13 adapter calls. [Dictionary](10_SIMCONNECT_FUNCTION_DICTIONARY.md) · [Verification](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_simconnect_dictionary_2026-11-24/REPORT.md) |
| Aircraft Input Events | 41/41 offline cases passed, including nine new fake-SDK cases. The six Input Event functions are implemented and checked offline. The expanded 19-export loader and live aircraft behaviour are unverified. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_aircraft_inputs_offline_2026-11-24/REPORT.md) |
| Client Data | 49/49 offline cases passed, including eight new fake-SDK cases for named areas, shared reads, tagged writes and exact readback. Zero guard violations. The current adapter declares 25 exports. Native load-only evidence still covers the earlier 13. No simulator session or application build was run. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_client_data_offline_2026-11-24/REPORT.md) |
| Simulator session state and events | 58/58 offline cases passed, including nine fake-SDK cases for one-shot state and typed notifications, shared delivery control, and aircraft input lifecycle. The adapter declares 27 exports. The earlier load-only run covered 13. Zero guard violations, no DLL load or MSFS session. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_session_state_offline_2026-11-24/REPORT.md) |
| General SimVar and client event API | 66/66 offline cases passed, including eight fake-SDK cases for SDK-defined fields and events outside the starter catalog, shared reads, typed writes and readback, and event dispatch. Reuses the existing 27 SDK declarations. Zero guard violations, no DLL load or MSFS session. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_sdk_simvar_and_client_events_offline_2026-11-24/REPORT.md) |
| Airport facilities and jetways | 75/75 offline cases passed, including nine fake-SDK cases for typed airport details, static jetways and nearby airport lists. The adapter declares 30 exports. Native preflight still covers the original 13. Zero guard violations, no DLL load or MSFS session. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_airport_facilities_offline_2026-11-24/REPORT.md) |
| Navaid and jetway state queries | 82/82 offline cases passed, including seven fake-SDK cases for VOR, NDB, waypoint and spawned jetway query paths. The adapter declares 32 exports. Native preflight still covers the original 13. Zero guard violations, no DLL load or MSFS session. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_navaids_and_jetways_offline_2026-11-24/REPORT.md) |
| Facility lists and cache updates | 91/91 offline cases passed, including nine fake-SDK cases for worldwide airport searches, nearby navaid lists and shared cache subscriptions. The adapter declares 35 exports. Native preflight still covers the original 13. Zero guard violations, no DLL load or MSFS session. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_facility_lists_and_cache_offline_2026-11-24/REPORT.md) |
| Airport detail filters | 98/98 offline cases passed, including seven fake-SDK cases covering filtered airport details, concurrent requests, setup and clear errors, and safe definition reuse. The adapter declares 37 exports. Prior native preflight covers 13. Zero guard violations, no DLL load or MSFS session. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_airport_filters_offline_2026-11-24/REPORT.md) |
| Client event reception | 106/106 offline cases passed, including eight fake-SDK cases for shared non-masking subscriptions, ordinary and extended event payloads, filtering, teardown and errors. The adapter declares 41 exports. Prior native preflight covers 13. Zero guard violations, no DLL load or MSFS session. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_client_event_reception_offline_2026-11-24/REPORT.md) |
| Remaining SDK batch | 115/115 guarded offline cases passed, including nine new batch cases. The adapter implements 67 SDK paths, including three experimental calls and four host-side helpers. The dictionary accounts for all 91 entries. Prior native preflight covers 13. Zero guard violations, no DLL load, MSFS session or EFB build. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_remaining_sdk_batch_offline_2026-11-24/REPORT.md) |
| Expanded SDK DLL load-only preflight | PASS. The production loader resolved all 67 declared exports from the verified SDK 0.24.6.0 x64 DLL. A separate static check matched all 91 dictionary rows to the header and DLL export table. No SimConnect functions were called. Zero guard violations. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_sdk_dll_expanded_preflight_2026-11-24/REPORT.md) |
| Live default airliner read-only attempt | Blocked at the first local `SimConnect_Open` call with HRESULT `0x80004005`. No session or telemetry established. No simulator writes attempted. Default-aircraft identity and the cause of the connection error remain unverified. The PMDG run is pending. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_live_readonly_2026-11-24/DEFAULT_ATTEMPT_01.md) |
| Live default airliner read-only retry | PASS with callback dispatch on a parked, cold-and-dark Asobo Boeing 747-8i. Core read standard telemetry, both COM1 frequencies and 539 advertised aircraft inputs, then disconnected cleanly. Desktop pull dispatch obtained a handle but failed on its first receive call. No simulator writes, no app transport changes. [Report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_live_readonly_2026-11-24/DEFAULT_RETRY.md) |
| Live PMDG read-only probe | PASS with callback dispatch on the PMDG 737-800BCF in the owner's reported turnaround state. Title, position, on-ground state, groundspeed and both COM1 frequencies were read. The input catalog completed with zero entries. Core disconnected cleanly, and no simulator writes were attempted. [Comparison report](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/core_live_readonly_2026-11-24/PMDG_READONLY.md) |

R3.1 is the latest complete candidate from the prior Core design, with public provider/broker interfaces and tests. R3.1, R3 and older snapshots are preserved as references. The current Core under `bbc_core/` has a direct SimConnect adapter with fake-SDK and header-derived offline evidence, a 67-symbol load-only preflight, and the selected live read-only results above. Full runtime read/write coverage remains pending.

The R3.1 tree and original Main Development handoff were recovered on 23 November 2026. All 44 payload files in `BBC_EFB_Codex_Work_Package_2026-11-23.zip` matched the archive manifest. The 16 R3.1 files also matched the corresponding files in the previous workspace, and the 11 archive report files matched the reports already here. The copied files were verified by SHA-256. The original ZIP remains in the previous workspace's `handoff/` directory. No tests were run as part of recovery. [Recovered candidate](<../reference/01_CODEX_WORK_EVIDENCE/development reviews/BBC_EFB_Black_Box_Core_R3.1_Source_Candidate_2026-11-23/README.md>) · [Original handoff](../reference/01_CODEX_WORK_EVIDENCE/BBC_EFB_Main_Development_Handoff_2026-11-23.md)

Native teardown, reconnect and restore locks, event delivery, data cadence and simulator impact remain unverified. The former evaluation wrapper can conceal native retirement and close failures. Its high-level event callback lacks filename-bearing packets. See preserved reports under `reference/01_CODEX_WORK_EVIDENCE/test_artifacts/` and third-party details under `reference/EXTERNAL_DEPENDENCIES_NOT_BUNDLED.md`. The historical suites were preserved as recorded.

## Manual Logbook storage

25 November 2026. Nine offline cases passed on the workspace Windows Python runtime. They covered yearly save, reopen and edits, retained revisions, required fields, old per-flight records, simulated write failure, three interruption points in a year move, stale edits, a competing writer, damaged data and an annual file containing 5,000 flights. The Logbook UI passed a syntax check. Qt was not launched, and no EFB package or simulator connection was used.

Run the focused suite from the workspace root with the project's Python runtime:

```powershell
python -B -m unittest discover -s tests -p 'test_logbook_storage_offline.py' -v
```

## Offline EFB shell

25 November 2026. The source entry point launched into Dispatch and entered the Qt event loop. Five Qt offscreen UI tests passed on Windows using the existing PySide6 Essentials 6.10.2 dependencies. They covered wide and narrow navigation, both In-Flight examples, the footer links, folder selection, manual save/edit/reopen through the Logbook UI, displayed correction history and recalculated totals, the saved time display preference, custom maximise/restore/close controls and discard confirmation. The nine storage checks also passed. Wide Dispatch and narrow In-Flight captures were inspected using the local Segoe UI font. Native window dragging, Windows display scaling, a packaged app and SimConnect remain unverified in this slice.

Run the UI suite from the workspace root using the project Python runtime. The first line applies when using the existing workspace-local PySide6 installation.

```powershell
$env:PYTHONPATH = (Resolve-Path -LiteralPath '.concept-deps-py312').Path
python -B -m unittest discover -s tests -p 'test_efb_shell_ui.py' -v
```

## Offline EFB–Core connection status

25 November 2026. Seven Qt offscreen checks passed, including a simulated connection, loss and reconnect, a provider error with the Core message visible in Connection Diagnostics, and consumer cleanup on window close. The simulated provider was labelled throughout. Flight Logging stayed Inactive and the manual Logbook saved and reopened a record while Core was disconnected. Nine storage checks also passed.

The window takes a host-registered, read-only Core consumer. It reads the connection snapshot every 200 ms when a consumer is attached and releases the handle on close. The host owns the Core session. Normal launch has no provider and stays Disconnected. Native session wiring, simulator version identification and the Recorder remain pending. This check used no native DLL, simulator session or packaged build.

Use the project Python runtime and the workspace-local PySide6 setup above.

```powershell
python -B -m unittest discover -s tests -p 'test_efb_shell_ui.py' -v
python -B -m unittest discover -s tests -p 'test_logbook_storage_offline.py' -q
```

## EFB session host

25 November 2026. The EFB launch path can create one in-process Core with the existing callback-based SimConnect adapter. With an explicit absolute DLL path, Connection Diagnostics offers Connect, then Retry connection after an error or simulator quit. Connecting triggers local DLL loading. One worker owns open, dispatch and close. It waits for pilot action while disconnected and joins on app exit. The ordinary launch stays offline. Simulator identity and automatic Flight Logging are still pending.

All 133 offline tests passed on the project runtime. An injected SDK exercised a failed open, navigation during a pending connection, retry, dispatch of QUIT, reconnect with a new session ID and cleanup of both handles on one worker. A separate check verified that the opt-in DLL load step precedes the first SDK call and that a load failure prevents that call. The launcher's `--help` output was checked. These runs used no native DLL or MSFS session.

Use the project Python runtime and the workspace-local PySide6 setup above.

```powershell
python -B -m unittest discover -s tests -p 'test_*.py' -q
python -B -m bbc_efb --help
```

### Parked EFB read-only check

25 November 2026. The EFB launcher opened one callback-based session from Connection Diagnostics in MSFS 2020. The SimConnect footer changed from Disconnected to Connected. A read-only Core consumer received current live aircraft title, ground speed and on-ground telemetry for the parked Asobo Boeing 747-8i. Ground speed was effectively zero and on-ground was true. Flight Logging stayed Inactive. Closing the EFB closed the SDK handle and returned Core to Disconnected. The SDK call guard reported one Open, one Close and zero blocked calls or simulator writes. This verified the app session on MSFS 2020. Automatic simulator-product identification in the footer and the Recorder are still pending.

The check ran the source launcher through Qt's offscreen platform using a temporary settings file and the verified local DLL. The first invocation could not find the previously used Python runtime in the simulator desktop context and made no connection. The successful run used the installed x64 Python 3.12.10 and the existing workspace-local PySide6 dependencies.

### Separate owner-requested dome light adjustment

After the read-only run had closed, the owner-requested adjustment was made in a separate Core session on the parked Asobo 747-8i. The generic potentiometer and cabin switch events were sent without a change in readback. The aircraft advertised `LIGHTING_CABIN_3` with one `FLOAT64` parameter. Core sent 100 through that aircraft input. Separate SimVar readback confirmed the dome light on at 100%, with the aircraft still on the ground and the parking brake set. The session closed cleanly. This result applies to the tested aircraft input.

### Owner-requested simulated after-landing cleanup

On the parked Asobo 747-8i, the generic `FLAPS_UP` event was sent without a change in readback. The advertised `HANDLING_Flaps` input moved the lever to UP. A later sample confirmed both trailing-edge flap angles at effectively zero. The speedbrake was already stowed and disarmed. Four aircraft-specific landing light inputs were set to OFF and verified independently. The taxi light was already on. The parking brake remained set.

The owner confirmed that the cockpit autobrake selector stayed at **3**. Core's `AUTO BRAKE SWITCH CB` reading stayed at 4, which the installed Boeing knob template maps to detent 3. The SDK accepted `SET_AUTOBRAKE_CONTROL` with value 1, but the selector moved to neither OFF nor DISARM. The aircraft's autobrake knob input returned an empty parameter list and was left unused. The autobrake change failed. All sessions were closed.

## First automatic Recorder slice

25 November 2026. An offline flight replay drove the actual Core consumer, Recorder, annual JSON store and EFB History. The simulated flight captured gate out, takeoff, touchdown and gate in, kept the real-world Logbook date separate from simulator timestamps, and saved an observed −180 fpm landing rate. Closing and reopening the EFB preserved the record. Editing the arrival airport preserved its ID and recorded landing rate.

The offline suite also checked pause exclusion, missing touchdown evidence, retry of a failed final write and refusal to save an interrupted capture as a completed flight. The initial replay exposed equal receipt timestamps for several frames. Comparing both receipt timestamp and simulator clock value fixed dropped samples in replay. The full suite passed 138 tests. The normal app launch still needs the Recorder lifecycle and controls. Durable interruption recovery and native in-flight validation are separate milestones.

Use the project Python runtime and the workspace-local PySide6 setup above.

```powershell
python -B -m unittest discover -s tests -p 'test_*.py' -q
```

## Automatic Flight Logging and recovery

25 November 2026. The EFB launcher now supplies a read-only Recorder consumer from the same Core session. The offline window test verified opt-in, Inactive, Ready, Active and Interrupted states, Cancel and Save & Exit, a failed save keeping the window open, restart, visibility of Resume flight, and keeping a partial entry in History. Recorder tests verified automatic resumption after matching fresh reconnect telemetry, explicit restart resumption of the same flight ID with an excluded gap, preservation of pilot corrections, recovery from a prior checkpoint and rejection of a different aircraft or distant position.

All 142 offline tests passed using the existing Qt setup and in-memory replay. No native DLL, MSFS session or packaged build was used. Pilot Start and Stop controls, native continuity and timing checks, and the separate live flight remain pending.

```powershell
python -B -m unittest discover -s tests -p 'test_*.py' -q
```

## Manual Flight Logging controls

25 November 2026. The EFB footer offers Start Logging while the opted-in Recorder is ready and Stop Logging while it can stop an active flight. The Qt test verified that the controls follow the Recorder state, that cancelling Stop continues recording, and that a confirmed stop appears as Stopped in History. Offline replay also verified a mid-flight start with unknown takeoff and a measured arrival, suppression across an app restart until parking, an explicit start after stopping, and retry of a failed Stop save with the original cutoff.

All 146 offline tests passed. These tests used in-memory telemetry and Qt's offscreen platform. The live MSFS flight check and Windows packaging remain pending.

```powershell
python -B -m unittest discover -s tests -p 'test_*.py' -q
```

## Logbook source review and GitHub comparison

27 November 2026. GitHub `main` and the committed workspace were both at `dcf77da88cbe3d2908c64b68c88c76638990c23a`. The commit adds the Logbook Dashboard, History and data-management wiring described in the [Logbook Source](04_LOGBOOK_AND_RECORDER.md#shared-flight-record-proposal-for-review). There are no `bbc_core/` changes between the preceding Recorder controls checkpoint `17f0e82` and this commit. The local removal of the aircraft artwork batch and addition of the shared placeholder are workspace changes after that commit. The earlier root source ZIP removal only removed the ZIP from the live tree. The ZIP is retained in Git history at `ebcdf3b`.

Static review identified two cases for focused verification:

- CSV matching can skip a candidate if the incoming report disagrees on a saved arrival, even when the aircraft, real departure time and other identity fields match. Without a shared source ID, that row can be offered as a new flight. The import should surface a likely duplicate with conflicting evidence for review and preserve the saved record.
- After the Recorder confirms ground contact, taxi-in only checks for parking. It has no transition back to airborne for a touch-and-go after confirmed contact. Verify that the earlier contact stays in the same flight's event history and that the final arrival controls the History landing rate.

The previous 146-case result belongs to the earlier checkpoint. Offline execution, Windows packaging and the live review flight remain pending for the updated source. [Verification scope](08_DECISIONS_AND_READINESS.md#offline-verification-scope-27-november-2026) · [Published revision](https://github.com/gonzothefreak-lgtm/bbc-efb/commit/dcf77da88cbe3d2908c64b68c88c76638990c23a)

## Dashboard colours and region bars

28 November 2026. Implemented the owner’s approval for warm orange selected text and Dashboard bars. Operations by Region displays the share of saved flights in each region and labels missing regions Unknown. The focused Qt offscreen check used 12 fictional CSV records in a temporary Logbook. It verified the rendered orange selection and bars, distinct doughnut colours, displayed percentages, narrow reflow, and the empty and repopulated chart states. [Actual EFB capture](../reference/01_CODEX_WORK_EVIDENCE/test_artifacts/dashboard_colours_offline_2026-11-27/BBC-EFB-Dashboard.png)

The existing shell UI suite reported nine passes and two Flight Recorder failures. The same two failures reproduced with Dashboard and theme code from `dcf77da` loaded in memory. The automated click targeted the middle of the wide Flight Logging checkbox widget, outside its clickable indicator and label. Both cases passed when rerun with the click on the indicator. The on-disk test helper was untouched. This was a focused offline check with the existing Windows Python and PySide6 runtime.

Later on 28 November, with owner approval, the UI test helper was updated to click the centre of the checkbox indicator reported by Qt. Both Recorder cases now also check that the checkbox turned on before continuing. The standard UI suite below then passed all 11 tests with zero failures or skips on the existing Windows Python 3.12 and PySide6 runtime. The change was confined to the test code. Recorder checks used simulated telemetry and the session-host check used an injected SDK. No live MSFS run or Windows build was performed.

```powershell
$env:PYTHONPATH = (Resolve-Path -LiteralPath '.concept-deps-py312').Path
python -B -m unittest discover -s tests -p 'test_efb_shell_ui.py' -v
```

## Focused Logbook checks

29 November 2026. On `dcf77da` with the local Dashboard changes, ran three checks through the Logbook storage and CSV functions in temporary folders. The first invocation stopped in setup for all three because the test omitted creation of the input folder. After creating it, the run reported two passes and one failure with no skips. An ordinary CSV report filled a blank registration and was flagged as a duplicate on repeat. Backup and restore preserved the flight ID, both revisions and the replay batch.

The conflicting-arrival check failed. A saved A320 flight from YMML to YSSY and an incoming report from YMML to YBBN shared the flight date and callsign, with real departure times three minutes apart. `preview_csv` offered Add flight instead of Review. The check stopped at preview and the saved flight stayed intact. The one-off checks used Windows Python 3.12 and `python -B -` from the workspace root. No application code changed. The broader offline suite was outside this focused run.

### CSV matching correction

29 November 2026. The coding chat changed CSV preview so conflicting populated arrival airports go to Review when flight date, aircraft, callsign and departure airport agree and departure times are within ten minutes. The preview explains the conflict and proposes no write for the row. The change was confirmed by inspecting the shared workspace diff.

The coding chat reported three focused passes using fictional records in temporary folders: the conflicting arrival was held for review, a blank registration was filled and the repeated source ID detected, and a separate flight was offered as Add flight. The first sandboxed Python launch failed. The first escalated run passed the conflict case, then stopped because the test expected a shorter preview label for the blank-field case. The assertion was adjusted to accept the label that also says the saved departure time is kept, and all three cases passed on rerun. No broader suite ran. The coordination chat did not rerun these checks.

### Conflicting rows in one CSV preview

29 November 2026. One focused preview check failed on `dcf77da` with the local saved-flight CSV fix. In an empty temporary Logbook, two fictional A320 rows shared the date, callsign DEMO1 and departure YMML. The real departure times were 02:00 and 02:03 UTC. The arrivals were YSSY and YBBN, and the source IDs differed. `preview_csv` offered Add flight for both rows and returned two proposed additions. The expected preview flags the conflict for review and offers at most one addition. The run used Windows Python 3.12 and `python -B -`. No rows were applied and no application code changed.

The owner then approved holding both conflicting rows for Review. The preview now withdraws any proposed addition for the earlier row and explains the arrival disagreement on both rows. Two focused offline tests passed with zero failures or skips. They verified that an unrelated row in the same file remains eligible, ordinary imports still fill blanks and detect repeats, and a conflict with a saved flight still goes to Review. The tests used fictional records in temporary folders.

```powershell
python -B -m unittest discover -s tests -p 'test_logbook_storage_offline.py' -k test_csv_ -v
```

### Touch-and-go reproduction

29 November 2026. One approved offline check failed. Used Windows Python 3.12 with `python -B -` from the workspace root and the existing `RecorderReplay` helper in `tests/test_flight_recorder_offline.py`. In a temporary store, called `depart()`, fed airborne samples at simulator seconds 22 and 32, then grounded samples at 33 and 34 with a touchdown reading of 3 ft/s. Fed lift-off at 35 and airborne samples at 45 and 55, followed by grounded samples at 56 and 57 with 5 ft/s, taxi-in at 58 and stationary parking samples from 59 through 63.

The Recorder stayed Active through the first contact and changed to Interrupted on lift-off with the reason “The aircraft became airborne again after touchdown.” After the second touchdown and parking, reopening the store found one record with the original flight ID, interrupted status, the first landing rate of −180 fpm and no parking time. The approved behaviour is to keep the flight active after the touch-and-go and finish it on parking with the final landing rate of −300 fpm. This check used fictional telemetry through Core and did not exercise the UI or connect to MSFS. No application or test code changed. [Approved landing rules](04_LOGBOOK_AND_RECORDER.md)

### Circuit recording verification

29 November 2026. The Recorder, storage and UI suites passed all 30 existing cases before the change. After the approved circuit change, the same suites passed 35 cases with zero failures or skips, including five new cases. The new cases covered two touch-and-goes and a final landing in one record, backup and restore of that record, brief bounces counted once, restart during another circuit leg and after final touchdown, recovery from a pre-change checkpoint, and the Dashboard landing count and History and Flight Details displays. The missing final measurement stayed unavailable while the saved record retained the earlier landing rate. The change uses a provisional five-second sampling rule with the existing simulator signals. Native detection and Windows packaging remain unverified. Tests used fictional telemetry and temporary storage.

Run from the workspace root with Windows Python 3.12 and the existing workspace-local Qt dependencies:

```powershell
$env:PYTHONPATH = "$(Resolve-Path .concept-deps-py312);$(Resolve-Path tests)"
python -B -m unittest test_flight_recorder_offline test_logbook_storage_offline test_efb_shell_ui -q
```

### Automatic departure lookup

29 November 2026. Added one asynchronous nearby-airport query through Core for an automatic ground start. The lookup uses the first ground-movement position and requires the nearest distinct airport reference to be within 1 NM and at least 0.5 NM closer than the next candidate. An uncertain or unavailable match leaves the field Unknown. Simulator lookup provenance is stored with the Recorder evidence and shown in Flight Details. Pilot edits take precedence, including when they arrive before the lookup reply.

The same focused Recorder, storage and UI command above passed 39 tests with zero failures or skips. The four new Recorder cases covered a clear match from a delayed reply with duplicate facility entries, an ambiguous or distant match and missing data, preservation of a pilot entry, and manual starts without a lookup. The circuit UI case also verified the new departure code and provenance. The cases used fictional data and temporary storage. Actual add-on airport lookup is for owner verification after the Windows build. No live MSFS session was used.

### Automatic arrival lookup

29 November 2026. Added an asynchronous Core airport lookup for confirmed touchdowns. The first contact position is used for matching. The Recorder clears the earlier airport candidate when another circuit leg begins and saves the final candidate only once parking is confirmed. The record preserves the detected arrival and its source while keeping pilot entries and planned fields intact.

Two focused offline tests passed with zero failures or skips. The clear-match replay used different candidates for a touch-and-go and the final landing, checked that arrival stayed Unknown until parking, and recovered the final candidate after reopening before parking. The ambiguous replay finished with Unknown and retained the earlier landing in the same flight. Both used fictional airports and temporary storage. Existing departure tests in the file now check request counts before touchdown, when only departure lookup is relevant. The broader offline suite and live MSFS were outside this run.

```powershell
python -B -m unittest discover -s tests -p 'test_flight_recorder_offline.py' -k test_arrival_ -v
```

### Direct distance in Flight Details

29 November 2026. Flight Details now displays saved planned distance ahead of the direct-distance fallback. The fallback uses the matched simulator airport reference coordinates saved by the Recorder for the displayed airport pair. Missing coordinates give Unavailable. Distance flown remains a separate value.

Three focused Qt offscreen tests passed with zero failures or skips. They covered the expected direct distance for a saved simulated route across the date line, a corrected arrival without matching coordinates, a saved planned distance taking precedence, and a flight with only airport codes. The tests used fictional airports and temporary Logbooks. The broader suite and live MSFS were outside this run.

```powershell
$env:PYTHONPATH = (Resolve-Path -LiteralPath '.concept-deps-py312').Path
python -B -m unittest discover -s tests -p 'test_efb_shell_ui.py' -k test_distance_ -v
```

### Flight Details overlay

29 November 2026. Replaced the Logbook split pane with a resizable overlay within the EFB window. The focused Qt offscreen checks covered resizing the overlay without resizing the main window, fitting the overlay at narrow window sizes, and returning to the same History filters, selected flight, scroll positions and focus.

The first two runs passed the resize check and failed the scroll comparison by one position. The app now saves and restores the History scroll positions. The final run waited for the test's History view change to finish laying out before capturing those positions, with the same expected outcome. Both checks passed with zero skips. Native Windows display scaling and the broader suite were outside this run. [Qt resize handle](https://doc.qt.io/qt-6/qsizegrip.html)

```powershell
$env:PYTHONPATH = (Resolve-Path -LiteralPath '.concept-deps-py312').Path
python -B -m unittest discover -s tests -p 'test_efb_shell_ui.py' -k test_details_overlay_ -v
```

### MSFS 2020 identification in the footer

29 November 2026. Core uses the simulator application name and major version in the SimConnect open reply. A recognised MSFS 2020 reply shows Connected to MSFS 2020, and an unrecognised reply keeps the generic Connected label. The simulator name clears on disconnect. MSFS 2020 is the scope of this change. [SimConnect open reply fields](https://docs.flightsimulator.com/html/Programming_Tools/SimConnect/API_Reference/Structures_And_Enumerations/SIMCONNECT_RECV_OPEN.htm)

Two focused Qt offscreen checks passed with zero failures or skips. Injected SDK packets exercised a recognised MSFS 2020 reply and a reconnect with an unknown simulator version. The unknown case supplied a matching SimConnect library version to verify that the provider does not infer the simulator product from it. Live MSFS identification remains unverified.

```powershell
$env:PYTHONPATH = (Resolve-Path -LiteralPath '.concept-deps-py312').Path
python -B -m unittest discover -s tests -p 'test_efb_shell_ui.py' -k test_simulator_footer_ -v
```

### Combined offline regression check

29 November 2026. All 57 selected tests passed with zero failures or skips. The run used the working tree based on `dcf77da`, including the local Dashboard and artwork placeholder, CSV, circuit, airport and distance, Flight Details overlay, and simulator identity changes. It combined 50 Recorder, Logbook storage and EFB UI tests with seven Core and SimConnect adapter connection checks. The run used temporary Logbooks, simulated telemetry and an injected SDK. The complete SDK suite, live simulator and Windows package were outside its scope. No application or test code changed during this check.

Run from the workspace root with the existing Windows Python 3.12 and workspace-local Qt runtime:

```powershell
$env:PYTHONPATH = "$(Resolve-Path .concept-deps-py312);$(Resolve-Path tests)"
$bbcChecks = @(
    'test_flight_recorder_offline',
    'test_logbook_storage_offline',
    'test_efb_shell_ui',
    'test_core_offline.CoreOfflineTests.test_disconnect_discards_old_values_and_keeps_subscription_on_reconnect',
    'test_core_offline.CoreOfflineTests.test_unresolved_cleanup_blocks_opening_a_new_session',
    'test_simconnect_provider_offline.SimConnectProviderOfflineTests.test_open_requires_confirmation_and_close_retires_handle',
    'test_simconnect_provider_offline.SimConnectProviderOfflineTests.test_startup_quit_and_open_timeout_leave_no_handle',
    'test_simconnect_provider_offline.SimConnectProviderOfflineTests.test_open_uses_the_sdk_local_only_config_constant',
    'test_simconnect_provider_offline.SimConnectProviderOfflineTests.test_opt_in_load_on_open_precedes_the_first_sdk_call',
    'test_simconnect_provider_offline.SimConnectProviderOfflineTests.test_truncated_known_packet_ends_session_cleanly'
)
python -B -m unittest -q @bbcChecks
```

### Window responsiveness during a slow Recorder save

29 November 2026. One focused Qt offscreen measurement used the actual EFB window and Recorder timer, temporary settings and a temporary Logbook, and simulated Core telemetry. A 20 ms Qt timer measured gaps between window events. The longest gap in the 300 ms idle baseline was 21 ms. The check injected a 350 ms delay before the Recorder's first annual-file write. That write ran on the window thread and took 362 ms. The longest window-event gap during the save was 379 ms. A queued Logbook navigation action scheduled for 100 ms into the write ran at 366 ms. The checkpoint saved and the navigation action completed once the window was responsive again.

The one-off check ran through `python -B -` with `QT_QPA_PLATFORM=offscreen` and `PYTHONPATH` containing the existing Qt dependencies and `tests`. This measures the effect of an injected delay. Normal disk latency and simulator performance were outside the check. No application or test files changed.

### Title-bar icon runtime asset

29 November 2026. Copied the approved recorder icon into `bbc_efb/assets/` and pointed the shell at that runtime copy. Its SHA-256 matched the preserved reference. One focused Qt offscreen shell check passed with zero failures or skips, including verification that the app's icon loaded. The portable Windows package remains to be built and checked.

```powershell
$env:PYTHONPATH = (Resolve-Path -LiteralPath '.concept-deps-py312').Path
python -B -m unittest discover -s tests -p 'test_efb_shell_ui.py' -k test_shell_launches_in_dispatch_and_keeps_controls_visible_when_narrow -v
```

### C0.1 Logbook preferences and payload

29 November 2026. Settings → Display now saves separate visibility choices for Landing Rate Distribution and Operations by Region. Both panels are shown by default. The existing History view preference is retained. Flight Details → Operations shows a baggage and freight subtotal, marks missing weights as incomplete, and displays total payload as unknown because crew and passenger weights are unavailable. Existing optional replay sample capture remains off by default. Management of saved replay, runway replay and landing grading are outside the C0.1 build checklist.

Three focused Qt offscreen checks passed with zero failures or skips. The checks used temporary settings and fictional flight records. They covered default visibility, hiding, reopening and showing both panels again, payload with both weights, zero weight and missing weights, and shell launch at a narrow width. The broader suite, a packaged Windows launch and live MSFS were outside this run.

```powershell
$env:PYTHONPATH = "${PWD}\.concept-deps-py312;${PWD}\tests"
& "$env:USERPROFILE/AppData/Local/Python/pythoncore-3.12-64/python.exe" -B -m unittest -v test_efb_shell_ui.EfbShellUiTests.test_dashboard_panel_visibility_survives_reopen test_efb_shell_ui.EfbShellUiTests.test_payload_subtotal_handles_complete_and_missing_weights test_efb_shell_ui.EfbShellUiTests.test_shell_launches_in_dispatch_and_keeps_controls_visible_when_narrow
```

### Owner-run Windows packaging

29 November 2026. At the owner's request, added `Build BBC EFB.bat` and its Windows entry point. The batch file uses the existing Python 3.12, PyInstaller 6.18.0 and PySide6 setup and builds into a new numbered folder under `dist`. It specifies only the two runtime artwork files, excludes the simulated provider, and omits the owner-local SimConnect DLL. Keep the complete output folder together when moving the app.

The first preflight found that the Codex sandbox redirected `LOCALAPPDATA`. The same preflight passed after adding the known user-profile installation path as a fallback. An independent check parsed the batch file's build arguments with the installed PyInstaller and decoded both runtime images with Qt. The owner will build the package. Packaged launch and live MSFS remain unverified.

```powershell
& '.\Build BBC EFB.bat' --check
```

The owner's first build stopped during asset collection. PyInstaller interpreted the two relative artwork paths from the generated spec's directory under `build/C0.1-1`. The batch file now passes absolute paths for the source assets and workspace import directory. It also checks the packaged Windows Qt platform plugin before reporting success. The follow-up generated a temporary spec using the updated batch arguments, reproduced the original lookup failure from the original spec, and verified that PyInstaller's asset collector resolved the corrected paths to the intended package locations. The Qt hook resolved `qwindows.dll` to the expected package path. This check stopped before producing an executable. The failed build folder was preserved and the next owner-run build will use a fresh folder.

The C0.1 Windows package has been developed and built locally by the owner. The executable was found in `dist/C0.1-2/BBC EFB/`. The owner reported that the app was looking good so far. Packaged acceptance and live MSFS verification remain open. The owner directed that build artifacts stay local.
