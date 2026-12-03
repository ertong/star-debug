import 'dart:convert';
import 'dart:developer';

import 'package:material_ui/material_ui.dart' hide Notification, Card, ConnectionState;
import 'package:grpc/grpc.dart';
import 'package:recase/recase.dart';
import 'package:star_debug/grpc/starlink/network.pb.dart';
import 'package:star_debug/grpc/starlink/starlink.pbgrpc.dart';
import 'package:star_debug/grpc/starlink/telemetron.pb.dart';
import 'package:star_debug/messages/i18n.dart';
import 'package:star_debug/pages/view/common.dart';
import 'package:star_debug/widgets/obstruction_map.dart';
import 'package:star_debug/preloaded.dart';
import 'package:star_debug/utils/api_helper.dart';
import 'package:star_debug/utils/format.dart';
import 'package:star_debug/utils/kv_widget.dart';
import 'package:star_debug/utils/obstruction_map_context.dart';
import 'package:star_debug/utils/snapshot.dart';
import 'package:star_debug/utils/status_series.dart';
import 'package:star_debug/utils/status_series_detail.dart';
import 'package:star_debug/utils/view_options.dart';
import 'package:time_machine2/time_machine2.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:intl/intl.dart';

import '../../utils/log_utils.dart';
import '../../utils/starlink_model.dart';

// ignore: unused_element
const String _TAG="DishWidget";

/// Adds the signal_quality row as a percentage, colored by band, when the dish reports a finite value.
/// Shared by the dish view and the live General tab so both use the same bands.
void addSignalQualityRow(KVWidgetBuilder b, DishGetStatusResponse status) {
  if (!status.hasSignalQuality() || !status.signalQuality.isFinite)
    return;
  // Banding the rounded percentage keeps the color consistent with the number shown.
  var quality = signalQualityPercent(status.signalQuality);
  var key = M.grpc.DishGetStatus.signal_quality;
  var value = "$quality %";
  var hint = M.grpc.DishGetStatus.signal_quality__hint;
  if (quality >= kSignalQualityGood)
    b.kv(key, value, ok: true, hint: hint);
  else if (quality < kSignalQualityFair)
    b.kv(key, value, ok: false, hint: hint);
  else
    b.kvs(key, value, hint: hint, kw: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.circle, color: Colors.amber, size: 15),
        SizedBox(width: 4),
        Text("$key:", style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    ));
}

class DishWidget extends StatefulWidget {
  final ViewOptions viewOptions;
  final Snapshot snap;
  final bool showActions;
  final bool forSnapshotImage;
  final bool statusVisible;
  final bool showObstructionMap;
  final MapSourceMode sourceMode;
  const DishWidget({super.key, required this.viewOptions, required this.snap, required this.sourceMode, this.showActions = false, this.statusVisible = true, this.forSnapshotImage = false, this.showObstructionMap = true});

  @override
  State createState() => _DishWidgetState();
}

