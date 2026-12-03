// GENERATED FILE, do not edit!
// ignore_for_file: annotate_overrides, non_constant_identifier_names, prefer_single_quotes, unused_element, unused_field
import 'package:i18n/i18n.dart' as i18n;

String get _languageCode => 'en';
String _plural(
  int count, {
  String? zero,
  String? one,
  String? two,
  String? few,
  String? many,
  String? other,
}) => i18n.plural(
  count,
  _languageCode,
  zero: zero,
  one: one,
  two: two,
  few: few,
  many: many,
  other: other,
);
String _ordinal(
  int count, {
  String? zero,
  String? one,
  String? two,
  String? few,
  String? many,
  String? other,
}) => i18n.ordinal(
  count,
  _languageCode,
  zero: zero,
  one: one,
  two: two,
  few: few,
  many: many,
  other: other,
);
String _cardinal(
  int count, {
  String? zero,
  String? one,
  String? two,
  String? few,
  String? many,
  String? other,
}) => i18n.cardinal(
  count,
  _languageCode,
  zero: zero,
  one: one,
  two: two,
  few: few,
  many: many,
  other: other,
);

class Messages {
  const Messages();
  String get locale => "en";
  String get languageCode => "en";
  GeneralMessages get general => GeneralMessages(this);
  RecentMessages get recent => RecentMessages(this);
  MyMessages get my => MyMessages(this);
  AboutMessages get about => AboutMessages(this);
  SettingsMessages get settings => SettingsMessages(this);
  ValkyrieMessages get valkyrie => ValkyrieMessages(this);
  WifiMessages get wifi => WifiMessages(this);
  LiveMessages get live => LiveMessages(this);
  HeaderMessages get header => HeaderMessages(this);
  TabsMessages get tabs => TabsMessages(this);
  OnlineMessages get online => OnlineMessages(this);
  GrpcMessages get grpc => GrpcMessages(this);
  ObstructionsMessages get obstructions => ObstructionsMessages(this);
  SharingMessages get sharing => SharingMessages(this);
  DishAlertsMessages get dishAlerts => DishAlertsMessages(this);
  RouterAlertsMessages get routerAlerts => RouterAlertsMessages(this);
  EventsMessages get events => EventsMessages(this);
}

class GeneralMessages {
  final Messages _parent;
  const GeneralMessages(this._parent);

  /// ```dart
  /// "English"
  /// ```
  String get lang => """English""";

  /// ```dart
  /// "StarDebug"
  /// ```
  String get app_name => """StarDebug""";

  /// ```dart
  /// "Language"
  /// ```
  String get language => """Language""";

  /// ```dart
  /// "Close"
  /// ```
  String get close => """Close""";

  /// ```dart
  /// "Cancel"
  /// ```
  String get cancel => """Cancel""";

  /// ```dart
  /// "Next"
  /// ```
  String get next => """Next""";

  /// ```dart
  /// "Back"
  /// ```
  String get back => """Back""";

  /// ```dart
  /// "Save"
  /// ```
  String get save => """Save""";

  /// ```dart
  /// "No changes"
  /// ```
  String get no_changes => """No changes""";

  /// ```dart
  /// "Try again"
  /// ```
  String get try_again => """Try again""";

  /// ```dart
  /// "Loading ..."
  /// ```
  String get loading => """Loading ...""";

  /// ```dart
  /// "Loading error occurred"
  /// ```
  String get loading_error => """Loading error occurred""";

  /// ```dart
  /// "Error occurred"
  /// ```
  String get error_occured => """Error occurred""";

  /// ```dart
  /// "Refresh"
  /// ```
  String get refresh => """Refresh""";

  /// ```dart
  /// "Copied to clipboard"
  /// ```
  String get copied_to_clipboard => """Copied to clipboard""";

  /// ```dart
  /// "Confirm"
  /// ```
  String get confirm => """Confirm""";

  /// ```dart
  /// "Reject"
  /// ```
  String get reject => """Reject""";

  /// ```dart
  /// "No items"
  /// ```
  String get no_items => """No items""";

  /// ```dart
  /// "Got it"
  /// ```
  String get got_it => """Got it""";

  /// ```dart
  /// "OK"
  /// ```
  String get ok => """OK""";

  /// ```dart
  /// "Select language"
  /// ```
  String get select_lang => """Select language""";

  /// ```dart
  /// "Change language"
  /// ```
  String get change_language => """Change language""";

  /// ```dart
  /// "Dish"
  /// ```
  String get dish => """Dish""";

  /// ```dart
  /// "Router"
  /// ```
  String get router => """Router""";

  /// ```dart
  /// "Security"
  /// ```
  String get security => """Security""";

  /// ```dart
  /// "Device App"
  /// ```
  String get device_app => """Device App""";

  /// ```dart
  /// "Open JSON file"
  /// ```
  String get open_json_file => """Open JSON file""";

  /// ```dart
  /// "Open JSON from the clipboard"
  /// ```
  String get open_clipboard => """Open JSON from the clipboard""";

  /// ```dart
  /// "Debug Data Viewer"
  /// ```
  String get debug_data_viewer => """Debug Data Viewer""";

  /// ```dart
  /// "No data found"
  /// ```
  String get no_data_found => """No data found""";

  /// ```dart
  /// "Dark mode"
  /// ```
  String get dark_mode => """Dark mode""";

  /// ```dart
  /// "Online"
  /// ```
  String get online => """Online""";

  /// ```dart
  /// "Version"
  /// ```
  String get version => """Version""";

  /// ```dart
  /// "Charts"
  /// ```
  String get charts => """Charts""";

  /// ```dart
  /// "Save debug data"
  /// ```
  String get save_debug_data => """Save debug data""";

  /// ```dart
  /// "To clipboard"
  /// ```
  String get to_clipboard => """To clipboard""";

  /// ```dart
  /// "To file"
  /// ```
  String get to_file => """To file""";

  /// ```dart
  /// "Save as"
  /// ```
  String get save_as => """Save as""";

  /// ```dart
  /// "Share"
  /// ```
  String get share => """Share""";

  /// ```dart
  /// "View in the app"
  /// ```
  String get view_in_app => """View in the app""";

  /// ```dart
  /// "Reboot"
  /// ```
  String get reboot => """Reboot""";

  /// ```dart
  /// "Stow"
  /// ```
  String get stow => """Stow""";

  /// ```dart
  /// "Unstow"
  /// ```
  String get unstow => """Unstow""";

  /// ```dart
  /// "Inhibit GPS"
  /// ```
  String get inhibit_gps => """Inhibit GPS""";

  /// ```dart
  /// "Uninhibit GPS"
  /// ```
  String get uninhibit_gps => """Uninhibit GPS""";

  /// ```dart
  /// "Dump created time"
  /// ```
  String get dump_created_time => """Dump created time""";

  /// ```dart
  /// "No alerts"
  /// ```
  String get no_alerts => """No alerts""";

  /// ```dart
  /// "Confirmation"
  /// ```
  String get confirmation => """Confirmation""";

  /// ```dart
  /// "Just now"
  /// ```
  String get just_now => """Just now""";

  /// ```dart
  /// "${t}m ago"
  /// ```
  String x_min_ago(t) => """${t}m ago""";

  /// ```dart
  /// "${t}h ago"
  /// ```
  String x_hours_ago(t) => """${t}h ago""";

  /// ```dart
  /// "${t}d ago"
  /// ```
  String x_days_ago(t) => """${t}d ago""";

  /// ```dart
  /// "Should not be empty"
  /// ```
  String get should_not_be_empty => """Should not be empty""";

  /// ```dart
  /// "yes"
  /// ```
  String get yes => """yes""";

  /// ```dart
  /// "no"
  /// ```
  String get no => """no""";

  /// ```dart
  /// "not specified"
  /// ```
  String get not_specified => """not specified""";
}

class RecentMessages {
  final Messages _parent;
  const RecentMessages(this._parent);

  /// ```dart
  /// "Search"
  /// ```
  String get search => """Search""";

  /// ```dart
  /// "No options to show"
  /// ```
  String get no_options => """No options to show""";
}

class MyMessages {
  final Messages _parent;
  const MyMessages(this._parent);

  /// ```dart
  /// "My Starlinks"
  /// ```
  String get my_starlinks => """My Starlinks""";

  /// ```dart
  /// "Snapshots"
  /// ```
  String get snapshots => """Snapshots""";

  /// ```dart
  /// "Do you want to delete snapshot of dish $id for $ts?"
  /// ```
  String delete_snapshot_prompt(id, ts) =>
      """Do you want to delete snapshot of dish $id for $ts?""";

  /// ```dart
  /// "Do you want to delete ALL snapshots of dish $id but last?"
  /// ```
  String delete_all_snapshots_but_last_prompt(id) =>
      """Do you want to delete ALL snapshots of dish $id but last?""";

  /// ```dart
  /// "Do you want to delete dish $id?"
  /// ```
  String delete_dish_prompt(id) => """Do you want to delete dish $id?""";

  /// ```dart
  /// "Do you want to delete data for ALL dishes?"
  /// ```
  String get delete_all_dished_prompt =>
      """Do you want to delete data for ALL dishes?""";
}

class AboutMessages {
  final Messages _parent;
  const AboutMessages(this._parent);

  /// ```dart
  /// "About"
  /// ```
  String get about => """About""";

  /// ```dart
  /// "About Narodnyi Starlink"
  /// ```
  String get about_starlink_for_ukraine => """About Narodnyi Starlink""";

  /// ```dart
  /// "Narodnyi Starlink"
  /// ```
  String get starlink_for_ukraine => """Narodnyi Starlink""";

  /// ```dart
  /// "Narodnyi Starlink on Facebook"
  /// ```
  String get starlink_for_ukraine_in_fb => """Narodnyi Starlink on Facebook""";

  /// ```dart
  /// """
  /// This application was created as part of the volunteer initiative "**Narodnyi Starlink**" for the needs
  /// of people who care about the availability of communications even in the places where
  /// the russian aggressor is trying to turn cities into ashes.
  /// """
  /// ```
  String get about_text => """This application was created as part of the volunteer initiative "**Narodnyi Starlink**" for the needs 
of people who care about the availability of communications even in the places where 
the russian aggressor is trying to turn cities into ashes.
""";

  /// ```dart
  /// "Project on GitHub"
  /// ```
  String get project_on_github => """Project on GitHub""";
}

class SettingsMessages {
  final Messages _parent;
  const SettingsMessages(this._parent);

  /// ```dart
  /// "Settings"
  /// ```
  String get settings => """Settings""";

  /// ```dart
  /// "Autostore snapshots"
  /// ```
  String get auto_store_dish_log => """Autostore snapshots""";

  /// ```dart
  /// "Store snapshots automatically from Starlink Live in My Starlinks"
  /// ```
  String get auto_store_dish_log_sub =>
      """Store snapshots automatically from Starlink Live in My Starlinks""";
}

class ValkyrieMessages {
  final Messages _parent;
  const ValkyrieMessages(this._parent);

  /// ```dart
  /// "Valkyrie Check"
  /// ```
  String get valkyrie_check => """Valkyrie Check""";

  /// ```dart
  /// "Checks whether router BSSID (wireless MAC address) is found in databases from Valkyrie."
  /// ```
  String get valkyrie_check_sub =>
      """Checks whether router BSSID (wireless MAC address) is found in databases from Valkyrie.""";

  /// ```dart
  /// "Found"
  /// ```
  String get found => """Found""";

  /// ```dart
  /// "Not found"
  /// ```
  String get not_found => """Not found""";

  /// ```dart
  /// """
  /// Checks whether the router BSSID (wireless MAC address) is in the Valkyrie databases.
  ///
  ///   - **Found** - the router's location may be visible online.
  ///   - **Not found** - not in the database, at least not yet.
  ///
  /// A known BSSID can reveal where connected devices are, and the route of a moving router.
  /// For security-critical use, change it regularly: since about January 2023, a factory reset
  /// gives the router a new random BSSID.
  /// """
  /// ```
  String get hint => """Checks whether the router BSSID (wireless MAC address) is in the Valkyrie databases.

  - **Found** - the router's location may be visible online.
  - **Not found** - not in the database, at least not yet.

A known BSSID can reveal where connected devices are, and the route of a moving router.
For security-critical use, change it regularly: since about January 2023, a factory reset
gives the router a new random BSSID.
""";
}

class WifiMessages {
  final Messages _parent;
  const WifiMessages(this._parent);

  /// ```dart
  /// "Setup"
  /// ```
  String get setup => """Setup""";

  /// ```dart
  /// "Set up Wi-Fi"
  /// ```
  String get setup_wifi => """Set up Wi-Fi""";

  /// ```dart
  /// "Network name"
  /// ```
  String get network_name => """Network name""";

  /// ```dart
  /// "Network password"
  /// ```
  String get password => """Network password""";

  /// ```dart
  /// "Skip"
  /// ```
  String get skip => """Skip""";

  /// ```dart
  /// "Apply"
  /// ```
  String get apply => """Apply""";

  /// ```dart
  /// "Bypass"
  /// ```
  String get bypass => """Bypass""";

  /// ```dart
  /// "Set up SSID and password"
  /// ```
  String get setup_ssid_and_password => """Set up SSID and password""";

  /// ```dart
  /// "STARLINK/no password"
  /// ```
  String get keep_default_wifi_settings => """STARLINK/no password""";

  /// ```dart
  /// "Enable bypass mode"
  /// ```
  String get enable_bypass_mode => """Enable bypass mode""";

  /// ```dart
  /// "You have selected network name "$ssid" and password "$pass". Confirm?"
  /// ```
  String setup_ssid_pass(ssid, pass) =>
      """You have selected network name "$ssid" and password "$pass". Confirm?""";

  /// ```dart
  /// "You have selected to leave the default network name "STARLINK" and no password. Confirm?"
  /// ```
  String get setup_default =>
      """You have selected to leave the default network name "STARLINK" and no password. Confirm?""";

  /// ```dart
  /// "You have selected to enable bypass mode. The router will not be accessible in this mode until a factory reset. Confirm?"
  /// ```
  String get setup_bypass =>
      """You have selected to enable bypass mode. The router will not be accessible in this mode until a factory reset. Confirm?""";

  /// ```dart
  /// "8 chars or more"
  /// ```
  String get more_8_chars => """8 chars or more""";
}

class LiveMessages {
  final Messages _parent;
  const LiveMessages(this._parent);

  /// ```dart
  /// "Starlink Live"
  /// ```
  String get starlink_live => """Starlink Live""";

  /// ```dart
  /// "Check update"
  /// ```
  String get check_update => """Check update""";

  /// ```dart
  /// "Outages"
  /// ```
  String get outages => """Outages""";

  /// ```dart
  /// "Event log"
  /// ```
  String get event_logs => """Event log""";

  /// ```dart
  /// "... $n records before ..."
  /// ```
  String n_records_before(n) => """... $n records before ...""";

  /// ```dart
  /// "Device ID"
  /// ```
  String get event_device_id => """Device ID""";

  /// ```dart
  /// "Band"
  /// ```
  String get event_band => """Band""";

  /// ```dart
  /// "Repeater ID"
  /// ```
  String get event_repeater_id => """Repeater ID""";

  /// ```dart
  /// "Repeater IDs"
  /// ```
  String get event_repeater_ids => """Repeater IDs""";

  /// ```dart
  /// "Change"
  /// ```
  String get event_change => """Change""";

  /// ```dart
  /// "Overlapping networks"
  /// ```
  String get event_overlapping_bss => """Overlapping networks""";

  /// ```dart
  /// "Status"
  /// ```
  String get status => """Status""";

  /// ```dart
  /// "connecting"
  /// ```
  String get connecting => """connecting""";

  /// ```dart
  /// "full in $t"
  /// ```
  String battery_full_in(t) => """full in $t""";

  /// ```dart
  /// "$t left"
  /// ```
  String battery_time_left(t) => """$t left""";

  /// ```dart
  /// "Open signal quality details"
  /// ```
  String get signal_quality_details => """Open signal quality details""";
}

class HeaderMessages {
  final Messages _parent;
  const HeaderMessages(this._parent);

  /// ```dart
  /// "General"
  /// ```
  String get general => """General""";

  /// ```dart
  /// "Signal"
  /// ```
  String get signal => """Signal""";

  /// ```dart
  /// "Network"
  /// ```
  String get network => """Network""";

  /// ```dart
  /// "Alerts"
  /// ```
  String get alerts => """Alerts""";

  /// ```dart
  /// "Device info"
  /// ```
  String get device_info => """Device info""";

  /// ```dart
  /// "Config"
  /// ```
  String get config => """Config""";

  /// ```dart
  /// "GNSS stats"
  /// ```
  String get gnss_stats => """GNSS stats""";

  /// ```dart
  /// "Antenna"
  /// ```
  String get antenna => """Antenna""";

  /// ```dart
  /// "Ready states"
  /// ```
  String get ready_states => """Ready states""";

  /// ```dart
  /// "Initialization duration (sec)"
  /// ```
  String get init_duration => """Initialization duration (sec)""";

  /// ```dart
  /// "Networks"
  /// ```
  String get networks => """Networks""";

  /// ```dart
  /// "Boot"
  /// ```
  String get boot => """Boot""";

  /// ```dart
  /// "Client"
  /// ```
  String get client => """Client""";

  /// ```dart
  /// "Features"
  /// ```
  String get features => """Features""";

  /// ```dart
  /// "Connected routers"
  /// ```
  String get connected_routers => """Connected routers""";

  /// ```dart
  /// "Actions"
  /// ```
  String get actions => """Actions""";

  /// ```dart
  /// "Power"
  /// ```
  String get power => """Power""";

  /// ```dart
  /// "Service"
  /// ```
  String get service => """Service""";
}

class TabsMessages {
  final Messages _parent;
  const TabsMessages(this._parent);
  AppTabsMessages get app => AppTabsMessages(this);
}

class AppTabsMessages {
  final TabsMessages _parent;
  const AppTabsMessages(this._parent);

  /// ```dart
  /// "Unknown"
  /// ```
  String get unknown => """Unknown""";

  /// ```dart
  /// "App version"
  /// ```
  String get app_version => """App version""";

  /// ```dart
  /// "App environment"
  /// ```
  String get app_environment => """App environment""";

  /// ```dart
  /// "App build"
  /// ```
  String get app_build => """App build""";

  /// ```dart
  /// "App hash"
  /// ```
  String get app_hash => """App hash""";

  /// ```dart
  /// "App timestamp"
  /// ```
  String get app_timestamp => """App timestamp""";

  /// ```dart
  /// "Platform OS"
  /// ```
  String get platform_os => """Platform OS""";

  /// ```dart
  /// "Platform OS version"
  /// ```
  String get platform_os_version => """Platform OS version""";

  /// ```dart
  /// "Device"
  /// ```
  String get device => """Device""";

  /// ```dart
  /// "Device model"
  /// ```
  String get device_model => """Device model""";

  /// ```dart
  /// "Device id"
  /// ```
  String get device_id => """Device id""";

  /// ```dart
  /// "Device timestamp"
  /// ```
  String get device_timestamp => """Device timestamp""";

  /// ```dart
  /// "Device uptime"
  /// ```
  String get device_uptime => """Device uptime""";

  /// ```dart
  /// "Wi-Fi IP address"
  /// ```
  String get wifi_ip_address => """Wi-Fi IP address""";

  /// ```dart
  /// "Local connection type"
  /// ```
  String get local_connection_type => """Local connection type""";

  /// ```dart
  /// "Local connection speed"
  /// ```
  String get local_connection_speed => """Local connection speed""";

  /// ```dart
  /// "Is VPN"
  /// ```
  String get is_vpn => """Is VPN""";

  /// ```dart
  /// "Is connected"
  /// ```
  String get is_connected => """Is connected""";

  /// ```dart
  /// "Internet available"
  /// ```
  String get internet_available => """Internet available""";

  /// ```dart
  /// "Connected via Starlink"
  /// ```
  String get connected_via_starlink => """Connected via Starlink""";

  /// ```dart
  /// "Starlink router bypass mode"
  /// ```
  String get starlink_router_bypass_mode => """Starlink router bypass mode""";

  /// ```dart
  /// "Local IP address"
  /// ```
  String get local_ip_address => """Local IP address""";

  /// ```dart
  /// "Gateway IP address"
  /// ```
  String get gateway_ip_address => """Gateway IP address""";

  /// ```dart
  /// "Public IP address"
  /// ```
  String get public_ip_address => """Public IP address""";

  /// ```dart
  /// "Wi-Fi SSID"
  /// ```
  String get wifi_ssid => """Wi-Fi SSID""";

  /// ```dart
  /// "Wi-Fi BSSID"
  /// ```
  String get wifi_bssid => """Wi-Fi BSSID""";

  /// ```dart
  /// "Wi-Fi frequency"
  /// ```
  String get wifi_frequency => """Wi-Fi frequency""";

  /// ```dart
  /// "Wi-Fi signal strength"
  /// ```
  String get wifi_signal_strength => """Wi-Fi signal strength""";

  /// ```dart
  /// "Sensors"
  /// ```
  String get sensors => """Sensors""";

  /// ```dart
  /// "Available"
  /// ```
  String get available => """Available""";

  /// ```dart
  /// "Active"
  /// ```
  String get active => """Active""";
}

class OnlineMessages {
  final Messages _parent;
  const OnlineMessages(this._parent);

  /// ```dart
  /// "Internet"
  /// ```
  String get internet => """Internet""";

  /// ```dart
  /// "Starlink Internet"
  /// ```
  String get starlink_internet => """Starlink Internet""";
}

class GrpcMessages {
  final Messages _parent;
  const GrpcMessages(this._parent);
  DeviceInfoGrpcMessages get DeviceInfo => DeviceInfoGrpcMessages(this);
  BootInfoGrpcMessages get BootInfo => BootInfoGrpcMessages(this);
  DishOutageGrpcMessages get DishOutage => DishOutageGrpcMessages(this);
  DishGpsStatsGrpcMessages get DishGpsStats => DishGpsStatsGrpcMessages(this);
  DishBatteryStatsGrpcMessages get DishBatteryStats =>
      DishBatteryStatsGrpcMessages(this);
  DishUsbcStatsGrpcMessages get DishUsbcStats =>
      DishUsbcStatsGrpcMessages(this);
  DishReadyStatesGrpcMessages get DishReadyStates =>
      DishReadyStatesGrpcMessages(this);
  DishInitDurationGrpcMessages get DishInitDuration =>
      DishInitDurationGrpcMessages(this);
  DishConfigGrpcMessages get DishConfig => DishConfigGrpcMessages(this);
  DishObstructionStatsGrpcMessages get DishObstructionStats =>
      DishObstructionStatsGrpcMessages(this);
  DishGetStatusGrpcMessages get DishGetStatus =>
      DishGetStatusGrpcMessages(this);
  AlignmentStatsGrpcMessages get AlignmentStats =>
      AlignmentStatsGrpcMessages(this);
  ClientNameGrpcMessages get ClientName => ClientNameGrpcMessages(this);
  NetworkGrpcMessages get Network => NetworkGrpcMessages(this);
  BasicServiceSetGrpcMessages get BasicServiceSet =>
      BasicServiceSetGrpcMessages(this);
  WifiConfigGrpcMessages get WifiConfig => WifiConfigGrpcMessages(this);
  PingMetricsGrpcMessages get PingMetrics => PingMetricsGrpcMessages(this);
  RxTxStatsGrpcMessages get RxTxStats => RxTxStatsGrpcMessages(this);
  WifiClientGrpcMessages get WifiClient => WifiClientGrpcMessages(this);
  WifiGetStatusGrpcMessages get WifiGetStatus =>
      WifiGetStatusGrpcMessages(this);
}

class DeviceInfoGrpcMessages {
  final GrpcMessages _parent;
  const DeviceInfoGrpcMessages(this._parent);

  /// ```dart
  /// "Id"
  /// ```
  String get id => """Id""";

  /// ```dart
  /// "Hardware revision"
  /// ```
  String get hardware_version => """Hardware revision""";

  /// ```dart
  /// "Software version"
  /// ```
  String get software_version => """Software version""";

  /// ```dart
  /// "Country code"
  /// ```
  String get country_code => """Country code""";

  /// ```dart
  /// "UTC offset, s"
  /// ```
  String get utc_offset_s => """UTC offset, s""";

  /// ```dart
  /// "Software partitions equal"
  /// ```
  String get software_partitions_equal => """Software partitions equal""";

  /// ```dart
  /// "Development hardware"
  /// ```
  String get is_dev => """Development hardware""";

  /// ```dart
  /// "Boot count"
  /// ```
  String get bootcount => """Boot count""";

  /// ```dart
  /// "Anti-Rollback version"
  /// ```
  String get anti_rollback_version => """Anti-Rollback version""";

  /// ```dart
  /// "is_hitl"
  /// ```
  String get is_hitl => """is_hitl""";

  /// ```dart
  /// "Software version (manufactured)"
  /// ```
  String get manufactured_version => """Software version (manufactured)""";

  /// ```dart
  /// "Generation number"
  /// ```
  String get generation_number => """Generation number""";

  /// ```dart
  /// "Built-in router"
  /// ```
  String get dish_cohoused => """Built-in router""";

  /// ```dart
  /// "Build date"
  /// ```
  String get x_build_date => """Build date""";

  /// ```dart
  /// "Timezone"
  /// ```
  String get x_timezone => """Timezone""";
}

class BootInfoGrpcMessages {
  final GrpcMessages _parent;
  const BootInfoGrpcMessages(this._parent);

  /// ```dart
  /// "Last reason"
  /// ```
  String get last_reason => """Last reason""";

