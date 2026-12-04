import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:star_debug/grpc/starlink/starlink.pb.dart';
import 'package:star_debug/messages/i18n.dart';
import 'package:star_debug/preloaded.dart';
import 'package:star_debug/space/space_parser.dart';
import 'package:star_debug/utils/debug_data.dart';
import 'package:star_debug/utils/obstruction_map_analysis.dart';
import 'package:star_debug/utils/obstruction_map_context.dart';
import 'package:star_debug/utils/obstruction_map_geometry.dart';
import 'package:star_debug/utils/obstruction_map_rendering.dart';
import 'package:star_debug/utils/obstructions.dart';
import 'package:star_debug/utils/snapshot.dart';
import 'package:star_debug/widgets/obstruction_map.dart';

DishGetObstructionMapResponse _map() => DishGetObstructionMapResponse(
  numRows: 2,
  numCols: 3,
  snr: [-1, 0, 0.5, 1, 1, 0],
  mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_EARTH,
);

Widget _page(Widget child, {double textScale = 1, bool dark = false}) =>
    MaterialApp(
      theme: ThemeData(brightness: dark ? Brightness.dark : Brightness.light),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: Scaffold(body: SingleChildScrollView(child: child)),
    );

Future<Uint8List> _paintMinimap(
  WidgetTester tester, {
  String key = 'dish-obstruction-minimap',
  int size = 108,
}) async {
  final painter = tester.widget<CustomPaint>(find.byKey(Key(key))).painter!;
  return (await tester.runAsync(() async {
    final recorder = ui.PictureRecorder();
    painter.paint(Canvas(recorder), Size(size.toDouble(), size.toDouble()));
    final picture = recorder.endRecording();
    try {
      final image = await picture.toImage(size, size);
      try {
        return (await image.toByteData())!.buffer.asUint8List();
      } finally {
        image.dispose();
      }
    } finally {
      picture.dispose();
    }
  }))!;
}

int _whiteExtent(Uint8List pixels, {bool vertical = false}) {
  var extent = 0;
  for (var y = 12; y < 96; y++) {
    for (var x = 12; x < 96; x++) {
      final i = (y * 108 + x) * 4;
      if (pixels[i] == 255 &&
          pixels[i + 1] == 255 &&
          pixels[i + 2] == 255 &&
          pixels[i + 3] > 0) {
        final distance = ((vertical ? y : x) - 54).abs();
        if (distance > extent) extent = distance;
      }
    }
  }
  return extent;
}

DishGetStatusResponse _utStatus(double elevation, {double bearing = 90}) =>
    DishGetStatusResponse(
      boresightAzimuthDeg: bearing,
      boresightElevationDeg: elevation,
    );

class _TextCenterCanvas extends TestRecordingCanvas {
  final centers = <Offset>[];

  @override
  void drawParagraph(ui.Paragraph paragraph, Offset offset) {
    // Capture dimensions before TextPainter disposes the paragraph.
    centers.add(
      offset + Offset(paragraph.maxIntrinsicWidth / 2, paragraph.height / 2),
    );
  }
}

