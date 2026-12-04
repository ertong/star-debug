# Obstruction map: protocol evidence and interpretation

External observations were checked on 2026-10-07. Local contracts are verified against the
committed schema; [Obstruction maps](obstruction_maps.md) describes current implementation and
known limitations.

## Evidence boundaries

The repository's protobuf definitions establish field names, types, and enum values. They do
not specify the complete angular projection, accumulation window, signal normalization, or
quaternion-to-grid convention. Official Starlink support explains the customer-facing map;
research papers and their authors' code provide measured behavior. These evidence levels must
remain distinct. No complete vendor specification for the local obstruction-map projection was
found in the sources checked here.

The original documentation audit did not query a live dish; one later live check is recorded
under [Official rendering](#official-rendering). The committed map fixture is a synthetic
2×3 EARTH grid; no complete real map with simultaneous status is committed. External observations describe particular
firmware, hardware, and measurement periods; they are not measurements of this installation.

## Local wire contract

[`_misc/starlink.proto`](../_misc/starlink.proto) is the committed schema. Generated Dart
interfaces are under [`lib/grpc/starlink/`](../star.debug/lib/grpc/starlink/).

| Message or field | Contract visible in the schema |
| --- | --- |
| `DishGetObstructionMapResponse.num_rows`, `num_cols` | Unsigned 32-bit dimensions |
| `snr` | Repeated float; no unit or normalization comment |
| `min_elevation_deg` | Deprecated float |
| `max_theta_deg` | Float; no projection formula specified |
| `map_reference_frame` | `FRAME_UNKNOWN=0`, `FRAME_EARTH=1`, `FRAME_UT=2` |
| `DishGetStatusResponse.ned2dish_quaternion` | Separate status message, not map capture metadata |
| `Quaternion` | `q_scalar`, `q_x`, `q_y`, `q_z`; ordinary proto3 floats |
| `DishObstructionStats` | Separate fraction, timing, current-state, and readiness statistics |

The response has no device ID, source timestamp, per-cell observation timestamp, or attached
attitude. StarDebug records reception time and the surrounding response's API version. Its
30-second poll interval and 65-second delayed threshold are application choices, not wire rules.

Ordinary proto3 numeric fields use implicit presence: zero values can be omitted from the wire.
Dart still exposes `has*()` methods, but that does not make an omitted zero invalid. A unit
quaternion can therefore have absent zero components. An omitted `map_reference_frame` likewise
decodes as `FRAME_UNKNOWN`. See the official
[protobuf field-presence note](https://protobuf.dev/programming-guides/field_presence/).

Other zero-valued fields have the same ambiguity: an absent boresight azimuth can mean zero or
unavailable telemetry. The schema alone cannot distinguish those cases. The current UI chooses
to suppress incomplete arrows and UT references (the dish web interface assumes zero); any compatibility change needs a documented capability policy.

## Meaning of the signal grid

The primary [gRPC tools implementation](https://github.com/sparky8512/starlink-grpc-tools/blob/main/starlink_grpc.py)
documents directional values from 0 to 1 and -1 for invalid data. Its `obstruction_map()` slices
the flat list into rows using `num_cols`, supporting StarDebug's row-major interpretation.

The [gRPC tools PNG renderer](https://github.com/sparky8512/starlink-grpc-tools/blob/main/dish_obstruction_map.py)
treats negative samples as no data, clamps values above 1, and blends between obstructed and
unobstructed colors. It describes zero as no signal and one as sufficient signal for full
operation. These normalized values should not be labeled as measured SNR in dB. Its geographic
description should not be generalized to UT frames without additional evidence.

StarDebug follows those value categories, additionally treating nonfinite values as unobserved.
Its red→amber→blue palette is a local presentation choice. Values above 1 are classified clear.
`blocked / observed` counts exactly zero-valued samples and excludes unobserved samples.
Neither this ratio nor four-connected blocked patch size measures sky area, physical obstacle
size, or outage probability. `fractionObstructed` is separately reported telemetry; the checked sources
do not establish its firmware-specific calculation.

## Official interpretation and collection guidance

Starlink says the map accumulates actual satellite connections, whereas the phone's installation
scan is a separate tool. Its
[installation guide](https://starlink.com/me/support/article/6ce7f901-ff51-e65c-8579-c3d87ac1a820)
says map completion can take up to 12 hours. Its
[interpretation guide](https://starlink.com/nz/support/article/71707228-cea9-52d5-6134-f3de8cc7437f)
describes detecting most obstructions within a day and continuing to update the map. These are
guidance for different descriptions of collection, not a guaranteed readiness deadline.

The interpretation guide also explains adaptive satellite switching and an unfilled
geostationary exclusion band. An unobserved band does not establish a physical obstruction;
recorded red cells do not directly predict interruptions. StarDebug's reading guide already
communicates these distinctions. The support pages require JavaScript when opened directly;
the text above was available through the search index of those official pages on the check date.

## Reference frames and attitude: observed behavior

The authors' [SatInView README](https://github.com/aliahan/SatInView#background) reports EARTH
grids with true north at the top and UT grids relative to the terminal, with bottom-center
toward boresight. It associates frames with stationary versus mobile/inactive use in its
measurements. Read the actual response enum rather than inferring frame from subscription or
hardware.

The [January 2026 measurement paper](https://arxiv.org/html/2601.13790v1), sections 2.2 and 4.1,
describes a tilt-dependent UT footprint/reference point and a unit Hamilton quaternion with
`+Z` boresight, `+Y` panel top, and `+X` panel right. It reports unstable boresight azimuth near a
level panel. Section 4.2 shows that motion changes accumulated traces, limiting interpretation
of a cumulative map as an instantaneous environmental view.

StarDebug does not use the quaternion: it orients UT grids as the official tools do, below.

## Official rendering

Two vendor renderers were read. Neither uses roll or the quaternion, and in both the bearing of
a UT grid cell depends only on boresight azimuth. The Android app also uses elevation, but only
to tip its 3D sphere toward the facing direction, which changes the viewing angle, not bearings.
The web interface, like StarDebug, rotates a flat grid by azimuth and needs no elevation.

**Starlink Android app 2026.29.0** (React Native; static analysis of decompiled Hermes bytecode,
the app was not run). Function names are the bundle's own.

- **Frame** (`getFeatures`, `ObstructionMapInternal`): API below 15 is earth-relative, 15 to 24
  dish-relative; from 25 `mapReferenceFrame` decides, and every value except `FRAME_EARTH`,
  including the decoder's default 0, is dish-relative.
- **Orientation** (`getDishMap`, `flipRatiosVertically`, `generateObstructionMapClassifications`):
  rows are flipped vertically for earth-relative maps only; both kinds are then sampled through
  one mapping from grid column/row to two fixed horizontal axes of a dot sphere. The sphere is
  turned by boresight azimuth about the vertical for EARTH and tipped by `90 − elevation` toward
  the facing direction for UT. Worked through: an EARTH grid has north at the top and east on
  the right; a UT grid has the facing direction at the bottom and facing + 90° (clockwise seen
  from above) on the right. StarDebug reproduces these bearings on a flat grid rotated by
  azimuth, as the web interface does, so it has no counterpart to the tip.
- **Projection and colors**: azimuthal equidistant about the grid centre with the edge at
  `maxThetaDeg`, sampled bilinearly. Obstructed ratio is `1 − easeInOutQuart(snr)`; above 0.156
  (snr below about 0.626) is drawn obstructed, a smaller positive ratio only next to an
  obstructed dot. StarDebug draws the flat grid, and its exact-zero blocked count is stricter.

**Dish web interface** (`/static/js/script.js` served by the dish, firmware 2026.11.16; minified
functions `yv`, `uv`, `dv`, `fv`, `hv`, `av`, `lv`, `iv`).

- `yv` treats only `FRAME_UT` as dish-relative and rotates the canvas clockwise by
  `alignmentStats.boresightAzimuthDeg − 90` degrees for UT (a missing azimuth counts as 0) and by
  −90 degrees otherwise, under a north-up compass.
- `uv` flips rows only for non-UT maps (`hv`); `dv` pads the grid to 90°, drops negative samples
  and clamps values above 1; `fv` applies the same easing as the app.
- `av`/`lv` use the app's sampling, and `iv` draws source rows along canvas x and columns along
  canvas y. A source cell at column offset `gu` and row offset `gv` from the centre is therefore
  shown at bearing `atan2(gv, −gu) + azimuth − 90°`: bottom at the azimuth, right column at
  azimuth + 90°, as in the app.

**Frame conflict:** for `FRAME_UNKNOWN` the app is dish-relative from API 15 and the web
interface is earth-relative. StarDebug follows the app for a known API version of at least 15
and otherwise keeps the frame unknown.

**Live check** (Starlink Mini, API 45, firmware 2026.11.16, `FRAME_UT`, `maxThetaDeg` 80,
boresight azimuth 82.6°, elevation 80.2°): unobserved samples were −1, and `R(q)·(+Z)` reproduced
the reported boresight. This dish had roll near 180°, so its panel `+Y` pointed to the low side
and a quaternion-based display was half a turn away from the web interface. StarDebug matches
the official display; where roll is unusual, that display may not be geographically exact.
[The geometry tests](../star.debug/test/obstruction_map_geometry_test.dart) check sector
bearings against the web-interface formula above.

## Geographic calibration boundary

Geographic calibration requires sanitized simultaneous map/status pairs with frame, quaternion,
boresight, dimensions, `maxThetaDeg`, hardware/firmware, and reception times. Independent expected
landmark directions across tilts, headings, rolls, and near-level orientations are missing from
current fixtures. A landmark of known bearing in a UT map would show how exact the official
orientation is for a given mount.

Grid origin and projection need independent evidence: matching the official display does not
prove a geographic model. Raw values, timestamps, and unknown-frame behavior
remain separate contracts. Resetting a dish map destroys accumulated observations; the
documentation audit performed no resets.

## Canvas accessibility references

Flutter's [TextPainter scaling API](https://api.flutter.dev/flutter/painting/TextPainter/textScaler.html)
accepts the platform text scaler for custom canvas text. Its
[CustomPainter semantics API](https://api.flutter.dev/flutter/rendering/CustomPainter/semanticsBuilder.html)
provides nonvisual descriptions; the default contributes no new nodes. The current gaps are
recorded in [known limitations](obstruction_maps.md#known-limitations-and-regression-coverage).