  /// ```dart
  /// """
  /// The possible options are:
  ///
  /// - **UNKNOWN**
  /// - **FORGOTTEN** - Boot reason was not recorded.
  /// - **POWER_CYCLE** - Device was power cycled.
  /// - **COMMAND** - Reboot was commanded.
  /// - **SOFTWARE_UPDATE** - Reboot after a software update.
  /// - **CONFIG_UPDATE** - Reboot after a configuration update.
  /// - **UPTIME_FDIR** - Reboot triggered by uptime fault detection.
  /// - **REPEATER_FDIR** - Reboot triggered by repeater fault detection.
  /// - **AVIATION_ETH_WAN_FDIR** - Reboot triggered by aviation Ethernet WAN fault detection.
  /// - **KERNEL_PANIC** - Reboot due to a kernel panic.
  /// - **MCU_BRINGUP_FAILED_FDIR** - Reboot because MCU bringup failed.
  /// - **AVIATION_OUTAGE_FDIR** - Reboot triggered by aviation outage fault detection.
  /// - **SOFTWARE_WATCHDOG** - Reboot triggered by software watchdog.
  /// - **INTENTIONAL_KERNEL_PANIC** - Intentional kernel panic for diagnostics.
  /// - **HARDWARE_WATCHDOG** - Reboot triggered by hardware watchdog.
  /// - **REPEATER_UNTRUSTED_FDIR** - Reboot triggered by untrusted repeater fault detection.
  /// """
  /// ```
  String get last_reason__hint => """The possible options are:

- **UNKNOWN**
- **FORGOTTEN** - Boot reason was not recorded.
- **POWER_CYCLE** - Device was power cycled.
- **COMMAND** - Reboot was commanded.
- **SOFTWARE_UPDATE** - Reboot after a software update.
- **CONFIG_UPDATE** - Reboot after a configuration update.
- **UPTIME_FDIR** - Reboot triggered by uptime fault detection.
- **REPEATER_FDIR** - Reboot triggered by repeater fault detection.
- **AVIATION_ETH_WAN_FDIR** - Reboot triggered by aviation Ethernet WAN fault detection.
- **KERNEL_PANIC** - Reboot due to a kernel panic.
- **MCU_BRINGUP_FAILED_FDIR** - Reboot because MCU bringup failed.
- **AVIATION_OUTAGE_FDIR** - Reboot triggered by aviation outage fault detection.
- **SOFTWARE_WATCHDOG** - Reboot triggered by software watchdog.
- **INTENTIONAL_KERNEL_PANIC** - Intentional kernel panic for diagnostics.
- **HARDWARE_WATCHDOG** - Reboot triggered by hardware watchdog.
- **REPEATER_UNTRUSTED_FDIR** - Reboot triggered by untrusted repeater fault detection.
""";

  /// ```dart
  /// "$reason, times"
  /// ```
  String reason_count(reason) => """$reason, times""";
}

class DishOutageGrpcMessages {
  final GrpcMessages _parent;
  const DishOutageGrpcMessages(this._parent);

  /// ```dart
  /// "Cause"
  /// ```
  String get cause => """Cause""";

  /// ```dart
  /// """
  /// The reason why the dish is offline. The possible options are:
  ///
  /// - **UNKNOWN**
  /// - **BOOTING** - Dish is trying to initialize a satellite connection.
  ///   Should not hang in this state for too long. Most of the time, it is waiting for GPS.
  /// - **STOWED** - The dish is stowed to be packaged for storage.
  /// - **THERMAL_SHUTDOWN** - Dish is overheated. Waiting to cool down.
  /// - **NO_SCHEDULE** - The dish took longer than expected to get its configuration from the
  ///   Starlink network.
  /// - **NO_SATS** - No Starlink satellites were available to communicate with.
  /// - **OBSTRUCTED** - Too many obstructions. The dish needs a clear view of the sky: a 110° cone
  ///   around where it points (140° for High Performance dishes).
  /// - **NO_DOWNLINK** - No downlink from satellites is established.
  /// - **NO_PINGS** - The dish is not receiving any pings from the network.
  /// - **ACTUATOR_ACTIVITY** - The dish actuators are moving (tilting or rotating).
  /// - **CABLE_TEST** - The dish is performing a cable diagnostics test.
  /// - **SLEEPING** - The dish is in power save (sleep) mode.
  /// - **SKY_SEARCH** - The dish is searching the sky for satellites.
  /// - **INHIBIT_RF** - The dish radio (phased array) was disabled manually, e.g. with Inhibit RF.
  /// """
  /// ```
  String get cause__hint =>
      """The reason why the dish is offline. The possible options are:

- **UNKNOWN**
- **BOOTING** - Dish is trying to initialize a satellite connection.
  Should not hang in this state for too long. Most of the time, it is waiting for GPS.
- **STOWED** - The dish is stowed to be packaged for storage.
- **THERMAL_SHUTDOWN** - Dish is overheated. Waiting to cool down.
- **NO_SCHEDULE** - The dish took longer than expected to get its configuration from the
  Starlink network.
- **NO_SATS** - No Starlink satellites were available to communicate with.
- **OBSTRUCTED** - Too many obstructions. The dish needs a clear view of the sky: a 110° cone
  around where it points (140° for High Performance dishes).
- **NO_DOWNLINK** - No downlink from satellites is established.
- **NO_PINGS** - The dish is not receiving any pings from the network.
- **ACTUATOR_ACTIVITY** - The dish actuators are moving (tilting or rotating).
- **CABLE_TEST** - The dish is performing a cable diagnostics test.
- **SLEEPING** - The dish is in power save (sleep) mode.
- **SKY_SEARCH** - The dish is searching the sky for satellites.
- **INHIBIT_RF** - The dish radio (phased array) was disabled manually, e.g. with Inhibit RF.
""";

  /// ```dart
  /// "Start timestamp, ns"
  /// ```
  String get start_timestamp_ns => """Start timestamp, ns""";

  /// ```dart
  /// "Duration, ns"
  /// ```
  String get duration_ns => """Duration, ns""";

  /// ```dart
  /// "Did switch"
  /// ```
  String get did_switch => """Did switch""";
}

class DishGpsStatsGrpcMessages {
  final GrpcMessages _parent;
  const DishGpsStatsGrpcMessages(this._parent);

  /// ```dart
  /// "GPS valid"
  /// ```
  String get gps_valid => """GPS valid""";

  /// ```dart
  /// "Whether the dish has acquired a valid GPS fix."
  /// ```
  String get gps_valid__hint =>
      """Whether the dish has acquired a valid GPS fix.""";

  /// ```dart
  /// "GPS satellites"
  /// ```
  String get gps_sats => """GPS satellites""";

  /// ```dart
  /// "Number of GPS satellites currently visible to the dish."
  /// ```
  String get gps_sats__hint =>
      """Number of GPS satellites currently visible to the dish.""";

  /// ```dart
  /// "No GPS satellites after a first fix"
  /// ```
  String get no_sats_after_ttff => """No GPS satellites after a first fix""";

  /// ```dart
  /// "Whether GPS satellite visibility was lost after Time To First Fix (TTFF). May indicate GPS antenna issues."
  /// ```
  String get no_sats_after_ttff__hint =>
      """Whether GPS satellite visibility was lost after Time To First Fix (TTFF). May indicate GPS antenna issues.""";

  /// ```dart
  /// "GPS inhibited"
  /// ```
  String get inhibit_gps => """GPS inhibited""";

  /// ```dart
  /// "The dish ignores its own GPS and uses another location source."
  /// ```
  String get inhibit_gps__hint =>
      """The dish ignores its own GPS and uses another location source.""";

  /// ```dart
  /// "Position filter state"
  /// ```
  String get pnt_filter_convergence_state => """Position filter state""";

  /// ```dart
  /// """
  /// State of the dish's position, navigation and timing (PNT) filter. The possible options are:
  ///
  /// - **FILTER_RESET** - The filter was reset and is not estimating yet.
  /// - **FILTER_UNCONVERGED** - Running, but not converged yet.
  /// - **FILTER_CONVERGED** - Converged; the estimate is stable.
  /// - **FILTER_FAULTED** - The filter has faulted.
  /// - **FILTER_INVALID** - The state is invalid.
  /// """
  /// ```
  String get pnt_filter_convergence_state__hint => """State of the dish's position, navigation and timing (PNT) filter. The possible options are:

- **FILTER_RESET** - The filter was reset and is not estimating yet.
- **FILTER_UNCONVERGED** - Running, but not converged yet.
- **FILTER_CONVERGED** - Converged; the estimate is stable.
- **FILTER_FAULTED** - The filter has faulted.
- **FILTER_INVALID** - The state is invalid.
""";
}

class DishBatteryStatsGrpcMessages {
  final GrpcMessages _parent;
  const DishBatteryStatsGrpcMessages(this._parent);

  /// ```dart
  /// "Battery charge"
  /// ```
  String get state_of_charge => """Battery charge""";

  /// ```dart
  /// "Charging"
  /// ```
  String get is_charging => """Charging""";

  /// ```dart
  /// "Power source"
  /// ```
  String get power_source => """Power source""";

  /// ```dart
  /// """
  /// The possible options are:
  ///
  /// - **usbc** - The dish is powered through its USB-C port.
  /// - **battery** - The dish is running on its battery.
  /// - **usbc_and_battery** - USB-C power and the battery are both in use.
  /// """
  /// ```
  String get power_source__hint => """The possible options are:

- **usbc** - The dish is powered through its USB-C port.
- **battery** - The dish is running on its battery.
- **usbc_and_battery** - USB-C power and the battery are both in use.
""";

  /// ```dart
  /// "Battery attached"
  /// ```
  String get battery_attached => """Battery attached""";

  /// ```dart
  /// "Whether a battery is attached. Starlink Mini 2 can also run without it."
  /// ```
  String get battery_attached__hint =>
      """Whether a battery is attached. Starlink Mini 2 can also run without it.""";

  /// ```dart
  /// "Battery power, W"
  /// ```
  String get power_w => """Battery power, W""";

  /// ```dart
  /// "Current battery power reported by the dish. The protocol does not document whether the sign differs between charging and discharging."
  /// ```
  String get power_w__hint =>
      """Current battery power reported by the dish. The protocol does not document whether the sign differs between charging and discharging.""";

  /// ```dart
  /// "Time to full charge"
  /// ```
  String get time_to_charge_minutes => """Time to full charge""";

  /// ```dart
  /// "Time to empty"
  /// ```
  String get time_to_empty_minutes => """Time to empty""";

  /// ```dart
  /// "Battery temperature, °C"
  /// ```
  String get temperature_c => """Battery temperature, °C""";
}

class DishUsbcStatsGrpcMessages {
  final GrpcMessages _parent;
  const DishUsbcStatsGrpcMessages(this._parent);

  /// ```dart
  /// "USB-C power, W"
  /// ```
  String get power_w => """USB-C power, W""";

  /// ```dart
  /// "Current power on the dish USB-C port."
  /// ```
  String get power_w__hint => """Current power on the dish USB-C port.""";

  /// ```dart
  /// "USB-C max power, W"
  /// ```
  String get max_power_w => """USB-C max power, W""";

  /// ```dart
  /// "Maximum power the connected USB-C power supply can deliver. Starlink recommends a 100 W (20 V / 5 A) USB-PD source for Starlink Mini."
  /// ```
  String get max_power_w__hint =>
      """Maximum power the connected USB-C power supply can deliver. Starlink recommends a 100 W (20 V / 5 A) USB-PD source for Starlink Mini.""";

  /// ```dart
  /// "USB-C power source detected"
  /// ```
  String get source_detected => """USB-C power source detected""";

  /// ```dart
  /// "A power supply connected to the USB-C port is charging or powering the dish."
  /// ```
  String get source_detected__hint =>
      """A power supply connected to the USB-C port is charging or powering the dish.""";

  /// ```dart
  /// "Powering a USB-C device"
  /// ```
  String get sink_detected => """Powering a USB-C device""";

  /// ```dart
  /// "The dish supplies power through its USB-C port to a connected device, working as a power bank (Starlink Mini 2)."
  /// ```
  String get sink_detected__hint =>
      """The dish supplies power through its USB-C port to a connected device, working as a power bank (Starlink Mini 2).""";
}

class DishReadyStatesGrpcMessages {
  final GrpcMessages _parent;
  const DishReadyStatesGrpcMessages(this._parent);

  /// ```dart
  /// "Clock generator"
  /// ```
  String get cady => """Clock generator""";

  /// ```dart
  /// "RFFE bus interface"
  /// ```
  String get scp => """RFFE bus interface""";

  /// ```dart
  /// "Modem L1L2"
  /// ```
  String get l1l2 => """Modem L1L2""";

  /// ```dart
  /// "Xilinx XPHY interface"
  /// ```
  String get xphy => """Xilinx XPHY interface""";

  /// ```dart
  /// "Digital beamformers"
  /// ```
  String get aap => """Digital beamformers""";

  /// ```dart
  /// "RF front end"
  /// ```
  String get rf => """RF front end""";
}

class DishInitDurationGrpcMessages {
  final GrpcMessages _parent;
  const DishInitDurationGrpcMessages(this._parent);

  /// ```dart
  /// "Attitude initialization"
  /// ```
  String get attitudeInitialization => """Attitude initialization""";

  /// ```dart
  /// "Time until the dish determined its orientation (which way is up and how it is tilted)."
  /// ```
  String get attitudeInitialization_hint =>
      """Time until the dish determined its orientation (which way is up and how it is tilted).""";

  /// ```dart
  /// "Burst detected"
  /// ```
  String get burstDetected => """Burst detected""";

  /// ```dart
  /// "Time until the dish first heard a Starlink satellite signal."
  /// ```
  String get burstDetected_hint =>
      """Time until the dish first heard a Starlink satellite signal.""";

  /// ```dart
  /// "EKF converged"
  /// ```
  String get ekfConverged => """EKF converged""";

  /// ```dart
  /// "Time until the dish's orientation estimate (EKF filter) became stable."
  /// ```
  String get ekfConverged_hint =>
      """Time until the dish's orientation estimate (EKF filter) became stable.""";

  /// ```dart
  /// "First CPlane"
  /// ```
  String get firstCplane => """First CPlane""";

  /// ```dart
  /// "Time until the dish received its first control-plane packet from a satellite."
  /// ```
  String get firstCplane_hint =>
      """Time until the dish received its first control-plane packet from a satellite.""";

  /// ```dart
  /// "First PoP ping"
  /// ```
  String get firstPopPing => """First PoP ping""";

  /// ```dart
  /// "Time until the first ping to the Point of Presence (PoP) on the ground."
  /// ```
  String get firstPopPing_hint =>
      """Time until the first ping to the Point of Presence (PoP) on the ground.""";

  /// ```dart
  /// "GPS valid"
  /// ```
  String get gpsValid => """GPS valid""";

  /// ```dart
  /// "Time until the dish got a valid GPS position."
  /// ```
  String get gpsValid_hint =>
      """Time until the dish got a valid GPS position.""";

  /// ```dart
  /// "Initial network entry"
  /// ```
  String get initialNetworkEntry => """Initial network entry""";

  /// ```dart
  /// "Time until the dish first joined the Starlink network."
  /// ```
  String get initialNetworkEntry_hint =>
      """Time until the dish first joined the Starlink network.""";

  /// ```dart
  /// "Network schedule"
  /// ```
  String get networkSchedule => """Network schedule""";

  /// ```dart
  /// "Time until the dish received its first network schedule (when to talk to which satellite)."
  /// ```
  String get networkSchedule_hint =>
      """Time until the dish received its first network schedule (when to talk to which satellite).""";

  /// ```dart
  /// "RF ready"
  /// ```
  String get rfReady => """RF ready""";

  /// ```dart
  /// "Time until the antenna (RF, XPHY, SCP) finished initializing without errors."
  /// ```
  String get rfReady_hint =>
      """Time until the antenna (RF, XPHY, SCP) finished initializing without errors.""";

  /// ```dart
  /// "Stable connection"
  /// ```
  String get stableConnection => """Stable connection""";

  /// ```dart
  /// "Time until the connection to the network became stable."
  /// ```
  String get stableConnection_hint =>
      """Time until the connection to the network became stable.""";
}

class DishConfigGrpcMessages {
  final GrpcMessages _parent;
  const DishConfigGrpcMessages(this._parent);

  /// ```dart
  /// "Snow melt mode"
  /// ```
  String get snow_melt_mode => """Snow melt mode""";

  /// ```dart
  /// """
  /// The possible options are:
  ///
  /// - **AUTO** - Automatic: heats up when snow is detected.
  /// - **ALWAYS_ON** - Pre-heat: keeps warm to resist snow build-up; uses more power.
  /// - **ALWAYS_OFF** - Off: never uses extra power to melt snow.
  /// """
  /// ```
  String get snow_melt_mode__hint => """The possible options are:

- **AUTO** - Automatic: heats up when snow is detected.
- **ALWAYS_ON** - Pre-heat: keeps warm to resist snow build-up; uses more power.
- **ALWAYS_OFF** - Off: never uses extra power to melt snow.
""";

  /// ```dart
  /// "Location request mode"
  /// ```
  String get location_request_mode => """Location request mode""";

  /// ```dart
  /// """
  /// The possible options are:
  /// - **NONE** - Starlink does not expose its location to the local network.
  /// - **LOCAL** - Starlink exposes its location to the local network via DHCP and dish API.
  ///
  /// In order to change this setting, you need the original Starlink app with a logged-in account
  /// with internet access and dish access. You can find this setting in
  /// *Advanced* -> *Debug Data* -> *Allow access on local network*.
  /// """
  /// ```
  String get location_request_mode__hint => """The possible options are:
- **NONE** - Starlink does not expose its location to the local network.
- **LOCAL** - Starlink exposes its location to the local network via DHCP and dish API.

In order to change this setting, you need the original Starlink app with a logged-in account 
with internet access and dish access. You can find this setting in 
*Advanced* -> *Debug Data* -> *Allow access on local network*.
""";

  /// ```dart
  /// "Level dish mode"
  /// ```
  String get level_dish_mode => """Level dish mode""";

  /// ```dart
  /// """
  /// The possible options are:
  ///
  /// - **TILT_LIKE_NORMAL** - Automatic (recommended): the dish aligns itself for best performance.
  /// - **FORCE_LEVEL** - Flat: best if the dish is often used while moving. It may not be
  ///   completely flat, so snow and rain can run off.
  /// """
  /// ```
  String get level_dish_mode__hint => """The possible options are:

- **TILT_LIKE_NORMAL** - Automatic (recommended): the dish aligns itself for best performance.
- **FORCE_LEVEL** - Flat: best if the dish is often used while moving. It may not be
  completely flat, so snow and rain can run off.
""";

  /// ```dart
  /// "Power save start minutes"
  /// ```
  String get power_save_start_minutes => """Power save start minutes""";

  /// ```dart
  /// "Power save duration minutes"
  /// ```
  String get power_save_duration_minutes => """Power save duration minutes""";

  /// ```dart
  /// "Power save mode"
  /// ```
  String get power_save_mode => """Power save mode""";

  /// ```dart
  /// "You can set a sleep mode for your Starlink. Starlink won't provide Internet or melt snow while sleeping."
  /// ```
  String get power_save_mode__hint =>
      """You can set a sleep mode for your Starlink. Starlink won't provide Internet or melt snow while sleeping.""";

  /// ```dart
  /// "Software update reboot time"
  /// ```
  String get swupdate_reboot_hour => """Software update reboot time""";

  /// ```dart
  /// "The dish reboots to install downloaded software updates in a window around this hour, in the dish's local time. You can select it in the Starlink app; the default is around 3:00."
  /// ```
  String get swupdate_reboot_hour__hint =>
      """The dish reboots to install downloaded software updates in a window around this hour, in the dish's local time. You can select it in the Starlink app; the default is around 3:00.""";

  /// ```dart
  /// "Auto-off after losing external power"
  /// ```
  String get loss_of_ext_power_auto_off =>
      """Auto-off after losing external power""";

  /// ```dart
  /// "When enabled, a dish running on its battery turns off after external power has been lost for the shown time. The behavior is inferred from the protocol; the reboot reason after such a shutdown is BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF."
  /// ```
  String get loss_of_ext_power_auto_off__hint =>
      """When enabled, a dish running on its battery turns off after external power has been lost for the shown time. The behavior is inferred from the protocol; the reboot reason after such a shutdown is BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF.""";

  /// ```dart
  /// "Auto-off without satellite signal"
  /// ```
  String get no_burst_auto_off => """Auto-off without satellite signal""";

  /// ```dart
  /// "When enabled, a dish running on its battery turns off after receiving no satellite bursts for the shown time, saving battery when there is no service. The behavior is inferred from the protocol; the reboot reason after such a shutdown is BATTERY_NO_BURST_AUTO_OFF."
  /// ```
  String get no_burst_auto_off__hint =>
      """When enabled, a dish running on its battery turns off after receiving no satellite bursts for the shown time, saving battery when there is no service. The behavior is inferred from the protocol; the reboot reason after such a shutdown is BATTERY_NO_BURST_AUTO_OFF.""";
}

class DishObstructionStatsGrpcMessages {
  final GrpcMessages _parent;
  const DishObstructionStatsGrpcMessages(this._parent);

  /// ```dart
  /// "Fraction obstructed"
  /// ```
  String get fraction_obstructed => """Fraction obstructed""";

  /// ```dart
  /// "Obstruction fraction reported by the dish. Its calculation is not specified here; do not interpret it as measured sky area or as the map's blocked-cell percentage."
  /// ```
  String get fraction_obstructed__hint =>
      """Obstruction fraction reported by the dish. Its calculation is not specified here; do not interpret it as measured sky area or as the map's blocked-cell percentage.""";

  /// ```dart
  /// "Time valid"
  /// ```
  String get valid_s => """Time valid""";

  /// ```dart
  /// "Duration for which obstruction data has been collected and is considered valid."
  /// ```
  String get valid_s__hint =>
      """Duration for which obstruction data has been collected and is considered valid.""";

  /// ```dart
  /// "Currently obstructed"
  /// ```
  String get currently_obstructed => """Currently obstructed""";

  /// ```dart
  /// "Whether the dish signal is currently blocked by an obstruction."
  /// ```
  String get currently_obstructed__hint =>
      """Whether the dish signal is currently blocked by an obstruction.""";

  /// ```dart
  /// "Average prolonged obstruction duration"
  /// ```
  String get avg_prolonged_obstruction_duration_s =>
      """Average prolonged obstruction duration""";

  /// ```dart
  /// "Average duration of prolonged signal obstructions."
  /// ```
  String get avg_prolonged_obstruction_duration_s__hint =>
      """Average duration of prolonged signal obstructions.""";

  /// ```dart
  /// "Average prolonged obstruction interval"
  /// ```
  String get avg_prolonged_obstruction_interval_s =>
      """Average prolonged obstruction interval""";

  /// ```dart
  /// "Average time between prolonged obstructions."
  /// ```
  String get avg_prolonged_obstruction_interval_s__hint =>
      """Average time between prolonged obstructions.""";

  /// ```dart
  /// "Average prolonged obstruction valid"
  /// ```
  String get avg_prolonged_obstruction_valid =>
      """Average prolonged obstruction valid""";

  /// ```dart
  /// "Whether enough data has been collected for prolonged obstruction statistics to be reliable."
  /// ```
  String get avg_prolonged_obstruction_valid__hint =>
      """Whether enough data has been collected for prolonged obstruction statistics to be reliable.""";

  /// ```dart
  /// "Time obstructed"
  /// ```
  String get time_obstructed => """Time obstructed""";

  /// ```dart
  /// "Total fraction of time the dish signal has been obstructed."
  /// ```
  String get time_obstructed__hint =>
      """Total fraction of time the dish signal has been obstructed.""";

  /// ```dart
  /// "Patches valid"
  /// ```
  String get patches_valid => """Patches valid""";

  /// ```dart
  /// "Whether the obstruction map patches contain valid data."
  /// ```
  String get patches_valid__hint =>
      """Whether the obstruction map patches contain valid data.""";
}

class DishGetStatusGrpcMessages {
  final GrpcMessages _parent;
  const DishGetStatusGrpcMessages(this._parent);

  /// ```dart
  /// "Uptime"
  /// ```
  String get uptime_s => """Uptime""";

  /// ```dart
  /// "Signal quality"
  /// ```
  String get signal_quality => """Signal quality""";

  /// ```dart
  /// """
  /// Signal quality reported by the dish, shown as a percentage: 0 % means no signal and 100 % an ideal signal. The dish sends a value from 0 to 1. It is not a raw SNR value, and how the dish calculates it is not documented.
  ///
  /// Colors are the app's own estimate: green from 80 %, amber from 25 %, red below 25 %. For example, a Starlink Mini under trees reports about 50–70 %.
  /// """
  /// ```
  String get signal_quality__hint => """Signal quality reported by the dish, shown as a percentage: 0 % means no signal and 100 % an ideal signal. The dish sends a value from 0 to 1. It is not a raw SNR value, and how the dish calculates it is not documented.

Colors are the app's own estimate: green from 80 %, amber from 25 %, red below 25 %. For example, a Starlink Mini under trees reports about 50–70 %.
""";

  /// ```dart
  /// "Time the dish has been running since the last reboot."
  /// ```
  String get uptime_s__hint =>
      """Time the dish has been running since the last reboot.""";

  /// ```dart
  /// "Seconds to first non-empty slot"
  /// ```
  String get seconds_to_first_nonempty_slot =>
      """Seconds to first non-empty slot""";

  /// ```dart
  /// "Time until the dish has its next scheduled communication slot with a satellite."
  /// ```
  String get seconds_to_first_nonempty_slot__hint =>
      """Time until the dish has its next scheduled communication slot with a satellite.""";

  /// ```dart
  /// "fraction_obstructed"
  /// ```
  String get fraction_obstructed => """fraction_obstructed""";

  /// ```dart
  /// "valid_s"
  /// ```
  String get valid_s => """valid_s""";

  /// ```dart
  /// "currently_obstructed"
  /// ```
  String get currently_obstructed => """currently_obstructed""";

  /// ```dart
  /// "avg_prolonged_obstruction_duration_s"
  /// ```
  String get avg_prolonged_obstruction_duration_s =>
      """avg_prolonged_obstruction_duration_s""";

  /// ```dart
  /// "avg_prolonged_obstruction_interval_s"
  /// ```
  String get avg_prolonged_obstruction_interval_s =>
      """avg_prolonged_obstruction_interval_s""";

  /// ```dart
  /// "avg_prolonged_obstruction_valid"
  /// ```
  String get avg_prolonged_obstruction_valid =>
      """avg_prolonged_obstruction_valid""";

  /// ```dart
  /// "time_obstructed"
  /// ```
  String get time_obstructed => """time_obstructed""";

  /// ```dart
  /// "patches_valid"
  /// ```
  String get patches_valid => """patches_valid""";

  /// ```dart
  /// "Bandwidth restriction (download)"
  /// ```
  String get dlBandwidthRestrictedReason =>
      """Bandwidth restriction (download)""";

  /// ```dart
  /// "Bandwidth restriction (upload)"
  /// ```
  String get ulBandwidthRestrictedReason =>
      """Bandwidth restriction (upload)""";

