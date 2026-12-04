# Obstruction maps

This guide describes the current implementation. The [protocol reference](obstruction_map_sources.md)
separates schema contracts, external observations, and calibration assumptions. General connection
and storage lifetimes are in [Architecture](architecture.md).

## Ownership and data flow

- [`DishConnection`](../star.debug/lib/controller/conn/dish_connection.dart) requests a map on the
  first successful status of each stream, then every 30 seconds. Each new stream starts an empty
  session: status, history, location, map, and dish ID cached from the previous stream are
  cleared, so no map carries over between connections. Within a stream, a different nonempty dish
  ID clears the cached map, reception time, and API version before notification and requests a new
  map immediately; missing IDs retain the last known ID.
- [`Snapshot`](../star.debug/lib/utils/snapshot.dart) carries the map, reception time, and API
  version independently of status. Both forced and automatic saves serialize these fields.
- [`ObstructionMapData`](../star.debug/lib/utils/obstructions.dart) makes an immutable row-major
  sample copy and calculates classification, totals, and the largest four-connected blocked patch.
- [`ObstructionMapGeometry`](../star.debug/lib/utils/obstruction_map_geometry.dart) owns attitude
  references, rotation, sectors, heading projections, and equal-pitch layout. Compass marks,
  numeric bearings, cuts, and badges use the same ray/rectangle intersection on rectangular maps.
- [`ObstructionSectorOverlay`](../star.debug/lib/utils/obstruction_map_analysis.dart) calculates
  directional sample counts outside painting.
- [`ObstructionMapPalette`](../star.debug/lib/utils/obstruction_map_rendering.dart) shares signal
  colors between the widget bitmap and raw PNG export.
- [`ObstructionMapWidget`](../star.debug/lib/widgets/obstruction_map.dart) owns images, the sector
  cache, text layout, collision handling, and the updating details dialog. Removing the source
  closes its dialog. `forSnapshotImage` uses a detailed canvas and compact statistics/orientation
  grids, with legends and warnings instead of popup controls.

The details dialog keeps short color, arrow, and sector legends beside the map. Its collapsed
“How to read this map” guide groups explanations into colors/observations, statistics,
directions/alignment, and collection/timing. Sector, dish-fraction, and projected-compass hints
follow the available data. Freshness, downward-pointing, and uncertain-azimuth warnings remain
visible with the affected map or metrics.

## Samples and readiness

Dimensions must be positive, at most 1024 on either axis, with at most 262,144 cells and exactly
`rows × cols` samples. Invalid dimensions, no observed samples, or an explicitly zero
`patchesValid` in usable status produce a state message instead of a canvas. Missing readiness
counts preserve compatibility with older status.

Negative and nonfinite values are unobserved; zero is blocked; values between zero and one are
reduced signal; values at or above one are clear. The continuous red–amber–blue palette represents
recorded signal quality, not measured SNR in dB. Gray means unobserved. Near-zero colored samples
can look blocked even though only exact zero enters the blocked count.

`blocked / observed` excludes unobserved cells, includes reduced-signal cells, and stays separate
from dish-reported `fractionObstructed` and `timeObstructed`, which are shown as separate metrics.
Patch sizes and sector ratios count samples; they do not measure sky area, physical obstacle size,
or downtime. An unobserved band can be a satellite exclusion region. Recorded blocked cells do not
directly predict interruptions.

## Source mode and freshness

[`ObstructionMapContext`](../star.debug/lib/utils/obstruction_map_context.dart) separates
live/imported/stored mode from map and status ages. Live ages use the current snapshot timestamp;
frozen views use capture time, so opening an old capture does not age it further. Unknown,
nonpositive, future, or estimated status reception times have unknown ages.

Map reception is delayed strictly after 65 seconds. Status expires at five seconds. Live status
must be fresh to control readiness, signal state, reported metrics, attitude, UT references, or
arrows. Raw samples remain available when status expires; EARTH references do not need attitude.
Known stale captured status is suppressed; unknown captured timing is qualified while retaining
available status.

Timing rows and freshness warnings appear only when the map is ready to display: missing,
invalid, unobserved, or dish-reported unready maps show their unavailable state without timing.

`DishTab` refreshes once per second even during stream silence and cancels its timer on disposal.
It shows the live map only while the channel is `ready`; leaving that state removes the map and
closes its open dialog. While connected, stable dish/map keys retain the map and dialog as status
rows disappear and recover. Screenshot
sharing uses frozen source mode. Native rows have only save time for status;
`Snapshot.dishTsIsEstimated` records that approximation. Imported JSON retains timing provenance.
Reception age does not establish device ownership or date individual accumulated observations.

