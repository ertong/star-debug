
import 'dart:convert';

import 'package:star_debug/grpc/starlink/starlink.pb.dart';
import 'package:star_debug/space/device_app.dart';
import 'package:star_debug/utils/debug_data.dart';
import 'package:star_debug/utils/snapshot.dart';
import 'package:star_debug/utils/status_series.dart';
import 'package:star_debug/utils/status_series_codec.dart';

class SpaceParser{

  DeviceApp? deviceApp;

  Map<String, dynamic>? json;

  Map<String, dynamic>? jsonDish;
  Map<String, dynamic>? jsonRouter;
  Map<String, dynamic>? jsonApp;

  /// seconds; see [_legacyTimestampSeconds]
  int? dishTs;
  // Optional StarDebug timing uses milliseconds here; dishTs remains source seconds.
  bool _hasCaptureTiming = false;
  int? _captureTimestampMs;
  int? _dishStatusTimestampMs;
  bool _dishStatusTimestampEstimated = false;

  int? dishApi;
  DishGetStatusResponse? dishGetStatus;
  Map<String, bool> dishFeatures = {};

  DishGetObstructionMapResponse? dishGetObstructionMap;
  int? obstructionMapTs;
  int? obstructionMapApiVersion;

  StatusSeries? statusSeries;

  int? routerTs;
  int? routerApi;
  WifiGetStatusResponse? routerGetStatus;
  Map<String, bool> routerFeatures = {};

  static int? _timestampMillis(dynamic value) {
    if (value is! num || !value.isFinite || value <= 0) return null;
    final millis = value.toDouble() * 1000;
    if (!millis.isFinite || millis > 8640000000000000) return null;
    final rounded = millis.round();
    return rounded > 0 ? rounded : null;
  }

  // Legacy dish and router `timestamp` values are documented as seconds, but
  // some producers write milliseconds. A seconds value this large would be
  // after the year 5000; a milliseconds value this large is after March 1973.
  static const int _legacyMillisThreshold = 100000000000;
  // 9999-12-31T23:59:59Z, the last second the UI can convert to local time.
  static const int _maxLegacyTimestampSeconds = 253402300799;

  static int? _legacyTimestampSeconds(dynamic value) {
    if (value is! num || !value.isFinite) return null;
    var seconds = value.toInt();
    if (seconds >= _legacyMillisThreshold) seconds ~/= 1000;
    return seconds <= _maxLegacyTimestampSeconds ? seconds : null;
  }

  // API metadata must fit the native integer/SQLite representation. Reject
  // doubles outside that range before toInt() can clamp them.
  static int? _mapApiVersion(dynamic value) {
    if (value is! num || !value.isFinite || value < 0) return null;
    if (value is int) return value;
    if (value >= 9223372036854775808.0 || value != value.truncateToDouble())
      return null;
    return value.toInt();
  }

  void _readObstructionMap(dynamic envelope) {
    if (envelope is! Map<String, dynamic>) return;
    DishGetObstructionMapResponse? map;
    try {
      if (envelope["_proto"] is String) {
        // A supplied binary map takes precedence; corruption does not select rawMap.
        map = DishGetObstructionMapResponse.fromBuffer(
          base64Decode(envelope["_proto"]),
        );
      } else if (envelope["rawMap"] is Map<String, dynamic>) {
        map = DishGetObstructionMapResponse();
        DebugDataHelper.jsonToProto(envelope["rawMap"], map);
      }
    } catch (_) {
      // An optional map must not prevent importing the device status.
      return;
    }
    if (map == null) return;
    dishGetObstructionMap = map;
    // Metadata is optional and validated independently of the decoded payload.
    obstructionMapTs = _timestampMillis(envelope["timestamp"]);
    obstructionMapApiVersion = _mapApiVersion(envelope["apiVersion"]);
  }

  static SpaceParser ofJsonStr(String json) {
    return ofJson(jsonDecode(json));
  }