  /// ```dart
  /// """
  /// Why the dish limits speed in this direction. The possible options are:
  ///
  /// - **NO_LIMIT** - No restriction.
  /// - **OVERAGE_LIMIT** - Out of high-speed data.
  /// - **LOW_SPEED_POLICY_LIMIT** - Low-speed plan.
  /// """
  /// ```
  String get bandwidth_restricted__hint =>
      """Why the dish limits speed in this direction. The possible options are:

- **NO_LIMIT** - No restriction.
- **OVERAGE_LIMIT** - Out of high-speed data.
- **LOW_SPEED_POLICY_LIMIT** - Low-speed plan.
""";

  /// ```dart
  /// "Account shard"
  /// ```
  String get account_shard => """Account shard""";

  /// ```dart
  /// "NAT"
  /// ```
  String get nat_flag => """NAT""";

  /// ```dart
  /// "User debug mode"
  /// ```
  String get user_debug_mode_enabled => """User debug mode""";

  /// ```dart
  /// "Metered connection"
  /// ```
  String get treat_as_metered => """Metered connection""";

  /// ```dart
  /// "Radio idle before power-off"
  /// ```
  String get battery_ut_power_off_rf_idle_active =>
      """Radio idle before power-off""";

  /// ```dart
  /// "The dish has idled its radio, presumably as part of a battery auto power-off. The meaning is inferred from the field name."
  /// ```
  String get battery_ut_power_off_rf_idle_active__hint =>
      """The dish has idled its radio, presumably as part of a battery auto power-off. The meaning is inferred from the field name.""";

  /// ```dart
  /// "Radio idle, insufficient power"
  /// ```
  String get battery_ut_insufficient_power_rf_idle_active =>
      """Radio idle, insufficient power""";

  /// ```dart
  /// "The dish has idled its radio because the available power is insufficient, for example a weak USB-C source or a low battery. The meaning is inferred from the field name."
  /// ```
  String get battery_ut_insufficient_power_rf_idle_active__hint =>
      """The dish has idled its radio because the available power is insufficient, for example a weak USB-C source or a low battery. The meaning is inferred from the field name.""";

  /// ```dart
  /// "Downlink throughput"
  /// ```
  String get downlink_throughput_bps => """Downlink throughput""";

  /// ```dart
  /// "Uplink throughput"
  /// ```
  String get uplink_throughput_bps => """Uplink throughput""";

  /// ```dart
  /// "PoP ping drop rate"
  /// ```
  String get pop_ping_drop_rate => """PoP ping drop rate""";

  /// ```dart
  /// "PoP ping latency, ms"
  /// ```
  String get pop_ping_latency_ms => """PoP ping latency, ms""";

  /// ```dart
  /// """
  /// The Starlink network comprises the following components:
  /// - User Terminals (UT)
  /// - Satellites (SAT)
  /// - Ground Stations (which physically connect with satellites)
  /// - Points of Presence (PoP) (connecting with ground stations via fiber, and routing network traffic to the Internet)
  ///
  /// **PoP Ping Latency** refers to the time taken for a packet to be transmitted from the User Terminal to a Point of Presence and back.
  ///
  /// **PoP Ping Drop Rate** indicates the fraction of packets lost during transmission between the User Terminal and a Point of Presence.
  /// """
  /// ```
  String get pop_ping__hint =>
      """The Starlink network comprises the following components:
- User Terminals (UT)
- Satellites (SAT)
- Ground Stations (which physically connect with satellites)
- Points of Presence (PoP) (connecting with ground stations via fiber, and routing network traffic to the Internet)

**PoP Ping Latency** refers to the time taken for a packet to be transmitted from the User Terminal to a Point of Presence and back.

**PoP Ping Drop Rate** indicates the fraction of packets lost during transmission between the User Terminal and a Point of Presence.
""";

  /// ```dart
  /// "Stow requested"
  /// ```
  String get stow_requested => """Stow requested""";

  /// ```dart
  /// "Whether a stow command has been sent. When stowed, the dish folds flat for storage or transport."
  /// ```
  String get stow_requested__hint =>
      """Whether a stow command has been sent. When stowed, the dish folds flat for storage or transport.""";

  /// ```dart
  /// "Dish azimuth, deg"
  /// ```
  String get boresight_azimuth_deg => """Dish azimuth, deg""";

  /// ```dart
  /// "The horizontal compass direction the dish antenna panel is currently pointing, in degrees."
  /// ```
  String get boresight_azimuth_deg__hint =>
      """The horizontal compass direction the dish antenna panel is currently pointing, in degrees.""";

  /// ```dart
  /// "Dish elevation, deg"
  /// ```
  String get boresight_elevation_deg => """Dish elevation, deg""";

  /// ```dart
  /// "The vertical angle the dish antenna panel is currently pointing above the horizon, in degrees."
  /// ```
  String get boresight_elevation_deg__hint =>
      """The vertical angle the dish antenna panel is currently pointing above the horizon, in degrees.""";

  /// ```dart
  /// "Ethernet speed, Mbps"
  /// ```
  String get eth_speed_mbps => """Ethernet speed, Mbps""";

  /// ```dart
  /// "Link speed between the dish and the router. 1000 Mbps is expected; a lower speed usually means a damaged cable or connector."
  /// ```
  String get eth_speed_mbps__hint =>
      """Link speed between the dish and the router. 1000 Mbps is expected; a lower speed usually means a damaged cable or connector.""";

  /// ```dart
  /// "Mobility class"
  /// ```
  String get mobility_class => """Mobility class""";

  /// ```dart
  /// """
  /// The possible options are:
  ///
  /// - **STATIONARY** - The dish is installed at a fixed location (residential use).
  /// - **NOMADIC** - The dish can be moved between locations but is not used while in motion.
  /// - **MOBILE** - The dish is used while in motion (boats, RVs, etc.).
  /// """
  /// ```
  String get mobility_class__hint => """The possible options are:

- **STATIONARY** - The dish is installed at a fixed location (residential use).
- **NOMADIC** - The dish can be moved between locations but is not used while in motion.
- **MOBILE** - The dish is used while in motion (boats, RVs, etc.).
""";

  /// ```dart
  /// "SNR above the noise floor"
  /// ```
  String get is_snr_above_noise_floor => """SNR above the noise floor""";

  /// ```dart
  /// "Whether the Signal-to-Noise Ratio is above the minimum threshold required for reliable communication."
  /// ```
  String get is_snr_above_noise_floor__hint =>
      """Whether the Signal-to-Noise Ratio is above the minimum threshold required for reliable communication.""";

  /// ```dart
  /// "Class of service"
  /// ```
  String get class_of_service => """Class of service""";

  /// ```dart
  /// """
  /// The possible options are:
  ///
  /// - **UNKNOWN**
  /// - **CONSUMER** - Residential Starlink plan.
  /// - **BUSINESS** - Starlink Business plan.
  /// - **BUSINESS_PLUS** - Starlink Business Plus plan with higher priority.
  /// - **COMMERCIAL_AVIATION** - Starlink Aviation plan for commercial aircraft.
  /// """
  /// ```
  String get class_of_service__hint => """The possible options are:

- **UNKNOWN**
- **CONSUMER** - Residential Starlink plan.
- **BUSINESS** - Starlink Business plan.
- **BUSINESS_PLUS** - Starlink Business Plus plan with higher priority.
- **COMMERCIAL_AVIATION** - Starlink Aviation plan for commercial aircraft.
""";

  /// ```dart
  /// "Software update state"
  /// ```
  String get software_update_state => """Software update state""";

  /// ```dart
  /// """
  /// The possible options are:
  ///
  /// - **UNKNOWN**
  /// - **IDLE** - No software update is in progress.
  /// - **FETCHING** - Downloading a new software update.
  /// - **PRE_CHECK** - Running pre-update checks.
  /// - **WRITING** - Writing the update to the partition.
  /// - **POST_CHECK** - Running post-update verification.
  /// - **REBOOT_REQUIRED** - Update is ready, reboot is needed to apply.
  /// - **DISABLED** - Software updates are disabled.
  /// - **FAULTED** - Software update process has faulted.
  /// """
  /// ```
  String get software_update_state__hint => """The possible options are:

- **UNKNOWN**
- **IDLE** - No software update is in progress.
- **FETCHING** - Downloading a new software update.
- **PRE_CHECK** - Running pre-update checks.
- **WRITING** - Writing the update to the partition.
- **POST_CHECK** - Running post-update verification.
- **REBOOT_REQUIRED** - Update is ready, reboot is needed to apply.
- **DISABLED** - Software updates are disabled.
- **FAULTED** - Software update process has faulted.
""";

  /// ```dart
  /// "Update reboot possible in"
  /// ```
  String get seconds_until_swupdate_reboot_possible =>
      """Update reboot possible in""";

  /// ```dart
  /// "Time until the dish may reboot to install a software update. The dish reports -1 when no such reboot is pending. The meaning is inferred from the field name."
  /// ```
  String get seconds_until_swupdate_reboot_possible__hint =>
      """Time until the dish may reboot to install a software update. The dish reports -1 when no such reboot is pending. The meaning is inferred from the field name.""";

  /// ```dart
  /// "SNR persistently low"
  /// ```
  String get is_snr_persistently_low => """SNR persistently low""";

  /// ```dart
  /// "Whether the Signal-to-Noise Ratio has been consistently below acceptable levels. May indicate obstructions or hardware issues."
  /// ```
  String get is_snr_persistently_low__hint =>
      """Whether the Signal-to-Noise Ratio has been consistently below acceptable levels. May indicate obstructions or hardware issues.""";

  /// ```dart
  /// "Actuators"
  /// ```
  String get has_actuators => """Actuators""";

  /// ```dart
  /// "Whether the dish has motorized actuators for tilting and rotating."
  /// ```
  String get has_actuators__hint =>
      """Whether the dish has motorized actuators for tilting and rotating.""";

  /// ```dart
  /// "Actuators state"
  /// ```
  String get actuator_state => """Actuators state""";

  /// ```dart
  /// """
  /// The possible options are:
  ///
  /// - **IDLE** - Actuators are idle, dish is in normal operating position.
  /// - **FULL_TILT** - Dish is fully tilted.
  /// - **ROTATE** - Dish is rotating.
  /// - **TILT** - Dish is tilting.
  /// - **UNWRAP_POSITIVE** - Dish is unwrapping cables in positive direction.
  /// - **UNWRAP_NEGATIVE** - Dish is unwrapping cables in negative direction.
  /// - **TILT_TO_STOWED** - Dish is tilting to stowed (flat) position.
  /// - **FAULTED** - Actuator has faulted and needs attention.
  /// - **WAIT_TIL_STATIC** - Waiting until the dish is static before moving.
  /// - **DRIVE_TO_MOBILE_POSITION** - Driving to mobile operating position.
  /// - **MOBILE_WAIT** - Waiting in mobile mode.
  /// """
  /// ```
  String get actuator_state__hint => """The possible options are:

- **IDLE** - Actuators are idle, dish is in normal operating position.
- **FULL_TILT** - Dish is fully tilted.
- **ROTATE** - Dish is rotating.
- **TILT** - Dish is tilting.
- **UNWRAP_POSITIVE** - Dish is unwrapping cables in positive direction.
- **UNWRAP_NEGATIVE** - Dish is unwrapping cables in negative direction.
- **TILT_TO_STOWED** - Dish is tilting to stowed (flat) position.
- **FAULTED** - Actuator has faulted and needs attention.
- **WAIT_TIL_STATIC** - Waiting until the dish is static before moving.
- **DRIVE_TO_MOBILE_POSITION** - Driving to mobile operating position.
- **MOBILE_WAIT** - Waiting in mobile mode.
""";

  /// ```dart
  /// "Service state"
  /// ```
  String get disablement_code => """Service state""";

  /// ```dart
  /// """
  /// The possible options are:
  ///
  /// - **UNKNOWN_STATE**
  /// - **OKAY** - Service is operating normally.
  /// - **NO_ACTIVE_ACCOUNT** - No active Starlink account is associated with this dish. In Ukraine,
  ///   this may also mean the terminal is not registered with the government.
  /// - **TOO_FAR_FROM_SERVICE_ADDRESS** - The dish is too far from the registered service address.
  /// - **IN_OCEAN** - The dish location is detected as being in the ocean.
  /// - **BLOCKED_COUNTRY** - Starlink service is not available in this country.
  /// - **DATA_OVERAGE_SANDBOX_POLICY** - Data cap exceeded under sandbox policy.
  /// - **CELL_IS_DISABLED** - The Starlink cell serving this area is disabled.
  /// - **ROAM_RESTRICTED** - Roaming is restricted for this plan or location.
  /// - **UNKNOWN_LOCATION** - The dish cannot determine its location.
  /// - **ACCOUNT_DISABLED** - The Starlink account has been disabled. In Ukraine, this may also mean
  ///   the terminal is not registered with the government.
  /// - **UNSUPPORTED_VERSION** - The dish software version is no longer supported.
  /// - **MOVING_TOO_FAST_FOR_POLICY** - The dish is moving faster than allowed by the service plan.
  /// - **UNDER_AVIATION_FLYOVER_LIMITS** - Below the minimum height or speed for aviation service.
  /// - **BLOCKED_AREA** - The dish is in a restricted or blocked area.
  /// - **OUTSIDE_HOME_REGION** - Service is restricted because the dish is outside its home region.
  /// """
  /// ```
  String get disablement_code__hint => """The possible options are:

- **UNKNOWN_STATE**
- **OKAY** - Service is operating normally.
- **NO_ACTIVE_ACCOUNT** - No active Starlink account is associated with this dish. In Ukraine,
  this may also mean the terminal is not registered with the government.
- **TOO_FAR_FROM_SERVICE_ADDRESS** - The dish is too far from the registered service address.
- **IN_OCEAN** - The dish location is detected as being in the ocean.
- **BLOCKED_COUNTRY** - Starlink service is not available in this country.
- **DATA_OVERAGE_SANDBOX_POLICY** - Data cap exceeded under sandbox policy.
- **CELL_IS_DISABLED** - The Starlink cell serving this area is disabled.
- **ROAM_RESTRICTED** - Roaming is restricted for this plan or location.
- **UNKNOWN_LOCATION** - The dish cannot determine its location.
- **ACCOUNT_DISABLED** - The Starlink account has been disabled. In Ukraine, this may also mean
  the terminal is not registered with the government.
- **UNSUPPORTED_VERSION** - The dish software version is no longer supported.
- **MOVING_TOO_FAST_FOR_POLICY** - The dish is moving faster than allowed by the service plan.
- **UNDER_AVIATION_FLYOVER_LIMITS** - Below the minimum height or speed for aviation service.
- **BLOCKED_AREA** - The dish is in a restricted or blocked area.
- **OUTSIDE_HOME_REGION** - Service is restricted because the dish is outside its home region.
""";

  /// ```dart
  /// "Reboot reason"
  /// ```
  String get reboot_reason => """Reboot reason""";

  /// ```dart
  /// """
  /// The possible options are:
  ///
  /// - **NONE**
  /// - **MANUAL** - Reboot was triggered manually by the user.
  /// - **LOSS_OF_COMM** - Reboot due to loss of communication with the network.
  /// - **SWUPDATE_NOW** - Immediate software update reboot.
  /// - **SWUPDATE_SCHEDULED** - Scheduled software update reboot.
  /// - **APP** - Reboot requested by the Starlink app.
  /// - **EMC** - Reboot triggered by EMC (electromagnetic compatibility) subsystem.
  /// - **FACTORY_RESET** - Reboot after factory reset.
  /// - **TEST_CASE** - Reboot triggered by a test case.
  /// - **THERMAL_POWER_CUT** - Reboot due to thermal power cut protection.
  /// - **CRITICAL_PROCESS_DIED** - A critical process crashed, forcing a reboot.
  /// - **NO_RF_READY** - RF front end failed to initialize.
  /// - **POSTPONED_LOSS_OF_COMM** - Postponed reboot after loss of communication.
  /// - **SWUPDATE_STATIONARY** - Software update reboot while stationary.
  /// - **AAP_CRASH** - Digital beamformer (AAP) crash.
  /// - **XP70_SACS** - XP70 SACS subsystem failure.
  /// - **INE_FAILED** - Initial network entry failed.
  /// - **KERNEL_TAINTED** - The kernel was tainted (e.g. by a module error).
  /// - **MINI2_AUTO_OFF** - Legacy automatic power-off reason (deprecated).
  /// - **BATTERY_AUTO_OFF** - Legacy automatic power-off related to battery operation (deprecated; replaced by the two reasons below).
  /// - **BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF** - The dish turned itself off while running on battery after losing external power. See *Auto-off after losing external power* in Config.
  /// - **BATTERY_NO_BURST_AUTO_OFF** - The dish turned itself off while running on battery after receiving no satellite signal. See *Auto-off without satellite signal* in Config.
  /// - **BUTTON_POWER_OFF** - The dish was turned off with its power button.
  /// - **MCU_BUTTON_POWER_OFF** - Power-off by button, handled by the dish's power-management microcontroller (MCU). The difference from BUTTON_POWER_OFF is not documented.
  /// """
  /// ```
  String get reboot_reason__hint => """The possible options are:

- **NONE**
- **MANUAL** - Reboot was triggered manually by the user.
- **LOSS_OF_COMM** - Reboot due to loss of communication with the network.
- **SWUPDATE_NOW** - Immediate software update reboot.
- **SWUPDATE_SCHEDULED** - Scheduled software update reboot.
- **APP** - Reboot requested by the Starlink app.
- **EMC** - Reboot triggered by EMC (electromagnetic compatibility) subsystem.
- **FACTORY_RESET** - Reboot after factory reset.
- **TEST_CASE** - Reboot triggered by a test case.
- **THERMAL_POWER_CUT** - Reboot due to thermal power cut protection.
- **CRITICAL_PROCESS_DIED** - A critical process crashed, forcing a reboot.
- **NO_RF_READY** - RF front end failed to initialize.
- **POSTPONED_LOSS_OF_COMM** - Postponed reboot after loss of communication.
- **SWUPDATE_STATIONARY** - Software update reboot while stationary.
- **AAP_CRASH** - Digital beamformer (AAP) crash.
- **XP70_SACS** - XP70 SACS subsystem failure.
- **INE_FAILED** - Initial network entry failed.
- **KERNEL_TAINTED** - The kernel was tainted (e.g. by a module error).
- **MINI2_AUTO_OFF** - Legacy automatic power-off reason (deprecated).
- **BATTERY_AUTO_OFF** - Legacy automatic power-off related to battery operation (deprecated; replaced by the two reasons below).
- **BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF** - The dish turned itself off while running on battery after losing external power. See *Auto-off after losing external power* in Config.
- **BATTERY_NO_BURST_AUTO_OFF** - The dish turned itself off while running on battery after receiving no satellite signal. See *Auto-off without satellite signal* in Config.
- **BUTTON_POWER_OFF** - The dish was turned off with its power button.
- **MCU_BUTTON_POWER_OFF** - Power-off by button, handled by the dish's power-management microcontroller (MCU). The difference from BUTTON_POWER_OFF is not documented.
""";
}

class AlignmentStatsGrpcMessages {
  final GrpcMessages _parent;
  const AlignmentStatsGrpcMessages(this._parent);

  /// ```dart
  /// "has_actuators"
  /// ```
  String get has_actuators => """has_actuators""";

  /// ```dart
  /// "actuator_state"
  /// ```
  String get actuator_state => """actuator_state""";

  /// ```dart
  /// "tilt_angle_deg"
  /// ```
  String get tilt_angle_deg => """tilt_angle_deg""";

  /// ```dart
  /// "Dish azimuth, deg"
  /// ```
  String get boresight_azimuth_deg => """Dish azimuth, deg""";

  /// ```dart
  /// "Dish elevation, deg"
  /// ```
  String get boresight_elevation_deg => """Dish elevation, deg""";

  /// ```dart
  /// "Attitude estimation state"
  /// ```
  String get attitude_estimation_state => """Attitude estimation state""";

  /// ```dart
  /// """
  /// The possible options are:
  ///
  /// - **FILTER_RESET** - Attitude filter has been reset, not yet estimating.
  /// - **FILTER_UNCONVERGED** - Attitude filter is running but has not yet converged.
  /// - **FILTER_CONVERGED** - Attitude filter has converged, position estimation is stable.
  /// - **FILTER_FAULTED** - Attitude filter has faulted.
  /// - **FILTER_INVALID** - Attitude filter state is invalid.
  /// """
  /// ```
  String get attitude_estimation_state__hint => """The possible options are:

- **FILTER_RESET** - Attitude filter has been reset, not yet estimating.
- **FILTER_UNCONVERGED** - Attitude filter is running but has not yet converged.
- **FILTER_CONVERGED** - Attitude filter has converged, position estimation is stable.
- **FILTER_FAULTED** - Attitude filter has faulted.
- **FILTER_INVALID** - Attitude filter state is invalid.
""";

  /// ```dart
  /// "Attitude uncertainty, deg"
  /// ```
  String get attitude_uncertainty_deg => """Attitude uncertainty, deg""";

  /// ```dart
  /// "Target azimuth, deg"
  /// ```
  String get desired_boresight_azimuth_deg => """Target azimuth, deg""";

  /// ```dart
  /// "The target horizontal direction the dish should point to for optimal satellite communication, in degrees."
  /// ```
  String get desired_boresight_azimuth_deg__hint =>
      """The target horizontal direction the dish should point to for optimal satellite communication, in degrees.""";

  /// ```dart
  /// "Target elevation, deg"
  /// ```
  String get desired_boresight_elevation_deg => """Target elevation, deg""";

  /// ```dart
  /// "The target vertical angle the dish should point to for optimal satellite communication, in degrees."
  /// ```
  String get desired_boresight_elevation_deg__hint =>
      """The target vertical angle the dish should point to for optimal satellite communication, in degrees.""";
}

class ClientNameGrpcMessages {
  final GrpcMessages _parent;
  const ClientNameGrpcMessages(this._parent);

  /// ```dart
  /// "mac_address"
  /// ```
  String get mac_address => """mac_address""";

  /// ```dart
  /// "given_name"
  /// ```
  String get given_name => """given_name""";
}

class NetworkGrpcMessages {
  final GrpcMessages _parent;
  const NetworkGrpcMessages(this._parent);

  /// ```dart
  /// "ipv4"
  /// ```
  String get ipv4 => """ipv4""";

  /// ```dart
  /// "client_isolation"
  /// ```
  String get client_isolation => """client_isolation""";

  /// ```dart
  /// "guest"
  /// ```
  String get guest => """guest""";

  /// ```dart
  /// "landing"
  /// ```
  String get landing => """landing""";

  /// ```dart
  /// "domain"
  /// ```
  String get domain => """domain""";

  /// ```dart
  /// "dhcpv4_start"
  /// ```
  String get dhcpv4_start => """dhcpv4_start""";

  /// ```dart
  /// "DNS disabled"
  /// ```
  String get dns_disabled => """DNS disabled""";

  /// ```dart
  /// "Obtain DHCP lease"
  /// ```
  String get get_lease_dhcp => """Obtain DHCP lease""";

  /// ```dart
  /// "Default route disabled"
  /// ```
  String get default_route_disabled => """Default route disabled""";

  /// ```dart
  /// "Geofence action"
  /// ```
  String get geofence_action => """Geofence action""";
}

class BasicServiceSetGrpcMessages {
  final GrpcMessages _parent;
  const BasicServiceSetGrpcMessages(this._parent);

  /// ```dart
  /// "bssid"
  /// ```
  String get bssid => """bssid""";

  /// ```dart
  /// """
  /// Starlink BSSID originally starts with **74:24:9f**, but due to security concerns,
  /// starting from approximately January 2023, Starlink routers are able to pick random BSSID on factory reset.
  /// """
  /// ```
  String get bssid__hint => """Starlink BSSID originally starts with **74:24:9f**, but due to security concerns, 
starting from approximately January 2023, Starlink routers are able to pick random BSSID on factory reset.
""";

  /// ```dart
  /// "ssid"
  /// ```
  String get ssid => """ssid""";

  /// ```dart
  /// "band"
  /// ```
  String get band => """band""";

  /// ```dart
  /// "disable"
  /// ```
  String get disable => """disable""";

  /// ```dart
  /// "hidden"
  /// ```
  String get hidden => """hidden""";

  /// ```dart
  /// "iface_name"
  /// ```
  String get iface_name => """iface_name""";

  /// ```dart
  /// "auth"
  /// ```
  String get auth => """auth""";
}

class WifiConfigGrpcMessages {
  final GrpcMessages _parent;
  const WifiConfigGrpcMessages(this._parent);

  /// ```dart
  /// "Country code"
  /// ```
  String get country_code => """Country code""";

  /// ```dart
  /// "Setup complete"
  /// ```
  String get setup_complete => """Setup complete""";

  /// ```dart
  /// "Version"
  /// ```
  String get version => """Version""";

  /// ```dart
  /// "channel_2ghz"
  /// ```
  String get channel_2ghz => """channel_2ghz""";

  /// ```dart
  /// "channel_5ghz"
  /// ```
  String get channel_5ghz => """channel_5ghz""";

  /// ```dart
  /// "is_repeater"
  /// ```
  String get is_repeater => """is_repeater""";

  /// ```dart
  /// "Boot count"
  /// ```
  String get boot_count => """Boot count""";

  /// ```dart
  /// "Bridged network group override"
  /// ```
  String get bridged_network_group_override =>
      """Bridged network group override""";

  /// ```dart
  /// "LAN port"
  /// ```
  String get lan_port => """LAN port""";

  /// ```dart
  /// "string"
  /// ```
  String get string => """string""";

  /// ```dart
  /// "bypass_mode"
  /// ```
  String get bypass_mode => """bypass_mode""";

  /// ```dart
  /// "apply_dynamic_keys"
  /// ```
  String get apply_dynamic_keys => """apply_dynamic_keys""";

  /// ```dart
  /// "dfs_enabled"
  /// ```
  String get dfs_enabled => """dfs_enabled""";

  /// ```dart
  /// "incarnation"
  /// ```
  String get incarnation => """incarnation""";

  /// ```dart
  /// "wireless_mode_2ghz"
  /// ```
  String get wireless_mode_2ghz => """wireless_mode_2ghz""";

  /// ```dart
  /// "wireless_mode_5ghz"
  /// ```
  String get wireless_mode_5ghz => """wireless_mode_5ghz""";

  /// ```dart
  /// "ht_bandwidth_2ghz"
  /// ```
  String get ht_bandwidth_2ghz => """ht_bandwidth_2ghz""";

  /// ```dart
  /// "ht_bandwidth_5ghz"
  /// ```
  String get ht_bandwidth_5ghz => """ht_bandwidth_5ghz""";