class _DishWidgetState extends State<DishWidget> with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
  }


  ThemeData theme = ThemeData.fallback();
  late ViewOptions opts;


  @override
  Widget build(BuildContext context) {
    theme = Theme.of(context);
    opts = widget.viewOptions;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: _buildBody(),
    );
  }

  Future<String> withConnectedHandleJson( Request req, {bool router = false}) async {
    return await withConnected((stub, channel) async {
      var resp = await stub.handle(req, options: CallOptions(timeout: Duration(seconds: 3)));

      log("Received response: ${jsonEncode(resp.toProto3Json())}");

      return JsonEncoder.withIndent("  ").convert(resp.toProto3Json());
    }, router: router) ?? "";
  }

  Future<T?> withConnected<T>(Future<T> Function(DeviceClient stub, ClientChannel channel) callback, {bool router = false} ) async {
    final channel = ClientChannel(
      router ? R.prefs.data.effectiveRouterIp : R.prefs.data.effectiveDishIp,
      port: router ? 9000 : 9200,
      options: ChannelOptions(
        credentials: ChannelCredentials.insecure(),
        codecRegistry: CodecRegistry(codecs: const [GzipCodec(), IdentityCodec()]),
        connectTimeout: Duration(seconds: 3),
        idleTimeout: Duration(seconds: 10),
      ),
    );
    final stub = DeviceClient(channel);

    try {
      T res = await callback(stub, channel);
      return res;
    } catch (e, s) {
      LogUtils.ers(_TAG, "", e, s);
      R.showSnackBarText("$e");
    }
    finally {
      await channel.shutdown();
    }

    return null;
  }

  Widget reqButton(String name, Request Function() reqBuilder, {bool router = false}){
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 0),
      child: OutlinedButton(
          onPressed: () async {
            try {
              var text = await withConnectedHandleJson(reqBuilder(), router: router);
              R.showSnackBarText(text);
            }finally{
            }
          },
          style: OutlinedButton.styleFrom(padding: EdgeInsets.fromLTRB(5,3,5,3)),
          child: Text(name)
      ),
    );
  }

  List<Widget> buildActions() {
    var b = KVWidgetBuilder(context, theme);
    b.header(M.header.actions);


    bool gpsInhibited = widget.snap.dishGetStatus?.gpsStats.inhibitGps ?? false;
    bool rfInhibited = widget.snap.dishGetStatus?.outage.cause == DishOutage_Cause.INHIBIT_RF;

    b.widgets.add(Wrap(
      // mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        reqButton(M.general.reboot, () => Request(reboot: RebootRequest())),
        reqButton(M.general.stow, () => Request(dishStow: DishStowRequest(unstow: false))),
        reqButton(M.general.unstow, () => Request(dishStow: DishStowRequest(unstow: true))),
      ],
    ));
    b.widgets.add(Wrap(
      // mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        if (gpsInhibited)
          reqButton(M.general.uninhibit_gps, () => Request(dishInhibitGps: DishInhibitGpsRequest(inhibitGps: false)), router: false)
        else
          reqButton(M.general.inhibit_gps, () => Request(dishInhibitGps: DishInhibitGpsRequest(inhibitGps: true)), router: false),
        if (rfInhibited)
          reqButton("Uninhibit RF", () => Request(dishInhibitRf: DishInhibitRfRequest(inhibitRf: false)), router: false)
        else
          reqButton("Inhibit RF", () => Request(dishInhibitRf: DishInhibitRfRequest(inhibitRf: true)), router: false),
      ],
    ));

    return b.widgets;
  }

  Widget _buildObstructionMap(){
    final status = widget.snap.dishGetStatus;
    return ObstructionMapWidget(
      key: Key('dish-obstruction-source'),
      map: widget.snap.dishGetObstructionMap,
      receivedTime: widget.snap.obstructionMapTs,
      apiVersion: widget.snap.obstructionMapApiVersion,
      timestamp: widget.snap.timestamp,
      stats: status != null && status.hasObstructionStats() ? status.obstructionStats : null,
      status: status,
      sourceMode: widget.sourceMode,
      forSnapshotImage: widget.forSnapshotImage,
      statusReceivedTime: widget.snap.dishTs,
      statusTimestampIsEstimated: widget.snap.dishTsIsEstimated,
    );
  }

  List<Widget> _buildBody(){
    if (!widget.statusVisible)
      return [if (widget.showObstructionMap) _buildObstructionMap()];

    List<Widget> rows = [];

    DishGetStatusResponse? status = widget.snap.dishGetStatus;
    if (status!=null) {
      {
        var b = KVWidgetBuilder(context, theme);
        b.header(M.header.general);

        if (status.hasDeviceState()) {
          if (status.deviceState.hasUptimeS())
            b.kv(M.grpc.DishGetStatus.uptime_s,
                Format.sec(status.deviceState.uptimeS.toInt()),
                hint: M.grpc.DishGetStatus.uptime_s__hint
            );
        }

        if (status.hasStowRequested()) {
          b.kv(M.grpc.DishGetStatus.stow_requested, status.stowRequested,
              hint: M.grpc.DishGetStatus.stow_requested__hint);
        }

        if (status.hasSecondsToFirstNonemptySlot())
          b.kv(M.grpc.DishGetStatus.seconds_to_first_nonempty_slot, status.secondsToFirstNonemptySlot,
              hint: M.grpc.DishGetStatus.seconds_to_first_nonempty_slot__hint);

        if (status.hasMobilityClass()) {
          b.kv(M.grpc.DishGetStatus.mobility_class, status.mobilityClass,
              hint: Format.formatEnumHint(M.grpc.DishGetStatus.mobility_class__hint, UserMobilityClass.values));
        }

        if (status.hasClassOfService()) {
          b.kv(M.grpc.DishGetStatus.class_of_service, status.classOfService,
              hint: Format.formatEnumHint(M.grpc.DishGetStatus.class_of_service__hint, UserClassOfService.values)
          );
        }

        if (status.hasHasActuators()) {
          b.kv(M.grpc.DishGetStatus.has_actuators, status.hasActuators,
              hint: M.grpc.DishGetStatus.has_actuators__hint);
        }
        if (status.hasAlignmentStats()) {
          if (status.alignmentStats.hasActuatorState()){
            b.kv(M.grpc.DishGetStatus.actuator_state, status.alignmentStats.actuatorState,
                hint: Format.formatEnumHint(M.grpc.DishGetStatus.actuator_state__hint, ActuatorState.values)
            );
          }
        }

        if (status.hasOutage()) {
          if (status.outage.hasCause())
            b.kv(M.grpc.DishOutage.cause,
                status.outage.cause,
                hint: Format.formatEnumHint(M.grpc.DishOutage.cause__hint, DishOutage_Cause.values),
                ok: false
            );
            b.kv(M.grpc.DishOutage.did_switch,
                status.outage.didSwitch,
            );
        }

        if (status.hasDisablementCode()) {
          b.kv(M.grpc.DishGetStatus.disablement_code, status.disablementCode,
              ok: status.disablementCode == UtDisablementCode.OKAY,
              hint: Format.formatEnumHint(M.grpc.DishGetStatus.disablement_code__hint, UtDisablementCode.values)
          );
        }

        if (status.hasRebootReason()) {
          b.kv(M.grpc.DishGetStatus.reboot_reason, status.rebootReason,
              hint: Format.formatEnumHint(M.grpc.DishGetStatus.reboot_reason__hint, RebootReason.values)
          );
        }

        if (status.hasSoftwareUpdateState()) {
          var s = "${status.softwareUpdateState}";
          if (![
            SoftwareUpdateState.IDLE,
            SoftwareUpdateState.REBOOT_REQUIRED,
            SoftwareUpdateState.DISABLED,
            SoftwareUpdateState.FAULTED,
          ].contains(status.softwareUpdateState))
            if (status.hasSoftwareUpdateStats() && status.softwareUpdateStats.hasSoftwareUpdateProgress()) {
              s = "$s (${(status.softwareUpdateStats.softwareUpdateProgress*100).toStringAsFixed(0)}%)";
            }
          b.kv(M.grpc.DishGetStatus.software_update_state, s,
              hint: Format.formatEnumHint(M.grpc.DishGetStatus.software_update_state__hint, SoftwareUpdateState.values)
          );
        }

        if (status.secondsUntilSwupdateRebootPossible > 0)
          b.kv(M.grpc.DishGetStatus.seconds_until_swupdate_reboot_possible,
              Format.sec(status.secondsUntilSwupdateRebootPossible),
              hint: M.grpc.DishGetStatus.seconds_until_swupdate_reboot_possible__hint);

        rows.addAll(b.widgets);
      }

      if (status.hasAlerts())
        rows.addAll(buildAlertsWidget(context, theme, status.alerts, prefix: "dishAlerts"));

      if (widget.showActions)
        rows.addAll(buildActions());

      {
        var b = KVWidgetBuilder(context, theme);

        b.header(M.header.network);

        if (status.hasDownlinkThroughputBps())
          b.kv(M.grpc.DishGetStatus.downlink_throughput_bps, Format.bitsPerSec(status.downlinkThroughputBps));

        if (status.hasUplinkThroughputBps())
          b.kv(M.grpc.DishGetStatus.uplink_throughput_bps, Format.bitsPerSec(status.uplinkThroughputBps));

        if (status.hasPopPingDropRate())
          b.kv(M.grpc.DishGetStatus.pop_ping_drop_rate, Format.percent(status.popPingDropRate), hint: M.grpc.DishGetStatus.pop_ping__hint);

        if (status.hasPopPingLatencyMs())
          b.kv(M.grpc.DishGetStatus.pop_ping_latency_ms, "${status.popPingLatencyMs.toStringAsFixed(2)}", hint: M.grpc.DishGetStatus.pop_ping__hint);

        if (status.hasEthSpeedMbps())
          b.kv(M.grpc.DishGetStatus.eth_speed_mbps, status.ethSpeedMbps, ok: status.ethSpeedMbps==1000,
              hint: M.grpc.DishGetStatus.eth_speed_mbps__hint);

        if (status.hasDlBandwidthRestrictedReason())
          b.kv(M.grpc.DishGetStatus.dlBandwidthRestrictedReason, status.dlBandwidthRestrictedReason, ok: status.dlBandwidthRestrictedReason==RateLimitReason.NO_LIMIT,
              hint: Format.formatEnumHint(M.grpc.DishGetStatus.bandwidth_restricted__hint, RateLimitReason.values));
        if (status.hasUlBandwidthRestrictedReason())
          b.kv(M.grpc.DishGetStatus.ulBandwidthRestrictedReason, status.ulBandwidthRestrictedReason, ok: status.ulBandwidthRestrictedReason==RateLimitReason.NO_LIMIT,
              hint: Format.formatEnumHint(M.grpc.DishGetStatus.bandwidth_restricted__hint, RateLimitReason.values));

        rows.addAll(b.widgets);
      }

      // grpc-deprecated(dish firmware 2026.11.16, API 45): hasBatteryStats() and hasUsbcStats()
      // check the reserved top-level fields; remove them with effectiveBatteryStats/UsbcStats.
      if (status.hasPowerSourceStats() || status.hasBatteryStats() || status.hasUsbcStats()
          || status.batteryUtPowerOffRfIdleActive || status.batteryUtInsufficientPowerRfIdleActive) {
        var power = status.powerSourceStats;
        var stats = status.effectiveBatteryStats;
        var usbc = status.effectiveUsbcStats;
        var b = KVWidgetBuilder(context, theme);
        b.header(M.header.power);

        var powerSourceHint = Format.formatEnumHint(M.grpc.DishBatteryStats.power_source__hint, UserPowerSource_AutoEnum.values);
        if (power.hasPowerSource() && power.powerSource != UserPowerSource_AutoEnum.unknown)
          b.kv(M.grpc.DishBatteryStats.power_source, power.powerSource, hint: powerSourceHint);
        // grpc-deprecated(dish firmware 2026.11.16, API 45): DishBatteryStats power_source (3) is
        // reserved and enum PowerSource is gone; PowerSourceStats.power_source replaces them.
        else if (stats.hasPowerSource() && stats.powerSource != PowerSource.POWER_SOURCE_UNKNOWN)
          b.kv(M.grpc.DishBatteryStats.power_source, stats.powerSource);

        if (status.batteryUtPowerOffRfIdleActive)
          b.kv(M.grpc.DishGetStatus.battery_ut_power_off_rf_idle_active, true, ok: false,
              hint: M.grpc.DishGetStatus.battery_ut_power_off_rf_idle_active__hint);
        if (status.batteryUtInsufficientPowerRfIdleActive)
          b.kv(M.grpc.DishGetStatus.battery_ut_insufficient_power_rf_idle_active, true, ok: false,
              hint: M.grpc.DishGetStatus.battery_ut_insufficient_power_rf_idle_active__hint);

        if (stats.hasBatteryAttached())
          b.kv(M.grpc.DishBatteryStats.battery_attached, stats.batteryAttached,
              hint: M.grpc.DishBatteryStats.battery_attached__hint);
        if (stats.hasStateOfCharge())
          b.kv(M.grpc.DishBatteryStats.state_of_charge, "${stats.stateOfCharge} %");
        if (stats.hasIsCharging())
          b.kv(M.grpc.DishBatteryStats.is_charging, stats.isCharging);
        if (stats.hasPowerW() && stats.powerW.isFinite)
          b.kv(M.grpc.DishBatteryStats.power_w, stats.powerW.toStringAsFixed(1),
              hint: M.grpc.DishBatteryStats.power_w__hint);
        if (stats.hasTimeToChargeMinutes())
          b.kv(M.grpc.DishBatteryStats.time_to_charge_minutes, Format.sec(stats.timeToChargeMinutes * 60));
        if (stats.hasTimeToEmptyMinutes())
          b.kv(M.grpc.DishBatteryStats.time_to_empty_minutes, Format.sec(stats.timeToEmptyMinutes * 60));
        if (stats.hasTemperatureC() && stats.temperatureC.isFinite)
          b.kv(M.grpc.DishBatteryStats.temperature_c, stats.temperatureC.toStringAsFixed(1));

        if (usbc.hasPowerW() && usbc.powerW.isFinite)
          b.kv(M.grpc.DishUsbcStats.power_w, usbc.powerW.toStringAsFixed(1),
              hint: M.grpc.DishUsbcStats.power_w__hint);
        if (usbc.hasMaxPowerW() && usbc.maxPowerW.isFinite)
          b.kv(M.grpc.DishUsbcStats.max_power_w, usbc.maxPowerW.toStringAsFixed(1),
              hint: M.grpc.DishUsbcStats.max_power_w__hint);
        if (usbc.sourceDetected)
          b.kv(M.grpc.DishUsbcStats.source_detected, true,
              hint: M.grpc.DishUsbcStats.source_detected__hint);
        if (usbc.sinkDetected)
          b.kv(M.grpc.DishUsbcStats.sink_detected, true,
              hint: M.grpc.DishUsbcStats.sink_detected__hint);

        if (b.widgets.length > 1)
          rows.addAll(b.widgets);
      }

      {
        var b = KVWidgetBuilder(context, theme);
        b.header(M.header.service);

        if (status.hasAccountShard() && status.accountShard != AccountShard.ACCOUNT_SHARD_UNKNOWN)
          b.kv(M.grpc.DishGetStatus.account_shard, status.accountShard);
        if (status.hasNatFlag() && status.natFlag != NatFlag.NAT_UNKNOWN)
          b.kv(M.grpc.DishGetStatus.nat_flag, status.natFlag);
        if (status.hasUserDebugModeEnabled() && status.userDebugModeEnabled)
          b.kv(M.grpc.DishGetStatus.user_debug_mode_enabled, true);
        if (status.hasTreatAsMetered() && status.treatAsMetered)
          b.kv(M.grpc.DishGetStatus.treat_as_metered, true);

        if (b.widgets.length > 1)
          rows.addAll(b.widgets);
      }

      final String hw = status.deviceInfo.hardwareVersion;

      if (status.hasDeviceInfo())
        rows.addAll(buildDeviceInfoWidget(context, theme, status.deviceInfo, apiVersion: widget.snap.dishApiVersion, opts: opts));

      Map<String, bool> features = widget.snap.dishFeatures ?? {};
      if (features.isNotEmpty){
        var b = KVWidgetBuilder(context, theme);
        b.header(M.header.features);

        for (var v in features.entries)
          b.kv(v.key.pascalCase, v.value);

        rows.addAll(b.widgets);
      }

      if (status.hasConfig()) {
        var b = KVWidgetBuilder(context, theme);
        var config = status.config;
        b.header(M.header.config);
        b.kv(M.grpc.DishConfig.snow_melt_mode, config.snowMeltMode,
          hint: Format.formatEnumHint(M.grpc.DishConfig.snow_melt_mode__hint, DishConfig_SnowMeltMode.values)
        );
        b.kv(M.grpc.DishConfig.location_request_mode,
            config.locationRequestMode,
            hint: M.grpc.DishConfig.location_request_mode__hint
        );
        b.kv(M.grpc.DishConfig.level_dish_mode, config.levelDishMode,
            hint: Format.formatEnumHint(M.grpc.DishConfig.level_dish_mode__hint, DishConfig_LevelDishMode.values)
        );

        if (!config.powerSaveMode)
          b.kv(M.grpc.DishConfig.power_save_mode, config.powerSaveMode, hint: M.grpc.DishConfig.power_save_mode__hint);
        else {
          var offset = LocalTime.midnight.addSeconds(DateTimeZone.local.getUtcOffset(Instant.now()).inSeconds);
          b.kv(
              M.grpc.DishConfig.power_save_mode,
              "${offset.addMinutes(config.powerSaveStartMinutes).toString("HH:mm")}"
              "-${offset.addMinutes(config.powerSaveStartMinutes+ config.powerSaveDurationMinutes).toString("HH:mm")}"
              " UTC${DateTimeZone.local.getUtcOffset(Instant.now()).toString("+HH:mm")}",
              hint: M.grpc.DishConfig.power_save_mode__hint);
        }

        if (config.hasSwupdateRebootHour() || config.applySwupdateRebootHour)
          b.kv(M.grpc.DishConfig.swupdate_reboot_hour, "${config.swupdateRebootHour.toString().padLeft(2, "0")}:00",
              hint: M.grpc.DishConfig.swupdate_reboot_hour__hint);

        String autoOff(bool enabled, int timeoutSeconds) =>
            enabled ? "${M.general.yes}, ${Format.sec(timeoutSeconds)}" : M.general.no;
        if (config.hasLossOfExtPowerAutoOffEnabled() || config.hasLossOfExtPowerAutoOffTimeoutSeconds())
          b.kv(M.grpc.DishConfig.loss_of_ext_power_auto_off,
              autoOff(config.lossOfExtPowerAutoOffEnabled, config.lossOfExtPowerAutoOffTimeoutSeconds),
              hint: M.grpc.DishConfig.loss_of_ext_power_auto_off__hint);
        if (config.hasNoBurstAutoOffEnabled() || config.hasNoBurstAutoOffTimeoutSeconds())
          b.kv(M.grpc.DishConfig.no_burst_auto_off,
              autoOff(config.noBurstAutoOffEnabled, config.noBurstAutoOffTimeoutSeconds),
              hint: M.grpc.DishConfig.no_burst_auto_off__hint);

        rows.addAll(b.widgets);
      }

      if (status.hasGpsStats()) {
        var b = KVWidgetBuilder(context, theme);
        b.header(M.header.gnss_stats);
        var stats = status.gpsStats;
        // if (stats.hasGpsValid())
        b.kv(M.grpc.DishGpsStats.gps_valid, stats.gpsValid, ok: stats.gpsValid,
            hint: M.grpc.DishGpsStats.gps_valid__hint);

        if (stats.hasGpsSats())
          b.kv(M.grpc.DishGpsStats.gps_sats, stats.gpsSats,
              hint: M.grpc.DishGpsStats.gps_sats__hint);
        if (stats.hasNoSatsAfterTtff())
          b.kv(M.grpc.DishGpsStats.no_sats_after_ttff, stats.noSatsAfterTtff,
              hint: M.grpc.DishGpsStats.no_sats_after_ttff__hint);
        if (stats.hasInhibitGps())
          b.kv(M.grpc.DishGpsStats.inhibit_gps, stats.inhibitGps,
              hint: M.grpc.DishGpsStats.inhibit_gps__hint);
        if (stats.hasPntFilterConvergenceState())
          b.kv(
            M.grpc.DishGpsStats.pnt_filter_convergence_state,
            stats.pntFilterConvergenceState,
            hint: Format.formatEnumHint(M.grpc.DishGpsStats.pnt_filter_convergence_state__hint, AttitudeEstimationState.values),
          );

        if (widget.snap.dishGetLocationStarlink!=null)
          location(b, "Starlink", widget.snap.dishGetLocationStarlink!, hide: opts.hideLocation);
        if (widget.snap.dishGetLocationGPS!=null)
          location(b, "GPS", widget.snap.dishGetLocationGPS!, hide: opts.hideLocation);

        if (b.widgets.length > 1) {
          rows.addAll(b.widgets);
        }
      }

      {
        var b = KVWidgetBuilder(context, theme);
        b.header(M.header.antenna);

        addSignalQualityRow(b, status);

        if (status.hasBoresightAzimuthDeg())
          b.kv(M.grpc.DishGetStatus.boresight_azimuth_deg, status.boresightAzimuthDeg.toStringAsFixed(2),
              hint: M.grpc.DishGetStatus.boresight_azimuth_deg__hint);

        if (status.hasBoresightElevationDeg())
          b.kv(M.grpc.DishGetStatus.boresight_elevation_deg, status.boresightElevationDeg.toStringAsFixed(2),
              hint: M.grpc.DishGetStatus.boresight_elevation_deg__hint);

        if (status.hasAlignmentStats()) {
          if (status.alignmentStats.hasDesiredBoresightAzimuthDeg())
            b.kv(M.grpc.AlignmentStats.desired_boresight_azimuth_deg, status.alignmentStats.desiredBoresightAzimuthDeg.toStringAsFixed(2),
                hint: M.grpc.AlignmentStats.desired_boresight_azimuth_deg__hint);

          if (status.alignmentStats.hasDesiredBoresightElevationDeg())
            b.kv(M.grpc.AlignmentStats.desired_boresight_elevation_deg, status.alignmentStats.desiredBoresightElevationDeg.toStringAsFixed(2),
                hint: M.grpc.AlignmentStats.desired_boresight_elevation_deg__hint);
        }

        // if (status.hasIsSnrAboveNoiseFloor())
        b.kv(M.grpc.DishGetStatus.is_snr_above_noise_floor, status.isSnrAboveNoiseFloor, ok:status.isSnrAboveNoiseFloor,
            hint: M.grpc.DishGetStatus.is_snr_above_noise_floor__hint);

        // if (status.hasIsSnrPersistentlyLow())
        b.kv(M.grpc.DishGetStatus.is_snr_persistently_low, status.isSnrPersistentlyLow,
            hint: M.grpc.DishGetStatus.is_snr_persistently_low__hint);


        if (b.widgets.length > 1) {
          rows.addAll(b.widgets);
        }
      }

      if (widget.showObstructionMap)
        rows.add(_buildObstructionMap());

      if (status.hasReadyStates()) {
        var b = KVWidgetBuilder(context, theme);
        b.header(M.header.ready_states);
        var states = status.readyStates;
        for (var e in (states.info_.byName).entries) {
          var key = e.key;
          var val = states.getField(e.value.tagNumber) ?? false;
          if (key=="cady" && !StarlinkModel.hasCady(hw))
            continue;
          var desc = R.i18n.map["grpc.DishReadyStates.$key"];
          if (desc!=null)
            desc = " ($desc)";
          b.kv("$key$desc", val, ok: val);
        }

        if (b.widgets.length > 1) {
          rows.addAll(b.widgets);
        }
      }

      if (status.hasInitializationDurationSeconds()) {
        var b = KVWidgetBuilder(context, theme);
        b.header(M.header.init_duration);

        var states = status.initializationDurationSeconds;
        Map<String, int> A = {};
        for (var e in (states.info_.byName).entries) {
          var val = states.getField(e.value.tagNumber);
          A["${e.key}"] = val ?? 0;
        }

        var sortedKeys = A.keys.toList();
        sortedKeys.sort((a, b) => Comparable.compare(A[a] ?? 0, A[b] ?? 0));

        for (var k in sortedKeys) {
          var title = R.i18n.map["grpc.DishInitDuration.$k"];
          var hint = R.i18n.map["grpc.DishInitDuration.${k}_hint"];

          b.kv("${title ?? k}", A[k], hint: hint);
        }
        if (b.widgets.length > 1) {
          rows.addAll(b.widgets);
        }
      }

      if (status.connectedRouters.isNotEmpty) {
        var b = KVWidgetBuilder(context, theme);
        b.header(M.header.connected_routers);
        for (var r in status.connectedRouters) {
          b.kv("", "$r");
        }

        if (b.widgets.length > 1) {
          rows.addAll(b.widgets);
        }
      }
    }
    return rows;
  }

  void location(KVWidgetBuilder b, String key, GetLocationResponse loc, {bool hide = false}) {
    if (loc.lla.lat.isNaN) {
      b.kv(key, "N/A");
      return;
    }
    var str = "lat ${loc.lla.lat.toStringAsFixed(4)} lon ${loc.lla.lon.toStringAsFixed(4)} alt ${loc.lla.alt.toStringAsFixed(0)}m";
    if (loc.source==PositionSource.STARLINK)
      str = "$str\nsigma ${loc.sigmaM.toStringAsFixed(1)}";

    if (loc.hasHorizontalSpeedMps())
      str = "$str\nspeed horizontal ${loc.horizontalSpeedMps.toStringAsFixed(1)}m/s";
    if (loc.hasVerticalSpeedMps())
      str = "$str\nspeed vertical ${loc.verticalSpeedMps.toStringAsFixed(1)}m/s";

    b.kv(key, str, hide: hide);
  }
}