## Direction references and arrows

EARTH grids have north at the top and east on the right. UT (dish-relative) grids are oriented
the way the official Starlink app and the dish's own web interface orient them
([evidence](obstruction_map_sources.md#official-rendering)): the source grid's bottom faces the
reported boresight azimuth and its right column faces azimuth + 90°. Like the web interface,
StarDebug rotates the flat grid by azimuth; roll and `ned2dishQuaternion` are not used. The
app's elevation-based tip of its 3D sphere changes the view, not bearings, so StarDebug has no
counterpart. That is the opposite handedness to an EARTH grid, so
`ObstructionMapData.mirrored` reverses UT columns in the displayed bitmap and in sector counts.
The displayed grid is then a map view with the azimuth at the bottom, and it is rotated so north
points up; compass marks, cuts, and arrows rotate with it. Raw PNG export remains unrotated and
unmirrored. Rotation padding uses the unobserved color and adds no samples.

`DishOrientation.fromStatus()` takes the azimuth from `alignmentStats`, then from status, and
builds the UT basis with `DishAttitude.fromBoresightAzimuth()`. A missing or nonfinite azimuth,
or an explicit attitude-filter state other than converged, leaves a UT grid in source orientation
(columns still reversed) without geographic references; older status without the filter state
remains supported. The target bearing is never a substitute.

`FRAME_UNKNOWN`, which is also what an omitted proto3 frame decodes to, is treated as UT when the
map response's API version is at least 15, as the Starlink app does. The web interface instead
treats every frame except `FRAME_UT` as earth-relative; StarDebug follows the app. With an older
or unknown API version the frame stays unknown and has no references.

StarDebug deliberately matches the official display rather than the measured attitude. The
official orientation assumes the panel top is opposite the facing direction; for a dish mounted
with unusual roll it may not be geographically exact (a live Mini with roll near 180° was
checked). Boresight azimuth is also unstable near a level panel, and the latest status cannot
recover past bearings of a moving terminal's accumulated samples.

Details show eight wedges beginning at north, bounded at 0, 45, … 315 degrees. Counts exclude
unknown cells and the center cell. UT counting uses the same azimuth basis as the drawn cuts.
Colliding or small badges are omitted. The minimap has no sectors.

Arrows prefer `alignmentStats` angles. Elevation must be finite and within −90..90 degrees;
azimuth must be finite, except an
exactly vertical direction needs only elevation on an EARTH grid (a UT grid has no references
without azimuth). Length follows `cos(elevation)`; vertical is a
center dot, horizontal full length. Actual is solid white; desired is dashed gold in details.
Absolute elevation above 75 degrees retains an uncertainty note; negative elevation shows a
downward-facing warning. These are stylized pointing indicators, not satellite positions.

Both arrows use one projection (`ObstructionMapGeometry.headingProjection()`): the bearing's
direction on the map, whatever the sign of the elevation, so on a UT grid the actual arrow points
at the grid bottom before rotation. Exactly vertical headings are center dots.

## Import, export, and storage

StarDebug exports `dishObstructionMap` with `_proto`, `rawMap`, reception `timestamp` in seconds,
and `apiVersion`. JSON fallback replaces nonfinite samples with -1. A string `_proto` takes
precedence; corrupt binary does not fall back to JSON. Missing or non-string `_proto` permits
`rawMap`. `SpaceParser._readObstructionMap()` keeps a decoded payload when optional metadata is
invalid and validates timestamp/API fields independently. Corrupt optional maps do not block
status import.

Reception timestamps must be positive finite seconds convertible to milliseconds within Dart's
DateTime range. API versions must be nonnegative integers fitting native signed 64-bit storage;
zero is valid. Metadata attaches only to decoded maps. The top-level `capture` envelope preserves
capture/status timing separately from export time; see
[Architecture](architecture.md#snapshot-and-debug-data-compatibility).

Parser independence does not imply standalone viewing: `Snapshot.hasData()` requires dish or
router status, and `DishWidget` needs dish status to render its map. Schema v6 introduced nullable
map columns; current schema v7 retains them. Older rows remain readable without maps. Imported
rows preserve maps in debug JSON, which takes precedence over native columns on restoration.

## Rendering caches and image lifetime

Each mounted widget normalizes and creates one unrotated one-pixel-per-cell bitmap (columns
reversed for UT) when the protobuf map object or its API version changes. Minimap and dialog share it. Status, age, heading, theme, and size
updates reuse it; painting applies nearest-neighbor scaling, rotation, clipping, padding, and
separate overlays. PNG sharing creates its own two-pixels-per-cell image on demand.

A one-entry `ObstructionSectorCache` retains the normalized map, frame, and effective unnormalized
UT North/East basis, including a missing overlay. EARTH ignores attitude. Map replacement clears
the entry; a changed UT basis (boresight azimuth) or freshness filtering recomputes it. Age-only and EARTH heading-only
updates retain overlay identity and can avoid painting when other inputs are unchanged.

`generateObstructionBitmap()` records cells once and returns a synchronous image handle through
[`Picture.toImageSync()`](https://api.flutter.dev/flutter/dart-ui/Picture/toImageSync.html);
rasterization is asynchronous. Its temporary picture is disposed immediately. The widget retires
old images after two post-frame callbacks, including after source disposal, so the dialog can
replace its painter or close first. Layout and text remain per-view work. Raw four-byte pixel
storage is about 59 KiB for 123×123 and 1 MiB for 512×512; engine allocations and overlapping
retired/replacement images add overhead.

### Recorded performance evidence

A temporary Linux Flutter 3.47.6 debug-test probe on 2026-10-07 used synthetic maps with 10%
unknown, 20% blocked, 20% intermediate, and 50% clear samples. Medians below use three warmups and
nine timed iterations. Painter recording used 108×108 minimap and 310×310 details canvases;
bitmap creation includes recording, handle creation, and disposal. These CPU estimates exclude
GPU rasterization, full rebuilds, network work, and device frame timing. The probe was not retained.

| Step (milliseconds) | 123×123 | 512×512 |
| --- | ---: | ---: |
| Protobuf decoding | 0.47 | 15.53 |
| Normalization and patch analysis | 0.36 | 4.94 |
| EARTH sector scan | 0.41 | 6.87 |
| UT sector scan | 0.43 | 6.96 |
| New bitmap creation | 8.45 | 155.45 |
| Minimap recording, before → cached | 3.95 → 0.15 | 65.21 → 0.24 |
| Details recording, before → cached | 4.47 → 0.57 | 65.57 → 0.52 |

New maps still incur bitmap creation; changing UT basis still scans sectors. These measurements
establish command-recording costs in that environment, not supported-device performance.

## Known limitations and regression coverage

- **Ownership:** identity changes clear the cache, but map responses have no device ID and are
  accepted unconditionally. A delayed old response cannot independently prove its ownership.
- **Accessibility:** canvas semantics expose aggregate counts only; individual sector results
  exist only as painted labels. Canvas `TextPainter` labels use fixed sizes without the platform
  text scaler, even though ordinary dialog text scales.
- **Diagnostic visibility:** numeric `patchesValid` and `avgProlongedObstructionValid` are not
  shown; both still affect presentation. Dish-reported `mapValid` is shown but does not gate the
  map. Proto3 omits `false` on the wire, so live data can confirm a valid map but cannot
  distinguish an invalid map from firmware that does not report the flag.
- **Calibration:** UT orientation and the frame fallback follow the official app and web
  interface, not the measured attitude; see the roll caveat above. No complete simultaneous real map/status calibration fixture
  exists, and the app's azimuthal-equidistant sampling is not reproduced: the grid is drawn flat.
- **Blocked threshold:** only exact zero counts as blocked, while the Starlink app marks samples
  below about 0.63 as obstructed ([evidence](obstruction_map_sources.md#official-rendering)).

Focused tests cover [connection identity/polling](../star.debug/test/dish_obstruction_connection_test.dart),
[geometry](../star.debug/test/obstruction_map_geometry_test.dart),
[freshness](../star.debug/test/obstruction_map_freshness_test.dart),
[capture timing](../star.debug/test/obstruction_map_capture_timing_test.dart),
[map envelopes](../star.debug/test/obstruction_map_envelope_test.dart),
[snapshot images](../star.debug/test/obstruction_map_snapshot_test.dart),
[persistence](../star.debug/test/obstruction_map_persistence_test.dart), and
[bitmap](../star.debug/test/obstruction_map_bitmap_test.dart),
[sector cache](../star.debug/test/obstruction_sector_cache_test.dart), and
[widget cache](../star.debug/test/obstruction_map_cache_test.dart) behavior.
[Map widget tests](../star.debug/test/obstruction_map_test.dart) also cover rectangular
numeric bearings, layout, and localization. Passing these tests does not resolve the limitations
above or replace real-device validation.