  /// ```dart
  /// "vht_bandwidth"
  /// ```
  String get vht_bandwidth => """vht_bandwidth""";

  /// ```dart
  /// "is_aviation"
  /// ```
  String get is_aviation => """is_aviation""";

  /// ```dart
  /// "secure_dns"
  /// ```
  String get secure_dns => """secure_dns""";

  /// ```dart
  /// "ap_mode"
  /// ```
  String get ap_mode => """ap_mode""";

  /// ```dart
  /// "disable_mesh_onboarding"
  /// ```
  String get disable_mesh_onboarding => """disable_mesh_onboarding""";

  /// ```dart
  /// "pin_country_code"
  /// ```
  String get pin_country_code => """pin_country_code""";

  /// ```dart
  /// "custom_power_table"
  /// ```
  String get custom_power_table => """custom_power_table""";

  /// ```dart
  /// "use_public_services"
  /// ```
  String get use_public_services => """use_public_services""";

  /// ```dart
  /// "disable_automated_speedtests"
  /// ```
  String get disable_automated_speedtests => """disable_automated_speedtests""";

  /// ```dart
  /// "channel_5ghz_high"
  /// ```
  String get channel_5ghz_high => """channel_5ghz_high""";

  /// ```dart
  /// "wireless_mode_5ghz_high"
  /// ```
  String get wireless_mode_5ghz_high => """wireless_mode_5ghz_high""";

  /// ```dart
  /// "ht_bandwidth_5ghz_high"
  /// ```
  String get ht_bandwidth_5ghz_high => """ht_bandwidth_5ghz_high""";

  /// ```dart
  /// "vht_bandwidth_5ghz_high"
  /// ```
  String get vht_bandwidth_5ghz_high => """vht_bandwidth_5ghz_high""";

  /// ```dart
  /// "enable_umbilical_vlan"
  /// ```
  String get enable_umbilical_vlan => """enable_umbilical_vlan""";

  /// ```dart
  /// "outdoor_mode"
  /// ```
  String get outdoor_mode => """outdoor_mode""";

  /// ```dart
  /// "disable_2ghz"
  /// ```
  String get disable_2ghz => """disable_2ghz""";

  /// ```dart
  /// "disable_5ghz"
  /// ```
  String get disable_5ghz => """disable_5ghz""";

  /// ```dart
  /// "disable_5ghz_high"
  /// ```
  String get disable_5ghz_high => """disable_5ghz_high""";

  /// ```dart
  /// "disable_x_mesh_backhaul"
  /// ```
  String get disable_x_mesh_backhaul => """disable_x_mesh_backhaul""";

  /// ```dart
  /// "tx_power_level_2ghz"
  /// ```
  String get tx_power_level_2ghz => """tx_power_level_2ghz""";

  /// ```dart
  /// "tx_power_level_5ghz"
  /// ```
  String get tx_power_level_5ghz => """tx_power_level_5ghz""";

  /// ```dart
  /// "tx_power_level_5ghz_high"
  /// ```
  String get tx_power_level_5ghz_high => """tx_power_level_5ghz_high""";
}

class PingMetricsGrpcMessages {
  final GrpcMessages _parent;
  const PingMetricsGrpcMessages(this._parent);

  /// ```dart
  /// "in_unhappy_hour_2s"
  /// ```
  String get in_unhappy_hour_2s => """in_unhappy_hour_2s""";

  /// ```dart
  /// "in_unhappy_hour_5s"
  /// ```
  String get in_unhappy_hour_5s => """in_unhappy_hour_5s""";

  /// ```dart
  /// "drop_rate_5m"
  /// ```
  String get drop_rate_5m => """drop_rate_5m""";

  /// ```dart
  /// "latency_5m"
  /// ```
  String get latency_5m => """latency_5m""";
}

class RxTxStatsGrpcMessages {
  final GrpcMessages _parent;
  const RxTxStatsGrpcMessages(this._parent);

  /// ```dart
  /// "bytes"
  /// ```
  String get bytes => """bytes""";

  /// ```dart
  /// "count_errors"
  /// ```
  String get count_errors => """count_errors""";

  /// ```dart
  /// "nss"
  /// ```
  String get nss => """nss""";

  /// ```dart
  /// "mcs"
  /// ```
  String get mcs => """mcs""";

  /// ```dart
  /// "bandwidth"
  /// ```
  String get bandwidth => """bandwidth""";

  /// ```dart
  /// "guard_ns"
  /// ```
  String get guard_ns => """guard_ns""";

  /// ```dart
  /// "rate_mbps"
  /// ```
  String get rate_mbps => """rate_mbps""";

  /// ```dart
  /// "airtime_fraction_last_1s"
  /// ```
  String get airtime_fraction_last_1s => """airtime_fraction_last_1s""";

  /// ```dart
  /// "sampled_packets"
  /// ```
  String get sampled_packets => """sampled_packets""";

  /// ```dart
  /// "sampled_packets_retried"
  /// ```
  String get sampled_packets_retried => """sampled_packets_retried""";

  /// ```dart
  /// "sampled_packets_dropped"
  /// ```
  String get sampled_packets_dropped => """sampled_packets_dropped""";

  /// ```dart
  /// "phy_mode"
  /// ```
  String get phy_mode => """phy_mode""";

  /// ```dart
  /// "success_bytes"
  /// ```
  String get success_bytes => """success_bytes""";
}

class WifiClientGrpcMessages {
  final GrpcMessages _parent;
  const WifiClientGrpcMessages(this._parent);

  /// ```dart
  /// "name"
  /// ```
  String get name => """name""";

  /// ```dart
  /// "Link $n"
  /// ```
  String link(n) => """Link $n""";

  /// ```dart
  /// "Link MAC address"
  /// ```
  String get link_address => """Link MAC address""";

  /// ```dart
  /// "Multi-link operation (MLO)"
  /// ```
  String get using_mlo => """Multi-link operation (MLO)""";

  /// ```dart
  /// "Whether this client is using Wi-Fi multi-link operation."
  /// ```
  String get using_mlo__hint =>
      """Whether this client is using Wi-Fi multi-link operation.""";

  /// ```dart
  /// "MAC address"
  /// ```
  String get mac_address => """MAC address""";

  /// ```dart
  /// "IP address"
  /// ```
  String get ip_address => """IP address""";

  /// ```dart
  /// "Signal strength"
  /// ```
  String get signal_strength => """Signal strength""";

  /// ```dart
  /// "rx_stats"
  /// ```
  String get rx_stats => """rx_stats""";

  /// ```dart
  /// "tx_stats"
  /// ```
  String get tx_stats => """tx_stats""";

  /// ```dart
  /// "Associated time, s"
  /// ```
  String get associated_time_s => """Associated time, s""";

  /// ```dart
  /// "mode_str"
  /// ```
  String get mode_str => """mode_str""";

  /// ```dart
  /// "Interface"
  /// ```
  String get iface => """Interface""";

  /// ```dart
  /// "Signal to noise"
  /// ```
  String get snr => """Signal to noise""";

  /// ```dart
  /// "psmode"
  /// ```
  String get psmode => """psmode""";

  /// ```dart
  /// "channel_width"
  /// ```
  String get channel_width => """channel_width""";

  /// ```dart
  /// "upstream_mac_address"
  /// ```
  String get upstream_mac_address => """upstream_mac_address""";

  /// ```dart
  /// "Role"
  /// ```
  String get role => """Role""";

  /// ```dart
  /// "device_id"
  /// ```
  String get device_id => """device_id""";

  /// ```dart
  /// "swq_checks"
  /// ```
  String get swq_checks => """swq_checks""";

  /// ```dart
  /// "swq_checks_non_empty"
  /// ```
  String get swq_checks_non_empty => """swq_checks_non_empty""";

  /// ```dart
  /// "mib_steer_state"
  /// ```
  String get mib_steer_state => """mib_steer_state""";

  /// ```dart
  /// "mib_steer_method"
  /// ```
  String get mib_steer_method => """mib_steer_method""";

  /// ```dart
  /// "btm_requests"
  /// ```
  String get btm_requests => """btm_requests""";

  /// ```dart
  /// "btm_requests_success"
  /// ```
  String get btm_requests_success => """btm_requests_success""";

  /// ```dart
  /// "domain"
  /// ```
  String get domain => """domain""";

  /// ```dart
  /// "dot11v_support"
  /// ```
  String get dot11v_support => """dot11v_support""";

  /// ```dart
  /// "iface_name"
  /// ```
  String get iface_name => """iface_name""";

  /// ```dart
  /// "steer_req_success_last_1h"
  /// ```
  String get steer_req_success_last_1h => """steer_req_success_last_1h""";

  /// ```dart
  /// "steer_req_fail_last_1h"
  /// ```
  String get steer_req_fail_last_1h => """steer_req_fail_last_1h""";

  /// ```dart
  /// "steer_req_fail_and_dissoc_last_1h"
  /// ```
  String get steer_req_fail_and_dissoc_last_1h =>
      """steer_req_fail_and_dissoc_last_1h""";

  /// ```dart
  /// "steer_state"
  /// ```
  String get steer_state => """steer_state""";

  /// ```dart
  /// "given_name"
  /// ```
  String get given_name => """given_name""";

  /// ```dart
  /// "hops_from_controller"
  /// ```
  String get hops_from_controller => """hops_from_controller""";

  /// ```dart
  /// "est_tx_rate_mbps_from_controller"
  /// ```
  String get est_tx_rate_mbps_from_controller =>
      """est_tx_rate_mbps_from_controller""";

  /// ```dart
  /// "est_rx_rate_mbps_from_controller"
  /// ```
  String get est_rx_rate_mbps_from_controller =>
      """est_rx_rate_mbps_from_controller""";

  /// ```dart
  /// "hardware_version"
  /// ```
  String get hardware_version => """hardware_version""";

  /// ```dart
  /// "software_version"
  /// ```
  String get software_version => """software_version""";

  /// ```dart
  /// "api_version"
  /// ```
  String get api_version => """api_version""";

  /// ```dart
  /// "ping_metrics"
  /// ```
  String get ping_metrics => """ping_metrics""";

  /// ```dart
  /// "IPv6 addresses"
  /// ```
  String get ipv6_addresses => """IPv6 addresses""";

  /// ```dart
  /// "Received"
  /// ```
  String get x_rx_bytes => """Received""";

  /// ```dart
  /// "Transmitted"
  /// ```
  String get x_tx_bytes => """Transmitted""";
}

class WifiGetStatusGrpcMessages {
  final GrpcMessages _parent;
  const WifiGetStatusGrpcMessages(this._parent);

  /// ```dart
  /// "Captive portal enabled"
  /// ```
  String get captive_portal_enabled => """Captive portal enabled""";

  /// ```dart
  /// "Uptime"
  /// ```
  String get uptime_s => """Uptime""";

  /// ```dart
  /// "WAN IPv4"
  /// ```
  String get ipv4_wan_address => """WAN IPv4""";

  /// ```dart
  /// "Public IPv4"
  /// ```
  String get public_ipv4 => """Public IPv4""";

  /// ```dart
  /// "Ping drop rate"
  /// ```
  String get ping_drop_rate => """Ping drop rate""";

  /// ```dart
  /// "Internet ping latency, ms"
  /// ```
  String get ping_latency_ms => """Internet ping latency, ms""";

  /// ```dart
  /// "The router pings the internet many times per minute. Some dropped pings are normal and do not affect the connection."
  /// ```
  String get ping__hint =>
      """The router pings the internet many times per minute. Some dropped pings are normal and do not affect the connection.""";

  /// ```dart
  /// "Aviation"
  /// ```
  String get is_aviation => """Aviation""";

  /// ```dart
  /// "Dish ping drop rate"
  /// ```
  String get dish_ping_drop_rate => """Dish ping drop rate""";

  /// ```dart
  /// "Dish ping latency, ms"
  /// ```
  String get dish_ping_latency_ms => """Dish ping latency, ms""";

  /// ```dart
  /// "Pings between the router and the dish over the cable; in a Starlink Mini, between its built-in router and antenna. High values point to a cable or connection problem."
  /// ```
  String get dish_ping__hint =>
      """Pings between the router and the dish over the cable; in a Starlink Mini, between its built-in router and antenna. High values point to a cable or connection problem.""";

  /// ```dart
  /// "PoP ping drop rate"
  /// ```
  String get pop_ping_drop_rate => """PoP ping drop rate""";

  /// ```dart
  /// "PoP ping latency, ms"
  /// ```
  String get pop_ping_latency_ms => """PoP ping latency, ms""";

  /// ```dart
  /// "Aviation conformed"
  /// ```
  String get is_aviation_conformed => """Aviation conformed""";

  /// ```dart
  /// "WAN IPv6"
  /// ```
  String get ipv6_wan_addresses => """WAN IPv6""";

  /// ```dart
  /// "Dish ping drop rate, 5m"
  /// ```
  String get dish_ping_drop_rate_5m => """Dish ping drop rate, 5m""";

  /// ```dart
  /// "has_client_index"
  /// ```
  String get has_client_index => """has_client_index""";

  /// ```dart
  /// "client_index"
  /// ```
  String get client_index => """client_index""";
}

class ObstructionsMessages {
  final Messages _parent;
  const ObstructionsMessages(this._parent);

  /// ```dart
  /// "Obstruction map"
  /// ```
  String get title => """Obstruction map""";

  /// ```dart
  /// "Open obstruction details"
  /// ```
  String get open_details => """Open obstruction details""";

  /// ```dart
  /// "Good signal"
  /// ```
  String get clear => """Good signal""";

  /// ```dart
  /// "No signal"
  /// ```
  String get blocked => """No signal""";

  /// ```dart
  /// "Reduced signal"
  /// ```
  String get reduced_signal => """Reduced signal""";

  /// ```dart
  /// "Unobserved"
  /// ```
  String get no_data => """Unobserved""";

  /// ```dart
  /// "Received an invalid obstruction map."
  /// ```
  String get invalid_map => """Received an invalid obstruction map.""";

  /// ```dart
  /// "This capture contains an invalid obstruction map."
  /// ```
  String get invalid_map_capture =>
      """This capture contains an invalid obstruction map.""";

  /// ```dart
  /// "Waiting for an obstruction map from the dish."
  /// ```
  String get waiting => """Waiting for an obstruction map from the dish.""";

  /// ```dart
  /// "No obstruction map in this snapshot."
  /// ```
  String get unavailable => """No obstruction map in this snapshot.""";

  /// ```dart
  /// "Obstruction map: $observed observed cells, $blocked blocked cells."
  /// ```
  String map_semantics(observed, blocked) =>
      """Obstruction map: $observed observed cells, $blocked blocked cells.""";

  /// ```dart
  /// "True north up · Earth-relative map."
  /// ```
  String get earth_frame => """True north up · Earth-relative map.""";

  /// ```dart
  /// "Dish-relative map. Compass directions are unavailable."
  /// ```
  String get dish_frame =>
      """Dish-relative map. Compass directions are unavailable.""";

  /// ```dart
  /// "Dish-relative map · compass unavailable"
  /// ```
  String get dish_frame_short => """Dish-relative map · compass unavailable""";

  /// ```dart
  /// "Projected north up · dish-relative map · approximate compass"
  /// ```
  String get dish_frame_oriented =>
      """Projected north up · dish-relative map · approximate compass""";

  /// ```dart
  /// "Compass and sectors are approximate references based on the supplied dish orientation. They cannot recover past bearings if the dish moved."
  /// ```
  String get dish_frame_hint =>
      """Compass and sectors are approximate references based on the supplied dish orientation. They cannot recover past bearings if the dish moved.""";

  /// ```dart
  /// "Projected north up · dish-relative map"
  /// ```
  String get dish_frame_oriented_short =>
      """Projected north up · dish-relative map""";

  /// ```dart
  /// "White: dish direction. Dashed gold: target direction. Shorter arrows point closer to vertical; a dot is near vertical. Unavailable directions are hidden. Arrows do not show satellite positions."
  /// ```
  String get arrow_guide =>
      """White: dish direction. Dashed gold: target direction. Shorter arrows point closer to vertical; a dot is near vertical. Unavailable directions are hidden. Arrows do not show satellite positions.""";

  /// ```dart
  /// "The antenna is looking downward, below the horizon. Check its mounting and orientation."
  /// ```
  String get looking_downward =>
      """The antenna is looking downward, below the horizon. Check its mounting and orientation.""";

  /// ```dart
  /// "Map reference frame unknown. Compass directions and arrows are unavailable."
  /// ```
  String get unknown_frame =>
      """Map reference frame unknown. Compass directions and arrows are unavailable.""";

  /// ```dart
  /// "No usable map observations to display yet. The dish may still be building its map."
  /// ```
  String get gathering =>
      """No usable map observations to display yet. The dish may still be building its map.""";

  /// ```dart
  /// "Map observations were unavailable or not ready to display at capture."
  /// ```
  String get gathering_capture =>
      """Map observations were unavailable or not ready to display at capture.""";

  /// ```dart
  /// "Blocked cells (% of observed)"
  /// ```
  String get blocked_cells => """Blocked cells (% of observed)""";

  /// ```dart
  /// "Blocked percentage = no-signal cells ÷ all observed cells. Reduced-signal cells count as observed, not blocked. Unobserved cells are excluded. This is not a percentage of sky area or time obstructed."
  /// ```
  String get cells_hint =>
      """Blocked percentage = no-signal cells ÷ all observed cells. Reduced-signal cells count as observed, not blocked. Unobserved cells are excluded. This is not a percentage of sky area or time obstructed.""";

  /// ```dart
  /// "Source"
  /// ```
  String get source => """Source""";

  /// ```dart
  /// "Live"
  /// ```
  String get source_live => """Live""";

  /// ```dart
  /// "Imported capture"
  /// ```
  String get source_imported => """Imported capture""";

  /// ```dart
  /// "Snapshot"
  /// ```
  String get source_stored => """Snapshot""";

  /// ```dart
  /// "$age ago"
  /// ```
  String received_ago(age) => """$age ago""";

  /// ```dart
  /// "Last map received"
  /// ```
  String get last_received => """Last map received""";

  /// ```dart
  /// "Map received before capture"
  /// ```
  String get capture_map_age => """Map received before capture""";

  /// ```dart
  /// "Last status received"
  /// ```
  String get status_received => """Last status received""";

  /// ```dart
  /// "Status received before capture"
  /// ```
  String get capture_status_age => """Status received before capture""";

  /// ```dart
  /// "Timing unavailable"
  /// ```
  String get timing_unknown => """Timing unavailable""";

  /// ```dart
  /// "Time since map reception"
  /// ```
  String get map_age => """Time since map reception""";

  /// ```dart
  /// "Updates delayed"
  /// ```
  String get delayed_short => """Updates delayed""";

  /// ```dart
  /// "Map updates are delayed. Showing the last received map."
  /// ```
  String get delayed =>
      """Map updates are delayed. Showing the last received map.""";

  /// ```dart
  /// "Status outdated"
  /// ```
  String get status_delayed_short => """Status outdated""";

  /// ```dart
  /// "Status timing unavailable"
  /// ```
  String get status_unknown_short => """Status timing unavailable""";

  /// ```dart
  /// "Dish status is outdated. Orientation and status statistics are hidden; map samples remain available."
  /// ```
  String get status_delayed =>
      """Dish status is outdated. Orientation and status statistics are hidden; map samples remain available.""";

  /// ```dart
  /// "Status was already outdated at capture. Orientation and status statistics are hidden."
  /// ```
  String get status_delayed_capture =>
      """Status was already outdated at capture. Orientation and status statistics are hidden.""";

  /// ```dart
  /// "Status reception time is unavailable. Live orientation and status statistics are hidden."
  /// ```
  String get status_unknown =>
      """Status reception time is unavailable. Live orientation and status statistics are hidden.""";

  /// ```dart
  /// "Status timing is unavailable or approximate. Orientation and statistics reflect the supplied capture."
  /// ```
  String get status_unknown_capture =>
      """Status timing is unavailable or approximate. Orientation and statistics reflect the supplied capture.""";

  /// ```dart
  /// "Current obstruction status"
  /// ```
  String get current_signal => """Current obstruction status""";

  /// ```dart
  /// "Obstruction status at capture"
  /// ```
  String get captured_signal => """Obstruction status at capture""";

  /// ```dart
  /// "Dish reports an obstruction"
  /// ```
  String get signal_blocked => """Dish reports an obstruction""";

  /// ```dart
  /// "No obstruction reported"
  /// ```
  String get not_blocked => """No obstruction reported""";

  /// ```dart
  /// "No-signal cells recorded"
  /// ```
  String get recorded_obstructions => """No-signal cells recorded""";

  /// ```dart
  /// "No blocked cells recorded"
  /// ```
  String get no_blocked_cells => """No blocked cells recorded""";

  /// ```dart
  /// "Dish obstruction fraction"
  /// ```
  String get dish_fraction => """Dish obstruction fraction""";

  /// ```dart
  /// "Time obstructed (dish)"
  /// ```
  String get time_obstructed => """Time obstructed (dish)""";

  /// ```dart
  /// "Map validity (dish)"
  /// ```
  String get map_validity => """Map validity (dish)""";

  /// ```dart
  /// "Valid"
  /// ```
  String get map_valid => """Valid""";

  /// ```dart
  /// "Not valid"
  /// ```
  String get map_not_valid => """Not valid""";

  /// ```dart
  /// "Avg. prolonged obstruction"
  /// ```
  String get average_duration => """Avg. prolonged obstruction""";

  /// ```dart
  /// "Avg. time between prolonged obstructions"
  /// ```
  String get average_interval => """Avg. time between prolonged obstructions""";

  /// ```dart
  /// "Valid data duration (dish)"
  /// ```
  String get collection_time => """Valid data duration (dish)""";

  /// ```dart
  /// "Largest no-signal patch"
  /// ```
  String get largest_patch => """Largest no-signal patch""";

  /// ```dart
  /// "cells"
  /// ```
  String get cells => """cells""";

  /// ```dart
  /// "Dish orientation"
  /// ```
  String get orientation => """Dish orientation""";

  /// ```dart
  /// "Dish azimuth"
  /// ```
  String get dish_bearing => """Dish azimuth""";

  /// ```dart
  /// "Dish heading"
  /// ```
  String get dish_heading => """Dish heading""";

  /// ```dart
  /// "Dish elevation"
  /// ```
  String get elevation => """Dish elevation""";

  /// ```dart
  /// "Target azimuth"
  /// ```
  String get target_bearing => """Target azimuth""";

  /// ```dart
  /// "Target elevation"
  /// ```
  String get target_elevation => """Target elevation""";

  /// ```dart
  /// "Azimuth difference"
  /// ```
  String get azimuth_difference => """Azimuth difference""";

  /// ```dart
  /// "Elevation difference"
  /// ```
  String get elevation_difference => """Elevation difference""";

  /// ```dart
  /// "When the dish points nearly straight up or down, its azimuth is poorly defined. Check elevation when assessing alignment."
  /// ```
  String get heading_uncertain =>
      """When the dish points nearly straight up or down, its azimuth is poorly defined. Check elevation when assessing alignment.""";

  /// ```dart
  /// "Blocked sectors"
  /// ```
  String get sectors => """Blocked sectors""";

  /// ```dart
  /// "Labels show blocked % and blocked / observed cells in 45° bearing wedges, starting at north. Unobserved cells and the center are excluded; small samples are inconclusive."
  /// ```
  String get sectors_hint =>
      """Labels show blocked % and blocked / observed cells in 45° bearing wedges, starting at north. Unobserved cells and the center are excluded; small samples are inconclusive.""";

  /// ```dart
  /// "Top"
  /// ```
  String get top => """Top""";

  /// ```dart
  /// "Top right"
  /// ```
  String get top_right => """Top right""";

  /// ```dart
  /// "Right"
  /// ```
  String get right => """Right""";

  /// ```dart
  /// "Bottom right"
  /// ```
  String get bottom_right => """Bottom right""";

  /// ```dart
  /// "Bottom"
  /// ```
  String get bottom => """Bottom""";

  /// ```dart
  /// "Bottom left"
  /// ```
  String get bottom_left => """Bottom left""";

  /// ```dart
  /// "Left"
  /// ```
  String get left => """Left""";

  /// ```dart
  /// "Top left"
  /// ```
  String get top_left => """Top left""";

  /// ```dart
  /// "How to read this map"
  /// ```
  String get reading_map => """How to read this map""";

  /// ```dart
  /// "Colors and observations"
  /// ```
  String get guide_signal => """Colors and observations""";

  /// ```dart
  /// "Statistics"
  /// ```
  String get guide_statistics => """Statistics""";

  /// ```dart
  /// "Directions and alignment"
  /// ```
  String get guide_directions => """Directions and alignment""";

  /// ```dart
  /// "Collection and timing"
  /// ```
  String get guide_collection => """Collection and timing""";

  /// ```dart
  /// "Colors show signal recorded during satellite connections over time. Blue is good signal; red is no signal. Shades between red, amber and blue show reduced signal. Gray means no usable observations, not an obstruction."
  /// ```
  String get explanation =>
      """Colors show signal recorded during satellite connections over time. Blue is good signal; red is no signal. Shades between red, amber and blue show reduced signal. Gray means no usable observations, not an obstruction.""";

  /// ```dart
  /// "An unobserved band may be the geostationary exclusion zone, where Starlink avoids transmitting and receiving to prevent interference. Other gaps may be directions the dish has not sampled."
  /// ```
  String get exclusion_hint =>
      """An unobserved band may be the geostationary exclusion zone, where Starlink avoids transmitting and receiving to prevent interference. Other gaps may be directions the dish has not sampled.""";

  /// ```dart
  /// "Persistent no-signal regions can help compare mounting locations. The map alone cannot identify what caused a no-signal region or predict downtime. Starlink can switch to satellites in unobstructed directions when available."
  /// ```
  String get patterns_hint =>
      """Persistent no-signal regions can help compare mounting locations. The map alone cannot identify what caused a no-signal region or predict downtime. Starlink can switch to satellites in unobstructed directions when available.""";

  /// ```dart
  /// "A patch groups no-signal cells that touch along an edge. Its cell count does not measure a physical obstacle. Map and sector percentages do not represent equal areas of sky."
  /// ```
  String get patch_hint =>
      """A patch groups no-signal cells that touch along an edge. Its cell count does not measure a physical obstacle. Map and sector percentages do not represent equal areas of sky.""";