void main() {
  setUp(() {
    R = Preloaded();
    R.versionName = 'test';
  });

  test('unknown and intermediate signals are distinct from blocked cells', () {
    final map = ObstructionMapData.fromResponse(
      DishGetObstructionMapResponse(
        numRows: 2,
        numCols: 4,
        snr: [
          -1,
          double.nan,
          double.infinity,
          double.negativeInfinity,
          0,
          0.01,
          1,
          2,
        ],
      ),
    )!;
    expect(map.observed, 4);
    expect(map.blocked, 1);
    expect(map.blockedObservedFraction, 0.25);
    expect(ObstructionMapData.classify(-1), ObstructionCell.unknown);
    expect(ObstructionMapData.classify(0), ObstructionCell.obstructed);
    expect(ObstructionMapData.classify(0.01), ObstructionCell.reducedSignal);
    expect(ObstructionMapData.classify(1), ObstructionCell.clear);
    expect(ObstructionMapPalette.color(-1), ObstructionMapPalette.unknownColor);
    expect(
      ObstructionMapPalette.color(0),
      ObstructionMapPalette.obstructedColor,
    );
    expect(
      ObstructionMapPalette.color(0.5),
      ObstructionMapPalette.reducedSignalColor,
    );
    expect(ObstructionMapPalette.color(2), ObstructionMapPalette.clearColor);
  });

  test('rectangular row-major data is retained for every reference frame', () {
    for (final frame in ObstructionMapReferenceFrame.values) {
      final response = _map()..mapReferenceFrame = frame;
      final map = ObstructionMapData.fromResponse(response)!;
      expect(map.rows, 2);
      expect(map.cols, 3);
      expect(map.signal, [-1, 0, 0.5, 1, 1, 0]);
      expect(map.frame, frame);
      expect(map.blockedObservedFraction, 2 / 5);
    }
  });

  test('invalid dimensions and sample counts do not render', () {
    for (final response in [
      DishGetObstructionMapResponse(),
      DishGetObstructionMapResponse(numRows: 0, numCols: 3),
      DishGetObstructionMapResponse(numRows: 2, numCols: 3, snr: [1]),
      DishGetObstructionMapResponse(numRows: 1, numCols: 1, snr: [1, 1]),
      DishGetObstructionMapResponse(numRows: 999999, numCols: 999999),
    ]) {
      expect(ObstructionMapData.fromResponse(response), isNull);
    }
    expect(
      ObstructionMapData.fromResponse(
        DishGetObstructionMapResponse(numRows: 1, numCols: 1, snr: [-1]),
      )!.blockedObservedFraction,
      isNull,
    );
  });

  testWidgets('raster dimensions and pixels match a rectangular map', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final png = await generateObstructionImgFromMap(_map());
      final codec = await ui.instantiateImageCodec(png);
      final image = (await codec.getNextFrame()).image;
      try {
        expect(image.width, 6);
        expect(image.height, 4);
        final bytes = (await image.toByteData())!.buffer.asUint8List();
        expect(bytes.sublist(0, 3), [0x65, 0x70, 0x80]);
        expect(bytes.sublist(8, 11), [0xe3, 0x4b, 0x54]);
        expect(bytes.sublist(48, 51), [0x27, 0x9c, 0xde]);
      } finally {
        image.dispose();
        codec.dispose();
      }
    });
  });

  test('sanitized fixture round-trips binary and JSON-only maps', () {
    final fixture = jsonDecode(
      File('test_resources/debug_data_obstruction_map.json').readAsStringSync(),
    );
    final original = SpaceParser.ofJson(fixture).toSnapshot();
    final exported = DebugDataHelper.debugData(original);
    for (final binary in [true, false]) {
      if (!binary) {
        exported['dishObstructionMap'].remove('_proto');
        exported['dish'].remove('_proto');
      }
      final restored = SpaceParser.ofJson(exported).toSnapshot();
      expect(
        restored.dishGetObstructionMap!.writeToBuffer(),
        original.dishGetObstructionMap!.writeToBuffer(),
      );
      expect(restored.obstructionMapTs, 1710000000125);
      expect(restored.obstructionMapApiVersion, 42);
      expect(restored.dishGetStatus!.deviceInfo.id, 'fixture-dish');
    }
  });

  test('corrupt optional map preserves dish status', () {
    final fixture = jsonDecode(
      File('test_resources/debug_data_obstruction_map.json').readAsStringSync(),
    );
    fixture['dishObstructionMap']['_proto'] = 'not base64!';
    final restored = SpaceParser.ofJson(fixture).toSnapshot();
    expect(restored.dishGetObstructionMap, isNull);
    expect(restored.dishGetStatus!.deviceInfo.id, 'fixture-dish');
  });

  test('nonfinite map signals and metadata remain safe to export', () {
    final map = DishGetObstructionMapResponse(
      numRows: 1,
      numCols: 3,
      snr: [double.nan, double.infinity, 0],
      maxThetaDeg: double.infinity,
    );
    final exported = DebugDataHelper.debugData(
      Snapshot(timestamp: 1, dishGetObstructionMap: map),
    );
    final json = jsonDecode(jsonEncode(exported));
    final binary = SpaceParser.ofJson(json).dishGetObstructionMap!;
    expect(binary.snr.first.isNaN, isTrue);
    json['dishObstructionMap'].remove('_proto');
    final fallback = SpaceParser.ofJson(json).dishGetObstructionMap!;
    expect(fallback.snr, [-1, -1, 0]);
    expect(fallback.hasMaxThetaDeg(), isFalse);
  });

  test(
    'blocked patches use edge connectivity and sectors exclude the center',
    () {
      final map = ObstructionMapData.fromResponse(
        DishGetObstructionMapResponse(
          numRows: 3,
          numCols: 3,
          snr: [0, 0, 1, 1, 0, 1, 0, 1, 0],
          mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_EARTH,
        ),
      )!;
      expect(map.blocked, 5);
      expect(map.largestBlockedPatch, 3);
      expect(map.clear, 4);
      final sectors = ObstructionSectorOverlay.fromMap(
        map,
        ObstructionMapGeometry(map.frame, const DishOrientation()),
      )!.sectors;
      expect(sectors.map((s) => s.observed).reduce((a, b) => a + b), 8);
      expect(sectors[0].blocked, 1); // North is the top row.
      expect(sectors[4].blocked, 0); // South is the bottom row.
      expect(sectors[6].blocked, 0);
      expect(sectors[7].blocked, 1);
      final center = ObstructionMapData.fromResponse(
        DishGetObstructionMapResponse(
          numRows: 1,
          numCols: 1,
          snr: [0],
          mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_EARTH,
        ),
      )!;
      expect(center.blocked, 1);
      expect(
        ObstructionSectorOverlay.fromMap(
          center,
          ObstructionMapGeometry(center.frame, const DishOrientation()),
        )!.sectors.every((s) => s.blockedFraction == null),
        isTrue,
      );
    },
  );

  test(
    'sector cuts start at north and counts follow their projected basis',
    () {
      final signal = List<double>.filled(49, -1);
      // North-northeast (26.6 degrees) belongs to the first wedge, not a
      // north-centered wedge. The center has no direction and is excluded.
      signal[1 * 7 + 4] = 0;
      signal[3 * 7 + 3] = 0;
      final response = DishGetObstructionMapResponse(
        numRows: 7,
        numCols: 7,
        snr: signal,
        mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_EARTH,
      );
      final earth = ObstructionMapData.fromResponse(response)!;
      final sectors = ObstructionSectorOverlay.fromMap(
        earth,
        ObstructionMapGeometry(earth.frame, const DishOrientation()),
      )!;
      expect(sectors.boundaries[0], const Offset(0, -1));
      expect(sectors.boundaries[1].dx, closeTo(math.sqrt(0.5), 1e-12));
      expect(sectors.boundaries[1].dy, closeTo(-math.sqrt(0.5), 1e-12));
      expect(sectors.sectors[0].blockedFraction, 1);
      expect(sectors.sectors.skip(1).every((s) => s.observed == 0), isTrue);

      // A UT grid is referenced by boresight azimuth: its source bottom
      // faces the azimuth and its right column faces azimuth + 90 degrees.
      signal.fillRange(0, signal.length, -1);
      signal[1 * 7 + 6] = 0; // Source offset (3, -2): 213.7 degrees at 90.
      final dish = ObstructionMapData.fromResponse(
        response
          ..mapReferenceFrame = ObstructionMapReferenceFrame.FRAME_UT
          ..snr.setAll(0, signal),
      )!;
      final east = DishOrientation.fromStatus(_utStatus(30));
      final projected = ObstructionSectorOverlay.fromMap(
        dish,
        ObstructionMapGeometry(dish.frame, east),
      )!;
      expect(projected.sectors[4].blocked, 1);
      expect(projected.sectors[0].observed, 0);
      expect(
        projected.sectors.map((s) => s.observed).reduce((a, b) => a + b),
        1,
      );
      expect(
        ObstructionMapGeometry(dish.frame, east).northRotation,
        closeTo(-math.pi / 2, 1e-12),
      );
    },
  );

  test('rectangular grids use equal cell pitch for sector classification', () {
    final signal = List<double>.filled(15, -1);
    signal[3] = 0; // Offset (+1, -1): 45 degrees, on the NE cut.
    final map = ObstructionMapData.fromResponse(
      DishGetObstructionMapResponse(
        numRows: 3,
        numCols: 5,
        snr: signal,
        mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_EARTH,
      ),
    )!;
    final sectors = ObstructionSectorOverlay.fromMap(
      map,
      ObstructionMapGeometry(map.frame, const DishOrientation()),
    )!.sectors;
    expect(sectors[1].blocked, 1);
    expect(sectors[0].observed, 0);
  });

  test(
    'UT sectors use geographic references and reject unavailable geometry',
    () {
      final response = DishGetObstructionMapResponse(
        numRows: 3,
        numCols: 3,
        snr: [-1, -1, -1, -1, 0, -1, -1, 0, -1],
        mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_UT,
      );
      final map = ObstructionMapData.fromResponse(response)!;
      final up = DishOrientation.fromStatus(_utStatus(60, bearing: 100));
      final sectors = ObstructionSectorOverlay.fromMap(
        map,
        ObstructionMapGeometry(map.frame, up),
      )!.sectors;
      expect(sectors[2].blocked, 1); // Source bottom faces the azimuth.
      expect(sectors[4].observed, 0);
      expect(
        ObstructionMapGeometry(map.frame, up).northRotation,
        closeTo(-80 * math.pi / 180, 1e-12),
      );
      expect(
        ObstructionSectorOverlay.fromMap(
          map,
          ObstructionMapGeometry(map.frame, const DishOrientation()),
        ),
        isNull,
      );
      expect(
        ObstructionMapGeometry(
          map.frame,
          const DishOrientation(),
        ).northRotation,
        isNull,
      );
      expect(
        ObstructionSectorOverlay.fromMap(
          map,
          ObstructionMapGeometry(
            map.frame,
            DishOrientation.fromStatus(
              DishGetStatusResponse(boresightElevationDeg: 60),
            ),
          ),
        ),
        isNull,
      );
      final unknown = ObstructionMapData.fromResponse(
        response
          ..mapReferenceFrame = ObstructionMapReferenceFrame.FRAME_UNKNOWN,
      )!;
      expect(
        ObstructionSectorOverlay.fromMap(
          unknown,
          ObstructionMapGeometry(unknown.frame, up),
        ),
        isNull,
      );
      expect(ObstructionMapGeometry(unknown.frame, up).northRotation, isNull);
    },
  );

  testWidgets('EARTH numeric bearings align with cuts for every aspect ratio', (
    tester,
  ) async {
    for (final (rows, cols) in [(2, 3), (3, 2), (3, 3)]) {
      await tester.pumpWidget(
        _page(
          ObstructionMapWidget(
            map: DishGetObstructionMapResponse(
              numRows: rows,
              numCols: cols,
              snr: List.filled(rows * cols, 1.0),
              mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_EARTH,
            ),
            timestamp: 1,
          ),
        ),
      );
      await tester.tap(find.text(M.obstructions.title));
      await tester.pumpAndSettle();
      final painter = tester
          .widget<CustomPaint>(find.byKey(const Key('dish-obstruction-map')))
          .painter!;
      final canvas = _TextCenterCanvas();
      painter.paint(canvas, const Size(310, 310));
      // Degree labels are the last four paragraphs; status has no heading.
      final labels = canvas.centers.sublist(canvas.centers.length - 4);
      final cuts = canvas.invocations
          .where((entry) => entry.invocation.memberName == #drawLine)
          .toList();
      expect(cuts, hasLength(8));
      for (var i = 0; i < 4; i++) {
        final label = labels[i] - const Offset(155, 155);
        final cut =
            (cuts[i * 2 + 1].invocation.positionalArguments[1] as Offset) -
            const Offset(155, 155);
        final bearing = (math.atan2(label.dx, -label.dy) * 180 / math.pi) % 360;
        expect(bearing, closeTo(45 + i * 90, 1e-8));
        expect(label.dx * cut.dy - label.dy * cut.dx, closeTo(0, 1e-8));
        expect(label.distance, lessThan(cut.distance));
      }
      // Reopen with the next map without leaving a dialog in the overlay.
      Navigator.of(
        tester.element(find.byKey(const Key('dish-obstruction-map'))),
      ).pop();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('only the detailed map paints sector statistics', (tester) async {
    final map = DishGetObstructionMapResponse(
      numRows: 5,
      numCols: 5,
      snr: List.filled(25, 1.0),
      mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_EARTH,
    );
    await tester.pumpWidget(
      _page(ObstructionMapWidget(map: map, timestamp: 1)),
    );
    final mini = await _paintMinimap(tester, size: 310);
    expect(find.text(M.obstructions.sectors_hint), findsNothing);
    await tester.tap(find.text(M.obstructions.title));
    await tester.pumpAndSettle();
    final full = await _paintMinimap(
      tester,
      key: 'dish-obstruction-map',
      size: 310,
    );
    // The first badge sits inside the N-to-NE wedge. Its pale background is
    // visible here in the detail view, while the minimap remains plain blue.
    int palePixels(Uint8List pixels) {
      var count = 0;
      for (var y = 35; y < 55; y++) {
        for (var x = 190; x < 210; x++) {
          final i = (y * 310 + x) * 4;
          if (pixels[i] > 180 &&
              pixels[i + 1] > 180 &&
              pixels[i + 2] > 180 &&
              pixels[i + 3] > 0)
            count++;
        }
      }
      return count;
    }

    expect(palePixels(mini), 0);
    expect(palePixels(full), greaterThan(0));
    expect(find.text(M.obstructions.sector_legend), findsOneWidget);
    expect(find.text(M.obstructions.sectors), findsNothing);
    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(tester.takeException(), isNull);
  });

  test(
    'orientation normalizes bearings and uses the reported alignment fields',
    () {
      final orientation = DishOrientation.fromStatus(
        DishGetStatusResponse(
          boresightAzimuthDeg: 90,
          boresightElevationDeg: 45,
          alignmentStats: AlignmentStats(
            boresightAzimuthDeg: 350,
            boresightElevationDeg: 60,
            desiredBoresightAzimuthDeg: 370,
            desiredBoresightElevationDeg: 65,
          ),
        ),
      );
      expect(orientation.azimuth, 350);
      expect(orientation.desiredAzimuth, 10);
      expect(orientation.azimuthOffset, 20);
      expect(orientation.elevationOffset, 5);
      expect(orientation.headingUncertain, isFalse);
      final fallback = DishOrientation.fromStatus(
        DishGetStatusResponse(
          boresightAzimuthDeg: -10,
          boresightElevationDeg: 80,
        ),
      );
      expect(fallback.azimuth, 350);
      expect(fallback.headingUncertain, isTrue);
      final invalid = DishOrientation.fromStatus(
        DishGetStatusResponse(
          boresightAzimuthDeg: double.nan,
          boresightElevationDeg: 100,
        ),
      );
      expect(invalid.azimuth, isNull);
      expect(invalid.elevation, isNull);
    },
  );

  test('signed elevation detects downward and vertical panel normals', () {
    for (final elevation in [-90.0, -45.0, 0.0, 45.0, 90.0]) {
      final orientation = DishOrientation.fromStatus(
        DishGetStatusResponse(
          alignmentStats: AlignmentStats(boresightElevationDeg: elevation),
        ),
      );
      expect(orientation.elevation, elevation);
      expect(orientation.lookingDownward, elevation < 0);
      expect(orientation.headingUncertain, elevation.abs() > 75);
    }
    expect(DishOrientation.horizontalFraction(90), 0);
    expect(DishOrientation.horizontalFraction(-90), 0);
    expect(DishOrientation.horizontalFraction(0), 1);
    expect(DishOrientation.horizontalFraction(60), closeTo(0.5, 1e-12));
    expect(DishOrientation.horizontalFraction(-60), closeTo(0.5, 1e-12));
    for (final elevation in [null, double.nan, double.infinity, -91.0, 91.0]) {
      expect(DishOrientation.horizontalFraction(elevation), isNull);
    }
  });

  test('geographic bearings require an explicit Earth reference frame', () {
    for (final frame in ObstructionMapReferenceFrame.values) {
      final map = ObstructionMapData.fromResponse(
        _map()..mapReferenceFrame = frame,
      )!;
      expect(map.northUp, frame == ObstructionMapReferenceFrame.FRAME_EARTH);
    }
    final unspecified = ObstructionMapData.fromResponse(
      _map()..clearMapReferenceFrame(),
    )!;
    expect(unspecified.northUp, isFalse);
  });

  test(
    'arrows require valid angles and do not assume horizontal elevation',
    () {
      for (final elevation in [
        null,
        double.nan,
        double.infinity,
        -91.0,
        91.0,
      ]) {
        expect(DishOrientation.canProject(90, elevation), isFalse);
      }
      for (final bearing in [null, double.nan, double.infinity]) {
        expect(DishOrientation.canProject(bearing, 45), isFalse);
        expect(DishOrientation.canProject(bearing, 90), isTrue);
        expect(DishOrientation.canProject(bearing, -90), isTrue);
      }
      expect(DishOrientation.canProject(90, 0), isTrue);
      expect(DishOrientation.canProject(-20, -45), isTrue);
      expect(DishOrientation.canProject(null, 89.99999), isFalse);
      final orientation = DishOrientation.fromStatus(
        DishGetStatusResponse(
          boresightElevationDeg: 45,
          alignmentStats: AlignmentStats(boresightElevationDeg: double.nan),
        ),
      );
      expect(orientation.elevation, isNull);
      expect(orientation.hasProjection, isFalse);
      expect(orientation.hasDesiredProjection, isFalse);
    },
  );

  testWidgets('arrow shrinks with elevation and becomes a dot at zenith', (
    tester,
  ) async {
    final extents = <int>[];
    CustomPainter? previous;
    final map = DishGetObstructionMapResponse(
      numRows: 5,
      numCols: 5,
      snr: List.filled(25, 1),
      mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_EARTH,
    );
    for (final elevation in [0.0, 60.0, 90.0]) {
      final status = DishGetStatusResponse(boresightElevationDeg: elevation);
      if (elevation != 90) status.boresightAzimuthDeg = 90;
      await tester.pumpWidget(
        _page(ObstructionMapWidget(map: map, timestamp: 1, status: status)),
      );
      final painter = tester
          .widget<CustomPaint>(
            find.byKey(const Key('dish-obstruction-minimap')),
          )
          .painter!;
      if (previous != null) expect(painter.shouldRepaint(previous), isTrue);
      previous = painter;
      extents.add(_whiteExtent(await _paintMinimap(tester)));
    }
    expect(extents[0], greaterThan(20));
    expect(extents[1], inInclusiveRange(8, 13));
    expect(extents[2], inInclusiveRange(1, 2));
    expect(tester.takeException(), isNull);
  });

  test(
    'UT heading projection points at the grid bottom, scaled by elevation',
    () {
      final map = ObstructionMapData.fromResponse(
        _map()..mapReferenceFrame = ObstructionMapReferenceFrame.FRAME_UT,
      )!;
      for (final elevation in [0.0, 60.0, 90.0, -60.0, -90.0]) {
        final orientation = DishOrientation.fromStatus(_utStatus(elevation));
        final geometry = ObstructionMapGeometry(map.frame, orientation);
        final projection = geometry.headingProjection(
          orientation.azimuth,
          orientation.elevation,
        )!;
        final fraction = DishOrientation.horizontalFraction(elevation)!;
        expect(projection.dx, closeTo(0, 1e-12));
        expect(projection.dy, closeTo(fraction, 1e-12));
        // North-up display turns the arrow toward its bearing (east).
        expect(geometry.rotate(projection).dx, closeTo(fraction, 1e-12));
        if (elevation.abs() == 90) {
          expect(geometry.headingProjection(null, elevation), Offset.zero);
        }
      }
    },
  );

  test(
    'heading projections require valid angles, known frame and UT attitude',
    () {
      final valid = DishOrientation.fromStatus(_utStatus(60));
      for (final frame in ObstructionMapReferenceFrame.values) {
        final map = ObstructionMapData.fromResponse(
          _map()..mapReferenceFrame = frame,
        )!;
        for (final elevation in [
          null,
          double.nan,
          double.infinity,
          -91.0,
          91.0,
        ]) {
          expect(
            ObstructionMapGeometry(
              map.frame,
              valid,
            ).headingProjection(90, elevation),
            isNull,
          );
        }
        expect(
          ObstructionMapGeometry(map.frame, valid).headingProjection(null, 60),
          isNull,
        );
        expect(
          ObstructionMapGeometry(
            map.frame,
            valid,
          ).headingProjection(double.nan, 60),
          isNull,
        );
        if (frame != ObstructionMapReferenceFrame.FRAME_EARTH) {
          expect(
            ObstructionMapGeometry(
              map.frame,
              const DishOrientation(),
            ).headingProjection(90, 60),
            isNull,
          );
        }
        if (frame == ObstructionMapReferenceFrame.FRAME_UNKNOWN) {
          expect(
            ObstructionMapGeometry(map.frame, valid).headingProjection(90, 60),
            isNull,
          );
          expect(
            ObstructionMapGeometry(
              map.frame,
              valid,
            ).headingProjection(null, 90),
            isNull,
          );
        }
      }
      final faulted = _utStatus(60)
        ..alignmentStats = AlignmentStats(
          attitudeEstimationState: AttitudeEstimationState.FILTER_FAULTED,
        );
      final orientation = DishOrientation.fromStatus(faulted);
      final map = ObstructionMapData.fromResponse(
        _map()..mapReferenceFrame = ObstructionMapReferenceFrame.FRAME_UT,
      )!;
      expect(
        ObstructionMapGeometry(
          map.frame,
          orientation,
        ).headingProjection(90, 60),
        isNull,
      );
    },
  );

  testWidgets(
    'UT dish arrow scales from the center and warns when facing down',
    (tester) async {
      final map = DishGetObstructionMapResponse(
        numRows: 5,
        numCols: 5,
        snr: List.filled(25, 1.0),
        mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_UT,
      );
      final extents = <int>[];
      for (final elevation in [0.0, 60.0, 90.0, -60.0]) {
        final status = _utStatus(elevation);
        await tester.pumpWidget(
          _page(ObstructionMapWidget(map: map, timestamp: 1, status: status)),
        );
        final pixels = await _paintMinimap(tester);
        extents.add(_whiteExtent(pixels));
        // The solid white indicator always starts at the map center.
        final center = (54 * 108 + 54) * 4;
        expect(pixels.sublist(center, center + 3), [255, 255, 255]);
        expect(find.byKey(const Key('dish-orientation-compass')), findsNothing);
        if (elevation < 0) {
          expect(find.text(M.obstructions.looking_downward), findsOneWidget);
          // The arrow keeps its bearing (east) below the horizon.
          final tip = (54 * 108 + 62) * 4;
          expect(pixels.sublist(tip, tip + 3), [255, 255, 255]);
        }
        await tester.tap(find.text(M.obstructions.title));
        await tester.pumpAndSettle();
        expect(find.text(M.obstructions.arrow_legend), findsOneWidget);
        expect(
          _whiteExtent(
            await _paintMinimap(tester, key: 'dish-obstruction-map'),
          ),
          greaterThan(0),
        );
        await tester.tap(find.byTooltip(M.general.close));
        await tester.pumpAndSettle();
      }
      expect(extents[0], greaterThan(20));
      expect(extents[1], inInclusiveRange(8, 13));
      expect(extents[2], inInclusiveRange(1, 2));
      expect(extents[3], inInclusiveRange(8, 13));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('UT target arrow shares the dish map with the actual heading', (
    tester,
  ) async {
    final map = DishGetObstructionMapResponse(
      numRows: 5,
      numCols: 5,
      snr: List.filled(25, 1.0),
      mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_UT,
    );
    final status = _utStatus(60)
      ..alignmentStats = AlignmentStats(
        desiredBoresightAzimuthDeg: 270,
        desiredBoresightElevationDeg: 40,
      );
    await tester.pumpWidget(
      _page(ObstructionMapWidget(map: map, timestamp: 1, status: status)),
    );
    await tester.tap(find.text(M.obstructions.title));
    await tester.pumpAndSettle();
    final pixels = await _paintMinimap(tester, key: 'dish-obstruction-map');
    var hasTarget = false;
    for (var y = 12; y < 96; y++) {
      for (var x = 12; x < 54; x++) {
        final i = (y * 108 + x) * 4;
        if (pixels[i] == 244 && pixels[i + 1] == 209 && pixels[i + 2] == 101)
          hasTarget = true;
      }
    }
    expect(hasTarget, isTrue);
    expect(_whiteExtent(pixels), greaterThan(8));
    expect(find.byKey(const Key('dish-orientation-compass')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  test('UT direction references follow the boresight azimuth alone', () {
    final map = ObstructionMapData.fromResponse(
      _map()..mapReferenceFrame = ObstructionMapReferenceFrame.FRAME_UT,
    )!;
    for (final azimuth in [0.0, 82.6, 180.0, 270.0]) {
      for (final elevation in [20.0, 80.2]) {
        final geometry = ObstructionMapGeometry(
          map.frame,
          DishOrientation.fromStatus(
            // The quaternion (here a rolled, tilted panel) is not used.
            _utStatus(elevation, bearing: azimuth)
              ..ned2dishQuaternion = Quaternion(
                qScalar: 0.5,
                qX: 0.5,
                qY: 0.5,
                qZ: 0.5,
              ),
          ),
        );
        // Displayed grid: the azimuth at the bottom, azimuth + 90 on the
        // left (the reversed source right column), without foreshortening.
        for (final (offset, expected) in [
          (0.0, const Offset(0, 1)),
          (90.0, const Offset(-1, 0)),
          (180.0, const Offset(0, -1)),
          (270.0, const Offset(1, 0)),
        ]) {
          final direction = geometry.horizontalDirection(azimuth + offset)!;
          expect(direction.dx, closeTo(expected.dx, 1e-12));
          expect(direction.dy, closeTo(expected.dy, 1e-12));
        }
        // North-up display is a map view: north up, east right.
        final north = geometry.rotate(geometry.horizontalDirection(0)!);
        final east = geometry.rotate(geometry.horizontalDirection(90)!);
        expect(north.dx, closeTo(0, 1e-12));
        expect(north.dy, closeTo(-1, 1e-12));
        expect(east.dx, closeTo(1, 1e-12));
        expect(east.dy, closeTo(0, 1e-12));
      }
    }
  });

  test('UT references need a finite boresight azimuth', () {
    final map = ObstructionMapData.fromResponse(
      _map()..mapReferenceFrame = ObstructionMapReferenceFrame.FRAME_UT,
    )!;
    for (final azimuth in [null, double.nan, double.infinity]) {
      // Neither the target bearing nor the quaternion is a substitute.
      final status = DishGetStatusResponse(
        ned2dishQuaternion: Quaternion(qScalar: 0, qX: 0, qY: 1, qZ: 0),
        boresightElevationDeg: 60,
        alignmentStats: AlignmentStats(
          desiredBoresightAzimuthDeg: 45,
          desiredBoresightElevationDeg: 70,
        ),
      );
      if (azimuth != null) status.boresightAzimuthDeg = azimuth;
      final orientation = DishOrientation.fromStatus(status);
      expect(orientation.attitude, isNull);
      expect(
        ObstructionMapGeometry(map.frame, orientation).horizontalDirection(0),
        isNull,
      );
    }
    // Alignment statistics take precedence over the status field.
    final preferred = DishOrientation.fromStatus(
      DishGetStatusResponse(
        boresightAzimuthDeg: 10,
        alignmentStats: AlignmentStats(boresightAzimuthDeg: 200),
      ),
    );
    expect(preferred.azimuth, 200);
    expect(
      preferred.attitude!.north,
      DishAttitude.fromBoresightAzimuth(200)!.north,
    );
    final unknown = ObstructionMapData.fromResponse(
      _map()..mapReferenceFrame = ObstructionMapReferenceFrame.FRAME_UNKNOWN,
    )!;
    expect(
      ObstructionMapGeometry(
        unknown.frame,
        DishOrientation(attitude: DishAttitude.fromBoresightAzimuth(30)),
      ).horizontalDirection(0),
      isNull,
    );
  });

  test(
    'an explicitly unready attitude filter hides UT direction references',
    () {
      for (final state in AttitudeEstimationState.values) {
        final orientation = DishOrientation.fromStatus(
          DishGetStatusResponse(
            boresightAzimuthDeg: 30,
            alignmentStats: AlignmentStats(attitudeEstimationState: state),
          ),
        );
        expect(
          orientation.attitude != null,
          state == AttitudeEstimationState.FILTER_CONVERGED,
        );
      }
    },
  );

  testWidgets('UT north-up display rotates the grid as azimuth updates', (
    tester,
  ) async {
    final map = DishGetObstructionMapResponse(
      numRows: 3,
      numCols: 3,
      snr: [1, 1, 1, 1, 1, 1, 1, 0, 1],
      mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_UT,
    );
    Uint8List? previous;
    CustomPainter? previousPainter;
    for (final angle in [0.0, math.pi / 4]) {
      // The blocked source bottom faces the azimuth: west, then north-west.
      final status = DishGetStatusResponse(
        boresightElevationDeg: 90,
        boresightAzimuthDeg: 270 + angle * 180 / math.pi,
      );
      await tester.pumpWidget(
        _page(ObstructionMapWidget(map: map, timestamp: 1, status: status)),
      );
      final painter = tester
          .widget<CustomPaint>(
            find.byKey(const Key('dish-obstruction-minimap')),
          )
          .painter!;
      if (previousPainter != null)
        expect(painter.shouldRepaint(previousPainter), isTrue);
      previousPainter = painter;
      final pixels = await _paintMinimap(tester);
      if (previous != null) {
        expect(pixels, isNot(orderedEquals(previous)));
      }
      previous = pixels;
      final sample = angle == 0 ? (54 * 108 + 26) * 4 : (40 * 108 + 40) * 4;
      expect(pixels.sublist(sample, sample + 3), [0xe3, 0x4b, 0x54]);
      if (angle != 0) {
        // The rotated grid is padded to an upright rounded rectangle.
        final padding = (17 * 108 + 17) * 4;
        expect(pixels.sublist(padding, padding + 4), [0x65, 0x70, 0x80, 255]);
        final corner = (12 * 108 + 12) * 4;
        expect(pixels[corner + 3], 0);
      }
      expect(map.snr, [1, 1, 1, 1, 1, 1, 1, 0, 1]);
      expect(
        find.text(M.obstructions.dish_frame_oriented_short),
        findsOneWidget,
      );
      await tester.tap(find.text(M.obstructions.title));
      await tester.pumpAndSettle();
      // The summary caption stays behind the dialog with the same text.
      expect(
        find.descendant(
          of: find.byType(Dialog),
          matching: find.text(M.obstructions.dish_frame_oriented),
        ),
        findsOneWidget,
      );
      expect(find.text(M.obstructions.bottom), findsNothing);
      expect(find.text(M.obstructions.sectors), findsNothing);
      expect(find.byKey(const Key('dish-orientation-compass')), findsNothing);
      expect(
        find.byKey(const Key('dish-orientation-minicompass')),
        findsNothing,
      );
      await tester.tap(find.byTooltip(M.general.close));
      await tester.pumpAndSettle();
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('UT without azimuth and unknown grids hide references', (
    tester,
  ) async {
    for (final frame in [
      ObstructionMapReferenceFrame.FRAME_UT,
      ObstructionMapReferenceFrame.FRAME_UNKNOWN,
    ]) {
      final map = DishGetObstructionMapResponse(
        numRows: 3,
        numCols: 3,
        snr: [1, 1, 1, 1, 1, 1, 1, 0, 1],
        mapReferenceFrame: frame,
        // grpc-deprecated(dish API 17, proto dump 2024-03): min_elevation_deg.
        minElevationDeg: 10,
        maxThetaDeg: 80,
      );
      Uint8List? previous;
      for (final bearing in <double?>[
        if (frame == ObstructionMapReferenceFrame.FRAME_UNKNOWN) ...[
          0.0,
          90.0,
          180.0,
          270.0,
        ],
        null,
      ]) {
        final status = DishGetStatusResponse(boresightElevationDeg: 88.65);
        if (bearing != null) status.boresightAzimuthDeg = bearing;
        await tester.pumpWidget(
          _page(ObstructionMapWidget(map: map, timestamp: 1, status: status)),
        );
        final pixels = await _paintMinimap(tester);
        if (previous != null) expect(pixels, orderedEquals(previous));
        previous = pixels;
        // Raw bottom-center stays bottom-center despite bearing changes.
        final sample = (82 * 108 + 64) * 4;
        expect(pixels.sublist(sample, sample + 3), [0xe3, 0x4b, 0x54]);
        expect(_whiteExtent(pixels), 0);
        for (final (left, top) in [(48, 0), (96, 48), (48, 96), (0, 48)]) {
          var hasMark = false;
          for (var y = top; y < top + 12; y++) {
            for (var x = left; x < left + 12; x++) {
              if (pixels[(y * 108 + x) * 4 + 3] != 0) hasMark = true;
            }
          }
          expect(hasMark, isFalse);
        }
        await tester.tap(find.text(M.obstructions.title));
        await tester.pumpAndSettle();
        expect(
          find.text(
            frame == ObstructionMapReferenceFrame.FRAME_UT
                ? M.obstructions.dish_frame
                : M.obstructions.unknown_frame,
          ),
          findsAtLeastNWidgets(1),
        );
        expect(find.text(M.obstructions.bottom), findsNothing);
        expect(find.text(M.obstructions.sectors), findsNothing);
        expect(find.text('NE'), findsNothing);
        expect(find.byKey(const Key('dish-orientation-compass')), findsNothing);
        expect(
          find.byKey(const Key('dish-orientation-minicompass')),
          findsNothing,
        );
        expect(find.text(M.obstructions.arrow_guide), findsNothing);
        expect(find.text('88.7°'), findsOneWidget);
        await tester.tap(find.byTooltip(M.general.close));
        await tester.pumpAndSettle();
      }
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('missing or invalid elevation never draws a full-length arrow', (
    tester,
  ) async {
    for (final elevation in [null, double.nan, double.infinity, -91.0, 91.0]) {
      final status = DishGetStatusResponse(boresightAzimuthDeg: 90);
      if (elevation != null) status.boresightElevationDeg = elevation;
      await tester.pumpWidget(
        _page(ObstructionMapWidget(map: _map(), timestamp: 1, status: status)),
      );
      expect(_whiteExtent(await _paintMinimap(tester)), 0);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('map arrows require a known frame and UT references', (
    tester,
  ) async {
    for (final frame in ObstructionMapReferenceFrame.values) {
      final map = DishGetObstructionMapResponse(
        numRows: 5,
        numCols: 5,
        snr: List.filled(25, 1),
        mapReferenceFrame: frame,
      );
      await tester.pumpWidget(
        _page(
          ObstructionMapWidget(
            map: map,
            timestamp: 1,
            // An unconverged attitude filter withholds UT references only.
            status: DishGetStatusResponse(
              boresightAzimuthDeg: 90,
              boresightElevationDeg: 0,
              alignmentStats: AlignmentStats(
                attitudeEstimationState:
                    AttitudeEstimationState.FILTER_UNCONVERGED,
              ),
            ),
          ),
        ),
      );
      final geographic = frame == ObstructionMapReferenceFrame.FRAME_EARTH;
      expect(
        _whiteExtent(await _paintMinimap(tester)),
        geographic ? greaterThan(20) : 0,
      );
      await tester.tap(find.text(M.obstructions.title));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('dish-obstruction-map')), findsOneWidget);
      expect(
        _whiteExtent(await _paintMinimap(tester, key: 'dish-obstruction-map')),
        geographic ? greaterThan(18) : 0,
      );
      expect(find.byKey(const Key('dish-orientation-compass')), findsNothing);
      expect(
        find.byKey(const Key('dish-orientation-minicompass')),
        findsNothing,
      );
      expect(
        find.text(M.obstructions.arrow_legend),
        geographic ? findsOneWidget : findsNothing,
      );
      expect(find.text(M.obstructions.dish_bearing), findsOneWidget);
      expect(find.text('90.0°'), findsOneWidget);
      await tester.tap(find.byTooltip(M.general.close));
      await tester.pumpAndSettle();
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('downward warning updates in the summary and open dialog', (
    tester,
  ) async {
    final status = ValueNotifier(
      DishGetStatusResponse(
        boresightAzimuthDeg: 90,
        boresightElevationDeg: -10,
      ),
    );
    addTearDown(status.dispose);
    await tester.pumpWidget(
      _page(
        ValueListenableBuilder<DishGetStatusResponse>(
          valueListenable: status,
          builder: (context, value, _) =>
              ObstructionMapWidget(map: _map(), timestamp: 1, status: value),
        ),
      ),
    );
    expect(find.text(M.obstructions.looking_downward), findsOneWidget);
    await tester.tap(find.text(M.obstructions.title));
    await tester.pumpAndSettle();
    expect(find.text(M.obstructions.looking_downward), findsNWidgets(2));
    status.value = DishGetStatusResponse(boresightElevationDeg: 10);
    await tester.pump();
    await tester.pump();
    expect(find.text(M.obstructions.looking_downward), findsNothing);
    expect(tester.takeException(), isNull);
  });

  test('JSON-only exports preserve absent and explicit readiness counts', () {
    for (final patches in [null, 0, 12]) {
      final stats = DishObstructionStats();
      if (patches != null) stats.patchesValid = patches;
      final exported = DebugDataHelper.debugData(
        Snapshot(
          timestamp: 1,
          dishGetObstructionMap: _map(),
          dishGetStatus: DishGetStatusResponse(
            deviceInfo: DeviceInfo(id: 'fixture-dish'),
            obstructionStats: stats,
          ),
        ),
      );
      exported['dish'].remove('_proto');
      exported['dishObstructionMap'].remove('_proto');
      final restored = SpaceParser.ofJson(exported).toSnapshot();
      expect(
        restored.dishGetStatus!.obstructionStats.hasPatchesValid(),
        patches != null,
      );
      if (patches != null)
        expect(restored.dishGetStatus!.obstructionStats.patchesValid, patches);
    }
  });

  testWidgets(
    'compact summary opens details and retains an updating live map',
    (tester) async {
      final map = ValueNotifier<DishGetObstructionMapResponse>(_map());
      addTearDown(map.dispose);
      await tester.pumpWidget(
        _page(
          ValueListenableBuilder<DishGetObstructionMapResponse>(
            valueListenable: map,
            builder: (context, response, _) => ObstructionMapWidget(
              map: response,
              timestamp: 100000,
              receivedTime: 10000,
              statusReceivedTime: 100000,
              sourceMode: MapSourceMode.live,
              stats: DishObstructionStats(
                fractionObstructed: 0.025,
                avgProlongedObstructionValid: false,
                avgProlongedObstructionDurationS: 12,
              ),
            ),
          ),
        ),
      );
      expect(find.byKey(const Key('dish-obstruction-minimap')), findsOneWidget);
      expect(find.byKey(const Key('dish-obstruction-map')), findsNothing);
      expect(find.text('40.00%'), findsOneWidget);
      expect(find.text('2 / 5'), findsOneWidget);
      expect(find.text('2.50%'), findsNothing);
      expect(
        find.text('${M.obstructions.dish_fraction}: 2.50%'),
        findsOneWidget,
      );
      expect(find.text(M.obstructions.orientation), findsNothing);
      expect(find.text(M.obstructions.delayed_short), findsOneWidget);
      await tester.tap(find.text(M.obstructions.title));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('dish-obstruction-map')), findsOneWidget);
      expect(find.text(M.obstructions.orientation), findsOneWidget);
      expect(find.text(M.obstructions.average_duration), findsNothing);
      expect(find.text(M.obstructions.delayed), findsOneWidget);
      expect(find.text(M.obstructions.cells_hint), findsNothing);
      expect(find.text(M.obstructions.dish_fraction_hint), findsNothing);
      expect(find.text('40.00%'), findsNWidgets(2));
      expect(find.text('2.50%'), findsOneWidget);
      map.value = _map()..snr.setAll(0, [1, 1, 1, 1, 1, 1]);
      await tester.pump();
      await tester.pump();
      expect(find.text('0.00%'), findsNWidgets(2));
      expect(tester.takeException(), isNull);
      await tester.tap(find.byTooltip(M.general.close));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('dish-obstruction-map')), findsNothing);
    },
  );

  testWidgets('removing the live source closes its details dialog', (
    tester,
  ) async {
    final connected = ValueNotifier(true);
    addTearDown(connected.dispose);
    await tester.pumpWidget(
      _page(
        ValueListenableBuilder<bool>(
          valueListenable: connected,
          builder: (context, active, _) => active
              ? ObstructionMapWidget(
                  map: _map(),
                  timestamp: 1,
                  sourceMode: MapSourceMode.live,
                )
              : const Text('Disconnected'),
        ),
      ),
    );
    await tester.tap(find.text(M.obstructions.title));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    connected.value = false;
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(find.text('Disconnected'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'reading guide groups hints while legends and warnings stay visible',
    (tester) async {
      final originalMessages = M;
      addTearDown(() => M = originalMessages);
      for (final language in ['en', 'uk']) {
        M = I18n.instance.langs[language]!();
        await tester.pumpWidget(
          _page(
            ObstructionMapWidget(
              map: _map(),
              timestamp: 100000,
              receivedTime: 10000,
              statusReceivedTime: 100000,
              sourceMode: MapSourceMode.live,
              status: DishGetStatusResponse(
                boresightAzimuthDeg: 90,
                boresightElevationDeg: 85,
                obstructionStats: DishObstructionStats(
                  fractionObstructed: 0.025,
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text(M.obstructions.title));
        await tester.pumpAndSettle();
        final guide = find.byType(ExpansionTile);
        expect(guide, findsOneWidget);
        expect(find.text(M.obstructions.arrow_legend), findsOneWidget);
        expect(find.text(M.obstructions.sector_legend), findsOneWidget);
        expect(find.text(M.obstructions.delayed), findsOneWidget);
        expect(find.text(M.obstructions.heading_uncertain), findsOneWidget);
        final hints = [
          M.obstructions.cells_hint,
          M.obstructions.dish_fraction_hint,
          M.obstructions.arrow_guide,
          M.obstructions.sectors_hint,
          M.obstructions.orientation_hint,
        ];
        for (final text in hints) {
          expect(find.text(text), findsNothing);
        }
        await tester.ensureVisible(find.text(M.obstructions.reading_map));
        await tester.tap(find.text(M.obstructions.reading_map));
        await tester.pumpAndSettle();
        final headings = [
          M.obstructions.guide_signal,
          M.obstructions.guide_statistics,
          M.obstructions.guide_directions,
          M.obstructions.guide_collection,
        ];
        for (final text in [...headings, ...hints]) {
          expect(
            find.descendant(of: guide, matching: find.text(text)),
            findsOneWidget,
          );
        }
        for (var i = 1; i < headings.length; i++) {
          expect(
            tester.getTopLeft(find.text(headings[i])).dy,
            greaterThan(tester.getTopLeft(find.text(headings[i - 1])).dy),
          );
        }
        expect(tester.takeException(), isNull, reason: language);
        await tester.tap(find.byTooltip(M.general.close));
        await tester.pumpAndSettle();
        await tester.pumpWidget(const SizedBox());
      }
    },
  );

  testWidgets(
    'popup fits portrait, landscape, themes, text scales and languages',
    (tester) async {
      addTearDown(() => tester.binding.setSurfaceSize(null));
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      final originalMessages = M;
      addTearDown(() => M = originalMessages);
      for (final language in ['en', 'uk']) {
        M = I18n.instance.langs[language]!();
        for (final size in [
          const Size(320, 700),
          const Size(800, 450),
          const Size(1000, 800),
        ]) {
          for (final frame in [
            ObstructionMapReferenceFrame.FRAME_EARTH,
            ObstructionMapReferenceFrame.FRAME_UT,
          ]) {
            await tester.binding.setSurfaceSize(size);
            tester.view.physicalSize = size;
            await tester.pumpWidget(
              _page(
                ObstructionMapWidget(
                  map: _map()..mapReferenceFrame = frame,
                  timestamp: 1,
                  status: DishGetStatusResponse(
                    boresightAzimuthDeg: 350,
                    boresightElevationDeg: 60,
                  ),
                  stats: DishObstructionStats(
                    fractionObstructed: 0.025,
                    avgProlongedObstructionValid: true,
                    avgProlongedObstructionDurationS: 12,
                    avgProlongedObstructionIntervalS: 600,
                  ),
                ),
                textScale: 1.3,
                dark: frame == ObstructionMapReferenceFrame.FRAME_UT,
              ),
            );
            expect(
              find.byKey(const Key('dish-obstruction-minimap')),
              findsOneWidget,
            );
            await tester.tap(find.text(M.obstructions.title));
            await tester.pumpAndSettle();
            expect(find.text(M.obstructions.average_duration), findsOneWidget);
            expect(find.text(M.obstructions.average_interval), findsOneWidget);
            await tester.ensureVisible(find.text(M.obstructions.reading_map));
            await tester.tap(find.text(M.obstructions.reading_map));
            await tester.pumpAndSettle();
            expect(find.text(M.obstructions.collection_hint), findsOneWidget);
            expect(find.text(M.obstructions.reception_hint), findsOneWidget);
            expect(find.text(M.obstructions.cells_hint), findsOneWidget);
            expect(find.text(M.obstructions.orientation_hint), findsOneWidget);
            expect(
              find.text(M.obstructions.dish_frame_hint),
              frame == ObstructionMapReferenceFrame.FRAME_UT
                  ? findsOneWidget
                  : findsNothing,
            );
            expect(
              tester.takeException(),
              isNull,
              reason: '$language $size $frame',
            );
            await tester.tap(find.byTooltip(M.general.close));
            await tester.pumpAndSettle();
            await tester.pumpWidget(const SizedBox());
          }
        }
      }
    },
  );

  testWidgets('obstruction minimap supports the screenshot intrinsic layout', (
    tester,
  ) async {
    await tester.pumpWidget(
      _page(
        IntrinsicWidth(
          child: Row(
            children: [
              SizedBox(
                width: 380,
                child: ObstructionMapWidget(map: _map(), timestamp: 1),
              ),
            ],
          ),
        ),
      ),
    );
    expect(find.byKey(const Key('dish-obstruction-minimap')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'absent, malformed, unobserved and unready maps never show a canvas',
    (tester) async {
      final cases = [
        (null, null, M.obstructions.unavailable),
        (
          DishGetObstructionMapResponse(),
          null,
          M.obstructions.invalid_map_capture,
        ),
        (
          DishGetObstructionMapResponse(numRows: 1, numCols: 1, snr: [-1]),
          null,
          M.obstructions.gathering_capture,
        ),
        (
          _map(),
          DishObstructionStats(patchesValid: 0),
          M.obstructions.gathering_capture,
        ),
      ];
      for (final (map, stats, message) in cases) {
        await tester.pumpWidget(
          _page(ObstructionMapWidget(map: map, stats: stats, timestamp: 1)),
        );
        expect(find.text(message), findsOneWidget);
        expect(find.byKey(const Key('dish-obstruction-minimap')), findsNothing);
        await tester.tap(find.text(M.obstructions.title));
        await tester.pumpAndSettle();
        expect(find.text(message), findsNWidgets(2));
        expect(find.byKey(const Key('dish-obstruction-map')), findsNothing);
        await tester.tap(find.byTooltip(M.general.close));
        await tester.pumpAndSettle();
        await tester.pumpWidget(const SizedBox());
      }
    },
  );
}
