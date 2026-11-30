import 'package:flutter_test/flutter_test.dart';
import 'package:star_debug/space/space_parser.dart';

SpaceParser _parse(dynamic dishTs, {dynamic routerTs}) {
  return SpaceParser.ofJson({
    'dish': {
      'timestamp': dishTs,
      'rawStatus': {
        'deviceInfo': {'id': 'synthetic'},
      },
    },
    'router': {
      'timestamp': routerTs ?? dishTs,
      'rawStatus': {
        'deviceInfo': {'id': 'synthetic-router'},
      },
    },
  });
}

void main() {
  test('legacy seconds are kept', () {
    for (final (value, expected) in [
      (0, 0),
      (1700000020, 1700000020),
      (1700000020.987, 1700000020),
      (99999999999, 99999999999), // largest value still read as seconds
    ]) {
      final parser = _parse(value);
      expect(parser.dishTs, expected, reason: '$value');
      expect(parser.routerTs, expected, reason: '$value');
    }
    expect(_parse(1700000020).toSnapshot().dishTs, 1700000020000);
  });

  test('legacy milliseconds are detected and truncated to seconds', () {
    for (final (value, expected) in [
      (100000000000, 100000000), // March 1973, the detection threshold
      (1764500000123, 1764500000),
      (1764500000123.9, 1764500000),
      (253402300799999, 253402300799), // 9999-12-31T23:59:59.999Z
    ]) {
      final parser = _parse(value);
      expect(parser.dishTs, expected, reason: '$value');
      expect(parser.routerTs, expected, reason: '$value');
    }

    final snap = _parse(1764500000123, routerTs: 1764500001).toSnapshot();
    expect(snap.timestamp, 1764500000000);
    expect(snap.dishTs, 1764500000000);
    expect(snap.routerTs, 1764500001000);
  });

  test('legacy timestamps past year 9999 or not numeric become unknown', () {
    for (final value in <dynamic>[
      253402300800000, // milliseconds just past 9999
      1764500000123456, // microseconds
      1764500000123456789, // nanoseconds
      1e300,
      'not a time',
    ]) {
      final parser = _parse(value);
      expect(parser.dishTs, isNull, reason: '$value');
      expect(parser.routerTs, isNull, reason: '$value');
      final snap = parser.toSnapshot();
      expect(snap.dishTs, isNull, reason: '$value');
      expect(snap.timestamp, 0, reason: '$value');
    }
  });
}