  /// ```dart
  /// "The dish obstruction fraction is reported separately by the dish. Its calculation may differ from the map’s blocked-cell percentage."
  /// ```
  String get dish_fraction_hint =>
      """The dish obstruction fraction is reported separately by the dish. Its calculation may differ from the map’s blocked-cell percentage.""";

  /// ```dart
  /// "Time obstructed is the dish-reported fraction of time its signal was obstructed. It is reported separately from the obstruction fraction and the map’s blocked-cell percentage."
  /// ```
  String get time_obstructed_hint =>
      """Time obstructed is the dish-reported fraction of time its signal was obstructed. It is reported separately from the obstruction fraction and the map’s blocked-cell percentage.""";

  /// ```dart
  /// "Map validity is the dish’s own flag for its obstruction map. It is shown only when the dish reports it; older firmware does not."
  /// ```
  String get map_validity_hint =>
      """Map validity is the dish’s own flag for its obstruction map. It is shown only when the dish reports it; older firmware does not.""";

  /// ```dart
  /// "Azimuth is clockwise from true north (0°); east is 90°. Elevation is above the horizon: 0° is horizontal, 90° straight up. Target angles are the dish-reported alignment goal. Differences are target minus dish, with azimuth wrapped to ±180°."
  /// ```
  String get orientation_hint =>
      """Azimuth is clockwise from true north (0°); east is 90°. Elevation is above the horizon: 0° is horizontal, 90° straight up. Target angles are the dish-reported alignment goal. Differences are target minus dish, with azimuth wrapped to ±180°.""";

  /// ```dart
  /// "Reception times date the map and status responses, not individual observations in the accumulated map."
  /// ```
  String get reception_hint =>
      """Reception times date the map and status responses, not individual observations in the accumulated map.""";

  /// ```dart
  /// "The map fills as the dish communicates with satellites and continues to update. Initial collection can take hours; gaps alone do not show an obstruction."
  /// ```
  String get collection_hint =>
      """The map fills as the dish communicates with satellites and continues to update. Initial collection can take hours; gaps alone do not show an obstruction.""";

  /// ```dart
  /// "Projected north up · dish-relative map · approximate compass"
  /// ```
  String get dish_frame_image =>
      """Projected north up · dish-relative map · approximate compass""";

  /// ```dart
  /// "White: dish · dashed gold: target"
  /// ```
  String get arrow_legend => """White: dish · dashed gold: target""";

  /// ```dart
  /// "Sectors: blocked % · blocked / observed"
  /// ```
  String get sector_legend => """Sectors: blocked % · blocked / observed""";

  /// ```dart
  /// "Dish azimuth is uncertain near vertical."
  /// ```
  String get heading_uncertain_short =>
      """Dish azimuth is uncertain near vertical.""";
}

class SharingMessages {
  final Messages _parent;
  const SharingMessages(this._parent);

  /// ```dart
  /// "Format"
  /// ```
  String get format => """Format""";

  /// ```dart
  /// "Debug JSON"
  /// ```
  String get json => """Debug JSON""";

  /// ```dart
  /// "Screenshot"
  /// ```
  String get screenshot => """Screenshot""";

  /// ```dart
  /// "Full diagnostic text"
  /// ```
  String get full_text => """Full diagnostic text""";

  /// ```dart
  /// "Compact inventory text"
  /// ```
  String get compact_text => """Compact inventory text""";

  /// ```dart
  /// "Structured debug data for importing into StarDebug or diagnostic tools."
  /// ```
  String get json_description =>
      """Structured debug data for importing into StarDebug or diagnostic tools.""";

  /// ```dart
  /// "Dish, router, obstruction map and history in one shareable image."
  /// ```
  String get screenshot_description =>
      """Dish, router, obstruction map and history in one shareable image.""";

  /// ```dart
  /// "Readable device status, configuration, events and diagnostic measurements."
  /// ```
  String get full_description =>
      """Readable device status, configuration, events and diagnostic measurements.""";

  /// ```dart
  /// "A short equipment record with the identifiers used for Starlink registration in Ukraine."
  /// ```
  String get compact_description =>
      """A short equipment record with the identifiers used for Starlink registration in Ukraine.""";

  /// ```dart
  /// "Privacy options"
  /// ```
  String get privacy => """Privacy options""";

  /// ```dart
  /// "Choose what to hide in every format."
  /// ```
  String get privacy_hint => """Choose what to hide in every format.""";

  /// ```dart
  /// "Passwords and access credentials are excluded from exports."
  /// ```
  String get credentials_hint =>
      """Passwords and access credentials are excluded from exports.""";

  /// ```dart
  /// "Hide terminal, router and registration IDs"
  /// ```
  String get hide_ids => """Hide terminal, router and registration IDs""";

  /// ```dart
  /// "Hide MAC addresses"
  /// ```
  String get hide_mac => """Hide MAC addresses""";

  /// ```dart
  /// "Hide IP addresses"
  /// ```
  String get hide_ip => """Hide IP addresses""";

  /// ```dart
  /// "Hide location"
  /// ```
  String get hide_location => """Hide location""";

  /// ```dart
  /// "Hide router clients"
  /// ```
  String get hide_clients => """Hide router clients""";

  /// ```dart
  /// "IDs hidden"
  /// ```
  String get ids => """IDs hidden""";

  /// ```dart
  /// "MAC addresses hidden"
  /// ```
  String get mac => """MAC addresses hidden""";

  /// ```dart
  /// "IP addresses hidden"
  /// ```
  String get ip => """IP addresses hidden""";

  /// ```dart
  /// "Location hidden"
  /// ```
  String get location => """Location hidden""";

  /// ```dart
  /// "Router clients hidden"
  /// ```
  String get clients => """Router clients hidden""";

  /// ```dart
  /// "Preview image"
  /// ```
  String get prepare => """Preview image""";

  /// ```dart
  /// "Retry"
  /// ```
  String get retry => """Retry""";

  /// ```dart
  /// "Saved to $path"
  /// ```
  String saved(path) => """Saved to $path""";

  /// ```dart
  /// "Choose a format"
  /// ```
  String get choose_format => """Choose a format""";

  /// ```dart
  /// "Image"
  /// ```
  String get image => """Image""";

  /// ```dart
  /// "Diagnostics"
  /// ```
  String get diagnostics => """Diagnostics""";

  /// ```dart
  /// "Inventory"
  /// ```
  String get inventory => """Inventory""";

  /// ```dart
  /// "Preview"
  /// ```
  String get preview => """Preview""";

  /// ```dart
  /// "Copy"
  /// ```
  String get copy => """Copy""";

  /// ```dart
  /// "$n categories hidden"
  /// ```
  String hidden_count(n) => """$n categories hidden""";

  /// ```dart
  /// "Tap a category to hide or include it in every format."
  /// ```
  String get hide_fields =>
      """Tap a category to hide or include it in every format.""";

  /// ```dart
  /// "IDs"
  /// ```
  String get identifiers => """IDs""";

  /// ```dart
  /// "Location"
  /// ```
  String get location_label => """Location""";

  /// ```dart
  /// "Router clients"
  /// ```
  String get clients_label => """Router clients""";

  /// ```dart
  /// "Hidden"
  /// ```
  String get hidden => """Hidden""";

  /// ```dart
  /// "Included"
  /// ```
  String get included => """Included""";

  /// ```dart
  /// "$field: $state"
  /// ```
  String field_visibility(field, state) => """$field: $state""";

  /// ```dart
  /// "Include $field in exports"
  /// ```
  String include_field(field) => """Include $field in exports""";
}

class DishAlertsMessages {
  final Messages _parent;
  const DishAlertsMessages(this._parent);

  /// ```dart
  /// "Motors stuck"
  /// ```
  String get motors_stuck => """Motors stuck""";

  /// ```dart
  /// "Check for anything preventing the dish from moving."
  /// ```
  String get motors_stuck__hint =>
      """Check for anything preventing the dish from moving.""";

  /// ```dart
  /// "Starlink overheated"
  /// ```
  String get thermal_shutdown => """Starlink overheated""";

  /// ```dart
  /// "The dish shut down to cool off and will reconnect after cooling down."
  /// ```
  String get thermal_shutdown__hint =>
      """The dish shut down to cool off and will reconnect after cooling down.""";

  /// ```dart
  /// "High Starlink temperature"
  /// ```
  String get thermal_throttle => """High Starlink temperature""";

  /// ```dart
  /// "The dish is hot and reduces its performance."
  /// ```
  String get thermal_throttle__hint =>
      """The dish is hot and reduces its performance.""";

  /// ```dart
  /// "Unexpected location"
  /// ```
  String get unexpected_location => """Unexpected location""";

  /// ```dart
  /// "Use the dish at its registered location."
  /// ```
  String get unexpected_location__hint =>
      """Use the dish at its registered location.""";

  /// ```dart
  /// "Mast not vertical"
  /// ```
  String get mast_not_near_vertical => """Mast not vertical""";

  /// ```dart
  /// "Make sure the mast is mounted properly."
  /// ```
  String get mast_not_near_vertical__hint =>
      """Make sure the mast is mounted properly.""";

  /// ```dart
  /// "Slow Ethernet link"
  /// ```
  String get slow_ethernet_speeds => """Slow Ethernet link""";

  /// ```dart
  /// "The dish Ethernet link is slower than 1 Gbps. The connection may be unstable or slow; check the cable and connectors."
  /// ```
  String get slow_ethernet_speeds__hint =>
      """The dish Ethernet link is slower than 1 Gbps. The connection may be unstable or slow; check the cable and connectors.""";

  /// ```dart
  /// "Slow Ethernet link (100 Mbps)"
  /// ```
  String get slow_ethernet_speeds_100 => """Slow Ethernet link (100 Mbps)""";

  /// ```dart
  /// "The dish Ethernet link runs at 100 Mbps or less. The connection may be unstable or slow; check the cable and connectors."
  /// ```
  String get slow_ethernet_speeds_100__hint =>
      """The dish Ethernet link runs at 100 Mbps or less. The connection may be unstable or slow; check the cable and connectors.""";

  /// ```dart
  /// "Update ready"
  /// ```
  String get install_pending => """Update ready""";

  /// ```dart
  /// "A software update is ready and will be installed after a reboot."
  /// ```
  String get install_pending__hint =>
      """A software update is ready and will be installed after a reboot.""";

  /// ```dart
  /// "Heating"
  /// ```
  String get is_heating => """Heating""";

  /// ```dart
  /// "The dish is heating to melt snow."
  /// ```
  String get is_heating__hint => """The dish is heating to melt snow.""";

  /// ```dart
  /// "Power supply overheated"
  /// ```
  String get power_supply_thermal_throttle => """Power supply overheated""";

  /// ```dart
  /// "Starlink sleeping"
  /// ```
  String get is_power_save_idle => """Starlink sleeping""";

  /// ```dart
  /// "The dish is sleeping on its sleep schedule. No internet or snow melt until it wakes up."
  /// ```
  String get is_power_save_idle__hint =>
      """The dish is sleeping on its sleep schedule. No internet or snow melt until it wakes up.""";

  /// ```dart
  /// "Beamformer telemetry stale"
  /// ```
  String get dbf_telem_stale => """Beamformer telemetry stale""";

  /// ```dart
  /// "Low motor current"
  /// ```
  String get low_motor_current => """Low motor current""";

  /// ```dart
  /// "Lower signal than predicted"
  /// ```
  String get lower_signal_than_predicted => """Lower signal than predicted""";

  /// ```dart
  /// "Obstruction map reset"
  /// ```
  String get obstruction_map_reset => """Obstruction map reset""";

  /// ```dart
  /// "Water detected (dish)"
  /// ```
  String get dish_water_detected => """Water detected (dish)""";

  /// ```dart
  /// "Water detected (router)"
  /// ```
  String get router_water_detected => """Water detected (router)""";

  /// ```dart
  /// "UPSU router port slow"
  /// ```
  String get upsu_router_port_slow => """UPSU router port slow""";

  /// ```dart
  /// "No Ethernet link"
  /// ```
  String get no_ethernet_link => """No Ethernet link""";

  /// ```dart
  /// "No signal on the cable to the dish. Check that the cable is seated, the devices are powered and the cable is undamaged."
  /// ```
  String get no_ethernet_link__hint =>
      """No signal on the cable to the dish. Check that the cable is seated, the devices are powered and the cable is undamaged.""";
}

class RouterAlertsMessages {
  final Messages _parent;
  const RouterAlertsMessages(this._parent);

  /// ```dart
  /// "Router overheated"
  /// ```
  String get thermal_throttle => """Router overheated""";

  /// ```dart
  /// "Speeds may be slower than expected. Keep the router out of direct sunlight."
  /// ```
  String get thermal_throttle__hint =>
      """Speeds may be slower than expected. Keep the router out of direct sunlight.""";

  /// ```dart
  /// "Update ready"
  /// ```
  String get install_pending => """Update ready""";

  /// ```dart
  /// "A software update is ready and will be installed after a reboot."
  /// ```
  String get install_pending__hint =>
      """A software update is ready and will be installed after a reboot.""";

  /// ```dart
  /// "Freshly fused"
  /// ```
  String get freshly_fused => """Freshly fused""";

  /// ```dart
  /// "Slow LAN link (10 Mbps)"
  /// ```
  String get lan_eth_slow_link_10 => """Slow LAN link (10 Mbps)""";

  /// ```dart
  /// "Slow LAN link (100 Mbps)"
  /// ```
  String get lan_eth_slow_link_100 => """Slow LAN link (100 Mbps)""";

  /// ```dart
  /// "Poor cable connection"
  /// ```
  String get wan_eth_poor_connection => """Poor cable connection""";

  /// ```dart
  /// "The cable to the dish has a poor connection. Internet may be unstable or very slow."
  /// ```
  String get wan_eth_poor_connection__hint =>
      """The cable to the dish has a poor connection. Internet may be unstable or very slow.""";

  /// ```dart
  /// "Mesh changing often"
  /// ```
  String get mesh_topology_changing_often => """Mesh changing often""";

  /// ```dart
  /// "Unreliable mesh link"
  /// ```
  String get mesh_unreliable_backhaul => """Unreliable mesh link""";

  /// ```dart
  /// "A mesh node's link to the main router is unreliable. Move the node closer to the main router."
  /// ```
  String get mesh_unreliable_backhaul__hint =>
      """A mesh node's link to the main router is unreliable. Move the node closer to the main router.""";

  /// ```dart
  /// "RADIUS process missing"
  /// ```
  String get radius_missing_process => """RADIUS process missing""";

  /// ```dart
  /// "Router hardware issue"
  /// ```
  String get eth_switch_error => """Router hardware issue""";

  /// ```dart
  /// "There appears to be a communication issue inside the router."
  /// ```
  String get eth_switch_error__hint =>
      """There appears to be a communication issue inside the router.""";

  /// ```dart
  /// "Dish unreachable over PoE"
  /// ```
  String get poe_on_dish_unreachable => """Dish unreachable over PoE""";

  /// ```dart
  /// "PoE fuse blown"
  /// ```
  String get poe_fuse_blown => """PoE fuse blown""";

  /// ```dart
  /// "PoE overcurrent"
  /// ```
  String get poe_router_overcurrent => """PoE overcurrent""";

  /// ```dart
  /// "PoE off, current nominal"
  /// ```
  String get poe_off_current_nominal => """PoE off, current nominal""";

  /// ```dart
  /// "PoE input overvoltage"
  /// ```
  String get poe_vin_overvoltage => """PoE input overvoltage""";

  /// ```dart
  /// "PoE input undervoltage"
  /// ```
  String get poe_vin_undervoltage => """PoE input undervoltage""";

  /// ```dart
  /// "High cable ping loss"
  /// ```
  String get high_cable_ping_drop_rate => """High cable ping loss""";

  /// ```dart
  /// "Many pings between the router and the dish are lost. Check the cable and connectors."
  /// ```
  String get high_cable_ping_drop_rate__hint =>
      """Many pings between the router and the dish are lost. Check the cable and connectors.""";

  /// ```dart
  /// "Sandbox disabled"
  /// ```
  String get sandbox_disabled => """Sandbox disabled""";

  /// ```dart
  /// "Disabled when not flying"
  /// ```
  String get only_overflight_blocked => """Disabled when not flying""";

  /// ```dart
  /// "Starlink is disabled in this location unless the aircraft is flying."
  /// ```
  String get only_overflight_blocked__hint =>
      """Starlink is disabled in this location unless the aircraft is flying.""";

  /// ```dart
  /// "Network disabled"
  /// ```
  String get offline_networks_disabled => """Network disabled""";

  /// ```dart
  /// "At least one Wi-Fi network is disabled because the router is offline."
  /// ```
  String get offline_networks_disabled__hint =>
      """At least one Wi-Fi network is disabled because the router is offline.""";

  /// ```dart
  /// "Wired mesh not on WAN port"
  /// ```
  String get wired_mesh_not_using_wan_iface => """Wired mesh not on WAN port""";
}

class EventsMessages {
  final Messages _parent;
  const EventsMessages(this._parent);

  /// ```dart
  /// "Unknown"
  /// ```
  String get unknown => """Unknown""";

  /// ```dart
  /// "The hardware reported an event that could not be classified."
  /// ```
  String get unknown__hint =>
      """The hardware reported an event that could not be classified.""";

  /// ```dart
  /// "Unknown outage"
  /// ```
  String get outage_unknown => """Unknown outage""";

  /// ```dart
  /// "An outage without a known reason."
  /// ```
  String get outage_unknown__hint => """An outage without a known reason.""";

  /// ```dart
  /// "Starlink booting"
  /// ```
  String get outage_booting => """Starlink booting""";

  /// ```dart
  /// "The dish powered on. No service until it connects to satellites."
  /// ```
  String get outage_booting__hint =>
      """The dish powered on. No service until it connects to satellites.""";

  /// ```dart
  /// "Stowed"
  /// ```
  String get outage_stowed => """Stowed""";

  /// ```dart
  /// "The dish was stowed."
  /// ```
  String get outage_stowed__hint => """The dish was stowed.""";

  /// ```dart
  /// "Thermal shutdown"
  /// ```
  String get outage_thermal_shutdown => """Thermal shutdown""";

  /// ```dart
  /// "The dish overheated and shut down to protect the hardware."
  /// ```
  String get outage_thermal_shutdown__hint =>
      """The dish overheated and shut down to protect the hardware.""";

  /// ```dart
  /// "No schedule"
  /// ```
  String get outage_no_schedule => """No schedule""";

  /// ```dart
  /// "The dish took longer than expected to get its configuration from the Starlink network."
  /// ```
  String get outage_no_schedule__hint =>
      """The dish took longer than expected to get its configuration from the Starlink network.""";

  /// ```dart
  /// "No satellites available"
  /// ```
  String get outage_no_sats => """No satellites available""";

  /// ```dart
  /// "No satellites were available to communicate with."
  /// ```
  String get outage_no_sats__hint =>
      """No satellites were available to communicate with.""";

  /// ```dart
  /// "Obstructed"
  /// ```
  String get outage_obstructed => """Obstructed""";

  /// ```dart
  /// "An object such as a tree, pole or roof blocked the view of the satellites. Starlink needs a clear view of the sky."
  /// ```
  String get outage_obstructed__hint =>
      """An object such as a tree, pole or roof blocked the view of the satellites. Starlink needs a clear view of the sky.""";

  /// ```dart
  /// "Unable to reach satellite"
  /// ```
  String get outage_no_downlink => """Unable to reach satellite""";

  /// ```dart
  /// "The dish could not establish a link with the satellite overhead. Causes include transient obstructions, severe weather or a satellite issue."
  /// ```
  String get outage_no_downlink__hint =>
      """The dish could not establish a link with the satellite overhead. Causes include transient obstructions, severe weather or a satellite issue.""";

  /// ```dart
  /// "Network interruption"
  /// ```
  String get outage_no_pings => """Network interruption""";

  /// ```dart
  /// "The connection to the internet gateway was lost. Short interruptions usually go unnoticed."
  /// ```
  String get outage_no_pings__hint =>
      """The connection to the internet gateway was lost. Short interruptions usually go unnoticed.""";

  /// ```dart
  /// "Sleeping"
  /// ```
  String get outage_sleeping => """Sleeping""";

  /// ```dart
  /// "The dish was sleeping on its sleep schedule."
  /// ```
  String get outage_sleeping__hint =>
      """The dish was sleeping on its sleep schedule.""";

  /// ```dart
  /// "Moving when not allowed"
  /// ```
  String get outage_moving_while_not_allowed => """Moving when not allowed""";

  /// ```dart
  /// "The dish moved faster than the service plan allows, so service was restricted."
  /// ```
  String get outage_moving_while_not_allowed__hint =>
      """The dish moved faster than the service plan allows, so service was restricted.""";

  /// ```dart
  /// "High downlink packet loss"
  /// ```
  String get high_downlink_packet_loss => """High downlink packet loss""";

  /// ```dart
  /// "Router factory reset"
  /// ```
  String get router_factory_reset => """Router factory reset""";

  /// ```dart
  /// "The router was factory reset."
  /// ```
  String get router_factory_reset__hint => """The router was factory reset.""";

  /// ```dart
  /// "Router rebooted"
  /// ```
  String get router_reboot => """Router rebooted""";

  /// ```dart
  /// "The router was rebooted."
  /// ```
  String get router_reboot__hint => """The router was rebooted.""";

  /// ```dart
  /// "Router powered on"
  /// ```
  String get router_power_cycle => """Router powered on""";

  /// ```dart
  /// "The router powered on."
  /// ```
  String get router_power_cycle__hint => """The router powered on.""";

  /// ```dart
  /// "Router settings updated"
  /// ```
  String get router_config_update => """Router settings updated""";

  /// ```dart
  /// "The router settings were updated. Devices may have been briefly affected."
  /// ```
  String get router_config_update__hint =>
      """The router settings were updated. Devices may have been briefly affected.""";

  /// ```dart
  /// "Router software update"
  /// ```
  String get router_software_update => """Router software update""";

  /// ```dart
  /// "The router applied a software update and rebooted."
  /// ```
  String get router_software_update__hint =>
      """The router applied a software update and rebooted.""";

  /// ```dart
  /// "Router overheated"
  /// ```
  String get router_thermal_throttled => """Router overheated""";

  /// ```dart
  /// "The router overheated and slowed down. Keep it out of direct sunlight."
  /// ```
  String get router_thermal_throttled__hint =>
      """The router overheated and slowed down. Keep it out of direct sunlight.""";

  /// ```dart
  /// "Sky search"
  /// ```
  String get outage_sky_search => """Sky search""";

  /// ```dart
  /// "The dish was searching for satellites to connect to."
  /// ```
  String get outage_sky_search__hint =>
      """The dish was searching for satellites to connect to.""";

  /// ```dart
  /// "Router rebooted for settings"
  /// ```
  String get router_reboot_config_update => """Router rebooted for settings""";

  /// ```dart
  /// "Public IP changed"
  /// ```
  String get router_public_ipv4_change => """Public IP changed""";

  /// ```dart
  /// "The public IP address changed. Some apps may have been briefly interrupted."
  /// ```
  String get router_public_ipv4_change__hint =>
      """The public IP address changed. Some apps may have been briefly interrupted.""";

  /// ```dart
  /// "Weather interference"
  /// ```
  String get ut_alert_rain_snr_persistently_low => """Weather interference""";

  /// ```dart
  /// "Bad weather reduced the signal quality. Speeds may drop and short interruptions may occur."
  /// ```
  String get ut_alert_rain_snr_persistently_low__hint =>
      """Bad weather reduced the signal quality. Speeds may drop and short interruptions may occur.""";

  /// ```dart
  /// "Cable disconnected"
  /// ```
  String get ut_alert_eth_no_link => """Cable disconnected""";

  /// ```dart
  /// "No signal on the cable to the dish. Check that the cable is seated, the devices are powered and the cable is undamaged."
  /// ```
  String get ut_alert_eth_no_link__hint =>
      """No signal on the cable to the dish. Check that the cable is seated, the devices are powered and the cable is undamaged.""";

  /// ```dart
  /// "Slow Ethernet link"
  /// ```
  String get ut_alert_eth_slow_link => """Slow Ethernet link""";

  /// ```dart
  /// "The router-dish connection is degraded. Check that the cable is seated and undamaged."
  /// ```
  String get ut_alert_eth_slow_link__hint =>
      """The router-dish connection is degraded. Check that the cable is seated and undamaged.""";

  /// ```dart
  /// "Slow Ethernet link (100 Mbps)"
  /// ```
  String get ut_alert_eth_slow_link_100 => """Slow Ethernet link (100 Mbps)""";

  /// ```dart
  /// "The router-dish connection is degraded. Check that the cable is seated and undamaged."
  /// ```
  String get ut_alert_eth_slow_link_100__hint =>
      """The router-dish connection is degraded. Check that the cable is seated and undamaged.""";

  /// ```dart
  /// "PoP ping loss (IPv4)"
  /// ```
  String get router_pop_ipv4_ping_drop => """PoP ping loss (IPv4)""";

  /// ```dart
  /// "PoP ping loss (IPv6)"
  /// ```
  String get router_pop_ipv6_ping_drop => """PoP ping loss (IPv6)""";

  /// ```dart
  /// "High device packet loss"
  /// ```
  String get router_lan_eth_high_packet_loss => """High device packet loss""";

  /// ```dart
  /// "Wired devices on the network had high packet loss, possibly from a bad cable between the router and the device."
  /// ```
  String get router_lan_eth_high_packet_loss__hint =>
      """Wired devices on the network had high packet loss, possibly from a bad cable between the router and the device.""";

  /// ```dart
  /// "High packet loss to dish"
  /// ```
  String get router_wan_eth_high_packet_loss => """High packet loss to dish""";

  /// ```dart
  /// "High packet loss on the router's cable to the dish."
  /// ```
  String get router_wan_eth_high_packet_loss__hint =>
      """High packet loss on the router's cable to the dish.""";

  /// ```dart
  /// "DHCP server failed"
  /// ```
  String get router_dhcp_server_fail_to_start => """DHCP server failed""";

  /// ```dart
  /// "The router could not give IP addresses to devices. Rebooting the router should fix it."
  /// ```
  String get router_dhcp_server_fail_to_start__hint =>
      """The router could not give IP addresses to devices. Rebooting the router should fix it.""";

  /// ```dart
  /// "DHCP addresses exhausted"
  /// ```
  String get router_dhcp_server_exhausted => """DHCP addresses exhausted""";

  /// ```dart
  /// "The router ran out of IP addresses for new devices. Rebooting the router should fix it."
  /// ```
  String get router_dhcp_server_exhausted__hint =>
      """The router ran out of IP addresses for new devices. Rebooting the router should fix it.""";