class _GraphPoint {
  int t = 0;
  double value = 0;
  _GraphPoint(this.t, this.value);
}

Widget buildGraph(String name, String unit, int current, int ts, List<double> data){
  if (data.length<=current%900)
    return Container();
  
  data = data.sublist(current%900)+data.sublist(0, current%900);
  var A = [];
  A.addAll(data);
  A.sort();
  double max = A[A.length*95~/100]*1.2;

  return SizedBox(
    height: 120,
    child: SfCartesianChart(
        title: ChartTitle(text: "$name, ${data.last.toStringAsFixed(2)} $unit", textStyle: TextStyle(fontSize: 10)),
        // Sample i of the rotated buffer is ts - (n - 1 - i) seconds, on the time axis of the signal quality graph.
        primaryXAxis: DateTimeAxis(
          minimum: DateTime.fromMillisecondsSinceEpoch(ts - data.length*1000),
          maximum: DateTime.fromMillisecondsSinceEpoch(ts),
          dateFormat: DateFormat("HH:mm:ss"),
        ),
        primaryYAxis: NumericAxis(minimum: 0, maximum: max),
        enableAxisAnimation: false,
        // crosshairBehavior: CrosshairBehavior(
        //   enable: true,
        //   activationMode: ActivationMode.singleTap,
        //   shouldAlwaysShow: true,
        //
        // ),
        trackballBehavior: TrackballBehavior(
          enable: true,
          shouldAlwaysShow: true,
          activationMode: ActivationMode.singleTap
        ),
        series: <CartesianSeries>[
          LineSeries<_GraphPoint, DateTime>(
              dataSource:  <_GraphPoint>[
                for (var i=0; i<data.length; ++i)
                  _GraphPoint(i, data[i]),
              ],
              animationDuration: 0,
              // xValueMapper: (_GraphPoint pt, _) => "${data.length-pt.t}",
              xValueMapper: (_GraphPoint pt, _) => DateTime.fromMillisecondsSinceEpoch(historySampleTimeMs(ts, data.length, pt.t)),
              yValueMapper: (_GraphPoint pt, _) => pt.value
          )
        ]
    ),
  );
}
