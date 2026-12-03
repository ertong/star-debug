
import 'package:protobuf/protobuf.dart';
import 'package:star_debug/grpc/starlink/starlink.pbenum.dart';
import 'package:star_debug/messages/i18n.dart';
import 'package:time_machine2/time_machine2.dart';

class Format {
  static String bytesPerSec(double b){
    return "${bytes(b)}/s";
  }

  static String bytes(double b){
    if (b<2048)
      return "${b.toStringAsFixed(0)} B";
    else if (b<2048*1024)
      return "${(b/1024).toStringAsFixed(2)} KB";
    else //if (b<2048*1024*1024)
      return "${(b/1024/1024).toStringAsFixed(2)} MB";
  }

  static String bitsPerSec(double b){
    return "${bits(b)}/s";
  }

  static String bits(double b){
    if (b<2048)
      return "${b.toStringAsFixed(0)} bits";
    else if (b<2048*1024)
      return "${(b/1024).toStringAsFixed(2)} Kb";
    else //if (b<2048*1024*1024)
      return "${(b/1024/1024).toStringAsFixed(2)} Mb";
  }

  static String sec(int t){
    if (t<120)
      return "$t s";
    else if (t<120*60)
      return "${t~/60} m ${t%60} s";
    else
      return "${t~/3600} h ${(t~/60)%60} m ${t%60} s";
  }

  static String minutes(int m){
    if (m<60)
      return "$m m";
    return "${m~/60} h ${m%60} m";
  }

  static String secD(double t){
    if (t.isNaN || t.isInfinite)
      return "$t";
    if (t<2)
      return "${t.toStringAsFixed(3)} s";
    else if (t<60)
      return "${t.toStringAsFixed(2)} s";
    else
      return sec(t.toInt());
  }


  /// Formats epoch milliseconds in the local zone, or returns null when the
  /// value is outside the range time_machine2 can convert (years 9999+ become
  /// a sentinel instant that throws in `inLocalZone()`).
  static String? localTime(int t, String pattern){
    var instant = Instant.fromEpochMilliseconds(t);
    if (!instant.isValid)
      return null;
    return instant.inLocalZone().toString(pattern);
  }

  static String? ago(int t){
    int now = DateTime.now().millisecondsSinceEpoch;
    int d = now - t;
    if (d<0)
      return null;
    if (d<60*1000)
      return M.general.just_now;
    if (d<180*60*1000)
      return M.general.x_min_ago(d~/1000~/60);
    if (d<48*60*60*1000)
      return M.general.x_hours_ago(d~/1000~/60~/60);

    return M.general.x_days_ago(d~/1000~/60~/60~/24);
  }

  // proto value prefixes that repeat the enum name; hints and rows show the short name
  static final Map<Type, String> _enumPrefixes = {
    ActuatorState: "ACTUATOR_STATE_",
    RebootReason: "REBOOT_REASON_",
    BootReason: "BOOT_REASON_",
    SoftwareUpdateState: "SOFTWARE_UPDATE_STATE_",
    HasActuators: "HAS_ACTUATORS_",
    EventSeverity: "EVENT_SEVERITY_",
    EventReason: "EVENT_REASON_",
  };
  static final Map<ProtobufEnum, String> _enumAliases = {
    UserClassOfService.UNKNOWN_USER_CLASS_OF_SERVICE: "UNKNOWN",
  };

  static String enumName(ProtobufEnum v) {
    var alias = _enumAliases[v];
    if (alias != null)
      return alias;
    var prefix = _enumPrefixes[v.runtimeType];
    if (prefix != null && v.name.startsWith(prefix) && v.name.length > prefix.length)
      return v.name.substring(prefix.length);
    return v.name;
  }

  // "slow_ethernet_speeds_100" -> "Slow ethernet speeds 100"
  static String humanize(String name) {
    var s = name.replaceAll("_", " ").toLowerCase().trim();
    if (s.isEmpty)
      return name;
    return s[0].toUpperCase() + s.substring(1);
  }

  static String percent(double fraction, {int digits = 1}) {
    return "${(fraction * 100).toStringAsFixed(digits)} %";
  }

  // appends the values the hint text does not describe; the hint must end with its value list
  static String formatEnumHint(String tmp, List<ProtobufEnum> values ) {
    var missing = <String>[];
    for (var val in values) {
      var s = enumName(val);
      if (!tmp.contains("- **$s**"))
        missing.add("- **$s**");
    }

    if (missing.isEmpty)
      return tmp;
    return "${tmp.trimRight()}\n${missing.join("\n")}\n";
  }
}