  /// ```dart
  /// "DNS server failed (IPv4)"
  /// ```
  String get router_dns_ipv4_server_fail_to_start =>
      """DNS server failed (IPv4)""";

  /// ```dart
  /// "Without it, devices cannot reach the internet. Rebooting the router should fix it."
  /// ```
  String get router_dns_ipv4_server_fail_to_start__hint =>
      """Without it, devices cannot reach the internet. Rebooting the router should fix it.""";

  /// ```dart
  /// "DNS server failed (IPv6)"
  /// ```
  String get router_dns_ipv6_server_fail_to_start =>
      """DNS server failed (IPv6)""";

  /// ```dart
  /// "Without it, devices cannot reach the internet. Rebooting the router should fix it."
  /// ```
  String get router_dns_ipv6_server_fail_to_start__hint =>
      """Without it, devices cannot reach the internet. Rebooting the router should fix it.""";

  /// ```dart
  /// "Custom DNS not allowed"
  /// ```
  String get router_set_custom_dns_disallowed => """Custom DNS not allowed""";

  /// ```dart
  /// "Custom DNS allowed"
  /// ```
  String get router_set_custom_dns_allowed => """Custom DNS allowed""";

  /// ```dart
  /// "Wi-Fi device limit reached"
  /// ```
  String get router_max_wireless_clients => """Wi-Fi device limit reached""";

  /// ```dart
  /// "5 GHz-high device limit reached"
  /// ```
  String get router_max_5ghigh_wireless_clients =>
      """5 GHz-high device limit reached""";

  /// ```dart
  /// "Mesh changing often"
  /// ```
  String get router_mesh_topology_changing_often => """Mesh changing often""";

  /// ```dart
  /// "Too many connections"
  /// ```
  String get router_conntrack_full => """Too many connections""";

  /// ```dart
  /// "The router reached its limit of tracked connections. Connections may drop or slow down until the number goes down."
  /// ```
  String get router_conntrack_full__hint =>
      """The router reached its limit of tracked connections. Connections may drop or slow down until the number goes down.""";

  /// ```dart
  /// "Dish ping loss"
  /// ```
  String get router_dish_ping_drop => """Dish ping loss""";

  /// ```dart
  /// "Pings between the router and the dish were lost."
  /// ```
  String get router_dish_ping_drop__hint =>
      """Pings between the router and the dish were lost.""";

  /// ```dart
  /// "Dish on a LAN port"
  /// ```
  String get router_ut_connected_to_lan => """Dish on a LAN port""";

  /// ```dart
  /// "Device reconnecting often"
  /// ```
  String get client_reconnecting_often => """Device reconnecting often""";

  /// ```dart
  /// "A device disconnected repeatedly, usually because of a weak signal. Move it closer to the router."
  /// ```
  String get client_reconnecting_often__hint =>
      """A device disconnected repeatedly, usually because of a weak signal. Move it closer to the router.""";

  /// ```dart
  /// "Device switched Wi-Fi band"
  /// ```
  String get client_switching_band => """Device switched Wi-Fi band""";

  /// ```dart
  /// "Normal Wi-Fi optimization, but it may cause a brief interruption."
  /// ```
  String get client_switching_band__hint =>
      """Normal Wi-Fi optimization, but it may cause a brief interruption.""";

  /// ```dart
  /// "Device roaming between nodes"
  /// ```
  String get client_switching_upstream_mac =>
      """Device roaming between nodes""";

  /// ```dart
  /// "The device switched to another router or mesh node. Normal, but it may cause a brief interruption."
  /// ```
  String get client_switching_upstream_mac__hint =>
      """The device switched to another router or mesh node. Normal, but it may cause a brief interruption.""";

  /// ```dart
  /// "Mesh connection changing"
  /// ```
  String get router_mesh_connection_changing => """Mesh connection changing""";

  /// ```dart
  /// "Weak mesh connection"
  /// ```
  String get mesh_backhaul_low_phy => """Weak mesh connection""";

  /// ```dart
  /// "A mesh node has a weak link to the main router. Move it closer or reduce obstacles between them."
  /// ```
  String get mesh_backhaul_low_phy__hint =>
      """A mesh node has a weak link to the main router. Move it closer or reduce obstacles between them.""";

  /// ```dart
  /// "Heavy Wi-Fi interference"
  /// ```
  String get router_high_overlapping_bss => """Heavy Wi-Fi interference""";

  /// ```dart
  /// "Nearby Wi-Fi networks use the same channels. Moving the router may help."
  /// ```
  String get router_high_overlapping_bss__hint =>
      """Nearby Wi-Fi networks use the same channels. Moving the router may help.""";

  /// ```dart
  /// "Device using too many connections"
  /// ```
  String get client_excessive_network_connections =>
      """Device using too many connections""";

  /// ```dart
  /// "A device opened an unusually high number of connections, for example peer-to-peer file sharing or malware. This can overload the router."
  /// ```
  String get client_excessive_network_connections__hint =>
      """A device opened an unusually high number of connections, for example peer-to-peer file sharing or malware. This can overload the router.""";

  /// ```dart
  /// "Slow wired device link"
  /// ```
  String get router_lan_eth_low_speed => """Slow wired device link""";

  /// ```dart
  /// "Radio disabled"
  /// ```
  String get outage_inhibit_rf => """Radio disabled""";

  /// ```dart
  /// "The dish's phased array was disabled manually (Inhibit RF)."
  /// ```
  String get outage_inhibit_rf__hint =>
      """The dish's phased array was disabled manually (Inhibit RF).""";

  /// ```dart
  /// "Unstable mesh connection"
  /// ```
  String get router_mesh_backhaul_flapping => """Unstable mesh connection""";

  /// ```dart
  /// "A mesh node's link to the main router is unstable. Reboot the node or move it closer."
  /// ```
  String get router_mesh_backhaul_flapping__hint =>
      """A mesh node's link to the main router is unstable. Reboot the node or move it closer.""";

  /// ```dart
  /// "Problem reported"
  /// ```
  String get ut_alert_user_reported_issue => """Problem reported""";

  /// ```dart
  /// "A problem was reported from the Starlink app."
  /// ```
  String get ut_alert_user_reported_issue__hint =>
      """A problem was reported from the Starlink app.""";

  /// ```dart
  /// "Router WAN port down"
  /// ```
  String get router_wan_eth_down_fdir => """Router WAN port down""";

  /// ```dart
  /// "Extreme battery temperature"
  /// ```
  String get ut_alert_battery_near_temp_shutdown =>
      """Extreme battery temperature""";

  /// ```dart
  /// "The battery neared its temperature limit; the dish may shut down to protect it. Keep it out of direct sun and extreme cold."
  /// ```
  String get ut_alert_battery_near_temp_shutdown__hint =>
      """The battery neared its temperature limit; the dish may shut down to protect it. Keep it out of direct sun and extreme cold.""";

  /// ```dart
  /// "Battery not charging"
  /// ```
  String get ut_alert_battery_temp_charging_disabled =>
      """Battery not charging""";

  /// ```dart
  /// "The battery temperature is outside the charging range. Charging resumes when it returns to normal."
  /// ```
  String get ut_alert_battery_temp_charging_disabled__hint =>
      """The battery temperature is outside the charging range. Charging resumes when it returns to normal.""";

  /// ```dart
  /// "Battery charging slowly"
  /// ```
  String get ut_alert_battery_temp_charging_capped =>
      """Battery charging slowly""";

  /// ```dart
  /// "Charging slowed down to protect the battery from high temperature."
  /// ```
  String get ut_alert_battery_temp_charging_capped__hint =>
      """Charging slowed down to protect the battery from high temperature.""";
}

