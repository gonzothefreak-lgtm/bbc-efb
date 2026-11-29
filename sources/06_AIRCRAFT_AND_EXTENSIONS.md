# Aircraft and extension boundaries

User-installable modules are a deployment requirement. The owner wants pilots to use compatible modules without editing code. The module package, install and enable workflow, compatibility and access model remain open.

On 24 November 2026, the owner confirmed that PMDG-specific integration is deferred beyond C0.1 and belongs in an EFB plugin. FSUIPC integration is also deferred beyond C0.1. Fenix and iniBuilds are later research. Vendor broadcasts, aircraft-specific writes and a public SDK distribution need separate scope decisions.

The owner clarified the expected workflow. A developer reads the published Core API and module authoring guide, builds a compatible module independently, then drops it into the EFB's module location. The EFB discovers it and supplies its Core API connection when the module loads. Once compatible and enabled, it can use supported reads and writes without manual registration, Core edits or a separate SimConnect setup. The host should report a missing prerequisite or version mismatch with a clear reason. The exact package format, discovery mechanism and trust model remain design choices.

The first functional module planned after the initial EFB and Logbook build is Aircraft Status. It will display read-only aircraft telemetry such as speed, total aircraft weight and heading through the Core consumer API. Confirm the precise readings and display units when the module is scoped. The first EFB build uses the Aircraft Status placeholder to demonstrate the launcher.

Prioritise generic MSFS 2020 telemetry and measure support across representative aircraft. Distinguish SDK documentation, candidate fields and observed live behaviour. The preserved Aircraft Plugin Development Framework v0.5 holds the parked research and security constraints.

## Shared aircraft profiles

On 27 November 2026, the owner separated aircraft artwork from EFB development and directed removal of the current profile artwork batch. Dashboard and Flight Details show a shared placeholder image reading “aircraft artwork in development.” where approved artwork is unavailable. Any future profile image requires a resolved exact model.

### References for the aircraft artwork project

On 27 November 2026, the owner shared two screenshots in the Main Development coordination chat for future aircraft artwork work. The owner has a prompt that produces consistent results. A separate artwork project has yet to be set up.

- `Screenshot_131.png` shows the aircraft rendering style. Use the full nose-to-tail side profile with gear down, soft shading and enough detail to read the cargo door, engine and other features of the exact variant at Logbook card size.
- `Screenshot_128.png` shows the card composition. The Cathay Pacific A330-300 fills the artwork area without cropping the nose or tail. The model, flight count and hours sit together in a compact row below the aircraft.

Use the examples to review aircraft artwork and its presentation in a card. Final artwork selection stays with the owner.

#### Owner’s artwork prompt

> Create one flight-sim logbook image of a Boeing 737-800 PAX version.
>
> Use my attached image as the reference for the aircraft’s layout and visual style. Match its straight left-side profile, nose pointing left, white paint, soft realistic shading, and subtle panel detail. Show the entire aircraft with its landing gear down. Avoid heavy outlines, dramatic lighting, logos, and labels.
>
> Use reliable photos or drawings of the exact variant to check the silhouette, engines, doors, windows, wings, tail, and landing gear. Show the correct wheels for that aircraft from this angle. Draw each cabin window crisply and completely, with the correct spacing, gaps, and blanked windows for the variant.
>
> Deliver one 800 × 200 px PNG with a fully transparent background (alpha channel). Remove the navy backdrop and visible ground line from the reference style. Use y = 190 px from the top as an invisible baseline for tyre contact. Keep the aircraft’s natural proportions and leave enough room around the nose, tail, and wheels. Check at actual size for faded windows, extra wheels, baseline alignment, and any remaining background pixels around the aircraft.
>
> If I request a correction, edit only the part I explicitly approve and preserve every pixel outside that area.

Store the exact known model as the flight's aircraft name and its ICAO designator as a separate value. A Boeing 737-800, Boeing 737-800BCF and Boeing 737-800BDSF may all use B738 while keeping distinct identities. A designator by itself does not establish configuration or resolve an image. [ICAO Doc 8643](https://www.icao.int/operational-safety/doc-8643-aircraft-type-designators/search) · [Boeing 737-800BCF](https://services.boeing.com/modifications/converted-freighters/737-800-converted-freighter) · [IAI 737-800BDSF](https://heb.iai.co.il/product/b737-800bdsf-p2f-conversion/)

vPilot, SimBrief, VATSIM, Hoppie, weather and chart integrations remain proposals subject to provider, permission, feasibility and licensing validation. Any future commanded simulator actions require separate capability design and approval.