  static SpaceParser ofJson(Map<String, dynamic> json) {
    SpaceParser p = SpaceParser();

    p.json = json;

    p._hasCaptureTiming = json.containsKey("capture");
    final capture = json["capture"];
    if (capture is Map<String, dynamic>) {
      p._captureTimestampMs = _timestampMillis(capture["timestamp"]);
      p._dishStatusTimestampMs = _timestampMillis(capture["dishStatusTimestamp"]);
      p._dishStatusTimestampEstimated = capture["dishStatusTimestampEstimated"] == true;
      // Optional; a malformed series is ignored and never fails the import.
      p.statusSeries = StatusSeriesCodec.fromJson(capture["statusSeries"]);
    }

    if (json["dish"]!=null)
      p.jsonDish = Map<String, dynamic>.from(json["dish"]);
    if (json["router"]!=null)
      p.jsonRouter = Map<String, dynamic>.from(json['router']);
    if (json["device"]!=null)
      p.jsonApp = Map<String, dynamic>.from(json['device']);

    { // new debug data
      if (p.jsonRouter?.containsKey("status") ?? false) p.jsonRouter = Map<String, dynamic>.from(p.jsonRouter?["status"]);
      if (p.jsonApp?.containsKey("status") ?? false) p.jsonApp = Map<String, dynamic>.from(p.jsonApp?["status"]);
      if (p.jsonDish?.containsKey("status") ?? false) p.jsonDish = Map<String, dynamic>.from(p.jsonDish?["status"]);
    }

    { // new debug data from 2024.33.0
      if (json.containsKey("app")) {
        p.jsonApp = json['app'] as Map<String, dynamic>?;
        if (p.jsonApp?.containsKey("device") ?? false) p.jsonApp = Map<String, dynamic>.from(p.jsonApp?["device"]);
      }
      if (p.jsonDish?.containsKey("rawStatus") ?? false) p.jsonDish = Map<String, dynamic>.from(p.jsonDish?["rawStatus"]);
      if (p.jsonRouter?.containsKey("rawStatus") ?? false) p.jsonRouter = Map<String, dynamic>.from(p.jsonRouter?["rawStatus"]);
    }

    if (json.containsKey("wifiConfig"))
      p.jsonRouter?["config"] = json["wifiConfig"];

    p.deviceApp = DeviceApp.of(p.jsonApp);

    p._readObstructionMap(json["dishObstructionMap"]);

    if (p.jsonDish?["deviceInfo"]!=null) {
      if (p.jsonDish!.containsKey("_proto")) {
        p.dishGetStatus = DishGetStatusResponse.fromBuffer(base64Decode(p.jsonDish!["_proto"]));
      } else {
        p.dishGetStatus = DishGetStatusResponse();
        DebugDataHelper.jsonToProto(p.jsonDish!, p.dishGetStatus!);
      }

      {
        var features = p.jsonDish?["features"];
        if (features is Map)
          for (var e in features.entries)
            p.dishFeatures[e.key] = e.value as bool;
      }

      if (p.jsonDish?["timestamp"]!=null)
        p.dishTs = _legacyTimestampSeconds(p.jsonDish?["timestamp"]);

      // v2
      if (p.jsonDish?["apiVersion"]!=null)
        p.dishApi = (p.jsonDish?["apiVersion"] ?? 0).toInt();

      //2024.33.0
      if (json["dish"]?["apiVersion"] != null )
        p.dishApi = (json["dish"]?["apiVersion"] ?? 0).toInt();
      if (json["dish"]?["timestamp"] != null )
        p.dishTs = _legacyTimestampSeconds(json["dish"]?["timestamp"]);
    }

    if (p.jsonRouter?["deviceInfo"]!=null) {

      if (p.jsonRouter!.containsKey("_proto")) {
        p.routerGetStatus = WifiGetStatusResponse.fromBuffer(base64Decode(p.jsonRouter!["_proto"]));
      } else {
        p.routerGetStatus = WifiGetStatusResponse();
        DebugDataHelper.jsonToProto(p.jsonRouter!, p.routerGetStatus!);
      }

      {
        var features = p.jsonRouter?["features"];
        if (features is Map)
          for (var e in features.entries)
            p.routerFeatures[e.key] = e.value as bool;
      }

      if (p.jsonRouter?["timestamp"]!=null)
        p.routerTs = _legacyTimestampSeconds(p.jsonRouter?["timestamp"]);

      // v2
      if (p.jsonRouter?["apiVersion"]!=null)
        p.routerApi = (p.jsonRouter?["apiVersion"] ?? 0).toInt();

      //2024.33.0
      if (json["router"]?["apiVersion"] != null )
        p.routerApi = (json["router"]?["apiVersion"] ?? 0).toInt();
      if (json["router"]?["timestamp"] != null )
        p.routerTs = _legacyTimestampSeconds(json["router"]?["timestamp"]);
    }

    return p;
  }

  bool hasData() => dishGetStatus!=null || routerGetStatus!=null || deviceApp!=null;

  Snapshot toSnapshot() {
    return Snapshot(
        timestamp: _hasCaptureTiming ? (_captureTimestampMs ?? 0) : (dishTs ?? 0) * 1000,
        dishTs: _hasCaptureTiming ? _dishStatusTimestampMs : (dishTs == null ? null : dishTs! * 1000),
        dishTsIsEstimated: _hasCaptureTiming && _dishStatusTimestampEstimated,
        dishGetStatus: dishGetStatus,
        dishFeatures: dishFeatures,
        dishApiVersion: dishApi,
        dishGetObstructionMap: dishGetObstructionMap,
        obstructionMapTs: obstructionMapTs,
        obstructionMapApiVersion: obstructionMapApiVersion,
        statusSeries: statusSeries,
        routerTs: routerTs == null ? null : routerTs! * 1000,
        routerGetStatus: routerGetStatus,
        routerFeatures: routerFeatures,
        routerApiVersion: routerApi,
        deviceApp: deviceApp,
        debug_data: json

      // timestampHistory: R.dish?.dishGetHistory.receivedTime,
      // dishGetHistory: R.dish?.dishGetHistory.data,
    );

  }
}