Map<String, String> get messagesMap => {
  """general.lang""": """English""",
  """general.app_name""": """StarDebug""",
  """general.language""": """Language""",
  """general.close""": """Close""",
  """general.cancel""": """Cancel""",
  """general.next""": """Next""",
  """general.back""": """Back""",
  """general.save""": """Save""",
  """general.no_changes""": """No changes""",
  """general.try_again""": """Try again""",
  """general.loading""": """Loading ...""",
  """general.loading_error""": """Loading error occurred""",
  """general.error_occured""": """Error occurred""",
  """general.refresh""": """Refresh""",
  """general.copied_to_clipboard""": """Copied to clipboard""",
  """general.confirm""": """Confirm""",
  """general.reject""": """Reject""",
  """general.no_items""": """No items""",
  """general.got_it""": """Got it""",
  """general.ok""": """OK""",
  """general.select_lang""": """Select language""",
  """general.change_language""": """Change language""",
  """general.dish""": """Dish""",
  """general.router""": """Router""",
  """general.security""": """Security""",
  """general.device_app""": """Device App""",
  """general.open_json_file""": """Open JSON file""",
  """general.open_clipboard""": """Open JSON from the clipboard""",
  """general.debug_data_viewer""": """Debug Data Viewer""",
  """general.no_data_found""": """No data found""",
  """general.dark_mode""": """Dark mode""",
  """general.online""": """Online""",
  """general.version""": """Version""",
  """general.charts""": """Charts""",
  """general.save_debug_data""": """Save debug data""",
  """general.to_clipboard""": """To clipboard""",
  """general.to_file""": """To file""",
  """general.save_as""": """Save as""",
  """general.share""": """Share""",
  """general.view_in_app""": """View in the app""",
  """general.reboot""": """Reboot""",
  """general.stow""": """Stow""",
  """general.unstow""": """Unstow""",
  """general.inhibit_gps""": """Inhibit GPS""",
  """general.uninhibit_gps""": """Uninhibit GPS""",
  """general.dump_created_time""": """Dump created time""",
  """general.no_alerts""": """No alerts""",
  """general.confirmation""": """Confirmation""",
  """general.just_now""": """Just now""",
  """general.should_not_be_empty""": """Should not be empty""",
  """general.yes""": """yes""",
  """general.no""": """no""",
  """general.not_specified""": """not specified""",
  """recent.search""": """Search""",
  """recent.no_options""": """No options to show""",
  """my.my_starlinks""": """My Starlinks""",
  """my.snapshots""": """Snapshots""",
  """my.delete_all_dished_prompt""":
      """Do you want to delete data for ALL dishes?""",
  """about.about""": """About""",
  """about.about_starlink_for_ukraine""": """About Narodnyi Starlink""",
  """about.starlink_for_ukraine""": """Narodnyi Starlink""",
  """about.starlink_for_ukraine_in_fb""": """Narodnyi Starlink on Facebook""",
  """about.about_text""": """This application was created as part of the volunteer initiative "**Narodnyi Starlink**" for the needs 
of people who care about the availability of communications even in the places where 
the russian aggressor is trying to turn cities into ashes.
""",
  """about.project_on_github""": """Project on GitHub""",
  """settings.settings""": """Settings""",
  """settings.auto_store_dish_log""": """Autostore snapshots""",
  """settings.auto_store_dish_log_sub""":
      """Store snapshots automatically from Starlink Live in My Starlinks""",
  """valkyrie.valkyrie_check""": """Valkyrie Check""",
  """valkyrie.valkyrie_check_sub""": """Checks whether router BSSID (wireless MAC address) is found in databases from Valkyrie.""",
  """valkyrie.found""": """Found""",
  """valkyrie.not_found""": """Not found""",
  """valkyrie.hint""": """Checks whether the router BSSID (wireless MAC address) is in the Valkyrie databases.

  - **Found** - the router's location may be visible online.
  - **Not found** - not in the database, at least not yet.

A known BSSID can reveal where connected devices are, and the route of a moving router.
For security-critical use, change it regularly: since about January 2023, a factory reset
gives the router a new random BSSID.
""",
  """wifi.setup""": """Setup""",
  """wifi.setup_wifi""": """Set up Wi-Fi""",
  """wifi.network_name""": """Network name""",
  """wifi.password""": """Network password""",
  """wifi.skip""": """Skip""",
  """wifi.apply""": """Apply""",
  """wifi.bypass""": """Bypass""",
  """wifi.setup_ssid_and_password""": """Set up SSID and password""",
  """wifi.keep_default_wifi_settings""": """STARLINK/no password""",
  """wifi.enable_bypass_mode""": """Enable bypass mode""",
  """wifi.setup_default""": """You have selected to leave the default network name "STARLINK" and no password. Confirm?""",
  """wifi.setup_bypass""": """You have selected to enable bypass mode. The router will not be accessible in this mode until a factory reset. Confirm?""",
  """wifi.more_8_chars""": """8 chars or more""",
  """live.starlink_live""": """Starlink Live""",
  """live.check_update""": """Check update""",
  """live.outages""": """Outages""",
  """live.event_logs""": """Event log""",
  """live.event_device_id""": """Device ID""",
  """live.event_band""": """Band""",
  """live.event_repeater_id""": """Repeater ID""",
  """live.event_repeater_ids""": """Repeater IDs""",
  """live.event_change""": """Change""",
  """live.event_overlapping_bss""": """Overlapping networks""",
  """live.status""": """Status""",
  """live.connecting""": """connecting""",
  """live.signal_quality_details""": """Open signal quality details""",
  """header.general""": """General""",
  """header.signal""": """Signal""",
  """header.network""": """Network""",
  """header.alerts""": """Alerts""",
  """header.device_info""": """Device info""",
  """header.config""": """Config""",
  """header.gnss_stats""": """GNSS stats""",
  """header.antenna""": """Antenna""",
  """header.ready_states""": """Ready states""",
  """header.init_duration""": """Initialization duration (sec)""",
  """header.networks""": """Networks""",
  """header.boot""": """Boot""",
  """header.client""": """Client""",
  """header.features""": """Features""",
  """header.connected_routers""": """Connected routers""",
  """header.actions""": """Actions""",
  """header.power""": """Power""",
  """header.service""": """Service""",
  """tabs.app.unknown""": """Unknown""",
  """tabs.app.app_version""": """App version""",
  """tabs.app.app_environment""": """App environment""",
  """tabs.app.app_build""": """App build""",
  """tabs.app.app_hash""": """App hash""",
  """tabs.app.app_timestamp""": """App timestamp""",
  """tabs.app.platform_os""": """Platform OS""",
  """tabs.app.platform_os_version""": """Platform OS version""",
  """tabs.app.device""": """Device""",
  """tabs.app.device_model""": """Device model""",
  """tabs.app.device_id""": """Device id""",
  """tabs.app.device_timestamp""": """Device timestamp""",
  """tabs.app.device_uptime""": """Device uptime""",
  """tabs.app.wifi_ip_address""": """Wi-Fi IP address""",
  """tabs.app.local_connection_type""": """Local connection type""",
  """tabs.app.local_connection_speed""": """Local connection speed""",
  """tabs.app.is_vpn""": """Is VPN""",
  """tabs.app.is_connected""": """Is connected""",
  """tabs.app.internet_available""": """Internet available""",
  """tabs.app.connected_via_starlink""": """Connected via Starlink""",
  """tabs.app.starlink_router_bypass_mode""": """Starlink router bypass mode""",
  """tabs.app.local_ip_address""": """Local IP address""",
  """tabs.app.gateway_ip_address""": """Gateway IP address""",
  """tabs.app.public_ip_address""": """Public IP address""",
  """tabs.app.wifi_ssid""": """Wi-Fi SSID""",
  """tabs.app.wifi_bssid""": """Wi-Fi BSSID""",
  """tabs.app.wifi_frequency""": """Wi-Fi frequency""",
  """tabs.app.wifi_signal_strength""": """Wi-Fi signal strength""",
  """tabs.app.sensors""": """Sensors""",
  """tabs.app.available""": """Available""",
  """tabs.app.active""": """Active""",
  """online.internet""": """Internet""",
  """online.starlink_internet""": """Starlink Internet""",
  """grpc.DeviceInfo.id""": """Id""",
  """grpc.DeviceInfo.hardware_version""": """Hardware revision""",
  """grpc.DeviceInfo.software_version""": """Software version""",
  """grpc.DeviceInfo.country_code""": """Country code""",
  """grpc.DeviceInfo.utc_offset_s""": """UTC offset, s""",
  """grpc.DeviceInfo.software_partitions_equal""":
      """Software partitions equal""",
  """grpc.DeviceInfo.is_dev""": """Development hardware""",
  """grpc.DeviceInfo.bootcount""": """Boot count""",
  """grpc.DeviceInfo.anti_rollback_version""": """Anti-Rollback version""",
  """grpc.DeviceInfo.is_hitl""": """is_hitl""",
  """grpc.DeviceInfo.manufactured_version""":
      """Software version (manufactured)""",
  """grpc.DeviceInfo.generation_number""": """Generation number""",
  """grpc.DeviceInfo.dish_cohoused""": """Built-in router""",
  """grpc.DeviceInfo.x_build_date""": """Build date""",
  """grpc.DeviceInfo.x_timezone""": """Timezone""",
  """grpc.BootInfo.last_reason""": """Last reason""",
  """grpc.BootInfo.last_reason__hint""": """The possible options are:

- **UNKNOWN**
- **FORGOTTEN** - Boot reason was not recorded.
- **POWER_CYCLE** - Device was power cycled.
- **COMMAND** - Reboot was commanded.
- **SOFTWARE_UPDATE** - Reboot after a software update.
- **CONFIG_UPDATE** - Reboot after a configuration update.
- **UPTIME_FDIR** - Reboot triggered by uptime fault detection.
- **REPEATER_FDIR** - Reboot triggered by repeater fault detection.
- **AVIATION_ETH_WAN_FDIR** - Reboot triggered by aviation Ethernet WAN fault detection.
- **KERNEL_PANIC** - Reboot due to a kernel panic.
- **MCU_BRINGUP_FAILED_FDIR** - Reboot because MCU bringup failed.
- **AVIATION_OUTAGE_FDIR** - Reboot triggered by aviation outage fault detection.
- **SOFTWARE_WATCHDOG** - Reboot triggered by software watchdog.
- **INTENTIONAL_KERNEL_PANIC** - Intentional kernel panic for diagnostics.
- **HARDWARE_WATCHDOG** - Reboot triggered by hardware watchdog.
- **REPEATER_UNTRUSTED_FDIR** - Reboot triggered by untrusted repeater fault detection.
""",
  """grpc.DishOutage.cause""": """Cause""",
  """grpc.DishOutage.cause__hint""":
      """The reason why the dish is offline. The possible options are:

- **UNKNOWN**
- **BOOTING** - Dish is trying to initialize a satellite connection.
  Should not hang in this state for too long. Most of the time, it is waiting for GPS.
- **STOWED** - The dish is stowed to be packaged for storage.
- **THERMAL_SHUTDOWN** - Dish is overheated. Waiting to cool down.
- **NO_SCHEDULE** - The dish took longer than expected to get its configuration from the
  Starlink network.
- **NO_SATS** - No Starlink satellites were available to communicate with.
- **OBSTRUCTED** - Too many obstructions. The dish needs a clear view of the sky: a 110° cone
  around where it points (140° for High Performance dishes).
- **NO_DOWNLINK** - No downlink from satellites is established.
- **NO_PINGS** - The dish is not receiving any pings from the network.
- **ACTUATOR_ACTIVITY** - The dish actuators are moving (tilting or rotating).
- **CABLE_TEST** - The dish is performing a cable diagnostics test.
- **SLEEPING** - The dish is in power save (sleep) mode.
- **SKY_SEARCH** - The dish is searching the sky for satellites.
- **INHIBIT_RF** - The dish radio (phased array) was disabled manually, e.g. with Inhibit RF.
""",
  """grpc.DishOutage.start_timestamp_ns""": """Start timestamp, ns""",
  """grpc.DishOutage.duration_ns""": """Duration, ns""",
  """grpc.DishOutage.did_switch""": """Did switch""",
  """grpc.DishGpsStats.gps_valid""": """GPS valid""",
  """grpc.DishGpsStats.gps_valid__hint""":
      """Whether the dish has acquired a valid GPS fix.""",
  """grpc.DishGpsStats.gps_sats""": """GPS satellites""",
  """grpc.DishGpsStats.gps_sats__hint""":
      """Number of GPS satellites currently visible to the dish.""",
  """grpc.DishGpsStats.no_sats_after_ttff""":
      """No GPS satellites after a first fix""",
  """grpc.DishGpsStats.no_sats_after_ttff__hint""": """Whether GPS satellite visibility was lost after Time To First Fix (TTFF). May indicate GPS antenna issues.""",
  """grpc.DishGpsStats.inhibit_gps""": """GPS inhibited""",
  """grpc.DishGpsStats.inhibit_gps__hint""":
      """The dish ignores its own GPS and uses another location source.""",
  """grpc.DishGpsStats.pnt_filter_convergence_state""":
      """Position filter state""",
  """grpc.DishGpsStats.pnt_filter_convergence_state__hint""": """State of the dish's position, navigation and timing (PNT) filter. The possible options are:

- **FILTER_RESET** - The filter was reset and is not estimating yet.
- **FILTER_UNCONVERGED** - Running, but not converged yet.
- **FILTER_CONVERGED** - Converged; the estimate is stable.
- **FILTER_FAULTED** - The filter has faulted.
- **FILTER_INVALID** - The state is invalid.
""",
  """grpc.DishBatteryStats.state_of_charge""": """Battery charge""",
  """grpc.DishBatteryStats.is_charging""": """Charging""",
  """grpc.DishBatteryStats.power_source""": """Power source""",
  """grpc.DishBatteryStats.power_source__hint""": """The possible options are:

- **usbc** - The dish is powered through its USB-C port.
- **battery** - The dish is running on its battery.
- **usbc_and_battery** - USB-C power and the battery are both in use.
""",
  """grpc.DishBatteryStats.battery_attached""": """Battery attached""",
  """grpc.DishBatteryStats.battery_attached__hint""": """Whether a battery is attached. Starlink Mini 2 can also run without it.""",
  """grpc.DishBatteryStats.power_w""": """Battery power, W""",
  """grpc.DishBatteryStats.power_w__hint""": """Current battery power reported by the dish. The protocol does not document whether the sign differs between charging and discharging.""",
  """grpc.DishBatteryStats.time_to_charge_minutes""": """Time to full charge""",
  """grpc.DishBatteryStats.time_to_empty_minutes""": """Time to empty""",
  """grpc.DishBatteryStats.temperature_c""": """Battery temperature, °C""",
  """grpc.DishUsbcStats.power_w""": """USB-C power, W""",
  """grpc.DishUsbcStats.power_w__hint""":
      """Current power on the dish USB-C port.""",
  """grpc.DishUsbcStats.max_power_w""": """USB-C max power, W""",
  """grpc.DishUsbcStats.max_power_w__hint""": """Maximum power the connected USB-C power supply can deliver. Starlink recommends a 100 W (20 V / 5 A) USB-PD source for Starlink Mini.""",
  """grpc.DishUsbcStats.source_detected""": """USB-C power source detected""",
  """grpc.DishUsbcStats.source_detected__hint""": """A power supply connected to the USB-C port is charging or powering the dish.""",
  """grpc.DishUsbcStats.sink_detected""": """Powering a USB-C device""",
  """grpc.DishUsbcStats.sink_detected__hint""": """The dish supplies power through its USB-C port to a connected device, working as a power bank (Starlink Mini 2).""",
  """grpc.DishReadyStates.cady""": """Clock generator""",
  """grpc.DishReadyStates.scp""": """RFFE bus interface""",
  """grpc.DishReadyStates.l1l2""": """Modem L1L2""",
  """grpc.DishReadyStates.xphy""": """Xilinx XPHY interface""",
  """grpc.DishReadyStates.aap""": """Digital beamformers""",
  """grpc.DishReadyStates.rf""": """RF front end""",
  """grpc.DishInitDuration.attitudeInitialization""":
      """Attitude initialization""",
  """grpc.DishInitDuration.attitudeInitialization_hint""": """Time until the dish determined its orientation (which way is up and how it is tilted).""",
  """grpc.DishInitDuration.burstDetected""": """Burst detected""",
  """grpc.DishInitDuration.burstDetected_hint""":
      """Time until the dish first heard a Starlink satellite signal.""",
  """grpc.DishInitDuration.ekfConverged""": """EKF converged""",
  """grpc.DishInitDuration.ekfConverged_hint""": """Time until the dish's orientation estimate (EKF filter) became stable.""",
  """grpc.DishInitDuration.firstCplane""": """First CPlane""",
  """grpc.DishInitDuration.firstCplane_hint""": """Time until the dish received its first control-plane packet from a satellite.""",
  """grpc.DishInitDuration.firstPopPing""": """First PoP ping""",
  """grpc.DishInitDuration.firstPopPing_hint""": """Time until the first ping to the Point of Presence (PoP) on the ground.""",
  """grpc.DishInitDuration.gpsValid""": """GPS valid""",
  """grpc.DishInitDuration.gpsValid_hint""":
      """Time until the dish got a valid GPS position.""",
  """grpc.DishInitDuration.initialNetworkEntry""": """Initial network entry""",
  """grpc.DishInitDuration.initialNetworkEntry_hint""":
      """Time until the dish first joined the Starlink network.""",
  """grpc.DishInitDuration.networkSchedule""": """Network schedule""",
  """grpc.DishInitDuration.networkSchedule_hint""": """Time until the dish received its first network schedule (when to talk to which satellite).""",
  """grpc.DishInitDuration.rfReady""": """RF ready""",
  """grpc.DishInitDuration.rfReady_hint""": """Time until the antenna (RF, XPHY, SCP) finished initializing without errors.""",
  """grpc.DishInitDuration.stableConnection""": """Stable connection""",
  """grpc.DishInitDuration.stableConnection_hint""":
      """Time until the connection to the network became stable.""",
  """grpc.DishConfig.snow_melt_mode""": """Snow melt mode""",
  """grpc.DishConfig.snow_melt_mode__hint""": """The possible options are:

- **AUTO** - Automatic: heats up when snow is detected.
- **ALWAYS_ON** - Pre-heat: keeps warm to resist snow build-up; uses more power.
- **ALWAYS_OFF** - Off: never uses extra power to melt snow.
""",
  """grpc.DishConfig.location_request_mode""": """Location request mode""",
  """grpc.DishConfig.location_request_mode__hint""":
      """The possible options are:
- **NONE** - Starlink does not expose its location to the local network.
- **LOCAL** - Starlink exposes its location to the local network via DHCP and dish API.

In order to change this setting, you need the original Starlink app with a logged-in account 
with internet access and dish access. You can find this setting in 
*Advanced* -> *Debug Data* -> *Allow access on local network*.
""",
  """grpc.DishConfig.level_dish_mode""": """Level dish mode""",
  """grpc.DishConfig.level_dish_mode__hint""": """The possible options are:

- **TILT_LIKE_NORMAL** - Automatic (recommended): the dish aligns itself for best performance.
- **FORCE_LEVEL** - Flat: best if the dish is often used while moving. It may not be
  completely flat, so snow and rain can run off.
""",
  """grpc.DishConfig.power_save_start_minutes""":
      """Power save start minutes""",
  """grpc.DishConfig.power_save_duration_minutes""":
      """Power save duration minutes""",
  """grpc.DishConfig.power_save_mode""": """Power save mode""",
  """grpc.DishConfig.power_save_mode__hint""": """You can set a sleep mode for your Starlink. Starlink won't provide Internet or melt snow while sleeping.""",
  """grpc.DishConfig.swupdate_reboot_hour""": """Software update reboot time""",
  """grpc.DishConfig.swupdate_reboot_hour__hint""": """The dish reboots to install downloaded software updates in a window around this hour, in the dish's local time. You can select it in the Starlink app; the default is around 3:00.""",
  """grpc.DishConfig.loss_of_ext_power_auto_off""":
      """Auto-off after losing external power""",
  """grpc.DishConfig.loss_of_ext_power_auto_off__hint""": """When enabled, a dish running on its battery turns off after external power has been lost for the shown time. The behavior is inferred from the protocol; the reboot reason after such a shutdown is BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF.""",
  """grpc.DishConfig.no_burst_auto_off""":
      """Auto-off without satellite signal""",
  """grpc.DishConfig.no_burst_auto_off__hint""": """When enabled, a dish running on its battery turns off after receiving no satellite bursts for the shown time, saving battery when there is no service. The behavior is inferred from the protocol; the reboot reason after such a shutdown is BATTERY_NO_BURST_AUTO_OFF.""",
  """grpc.DishObstructionStats.fraction_obstructed""":
      """Fraction obstructed""",
  """grpc.DishObstructionStats.fraction_obstructed__hint""": """Obstruction fraction reported by the dish. Its calculation is not specified here; do not interpret it as measured sky area or as the map's blocked-cell percentage.""",
  """grpc.DishObstructionStats.valid_s""": """Time valid""",
  """grpc.DishObstructionStats.valid_s__hint""": """Duration for which obstruction data has been collected and is considered valid.""",
  """grpc.DishObstructionStats.currently_obstructed""":
      """Currently obstructed""",
  """grpc.DishObstructionStats.currently_obstructed__hint""":
      """Whether the dish signal is currently blocked by an obstruction.""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_duration_s""":
      """Average prolonged obstruction duration""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_duration_s__hint""":
      """Average duration of prolonged signal obstructions.""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_interval_s""":
      """Average prolonged obstruction interval""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_interval_s__hint""":
      """Average time between prolonged obstructions.""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_valid""":
      """Average prolonged obstruction valid""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_valid__hint""": """Whether enough data has been collected for prolonged obstruction statistics to be reliable.""",
  """grpc.DishObstructionStats.time_obstructed""": """Time obstructed""",
  """grpc.DishObstructionStats.time_obstructed__hint""":
      """Total fraction of time the dish signal has been obstructed.""",
  """grpc.DishObstructionStats.patches_valid""": """Patches valid""",
  """grpc.DishObstructionStats.patches_valid__hint""":
      """Whether the obstruction map patches contain valid data.""",
  """grpc.DishGetStatus.uptime_s""": """Uptime""",
  """grpc.DishGetStatus.signal_quality""": """Signal quality""",
  """grpc.DishGetStatus.signal_quality__hint""": """Signal quality reported by the dish, shown as a percentage: 0 % means no signal and 100 % an ideal signal. The dish sends a value from 0 to 1. It is not a raw SNR value, and how the dish calculates it is not documented.

Colors are the app's own estimate: green from 80 %, amber from 25 %, red below 25 %. For example, a Starlink Mini under trees reports about 50–70 %.
""",
  """grpc.DishGetStatus.uptime_s__hint""":
      """Time the dish has been running since the last reboot.""",
  """grpc.DishGetStatus.seconds_to_first_nonempty_slot""":
      """Seconds to first non-empty slot""",
  """grpc.DishGetStatus.seconds_to_first_nonempty_slot__hint""": """Time until the dish has its next scheduled communication slot with a satellite.""",
  """grpc.DishGetStatus.fraction_obstructed""": """fraction_obstructed""",
  """grpc.DishGetStatus.valid_s""": """valid_s""",
  """grpc.DishGetStatus.currently_obstructed""": """currently_obstructed""",
  """grpc.DishGetStatus.avg_prolonged_obstruction_duration_s""":
      """avg_prolonged_obstruction_duration_s""",
  """grpc.DishGetStatus.avg_prolonged_obstruction_interval_s""":
      """avg_prolonged_obstruction_interval_s""",
  """grpc.DishGetStatus.avg_prolonged_obstruction_valid""":
      """avg_prolonged_obstruction_valid""",
  """grpc.DishGetStatus.time_obstructed""": """time_obstructed""",
  """grpc.DishGetStatus.patches_valid""": """patches_valid""",
  """grpc.DishGetStatus.dlBandwidthRestrictedReason""":
      """Bandwidth restriction (download)""",
  """grpc.DishGetStatus.ulBandwidthRestrictedReason""":
      """Bandwidth restriction (upload)""",
  """grpc.DishGetStatus.bandwidth_restricted__hint""":
      """Why the dish limits speed in this direction. The possible options are:

- **NO_LIMIT** - No restriction.
- **OVERAGE_LIMIT** - Out of high-speed data.
- **LOW_SPEED_POLICY_LIMIT** - Low-speed plan.
""",
  """grpc.DishGetStatus.account_shard""": """Account shard""",
  """grpc.DishGetStatus.nat_flag""": """NAT""",
  """grpc.DishGetStatus.user_debug_mode_enabled""": """User debug mode""",
  """grpc.DishGetStatus.treat_as_metered""": """Metered connection""",
  """grpc.DishGetStatus.battery_ut_power_off_rf_idle_active""":
      """Radio idle before power-off""",
  """grpc.DishGetStatus.battery_ut_power_off_rf_idle_active__hint""": """The dish has idled its radio, presumably as part of a battery auto power-off. The meaning is inferred from the field name.""",
  """grpc.DishGetStatus.battery_ut_insufficient_power_rf_idle_active""":
      """Radio idle, insufficient power""",
  """grpc.DishGetStatus.battery_ut_insufficient_power_rf_idle_active__hint""": """The dish has idled its radio because the available power is insufficient, for example a weak USB-C source or a low battery. The meaning is inferred from the field name.""",
  """grpc.DishGetStatus.downlink_throughput_bps""": """Downlink throughput""",
  """grpc.DishGetStatus.uplink_throughput_bps""": """Uplink throughput""",
  """grpc.DishGetStatus.pop_ping_drop_rate""": """PoP ping drop rate""",
  """grpc.DishGetStatus.pop_ping_latency_ms""": """PoP ping latency, ms""",
  """grpc.DishGetStatus.pop_ping__hint""":
      """The Starlink network comprises the following components:
- User Terminals (UT)
- Satellites (SAT)
- Ground Stations (which physically connect with satellites)
- Points of Presence (PoP) (connecting with ground stations via fiber, and routing network traffic to the Internet)

**PoP Ping Latency** refers to the time taken for a packet to be transmitted from the User Terminal to a Point of Presence and back.

**PoP Ping Drop Rate** indicates the fraction of packets lost during transmission between the User Terminal and a Point of Presence.
""",
  """grpc.DishGetStatus.stow_requested""": """Stow requested""",
  """grpc.DishGetStatus.stow_requested__hint""": """Whether a stow command has been sent. When stowed, the dish folds flat for storage or transport.""",
  """grpc.DishGetStatus.boresight_azimuth_deg""": """Dish azimuth, deg""",
  """grpc.DishGetStatus.boresight_azimuth_deg__hint""": """The horizontal compass direction the dish antenna panel is currently pointing, in degrees.""",
  """grpc.DishGetStatus.boresight_elevation_deg""": """Dish elevation, deg""",
  """grpc.DishGetStatus.boresight_elevation_deg__hint""": """The vertical angle the dish antenna panel is currently pointing above the horizon, in degrees.""",
  """grpc.DishGetStatus.eth_speed_mbps""": """Ethernet speed, Mbps""",
  """grpc.DishGetStatus.eth_speed_mbps__hint""": """Link speed between the dish and the router. 1000 Mbps is expected; a lower speed usually means a damaged cable or connector.""",
  """grpc.DishGetStatus.mobility_class""": """Mobility class""",
  """grpc.DishGetStatus.mobility_class__hint""": """The possible options are:

- **STATIONARY** - The dish is installed at a fixed location (residential use).
- **NOMADIC** - The dish can be moved between locations but is not used while in motion.
- **MOBILE** - The dish is used while in motion (boats, RVs, etc.).
""",
  """grpc.DishGetStatus.is_snr_above_noise_floor""":
      """SNR above the noise floor""",
  """grpc.DishGetStatus.is_snr_above_noise_floor__hint""": """Whether the Signal-to-Noise Ratio is above the minimum threshold required for reliable communication.""",
  """grpc.DishGetStatus.class_of_service""": """Class of service""",
  """grpc.DishGetStatus.class_of_service__hint""": """The possible options are:

- **UNKNOWN**
- **CONSUMER** - Residential Starlink plan.
- **BUSINESS** - Starlink Business plan.
- **BUSINESS_PLUS** - Starlink Business Plus plan with higher priority.
- **COMMERCIAL_AVIATION** - Starlink Aviation plan for commercial aircraft.
""",
  """grpc.DishGetStatus.software_update_state""": """Software update state""",
  """grpc.DishGetStatus.software_update_state__hint""":
      """The possible options are:

- **UNKNOWN**
- **IDLE** - No software update is in progress.
- **FETCHING** - Downloading a new software update.
- **PRE_CHECK** - Running pre-update checks.
- **WRITING** - Writing the update to the partition.
- **POST_CHECK** - Running post-update verification.
- **REBOOT_REQUIRED** - Update is ready, reboot is needed to apply.
- **DISABLED** - Software updates are disabled.
- **FAULTED** - Software update process has faulted.
""",
  """grpc.DishGetStatus.seconds_until_swupdate_reboot_possible""":
      """Update reboot possible in""",
  """grpc.DishGetStatus.seconds_until_swupdate_reboot_possible__hint""": """Time until the dish may reboot to install a software update. The dish reports -1 when no such reboot is pending. The meaning is inferred from the field name.""",
  """grpc.DishGetStatus.is_snr_persistently_low""": """SNR persistently low""",
  """grpc.DishGetStatus.is_snr_persistently_low__hint""": """Whether the Signal-to-Noise Ratio has been consistently below acceptable levels. May indicate obstructions or hardware issues.""",
  """grpc.DishGetStatus.has_actuators""": """Actuators""",
  """grpc.DishGetStatus.has_actuators__hint""":
      """Whether the dish has motorized actuators for tilting and rotating.""",
  """grpc.DishGetStatus.actuator_state""": """Actuators state""",
  """grpc.DishGetStatus.actuator_state__hint""": """The possible options are:

- **IDLE** - Actuators are idle, dish is in normal operating position.
- **FULL_TILT** - Dish is fully tilted.
- **ROTATE** - Dish is rotating.
- **TILT** - Dish is tilting.
- **UNWRAP_POSITIVE** - Dish is unwrapping cables in positive direction.
- **UNWRAP_NEGATIVE** - Dish is unwrapping cables in negative direction.
- **TILT_TO_STOWED** - Dish is tilting to stowed (flat) position.
- **FAULTED** - Actuator has faulted and needs attention.
- **WAIT_TIL_STATIC** - Waiting until the dish is static before moving.
- **DRIVE_TO_MOBILE_POSITION** - Driving to mobile operating position.
- **MOBILE_WAIT** - Waiting in mobile mode.
""",
  """grpc.DishGetStatus.disablement_code""": """Service state""",
  """grpc.DishGetStatus.disablement_code__hint""": """The possible options are:

- **UNKNOWN_STATE**
- **OKAY** - Service is operating normally.
- **NO_ACTIVE_ACCOUNT** - No active Starlink account is associated with this dish. In Ukraine,
  this may also mean the terminal is not registered with the government.
- **TOO_FAR_FROM_SERVICE_ADDRESS** - The dish is too far from the registered service address.
- **IN_OCEAN** - The dish location is detected as being in the ocean.
- **BLOCKED_COUNTRY** - Starlink service is not available in this country.
- **DATA_OVERAGE_SANDBOX_POLICY** - Data cap exceeded under sandbox policy.
- **CELL_IS_DISABLED** - The Starlink cell serving this area is disabled.
- **ROAM_RESTRICTED** - Roaming is restricted for this plan or location.
- **UNKNOWN_LOCATION** - The dish cannot determine its location.
- **ACCOUNT_DISABLED** - The Starlink account has been disabled. In Ukraine, this may also mean
  the terminal is not registered with the government.
- **UNSUPPORTED_VERSION** - The dish software version is no longer supported.
- **MOVING_TOO_FAST_FOR_POLICY** - The dish is moving faster than allowed by the service plan.
- **UNDER_AVIATION_FLYOVER_LIMITS** - Below the minimum height or speed for aviation service.
- **BLOCKED_AREA** - The dish is in a restricted or blocked area.
- **OUTSIDE_HOME_REGION** - Service is restricted because the dish is outside its home region.
""",
  """grpc.DishGetStatus.reboot_reason""": """Reboot reason""",
  """grpc.DishGetStatus.reboot_reason__hint""": """The possible options are:

- **NONE**
- **MANUAL** - Reboot was triggered manually by the user.
- **LOSS_OF_COMM** - Reboot due to loss of communication with the network.
- **SWUPDATE_NOW** - Immediate software update reboot.
- **SWUPDATE_SCHEDULED** - Scheduled software update reboot.
- **APP** - Reboot requested by the Starlink app.
- **EMC** - Reboot triggered by EMC (electromagnetic compatibility) subsystem.
- **FACTORY_RESET** - Reboot after factory reset.
- **TEST_CASE** - Reboot triggered by a test case.
- **THERMAL_POWER_CUT** - Reboot due to thermal power cut protection.
- **CRITICAL_PROCESS_DIED** - A critical process crashed, forcing a reboot.
- **NO_RF_READY** - RF front end failed to initialize.
- **POSTPONED_LOSS_OF_COMM** - Postponed reboot after loss of communication.
- **SWUPDATE_STATIONARY** - Software update reboot while stationary.
- **AAP_CRASH** - Digital beamformer (AAP) crash.
- **XP70_SACS** - XP70 SACS subsystem failure.
- **INE_FAILED** - Initial network entry failed.
- **KERNEL_TAINTED** - The kernel was tainted (e.g. by a module error).
- **MINI2_AUTO_OFF** - Legacy automatic power-off reason (deprecated).
- **BATTERY_AUTO_OFF** - Legacy automatic power-off related to battery operation (deprecated; replaced by the two reasons below).
- **BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF** - The dish turned itself off while running on battery after losing external power. See *Auto-off after losing external power* in Config.
- **BATTERY_NO_BURST_AUTO_OFF** - The dish turned itself off while running on battery after receiving no satellite signal. See *Auto-off without satellite signal* in Config.
- **BUTTON_POWER_OFF** - The dish was turned off with its power button.
- **MCU_BUTTON_POWER_OFF** - Power-off by button, handled by the dish's power-management microcontroller (MCU). The difference from BUTTON_POWER_OFF is not documented.
""",
  """grpc.AlignmentStats.has_actuators""": """has_actuators""",
  """grpc.AlignmentStats.actuator_state""": """actuator_state""",
  """grpc.AlignmentStats.tilt_angle_deg""": """tilt_angle_deg""",
  """grpc.AlignmentStats.boresight_azimuth_deg""": """Dish azimuth, deg""",
  """grpc.AlignmentStats.boresight_elevation_deg""": """Dish elevation, deg""",
  """grpc.AlignmentStats.attitude_estimation_state""":
      """Attitude estimation state""",
  """grpc.AlignmentStats.attitude_estimation_state__hint""":
      """The possible options are:

- **FILTER_RESET** - Attitude filter has been reset, not yet estimating.
- **FILTER_UNCONVERGED** - Attitude filter is running but has not yet converged.
- **FILTER_CONVERGED** - Attitude filter has converged, position estimation is stable.
- **FILTER_FAULTED** - Attitude filter has faulted.
- **FILTER_INVALID** - Attitude filter state is invalid.
""",
  """grpc.AlignmentStats.attitude_uncertainty_deg""":
      """Attitude uncertainty, deg""",
  """grpc.AlignmentStats.desired_boresight_azimuth_deg""":
      """Target azimuth, deg""",
  """grpc.AlignmentStats.desired_boresight_azimuth_deg__hint""": """The target horizontal direction the dish should point to for optimal satellite communication, in degrees.""",
  """grpc.AlignmentStats.desired_boresight_elevation_deg""":
      """Target elevation, deg""",
  """grpc.AlignmentStats.desired_boresight_elevation_deg__hint""": """The target vertical angle the dish should point to for optimal satellite communication, in degrees.""",
  """grpc.ClientName.mac_address""": """mac_address""",
  """grpc.ClientName.given_name""": """given_name""",
  """grpc.Network.ipv4""": """ipv4""",
  """grpc.Network.client_isolation""": """client_isolation""",
  """grpc.Network.guest""": """guest""",
  """grpc.Network.landing""": """landing""",
  """grpc.Network.domain""": """domain""",
  """grpc.Network.dhcpv4_start""": """dhcpv4_start""",
  """grpc.Network.dns_disabled""": """DNS disabled""",
  """grpc.Network.get_lease_dhcp""": """Obtain DHCP lease""",
  """grpc.Network.default_route_disabled""": """Default route disabled""",
  """grpc.Network.geofence_action""": """Geofence action""",
  """grpc.BasicServiceSet.bssid""": """bssid""",
  """grpc.BasicServiceSet.bssid__hint""": """Starlink BSSID originally starts with **74:24:9f**, but due to security concerns, 
starting from approximately January 2023, Starlink routers are able to pick random BSSID on factory reset.
""",
  """grpc.BasicServiceSet.ssid""": """ssid""",
  """grpc.BasicServiceSet.band""": """band""",
  """grpc.BasicServiceSet.disable""": """disable""",
  """grpc.BasicServiceSet.hidden""": """hidden""",
  """grpc.BasicServiceSet.iface_name""": """iface_name""",
  """grpc.BasicServiceSet.auth""": """auth""",
  """grpc.WifiConfig.country_code""": """Country code""",
  """grpc.WifiConfig.setup_complete""": """Setup complete""",
  """grpc.WifiConfig.version""": """Version""",
  """grpc.WifiConfig.channel_2ghz""": """channel_2ghz""",
  """grpc.WifiConfig.channel_5ghz""": """channel_5ghz""",
  """grpc.WifiConfig.is_repeater""": """is_repeater""",
  """grpc.WifiConfig.boot_count""": """Boot count""",
  """grpc.WifiConfig.bridged_network_group_override""":
      """Bridged network group override""",
  """grpc.WifiConfig.lan_port""": """LAN port""",
  """grpc.WifiConfig.string""": """string""",
  """grpc.WifiConfig.bypass_mode""": """bypass_mode""",
  """grpc.WifiConfig.apply_dynamic_keys""": """apply_dynamic_keys""",
  """grpc.WifiConfig.dfs_enabled""": """dfs_enabled""",
  """grpc.WifiConfig.incarnation""": """incarnation""",
  """grpc.WifiConfig.wireless_mode_2ghz""": """wireless_mode_2ghz""",
  """grpc.WifiConfig.wireless_mode_5ghz""": """wireless_mode_5ghz""",
  """grpc.WifiConfig.ht_bandwidth_2ghz""": """ht_bandwidth_2ghz""",
  """grpc.WifiConfig.ht_bandwidth_5ghz""": """ht_bandwidth_5ghz""",
  """grpc.WifiConfig.vht_bandwidth""": """vht_bandwidth""",
  """grpc.WifiConfig.is_aviation""": """is_aviation""",
  """grpc.WifiConfig.secure_dns""": """secure_dns""",
  """grpc.WifiConfig.ap_mode""": """ap_mode""",
  """grpc.WifiConfig.disable_mesh_onboarding""": """disable_mesh_onboarding""",
  """grpc.WifiConfig.pin_country_code""": """pin_country_code""",
  """grpc.WifiConfig.custom_power_table""": """custom_power_table""",
  """grpc.WifiConfig.use_public_services""": """use_public_services""",
  """grpc.WifiConfig.disable_automated_speedtests""":
      """disable_automated_speedtests""",
  """grpc.WifiConfig.channel_5ghz_high""": """channel_5ghz_high""",
  """grpc.WifiConfig.wireless_mode_5ghz_high""": """wireless_mode_5ghz_high""",
  """grpc.WifiConfig.ht_bandwidth_5ghz_high""": """ht_bandwidth_5ghz_high""",
  """grpc.WifiConfig.vht_bandwidth_5ghz_high""": """vht_bandwidth_5ghz_high""",
  """grpc.WifiConfig.enable_umbilical_vlan""": """enable_umbilical_vlan""",
  """grpc.WifiConfig.outdoor_mode""": """outdoor_mode""",
  """grpc.WifiConfig.disable_2ghz""": """disable_2ghz""",
  """grpc.WifiConfig.disable_5ghz""": """disable_5ghz""",
  """grpc.WifiConfig.disable_5ghz_high""": """disable_5ghz_high""",
  """grpc.WifiConfig.disable_x_mesh_backhaul""": """disable_x_mesh_backhaul""",
  """grpc.WifiConfig.tx_power_level_2ghz""": """tx_power_level_2ghz""",
  """grpc.WifiConfig.tx_power_level_5ghz""": """tx_power_level_5ghz""",
  """grpc.WifiConfig.tx_power_level_5ghz_high""":
      """tx_power_level_5ghz_high""",
  """grpc.PingMetrics.in_unhappy_hour_2s""": """in_unhappy_hour_2s""",
  """grpc.PingMetrics.in_unhappy_hour_5s""": """in_unhappy_hour_5s""",
  """grpc.PingMetrics.drop_rate_5m""": """drop_rate_5m""",
  """grpc.PingMetrics.latency_5m""": """latency_5m""",
  """grpc.RxTxStats.bytes""": """bytes""",
  """grpc.RxTxStats.count_errors""": """count_errors""",
  """grpc.RxTxStats.nss""": """nss""",
  """grpc.RxTxStats.mcs""": """mcs""",
  """grpc.RxTxStats.bandwidth""": """bandwidth""",
  """grpc.RxTxStats.guard_ns""": """guard_ns""",
  """grpc.RxTxStats.rate_mbps""": """rate_mbps""",
  """grpc.RxTxStats.airtime_fraction_last_1s""": """airtime_fraction_last_1s""",
  """grpc.RxTxStats.sampled_packets""": """sampled_packets""",
  """grpc.RxTxStats.sampled_packets_retried""": """sampled_packets_retried""",
  """grpc.RxTxStats.sampled_packets_dropped""": """sampled_packets_dropped""",
  """grpc.RxTxStats.phy_mode""": """phy_mode""",
  """grpc.RxTxStats.success_bytes""": """success_bytes""",
  """grpc.WifiClient.name""": """name""",
  """grpc.WifiClient.link_address""": """Link MAC address""",
  """grpc.WifiClient.using_mlo""": """Multi-link operation (MLO)""",
  """grpc.WifiClient.using_mlo__hint""":
      """Whether this client is using Wi-Fi multi-link operation.""",
  """grpc.WifiClient.mac_address""": """MAC address""",
  """grpc.WifiClient.ip_address""": """IP address""",
  """grpc.WifiClient.signal_strength""": """Signal strength""",
  """grpc.WifiClient.rx_stats""": """rx_stats""",
  """grpc.WifiClient.tx_stats""": """tx_stats""",
  """grpc.WifiClient.associated_time_s""": """Associated time, s""",
  """grpc.WifiClient.mode_str""": """mode_str""",
  """grpc.WifiClient.iface""": """Interface""",
  """grpc.WifiClient.snr""": """Signal to noise""",
  """grpc.WifiClient.psmode""": """psmode""",
  """grpc.WifiClient.channel_width""": """channel_width""",
  """grpc.WifiClient.upstream_mac_address""": """upstream_mac_address""",
  """grpc.WifiClient.role""": """Role""",
  """grpc.WifiClient.device_id""": """device_id""",
  """grpc.WifiClient.swq_checks""": """swq_checks""",
  """grpc.WifiClient.swq_checks_non_empty""": """swq_checks_non_empty""",
  """grpc.WifiClient.mib_steer_state""": """mib_steer_state""",
  """grpc.WifiClient.mib_steer_method""": """mib_steer_method""",
  """grpc.WifiClient.btm_requests""": """btm_requests""",
  """grpc.WifiClient.btm_requests_success""": """btm_requests_success""",
  """grpc.WifiClient.domain""": """domain""",
  """grpc.WifiClient.dot11v_support""": """dot11v_support""",
  """grpc.WifiClient.iface_name""": """iface_name""",
  """grpc.WifiClient.steer_req_success_last_1h""":
      """steer_req_success_last_1h""",
  """grpc.WifiClient.steer_req_fail_last_1h""": """steer_req_fail_last_1h""",
  """grpc.WifiClient.steer_req_fail_and_dissoc_last_1h""":
      """steer_req_fail_and_dissoc_last_1h""",
  """grpc.WifiClient.steer_state""": """steer_state""",
  """grpc.WifiClient.given_name""": """given_name""",
  """grpc.WifiClient.hops_from_controller""": """hops_from_controller""",
  """grpc.WifiClient.est_tx_rate_mbps_from_controller""":
      """est_tx_rate_mbps_from_controller""",
  """grpc.WifiClient.est_rx_rate_mbps_from_controller""":
      """est_rx_rate_mbps_from_controller""",
  """grpc.WifiClient.hardware_version""": """hardware_version""",
  """grpc.WifiClient.software_version""": """software_version""",
  """grpc.WifiClient.api_version""": """api_version""",
  """grpc.WifiClient.ping_metrics""": """ping_metrics""",
  """grpc.WifiClient.ipv6_addresses""": """IPv6 addresses""",
  """grpc.WifiClient.x_rx_bytes""": """Received""",
  """grpc.WifiClient.x_tx_bytes""": """Transmitted""",
  """grpc.WifiGetStatus.captive_portal_enabled""": """Captive portal enabled""",
  """grpc.WifiGetStatus.uptime_s""": """Uptime""",
  """grpc.WifiGetStatus.ipv4_wan_address""": """WAN IPv4""",
  """grpc.WifiGetStatus.public_ipv4""": """Public IPv4""",
  """grpc.WifiGetStatus.ping_drop_rate""": """Ping drop rate""",
  """grpc.WifiGetStatus.ping_latency_ms""": """Internet ping latency, ms""",
  """grpc.WifiGetStatus.ping__hint""": """The router pings the internet many times per minute. Some dropped pings are normal and do not affect the connection.""",
  """grpc.WifiGetStatus.is_aviation""": """Aviation""",
  """grpc.WifiGetStatus.dish_ping_drop_rate""": """Dish ping drop rate""",
  """grpc.WifiGetStatus.dish_ping_latency_ms""": """Dish ping latency, ms""",
  """grpc.WifiGetStatus.dish_ping__hint""": """Pings between the router and the dish over the cable; in a Starlink Mini, between its built-in router and antenna. High values point to a cable or connection problem.""",
  """grpc.WifiGetStatus.pop_ping_drop_rate""": """PoP ping drop rate""",
  """grpc.WifiGetStatus.pop_ping_latency_ms""": """PoP ping latency, ms""",
  """grpc.WifiGetStatus.is_aviation_conformed""": """Aviation conformed""",
  """grpc.WifiGetStatus.ipv6_wan_addresses""": """WAN IPv6""",
  """grpc.WifiGetStatus.dish_ping_drop_rate_5m""":
      """Dish ping drop rate, 5m""",
  """grpc.WifiGetStatus.has_client_index""": """has_client_index""",
  """grpc.WifiGetStatus.client_index""": """client_index""",
  """obstructions.title""": """Obstruction map""",
  """obstructions.open_details""": """Open obstruction details""",
  """obstructions.clear""": """Good signal""",
  """obstructions.blocked""": """No signal""",
  """obstructions.reduced_signal""": """Reduced signal""",
  """obstructions.no_data""": """Unobserved""",
  """obstructions.invalid_map""": """Received an invalid obstruction map.""",
  """obstructions.invalid_map_capture""":
      """This capture contains an invalid obstruction map.""",
  """obstructions.waiting""":
      """Waiting for an obstruction map from the dish.""",
  """obstructions.unavailable""": """No obstruction map in this snapshot.""",
  """obstructions.earth_frame""": """True north up · Earth-relative map.""",
  """obstructions.dish_frame""":
      """Dish-relative map. Compass directions are unavailable.""",
  """obstructions.dish_frame_short""":
      """Dish-relative map · compass unavailable""",
  """obstructions.dish_frame_oriented""":
      """Projected north up · dish-relative map · approximate compass""",
  """obstructions.dish_frame_hint""": """Compass and sectors are approximate references based on the supplied dish orientation. They cannot recover past bearings if the dish moved.""",
  """obstructions.dish_frame_oriented_short""":
      """Projected north up · dish-relative map""",
  """obstructions.arrow_guide""": """White: dish direction. Dashed gold: target direction. Shorter arrows point closer to vertical; a dot is near vertical. Unavailable directions are hidden. Arrows do not show satellite positions.""",
  """obstructions.looking_downward""": """The antenna is looking downward, below the horizon. Check its mounting and orientation.""",
  """obstructions.unknown_frame""": """Map reference frame unknown. Compass directions and arrows are unavailable.""",
  """obstructions.gathering""": """No usable map observations to display yet. The dish may still be building its map.""",
  """obstructions.gathering_capture""": """Map observations were unavailable or not ready to display at capture.""",
  """obstructions.blocked_cells""": """Blocked cells (% of observed)""",
  """obstructions.cells_hint""": """Blocked percentage = no-signal cells ÷ all observed cells. Reduced-signal cells count as observed, not blocked. Unobserved cells are excluded. This is not a percentage of sky area or time obstructed.""",
  """obstructions.source""": """Source""",
  """obstructions.source_live""": """Live""",
  """obstructions.source_imported""": """Imported capture""",
  """obstructions.source_stored""": """Snapshot""",
  """obstructions.last_received""": """Last map received""",
  """obstructions.capture_map_age""": """Map received before capture""",
  """obstructions.status_received""": """Last status received""",
  """obstructions.capture_status_age""": """Status received before capture""",
  """obstructions.timing_unknown""": """Timing unavailable""",
  """obstructions.map_age""": """Time since map reception""",
  """obstructions.delayed_short""": """Updates delayed""",
  """obstructions.delayed""":
      """Map updates are delayed. Showing the last received map.""",
  """obstructions.status_delayed_short""": """Status outdated""",
  """obstructions.status_unknown_short""": """Status timing unavailable""",
  """obstructions.status_delayed""": """Dish status is outdated. Orientation and status statistics are hidden; map samples remain available.""",
  """obstructions.status_delayed_capture""": """Status was already outdated at capture. Orientation and status statistics are hidden.""",
  """obstructions.status_unknown""": """Status reception time is unavailable. Live orientation and status statistics are hidden.""",
  """obstructions.status_unknown_capture""": """Status timing is unavailable or approximate. Orientation and statistics reflect the supplied capture.""",
  """obstructions.current_signal""": """Current obstruction status""",
  """obstructions.captured_signal""": """Obstruction status at capture""",
  """obstructions.signal_blocked""": """Dish reports an obstruction""",
  """obstructions.not_blocked""": """No obstruction reported""",
  """obstructions.recorded_obstructions""": """No-signal cells recorded""",
  """obstructions.no_blocked_cells""": """No blocked cells recorded""",
  """obstructions.dish_fraction""": """Dish obstruction fraction""",
  """obstructions.time_obstructed""": """Time obstructed (dish)""",
  """obstructions.map_validity""": """Map validity (dish)""",
  """obstructions.map_valid""": """Valid""",
  """obstructions.map_not_valid""": """Not valid""",
  """obstructions.average_duration""": """Avg. prolonged obstruction""",
  """obstructions.average_interval""":
      """Avg. time between prolonged obstructions""",
  """obstructions.collection_time""": """Valid data duration (dish)""",
  """obstructions.largest_patch""": """Largest no-signal patch""",
  """obstructions.cells""": """cells""",
  """obstructions.orientation""": """Dish orientation""",
  """obstructions.dish_bearing""": """Dish azimuth""",
  """obstructions.dish_heading""": """Dish heading""",
  """obstructions.elevation""": """Dish elevation""",
  """obstructions.target_bearing""": """Target azimuth""",
  """obstructions.target_elevation""": """Target elevation""",
  """obstructions.azimuth_difference""": """Azimuth difference""",
  """obstructions.elevation_difference""": """Elevation difference""",
  """obstructions.heading_uncertain""": """When the dish points nearly straight up or down, its azimuth is poorly defined. Check elevation when assessing alignment.""",
  """obstructions.sectors""": """Blocked sectors""",
  """obstructions.sectors_hint""": """Labels show blocked % and blocked / observed cells in 45° bearing wedges, starting at north. Unobserved cells and the center are excluded; small samples are inconclusive.""",
  """obstructions.top""": """Top""",
  """obstructions.top_right""": """Top right""",
  """obstructions.right""": """Right""",
  """obstructions.bottom_right""": """Bottom right""",
  """obstructions.bottom""": """Bottom""",
  """obstructions.bottom_left""": """Bottom left""",
  """obstructions.left""": """Left""",
  """obstructions.top_left""": """Top left""",
  """obstructions.reading_map""": """How to read this map""",
  """obstructions.guide_signal""": """Colors and observations""",
  """obstructions.guide_statistics""": """Statistics""",
  """obstructions.guide_directions""": """Directions and alignment""",
  """obstructions.guide_collection""": """Collection and timing""",
  """obstructions.explanation""": """Colors show signal recorded during satellite connections over time. Blue is good signal; red is no signal. Shades between red, amber and blue show reduced signal. Gray means no usable observations, not an obstruction.""",
  """obstructions.exclusion_hint""": """An unobserved band may be the geostationary exclusion zone, where Starlink avoids transmitting and receiving to prevent interference. Other gaps may be directions the dish has not sampled.""",
  """obstructions.patterns_hint""": """Persistent no-signal regions can help compare mounting locations. The map alone cannot identify what caused a no-signal region or predict downtime. Starlink can switch to satellites in unobstructed directions when available.""",
  """obstructions.patch_hint""": """A patch groups no-signal cells that touch along an edge. Its cell count does not measure a physical obstacle. Map and sector percentages do not represent equal areas of sky.""",
  """obstructions.dish_fraction_hint""": """The dish obstruction fraction is reported separately by the dish. Its calculation may differ from the map’s blocked-cell percentage.""",
  """obstructions.time_obstructed_hint""": """Time obstructed is the dish-reported fraction of time its signal was obstructed. It is reported separately from the obstruction fraction and the map’s blocked-cell percentage.""",
  """obstructions.map_validity_hint""": """Map validity is the dish’s own flag for its obstruction map. It is shown only when the dish reports it; older firmware does not.""",
  """obstructions.orientation_hint""": """Azimuth is clockwise from true north (0°); east is 90°. Elevation is above the horizon: 0° is horizontal, 90° straight up. Target angles are the dish-reported alignment goal. Differences are target minus dish, with azimuth wrapped to ±180°.""",
  """obstructions.reception_hint""": """Reception times date the map and status responses, not individual observations in the accumulated map.""",
  """obstructions.collection_hint""": """The map fills as the dish communicates with satellites and continues to update. Initial collection can take hours; gaps alone do not show an obstruction.""",
  """obstructions.dish_frame_image""":
      """Projected north up · dish-relative map · approximate compass""",
  """obstructions.arrow_legend""": """White: dish · dashed gold: target""",
  """obstructions.sector_legend""":
      """Sectors: blocked % · blocked / observed""",
  """obstructions.heading_uncertain_short""":
      """Dish azimuth is uncertain near vertical.""",
  """sharing.format""": """Format""",
  """sharing.json""": """Debug JSON""",
  """sharing.screenshot""": """Screenshot""",
  """sharing.full_text""": """Full diagnostic text""",
  """sharing.compact_text""": """Compact inventory text""",
  """sharing.json_description""": """Structured debug data for importing into StarDebug or diagnostic tools.""",
  """sharing.screenshot_description""":
      """Dish, router, obstruction map and history in one shareable image.""",
  """sharing.full_description""": """Readable device status, configuration, events and diagnostic measurements.""",
  """sharing.compact_description""": """A short equipment record with the identifiers used for Starlink registration in Ukraine.""",
  """sharing.privacy""": """Privacy options""",
  """sharing.privacy_hint""": """Choose what to hide in every format.""",
  """sharing.credentials_hint""":
      """Passwords and access credentials are excluded from exports.""",
  """sharing.hide_ids""": """Hide terminal, router and registration IDs""",
  """sharing.hide_mac""": """Hide MAC addresses""",
  """sharing.hide_ip""": """Hide IP addresses""",
  """sharing.hide_location""": """Hide location""",
  """sharing.hide_clients""": """Hide router clients""",
  """sharing.ids""": """IDs hidden""",
  """sharing.mac""": """MAC addresses hidden""",
  """sharing.ip""": """IP addresses hidden""",
  """sharing.location""": """Location hidden""",
  """sharing.clients""": """Router clients hidden""",
  """sharing.prepare""": """Preview image""",
  """sharing.retry""": """Retry""",
  """sharing.choose_format""": """Choose a format""",
  """sharing.image""": """Image""",
  """sharing.diagnostics""": """Diagnostics""",
  """sharing.inventory""": """Inventory""",
  """sharing.preview""": """Preview""",
  """sharing.copy""": """Copy""",
  """sharing.hide_fields""":
      """Tap a category to hide or include it in every format.""",
  """sharing.identifiers""": """IDs""",
  """sharing.location_label""": """Location""",
  """sharing.clients_label""": """Router clients""",
  """sharing.hidden""": """Hidden""",
  """sharing.included""": """Included""",
  """dishAlerts.motors_stuck""": """Motors stuck""",
  """dishAlerts.motors_stuck__hint""":
      """Check for anything preventing the dish from moving.""",
  """dishAlerts.thermal_shutdown""": """Starlink overheated""",
  """dishAlerts.thermal_shutdown__hint""": """The dish shut down to cool off and will reconnect after cooling down.""",
  """dishAlerts.thermal_throttle""": """High Starlink temperature""",
  """dishAlerts.thermal_throttle__hint""":
      """The dish is hot and reduces its performance.""",
  """dishAlerts.unexpected_location""": """Unexpected location""",
  """dishAlerts.unexpected_location__hint""":
      """Use the dish at its registered location.""",
  """dishAlerts.mast_not_near_vertical""": """Mast not vertical""",
  """dishAlerts.mast_not_near_vertical__hint""":
      """Make sure the mast is mounted properly.""",
  """dishAlerts.slow_ethernet_speeds""": """Slow Ethernet link""",
  """dishAlerts.slow_ethernet_speeds__hint""": """The dish Ethernet link is slower than 1 Gbps. The connection may be unstable or slow; check the cable and connectors.""",
  """dishAlerts.slow_ethernet_speeds_100""":
      """Slow Ethernet link (100 Mbps)""",
  """dishAlerts.slow_ethernet_speeds_100__hint""": """The dish Ethernet link runs at 100 Mbps or less. The connection may be unstable or slow; check the cable and connectors.""",
  """dishAlerts.install_pending""": """Update ready""",
  """dishAlerts.install_pending__hint""":
      """A software update is ready and will be installed after a reboot.""",
  """dishAlerts.is_heating""": """Heating""",
  """dishAlerts.is_heating__hint""": """The dish is heating to melt snow.""",
  """dishAlerts.power_supply_thermal_throttle""": """Power supply overheated""",
  """dishAlerts.is_power_save_idle""": """Starlink sleeping""",
  """dishAlerts.is_power_save_idle__hint""": """The dish is sleeping on its sleep schedule. No internet or snow melt until it wakes up.""",
  """dishAlerts.dbf_telem_stale""": """Beamformer telemetry stale""",
  """dishAlerts.low_motor_current""": """Low motor current""",
  """dishAlerts.lower_signal_than_predicted""":
      """Lower signal than predicted""",
  """dishAlerts.obstruction_map_reset""": """Obstruction map reset""",
  """dishAlerts.dish_water_detected""": """Water detected (dish)""",
  """dishAlerts.router_water_detected""": """Water detected (router)""",
  """dishAlerts.upsu_router_port_slow""": """UPSU router port slow""",
  """dishAlerts.no_ethernet_link""": """No Ethernet link""",
  """dishAlerts.no_ethernet_link__hint""": """No signal on the cable to the dish. Check that the cable is seated, the devices are powered and the cable is undamaged.""",
  """routerAlerts.thermal_throttle""": """Router overheated""",
  """routerAlerts.thermal_throttle__hint""": """Speeds may be slower than expected. Keep the router out of direct sunlight.""",
  """routerAlerts.install_pending""": """Update ready""",
  """routerAlerts.install_pending__hint""":
      """A software update is ready and will be installed after a reboot.""",
  """routerAlerts.freshly_fused""": """Freshly fused""",
  """routerAlerts.lan_eth_slow_link_10""": """Slow LAN link (10 Mbps)""",
  """routerAlerts.lan_eth_slow_link_100""": """Slow LAN link (100 Mbps)""",
  """routerAlerts.wan_eth_poor_connection""": """Poor cable connection""",
  """routerAlerts.wan_eth_poor_connection__hint""": """The cable to the dish has a poor connection. Internet may be unstable or very slow.""",
  """routerAlerts.mesh_topology_changing_often""": """Mesh changing often""",
  """routerAlerts.mesh_unreliable_backhaul""": """Unreliable mesh link""",
  """routerAlerts.mesh_unreliable_backhaul__hint""": """A mesh node's link to the main router is unreliable. Move the node closer to the main router.""",
  """routerAlerts.radius_missing_process""": """RADIUS process missing""",
  """routerAlerts.eth_switch_error""": """Router hardware issue""",
  """routerAlerts.eth_switch_error__hint""":
      """There appears to be a communication issue inside the router.""",
  """routerAlerts.poe_on_dish_unreachable""": """Dish unreachable over PoE""",
  """routerAlerts.poe_fuse_blown""": """PoE fuse blown""",
  """routerAlerts.poe_router_overcurrent""": """PoE overcurrent""",
  """routerAlerts.poe_off_current_nominal""": """PoE off, current nominal""",
  """routerAlerts.poe_vin_overvoltage""": """PoE input overvoltage""",
  """routerAlerts.poe_vin_undervoltage""": """PoE input undervoltage""",
  """routerAlerts.high_cable_ping_drop_rate""": """High cable ping loss""",
  """routerAlerts.high_cable_ping_drop_rate__hint""": """Many pings between the router and the dish are lost. Check the cable and connectors.""",
  """routerAlerts.sandbox_disabled""": """Sandbox disabled""",
  """routerAlerts.only_overflight_blocked""": """Disabled when not flying""",
  """routerAlerts.only_overflight_blocked__hint""": """Starlink is disabled in this location unless the aircraft is flying.""",
  """routerAlerts.offline_networks_disabled""": """Network disabled""",
  """routerAlerts.offline_networks_disabled__hint""": """At least one Wi-Fi network is disabled because the router is offline.""",
  """routerAlerts.wired_mesh_not_using_wan_iface""":
      """Wired mesh not on WAN port""",
  """events.unknown""": """Unknown""",
  """events.unknown__hint""":
      """The hardware reported an event that could not be classified.""",
  """events.outage_unknown""": """Unknown outage""",
  """events.outage_unknown__hint""": """An outage without a known reason.""",
  """events.outage_booting""": """Starlink booting""",
  """events.outage_booting__hint""":
      """The dish powered on. No service until it connects to satellites.""",
  """events.outage_stowed""": """Stowed""",
  """events.outage_stowed__hint""": """The dish was stowed.""",
  """events.outage_thermal_shutdown""": """Thermal shutdown""",
  """events.outage_thermal_shutdown__hint""":
      """The dish overheated and shut down to protect the hardware.""",
  """events.outage_no_schedule""": """No schedule""",
  """events.outage_no_schedule__hint""": """The dish took longer than expected to get its configuration from the Starlink network.""",
  """events.outage_no_sats""": """No satellites available""",
  """events.outage_no_sats__hint""":
      """No satellites were available to communicate with.""",
  """events.outage_obstructed""": """Obstructed""",
  """events.outage_obstructed__hint""": """An object such as a tree, pole or roof blocked the view of the satellites. Starlink needs a clear view of the sky.""",
  """events.outage_no_downlink""": """Unable to reach satellite""",
  """events.outage_no_downlink__hint""": """The dish could not establish a link with the satellite overhead. Causes include transient obstructions, severe weather or a satellite issue.""",
  """events.outage_no_pings""": """Network interruption""",
  """events.outage_no_pings__hint""": """The connection to the internet gateway was lost. Short interruptions usually go unnoticed.""",
  """events.outage_sleeping""": """Sleeping""",
  """events.outage_sleeping__hint""":
      """The dish was sleeping on its sleep schedule.""",
  """events.outage_moving_while_not_allowed""": """Moving when not allowed""",
  """events.outage_moving_while_not_allowed__hint""": """The dish moved faster than the service plan allows, so service was restricted.""",
  """events.high_downlink_packet_loss""": """High downlink packet loss""",
  """events.router_factory_reset""": """Router factory reset""",
  """events.router_factory_reset__hint""": """The router was factory reset.""",
  """events.router_reboot""": """Router rebooted""",
  """events.router_reboot__hint""": """The router was rebooted.""",
  """events.router_power_cycle""": """Router powered on""",
  """events.router_power_cycle__hint""": """The router powered on.""",
  """events.router_config_update""": """Router settings updated""",
  """events.router_config_update__hint""": """The router settings were updated. Devices may have been briefly affected.""",
  """events.router_software_update""": """Router software update""",
  """events.router_software_update__hint""":
      """The router applied a software update and rebooted.""",
  """events.router_thermal_throttled""": """Router overheated""",
  """events.router_thermal_throttled__hint""": """The router overheated and slowed down. Keep it out of direct sunlight.""",
  """events.outage_sky_search""": """Sky search""",
  """events.outage_sky_search__hint""":
      """The dish was searching for satellites to connect to.""",
  """events.router_reboot_config_update""": """Router rebooted for settings""",
  """events.router_public_ipv4_change""": """Public IP changed""",
  """events.router_public_ipv4_change__hint""": """The public IP address changed. Some apps may have been briefly interrupted.""",
  """events.ut_alert_rain_snr_persistently_low""": """Weather interference""",
  """events.ut_alert_rain_snr_persistently_low__hint""": """Bad weather reduced the signal quality. Speeds may drop and short interruptions may occur.""",
  """events.ut_alert_eth_no_link""": """Cable disconnected""",
  """events.ut_alert_eth_no_link__hint""": """No signal on the cable to the dish. Check that the cable is seated, the devices are powered and the cable is undamaged.""",
  """events.ut_alert_eth_slow_link""": """Slow Ethernet link""",
  """events.ut_alert_eth_slow_link__hint""": """The router-dish connection is degraded. Check that the cable is seated and undamaged.""",
  """events.ut_alert_eth_slow_link_100""": """Slow Ethernet link (100 Mbps)""",
  """events.ut_alert_eth_slow_link_100__hint""": """The router-dish connection is degraded. Check that the cable is seated and undamaged.""",
  """events.router_pop_ipv4_ping_drop""": """PoP ping loss (IPv4)""",
  """events.router_pop_ipv6_ping_drop""": """PoP ping loss (IPv6)""",
  """events.router_lan_eth_high_packet_loss""": """High device packet loss""",
  """events.router_lan_eth_high_packet_loss__hint""": """Wired devices on the network had high packet loss, possibly from a bad cable between the router and the device.""",
  """events.router_wan_eth_high_packet_loss""": """High packet loss to dish""",
  """events.router_wan_eth_high_packet_loss__hint""":
      """High packet loss on the router's cable to the dish.""",
  """events.router_dhcp_server_fail_to_start""": """DHCP server failed""",
  """events.router_dhcp_server_fail_to_start__hint""": """The router could not give IP addresses to devices. Rebooting the router should fix it.""",
  """events.router_dhcp_server_exhausted""": """DHCP addresses exhausted""",
  """events.router_dhcp_server_exhausted__hint""": """The router ran out of IP addresses for new devices. Rebooting the router should fix it.""",
  """events.router_dns_ipv4_server_fail_to_start""":
      """DNS server failed (IPv4)""",
  """events.router_dns_ipv4_server_fail_to_start__hint""": """Without it, devices cannot reach the internet. Rebooting the router should fix it.""",
  """events.router_dns_ipv6_server_fail_to_start""":
      """DNS server failed (IPv6)""",
  """events.router_dns_ipv6_server_fail_to_start__hint""": """Without it, devices cannot reach the internet. Rebooting the router should fix it.""",
  """events.router_set_custom_dns_disallowed""": """Custom DNS not allowed""",
  """events.router_set_custom_dns_allowed""": """Custom DNS allowed""",
  """events.router_max_wireless_clients""": """Wi-Fi device limit reached""",
  """events.router_max_5ghigh_wireless_clients""":
      """5 GHz-high device limit reached""",
  """events.router_mesh_topology_changing_often""": """Mesh changing often""",
  """events.router_conntrack_full""": """Too many connections""",
  """events.router_conntrack_full__hint""": """The router reached its limit of tracked connections. Connections may drop or slow down until the number goes down.""",
  """events.router_dish_ping_drop""": """Dish ping loss""",
  """events.router_dish_ping_drop__hint""":
      """Pings between the router and the dish were lost.""",
  """events.router_ut_connected_to_lan""": """Dish on a LAN port""",
  """events.client_reconnecting_often""": """Device reconnecting often""",
  """events.client_reconnecting_often__hint""": """A device disconnected repeatedly, usually because of a weak signal. Move it closer to the router.""",
  """events.client_switching_band""": """Device switched Wi-Fi band""",
  """events.client_switching_band__hint""":
      """Normal Wi-Fi optimization, but it may cause a brief interruption.""",
  """events.client_switching_upstream_mac""":
      """Device roaming between nodes""",
  """events.client_switching_upstream_mac__hint""": """The device switched to another router or mesh node. Normal, but it may cause a brief interruption.""",
  """events.router_mesh_connection_changing""": """Mesh connection changing""",
  """events.mesh_backhaul_low_phy""": """Weak mesh connection""",
  """events.mesh_backhaul_low_phy__hint""": """A mesh node has a weak link to the main router. Move it closer or reduce obstacles between them.""",
  """events.router_high_overlapping_bss""": """Heavy Wi-Fi interference""",
  """events.router_high_overlapping_bss__hint""": """Nearby Wi-Fi networks use the same channels. Moving the router may help.""",
  """events.client_excessive_network_connections""":
      """Device using too many connections""",
  """events.client_excessive_network_connections__hint""": """A device opened an unusually high number of connections, for example peer-to-peer file sharing or malware. This can overload the router.""",
  """events.router_lan_eth_low_speed""": """Slow wired device link""",
  """events.outage_inhibit_rf""": """Radio disabled""",
  """events.outage_inhibit_rf__hint""":
      """The dish's phased array was disabled manually (Inhibit RF).""",
  """events.router_mesh_backhaul_flapping""": """Unstable mesh connection""",
  """events.router_mesh_backhaul_flapping__hint""": """A mesh node's link to the main router is unstable. Reboot the node or move it closer.""",
  """events.ut_alert_user_reported_issue""": """Problem reported""",
  """events.ut_alert_user_reported_issue__hint""":
      """A problem was reported from the Starlink app.""",
  """events.router_wan_eth_down_fdir""": """Router WAN port down""",
  """events.ut_alert_battery_near_temp_shutdown""":
      """Extreme battery temperature""",
  """events.ut_alert_battery_near_temp_shutdown__hint""": """The battery neared its temperature limit; the dish may shut down to protect it. Keep it out of direct sun and extreme cold.""",
  """events.ut_alert_battery_temp_charging_disabled""":
      """Battery not charging""",
  """events.ut_alert_battery_temp_charging_disabled__hint""": """The battery temperature is outside the charging range. Charging resumes when it returns to normal.""",
  """events.ut_alert_battery_temp_charging_capped""":
      """Battery charging slowly""",
  """events.ut_alert_battery_temp_charging_capped__hint""":
      """Charging slowed down to protect the battery from high temperature.""",
};
