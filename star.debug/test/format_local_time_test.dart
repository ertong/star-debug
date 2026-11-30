import 'package:flutter_test/flutter_test.dart';
import 'package:star_debug/utils/format.dart';

void main() {
  test('localTime returns null beyond the time_machine2 range', () {
    // A legacy import with millisecond `timestamp` is multiplied by 1000 again.
    expect(Format.localTime(1764500000000 * 1000, "yyyy-MM-dd"), isNull);
    // The largest value DateTime accepts is still past year 9999.
    expect(Format.localTime(8640000000000000, "yyyy-MM-dd"), isNull);
    expect(Format.localTime(-8640000000000000, "yyyy-MM-dd"), isNull);
  });
}
