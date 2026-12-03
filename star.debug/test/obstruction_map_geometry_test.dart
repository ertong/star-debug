import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:star_debug/grpc/starlink/starlink.pb.dart';
import 'package:star_debug/utils/obstruction_map_analysis.dart';
import 'package:star_debug/utils/obstruction_map_geometry.dart';
import 'package:star_debug/utils/obstructions.dart';

void _expectOffset(Offset? actual, Offset expected) {
  expect(actual, isNotNull);
  expect(actual!.dx, closeTo(expected.dx, 1e-10));
  expect(actual.dy, closeTo(expected.dy, 1e-10));
}

ObstructionMapGeometry _utGeometry(double azimuth) => ObstructionMapGeometry(
  ObstructionMapReferenceFrame.FRAME_UT,
  DishOrientation.fromStatus(
    DishGetStatusResponse(
      boresightAzimuthDeg: azimuth,
      boresightElevationDeg: 60,
    ),
  ),
);

void main() {
  group('actual and target heading policies', () {
    test('vertical targets are dots without a required bearing', () {
      for (final geometry in [
        _utGeometry(90),
        ObstructionMapGeometry(
          ObstructionMapReferenceFrame.FRAME_EARTH,
          const DishOrientation(),
        ),
      ]) {
        for (final elevation in [-90.0, 90.0]) {
          expect(
            geometry.targetHeadingProjection(null, elevation),
            Offset.zero,
          );
          expect(geometry.targetHeadingProjection(270, elevation), Offset.zero);
        }
      }
    });

    test('targets require valid angles, a known frame and UT attitude', () {
      for (final frame in ObstructionMapReferenceFrame.values) {
        final geometry = ObstructionMapGeometry(
          frame,
          _utGeometry(90).orientation,
        );
        for (final elevation in [
          null,
          double.nan,
          double.infinity,
          -91.0,
          91.0,
        ]) {
          expect(geometry.targetHeadingProjection(90, elevation), isNull);
        }
        expect(geometry.targetHeadingProjection(null, 60), isNull);
        expect(geometry.targetHeadingProjection(double.nan, 60), isNull);
        expect(geometry.targetHeadingProjection(double.infinity, 60), isNull);
        if (frame == ObstructionMapReferenceFrame.FRAME_UNKNOWN) {
          expect(geometry.targetHeadingProjection(90, 60), isNull);
          expect(geometry.targetHeadingProjection(null, 90), isNull);
        }
      }
      for (final frame in [
        ObstructionMapReferenceFrame.FRAME_UNKNOWN,
        ObstructionMapReferenceFrame.FRAME_UT,
      ]) {
        final geometry = ObstructionMapGeometry(frame, const DishOrientation());
        expect(geometry.targetHeadingProjection(90, 60), isNull);
        expect(geometry.targetHeadingProjection(null, 90), isNull);
      }
      final earth = ObstructionMapGeometry(
        ObstructionMapReferenceFrame.FRAME_EARTH,
        const DishOrientation(),
      );
      _expectOffset(
        earth.targetHeadingProjection(90, 60),
        const Offset(0.5, 0),
      );
    });
  });

  group('rectangle ray intersections', () {
    test('wide rectangle uses its nearest edge from a translated center', () {
      const rect = Rect.fromLTWH(10, 20, 120, 60);
      for (final (direction, expected) in [
        (const Offset(1, 0), const Offset(130, 50)),
        (const Offset(0, -1), const Offset(70, 20)),
        (const Offset(1, 1), const Offset(100, 80)),
        (const Offset(-4, -1), const Offset(10, 35)),
      ]) {
        _expectOffset(
          ObstructionMapLayout.rayToRect(rect, direction),
          expected,
        );
      }
    });

    test(
      'tall rectangle intersects side edges before its diagonal corners',
      () {
        const rect = Rect.fromLTWH(-30, -60, 60, 120);
        for (final (direction, expected) in [
          (const Offset(0, 1), const Offset(0, 60)),
          (const Offset(-1, 0), const Offset(-30, 0)),
          (const Offset(1, -1), const Offset(30, -30)),
          (const Offset(-1, 4), const Offset(-15, 60)),
        ]) {
          _expectOffset(
            ObstructionMapLayout.rayToRect(rect, direction),
            expected,
          );
        }
      },
    );

    test('square diagonal reaches a corner independent of ray magnitude', () {
      const rect = Rect.fromLTWH(10, 20, 80, 80);
      for (final scale in [0.25, 1.0, 100.0]) {
        _expectOffset(
          ObstructionMapLayout.rayToRect(rect, Offset(scale, -scale)),
          const Offset(90, 20),
        );
      }
    });

    test('zero, nonfinite, empty and inverted inputs have no intersection', () {
      const valid = Rect.fromLTWH(0, 0, 100, 100);
      for (final direction in [
        Offset.zero,
        const Offset(double.nan, 1),
        const Offset(1, double.infinity),
        const Offset(double.negativeInfinity, 0),
      ]) {
        expect(ObstructionMapLayout.rayToRect(valid, direction), isNull);
      }
      for (final rect in [
        Rect.zero,
        const Rect.fromLTWH(0, 0, 0, 100),
        const Rect.fromLTWH(0, 0, 100, 0),
        const Rect.fromLTRB(10, 0, 0, 100),
        const Rect.fromLTRB(0, 0, double.infinity, 100),
        const Rect.fromLTRB(double.nan, 0, 100, 100),
      ]) {
        expect(
          ObstructionMapLayout.rayToRect(rect, const Offset(1, 1)),
          isNull,
        );
      }
    });
  });

  group('map layout', () {
    test('wide and tall maps retain square cells and centered margins', () {
      for (final (rows, cols, expected) in [
        (2, 4, const Rect.fromLTWH(10, 10, 200, 100)),
        (4, 2, const Rect.fromLTWH(85, 10, 50, 100)),
      ]) {
        final layout = ObstructionMapLayout.fit(
          rows: rows,
          cols: cols,
          size: const Size(220, 120),
          rotation: 0,
          margin: 10,
        );
        expect(layout.rawRect, expected);
        expect(layout.displayRect, expected);
        expect(layout.cellPitch, expected.width / cols);
        expect(layout.cellPitch, expected.height / rows);
      }
    });

    test('quarter turn fits swapped bounds without stretching cells', () {
      final layout = ObstructionMapLayout.fit(
        rows: 2,
        cols: 4,
        size: const Size(220, 120),
        rotation: math.pi / 2,
        margin: 10,
      );
      expect(layout.cellPitch, closeTo(25, 1e-10));
      expect(layout.rawRect.width, closeTo(100, 1e-10));
      expect(layout.rawRect.height, closeTo(50, 1e-10));
      expect(layout.displayRect.width, closeTo(50, 1e-10));
      expect(layout.displayRect.height, closeTo(100, 1e-10));
      _expectOffset(layout.displayRect.center, const Offset(110, 60));
    });

    test('diagonal rotation contains all four corners at equal cell pitch', () {
      final layout = ObstructionMapLayout.fit(
        rows: 2,
        cols: 4,
        size: const Size(220, 120),
        rotation: math.pi / 4,
        margin: 10,
      );
      // At 45 degrees the bounding square has side (4 + 2) * pitch / sqrt(2).
      expect(layout.cellPitch, closeTo(100 * math.sqrt(2) / 6, 1e-10));
      expect(layout.rawRect.width / 4, closeTo(layout.cellPitch, 1e-10));
      expect(layout.rawRect.height / 2, closeTo(layout.cellPitch, 1e-10));
      expect(layout.displayRect.width, closeTo(100, 1e-10));
      expect(layout.displayRect.height, closeTo(100, 1e-10));
      _expectOffset(layout.displayRect.center, const Offset(110, 60));
      final center = layout.rawRect.center;
      for (final corner in [
        layout.rawRect.topLeft,
        layout.rawRect.topRight,
        layout.rawRect.bottomLeft,
        layout.rawRect.bottomRight,
      ]) {
        final delta = corner - center;
        final rotated =
            center +
            Offset(delta.dx - delta.dy, delta.dx + delta.dy) / math.sqrt(2);
        expect(layout.displayRect.inflate(1e-10).contains(rotated), isTrue);
      }
    });
  });

  group('UT sectors', () {
    test('sector indices match the dish web interface bearings', () {
      // Independent oracle from the dish web interface: source rows are
      // drawn along canvas x and columns along canvas y, then the canvas is
      // turned clockwise by azimuth - 90 degrees under a north-up compass.
      for (final (rows, cols) in [(7, 7), (8, 8), (9, 12)]) {
        for (final azimuth in [0.0, 82.6, 135.0, 270.0, 359.0]) {
          final geometry = _utGeometry(azimuth);
          var checked = 0;
          for (var cell = 0; cell < rows * cols; cell++) {
            final gu = cell % cols + 0.5 - cols / 2;
            final gv = cell ~/ cols + 0.5 - rows / 2;
            if (gu == 0 && gv == 0) continue;
            final bearing =
                (math.atan2(gv, -gu) * 180 / math.pi + azimuth - 90) % 360;
            final wedge = bearing / 45;
            if ((wedge - wedge.round()).abs() < 1e-6) continue;
            final signal = List<double>.filled(rows * cols, -1);
            signal[cell] = 0;
            final map = ObstructionMapData.fromResponse(
              DishGetObstructionMapResponse(
                numRows: rows,
                numCols: cols,
                snr: signal,
                mapReferenceFrame: ObstructionMapReferenceFrame.FRAME_UT,
              ),
            )!;
            final sectors = ObstructionSectorOverlay.fromMap(
              map,
              geometry,
            )!.sectors.where((sector) => sector.observed > 0);
            expect(
              sectors.single.index,
              wedge.floor() % 8,
              reason: '${rows}x$cols azimuth $azimuth cell $cell',
            );
            checked++;
          }
          // Axes and diagonals lie on wedge boundaries at some azimuths.
          expect(checked, greaterThan(rows * cols ~/ 3));
        }
      }
    });

    test('the right source column faces azimuth + 90 degrees', () {
      // Live check: azimuth 82.6 put the right column at 172.6 degrees.
      final signal = List<double>.filled(49, -1);
      signal[3 * 7 + 6] = 0; // Right column, middle row.
      signal[6 * 7 + 3] = 1; // Bottom row, middle column: the azimuth.
      signal[3 * 7 + 3] = 0; // Center has no direction.
      DishGetObstructionMapResponse response(
        ObstructionMapReferenceFrame frame,
      ) => DishGetObstructionMapResponse(
        numRows: 7,
        numCols: 7,
        snr: signal,
        mapReferenceFrame: frame,
      );
      final geometry = _utGeometry(82.6);
      for (final map in [
        ObstructionMapData.fromResponse(
          response(ObstructionMapReferenceFrame.FRAME_UT),
        )!,
        // An unknown or omitted frame is dish-relative from API 15.
        ObstructionMapData.fromResponse(
          response(ObstructionMapReferenceFrame.FRAME_UNKNOWN),
          apiVersion: 15,
        )!,
      ]) {
        expect(map.frame, ObstructionMapReferenceFrame.FRAME_UT);
        expect(map.blocked, 2);
        final sectors = ObstructionSectorOverlay.fromMap(
          map,
          geometry,
        )!.sectors;
        expect(sectors[3].observed, 1); // 135..180 holds 172.6.
        expect(sectors[3].blockedFraction, 1);
        expect(sectors[1].observed, 1); // 45..90 holds 82.6.
        expect(sectors[1].blocked, 0);
        expect(sectors.map((s) => s.observed).reduce((a, b) => a + b), 2);
        expect(sectors[0].blockedFraction, isNull);
      }
      // The displayed grid has its columns reversed: bottom is the azimuth,
      // right is azimuth - 90, and north-up display turns it accordingly.
      _expectOffset(geometry.horizontalDirection(82.6), const Offset(0, 1));
      _expectOffset(geometry.horizontalDirection(352.6), const Offset(1, 0));
      _expectOffset(
        geometry.rotate(geometry.horizontalDirection(0)!),
        const Offset(0, -1),
      );
      _expectOffset(
        geometry.rotate(geometry.horizontalDirection(90)!),
        const Offset(1, 0),
      );

      // Without a known API version an unknown frame keeps no references.
      for (final apiVersion in [null, 14]) {
        final unknown = ObstructionMapData.fromResponse(
          response(ObstructionMapReferenceFrame.FRAME_UNKNOWN),
          apiVersion: apiVersion,
        )!;
        expect(unknown.frame, ObstructionMapReferenceFrame.FRAME_UNKNOWN);
        expect(unknown.mirrored, isFalse);
      }
    });

    test('unknown frames and missing azimuth hide sectors', () {
      for (final geometry in [
        ObstructionMapGeometry(
          ObstructionMapReferenceFrame.FRAME_UNKNOWN,
          _utGeometry(90).orientation,
        ),
        ObstructionMapGeometry(
          ObstructionMapReferenceFrame.FRAME_UT,
          const DishOrientation(),
        ),
        ObstructionMapGeometry(
          ObstructionMapReferenceFrame.FRAME_UT,
          DishOrientation.fromStatus(
            DishGetStatusResponse(boresightElevationDeg: 60),
          ),
        ),
      ]) {
        expect(geometry.sectorBoundaries, isNull);
        expect(geometry.sectorIndex(const Offset(1, -1)), isNull);
      }
    });
  });
}
