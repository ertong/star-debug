import 'package:flutter_test/flutter_test.dart';
import 'package:star_debug/grpc/starlink/starlink.pb.dart';
import 'package:star_debug/messages/messages.i18n.dart';
import 'package:star_debug/messages/messages_uk.i18n.dart';
import 'package:star_debug/utils/format.dart';

void main() {
  test('enum names drop the repeated enum prefix', () {
    expect(Format.enumName(ActuatorState.ACTUATOR_STATE_IDLE), 'IDLE');
    expect(
      Format.enumName(RebootReason.REBOOT_REASON_HARD_POWER_DOWN),
      'HARD_POWER_DOWN',
    );
    expect(Format.enumName(BootReason.BOOT_REASON_UNKNOWN), 'UNKNOWN');
    expect(Format.enumName(BootReason.POWER_CYCLE), 'POWER_CYCLE');
    expect(
      Format.enumName(UserClassOfService.UNKNOWN_USER_CLASS_OF_SERVICE),
      'UNKNOWN',
    );
    expect(Format.enumName(DishOutage_Cause.NO_SATS), 'NO_SATS');
  });

  test('enum hints append values missing from the text', () {
    const hint = 'Options:\n\n- **IDLE** - Idle.\n';
    final full = Format.formatEnumHint(hint, ActuatorState.values);
    expect(
      full,
      startsWith('Options:\n\n- **IDLE** - Idle.\n- **FULL_TILT**\n'),
    );
    expect(full, contains('- **MOBILE_WAIT**'));
    expect(full, isNot(contains('ACTUATOR_STATE_')));

    const complete =
        'Options:\n\n- **CONSUMER**\n- **BUSINESS**\n'
        '- **BUSINESS_PLUS**\n- **COMMERCIAL_AVIATION**\n- **UNKNOWN**\n';
    expect(
      Format.formatEnumHint(complete, UserClassOfService.values),
      complete,
    );
  });

  test('enum hints in the catalogues use proto value names only', () {
    for (final map in [messagesMap, messagesUkMap]) {
      final cause = Format.formatEnumHint(
        map['grpc.DishOutage.cause__hint']!,
        DishOutage_Cause.values,
      );
      // every cause is described, so nothing is appended
      expect(cause, map['grpc.DishOutage.cause__hint']);
      for (final text in map.values) {
        expect(text, isNot(contains('OTHER_OPTIONS')));
      }
    }
  });

  test('every event reason and alert has a title in both languages', () {
    for (final map in [messagesMap, messagesUkMap]) {
      for (final reason in EventReason.values) {
        final name = Format.enumName(reason).toLowerCase();
        expect(map['events.$name'], isNotNull, reason: reason.name);
      }
      for (final (section, alerts) in [
        ('dishAlerts', DishAlerts()),
        ('routerAlerts', WifiAlerts()),
      ]) {
        for (final field in alerts.info_.fieldInfo.values) {
          expect(
            map['$section.${field.protoName}'],
            isNotNull,
            reason: '$section.${field.protoName}',
          );
        }
      }
    }
  });

  test('humanize turns proto names into readable titles', () {
    expect(
      Format.humanize('slow_ethernet_speeds_100'),
      'Slow ethernet speeds 100',
    );
    expect(
      Format.humanize('ROUTER_WAN_ETH_DOWN_FDIR'),
      'Router wan eth down fdir',
    );
  });

  test('percent formats fractions', () {
    expect(Format.percent(0.0123), '1.2 %');
    expect(Format.percent(1), '100.0 %');
  });
}
