// GENERATED FILE, do not edit!
// ignore_for_file: annotate_overrides, non_constant_identifier_names, prefer_single_quotes, unused_element, unused_field
import 'package:i18n/i18n.dart' as i18n;

import 'messages.i18n.dart';

String get _languageCode => 'uk';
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

class MessagesUk extends Messages {
  const MessagesUk();
  String get locale => "uk";
  String get languageCode => "uk";
  GeneralMessagesUk get general => GeneralMessagesUk(this);
  RecentMessagesUk get recent => RecentMessagesUk(this);
  MyMessagesUk get my => MyMessagesUk(this);
  AboutMessagesUk get about => AboutMessagesUk(this);
  SettingsMessagesUk get settings => SettingsMessagesUk(this);
  ValkyrieMessagesUk get valkyrie => ValkyrieMessagesUk(this);
  WifiMessagesUk get wifi => WifiMessagesUk(this);
  LiveMessagesUk get live => LiveMessagesUk(this);
  HeaderMessagesUk get header => HeaderMessagesUk(this);
  TabsMessagesUk get tabs => TabsMessagesUk(this);
  OnlineMessagesUk get online => OnlineMessagesUk(this);
  GrpcMessagesUk get grpc => GrpcMessagesUk(this);
  ObstructionsMessagesUk get obstructions => ObstructionsMessagesUk(this);
  SharingMessagesUk get sharing => SharingMessagesUk(this);
  DishAlertsMessagesUk get dishAlerts => DishAlertsMessagesUk(this);
  RouterAlertsMessagesUk get routerAlerts => RouterAlertsMessagesUk(this);
  EventsMessagesUk get events => EventsMessagesUk(this);
}

class GeneralMessagesUk extends GeneralMessages {
  final MessagesUk _parent;
  const GeneralMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Українська"
  /// ```
  String get lang => """Українська""";

  /// ```dart
  /// "StarDebug"
  /// ```
  String get app_name => """StarDebug""";

  /// ```dart
  /// "Мова"
  /// ```
  String get language => """Мова""";

  /// ```dart
  /// "Закрити"
  /// ```
  String get close => """Закрити""";

  /// ```dart
  /// "Скасувати"
  /// ```
  String get cancel => """Скасувати""";

  /// ```dart
  /// "Далі"
  /// ```
  String get next => """Далі""";

  /// ```dart
  /// "Назад"
  /// ```
  String get back => """Назад""";

  /// ```dart
  /// "Зберегти"
  /// ```
  String get save => """Зберегти""";

  /// ```dart
  /// "Немає змін"
  /// ```
  String get no_changes => """Немає змін""";

  /// ```dart
  /// "Повторити"
  /// ```
  String get try_again => """Повторити""";

  /// ```dart
  /// "Завантаження ..."
  /// ```
  String get loading => """Завантаження ...""";

  /// ```dart
  /// "Помилка завантаження"
  /// ```
  String get loading_error => """Помилка завантаження""";

  /// ```dart
  /// "Виникла помилка"
  /// ```
  String get error_occured => """Виникла помилка""";

  /// ```dart
  /// "Оновити"
  /// ```
  String get refresh => """Оновити""";

  /// ```dart
  /// "Скопійовано в буфер обміну"
  /// ```
  String get copied_to_clipboard => """Скопійовано в буфер обміну""";

  /// ```dart
  /// "Підтвердити"
  /// ```
  String get confirm => """Підтвердити""";

  /// ```dart
  /// "Відхилити"
  /// ```
  String get reject => """Відхилити""";

  /// ```dart
  /// "Пустий список"
  /// ```
  String get no_items => """Пустий список""";

  /// ```dart
  /// "Зрозуміло"
  /// ```
  String get got_it => """Зрозуміло""";

  /// ```dart
  /// "OK"
  /// ```
  String get ok => """OK""";

  /// ```dart
  /// "Оберіть мову"
  /// ```
  String get select_lang => """Оберіть мову""";

  /// ```dart
  /// "Змінити мову"
  /// ```
  String get change_language => """Змінити мову""";

  /// ```dart
  /// "Тарілка"
  /// ```
  String get dish => """Тарілка""";

  /// ```dart
  /// "Роутер"
  /// ```
  String get router => """Роутер""";

  /// ```dart
  /// "Безпека"
  /// ```
  String get security => """Безпека""";

  /// ```dart
  /// "Додаток"
  /// ```
  String get device_app => """Додаток""";

  /// ```dart
  /// "Відкрити JSON файл"
  /// ```
  String get open_json_file => """Відкрити JSON файл""";

  /// ```dart
  /// "Відкрити JSON з буфера обміну"
  /// ```
  String get open_clipboard => """Відкрити JSON з буфера обміну""";

  /// ```dart
  /// "Перегляд Debug Data"
  /// ```
  String get debug_data_viewer => """Перегляд Debug Data""";

  /// ```dart
  /// "Дані не знайдено"
  /// ```
  String get no_data_found => """Дані не знайдено""";

  /// ```dart
  /// "Темна схема"
  /// ```
  String get dark_mode => """Темна схема""";

  /// ```dart
  /// "Онлайн"
  /// ```
  String get online => """Онлайн""";

  /// ```dart
  /// "Версія"
  /// ```
  String get version => """Версія""";

  /// ```dart
  /// "Графіки"
  /// ```
  String get charts => """Графіки""";

  /// ```dart
  /// "Зберегти Debug Data"
  /// ```
  String get save_debug_data => """Зберегти Debug Data""";

  /// ```dart
  /// "В буфер обміну"
  /// ```
  String get to_clipboard => """В буфер обміну""";

  /// ```dart
  /// "У файл"
  /// ```
  String get to_file => """У файл""";

  /// ```dart
  /// "Зберегти як"
  /// ```
  String get save_as => """Зберегти як""";

  /// ```dart
  /// "Поділитись"
  /// ```
  String get share => """Поділитись""";

  /// ```dart
  /// "Переглянути у додатку"
  /// ```
  String get view_in_app => """Переглянути у додатку""";

  /// ```dart
  /// "Рестарт"
  /// ```
  String get reboot => """Рестарт""";

  /// ```dart
  /// "Скласти"
  /// ```
  String get stow => """Скласти""";

  /// ```dart
  /// "Розкласти"
  /// ```
  String get unstow => """Розкласти""";

  /// ```dart
  /// "Ігнорувати GPS"
  /// ```
  String get inhibit_gps => """Ігнорувати GPS""";

  /// ```dart
  /// "Довіряти GPS"
  /// ```
  String get uninhibit_gps => """Довіряти GPS""";

  /// ```dart
  /// "Час створення дампу"
  /// ```
  String get dump_created_time => """Час створення дампу""";

  /// ```dart
  /// "Немає попереджень"
  /// ```
  String get no_alerts => """Немає попереджень""";

  /// ```dart
  /// "Підтвердження"
  /// ```
  String get confirmation => """Підтвердження""";

  /// ```dart
  /// "Щойно"
  /// ```
  String get just_now => """Щойно""";

  /// ```dart
  /// "${t}хв тому"
  /// ```
  String x_min_ago(t) => """${t}хв тому""";

  /// ```dart
  /// "${t}г тому"
  /// ```
  String x_hours_ago(t) => """${t}г тому""";

  /// ```dart
  /// "${t}д тому"
  /// ```
  String x_days_ago(t) => """${t}д тому""";

  /// ```dart
  /// "Має бути заповненим"
  /// ```
  String get should_not_be_empty => """Має бути заповненим""";

  /// ```dart
  /// "так"
  /// ```
  String get yes => """так""";

  /// ```dart
  /// "ні"
  /// ```
  String get no => """ні""";

  /// ```dart
  /// "не вказано"
  /// ```
  String get not_specified => """не вказано""";
}

class RecentMessagesUk extends RecentMessages {
  final MessagesUk _parent;
  const RecentMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Пошук"
  /// ```
  String get search => """Пошук""";

  /// ```dart
  /// "Пустий список"
  /// ```
  String get no_options => """Пустий список""";
}

class MyMessagesUk extends MyMessages {
  final MessagesUk _parent;
  const MyMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Мої Старлінки"
  /// ```
  String get my_starlinks => """Мої Старлінки""";

  /// ```dart
  /// "Знімки"
  /// ```
  String get snapshots => """Знімки""";

  /// ```dart
  /// "Чи бажаєте ви видалити знімок тарілки $id за $ts?"
  /// ```
  String delete_snapshot_prompt(id, ts) =>
      """Чи бажаєте ви видалити знімок тарілки $id за $ts?""";

  /// ```dart
  /// "Ви бажаєте видалити ВСІ знімки для тарілки $id, крім останнього?"
  /// ```
  String delete_all_snapshots_but_last_prompt(id) =>
      """Ви бажаєте видалити ВСІ знімки для тарілки $id, крім останнього?""";

  /// ```dart
  /// "Чи бажаєте ви видалити тарілку $id?"
  /// ```
  String delete_dish_prompt(id) => """Чи бажаєте ви видалити тарілку $id?""";

  /// ```dart
  /// "Бажаєте видалити дані ВСІХ тарілок?"
  /// ```
  String get delete_all_dished_prompt =>
      """Бажаєте видалити дані ВСІХ тарілок?""";
}

class AboutMessagesUk extends AboutMessages {
  final MessagesUk _parent;
  const AboutMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Про програму"
  /// ```
  String get about => """Про програму""";

  /// ```dart
  /// "Про Народний Starlink"
  /// ```
  String get about_starlink_for_ukraine => """Про Народний Starlink""";

  /// ```dart
  /// "Народний Starlink"
  /// ```
  String get starlink_for_ukraine => """Народний Starlink""";

  /// ```dart
  /// "Народний Starlink у Facebook"
  /// ```
  String get starlink_for_ukraine_in_fb => """Народний Starlink у Facebook""";

  /// ```dart
  /// """
  /// Додаток створений в рамках волонтерської ініціативи "**Народний Starlink**"
  /// для потреб людей, що щодня працюють над тим, щоб зв'язок був доступний навіть в місцях,
  /// які росія намагається перетворити на пустелю.
  /// """
  /// ```
  String get about_text => """Додаток створений в рамках волонтерської ініціативи "**Народний Starlink**"
для потреб людей, що щодня працюють над тим, щоб зв'язок був доступний навіть в місцях,
які росія намагається перетворити на пустелю.
""";

  /// ```dart
  /// "Проект на GitHub"
  /// ```
  String get project_on_github => """Проект на GitHub""";
}

class SettingsMessagesUk extends SettingsMessages {
  final MessagesUk _parent;
  const SettingsMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Налаштування"
  /// ```
  String get settings => """Налаштування""";

  /// ```dart
  /// "Автозбереження знімків"
  /// ```
  String get auto_store_dish_log => """Автозбереження знімків""";

  /// ```dart
  /// "Автоматично зберігати знімки з Starlink Live в Мої Старлінки"
  /// ```
  String get auto_store_dish_log_sub =>
      """Автоматично зберігати знімки з Starlink Live в Мої Старлінки""";
}

class ValkyrieMessagesUk extends ValkyrieMessages {
  final MessagesUk _parent;
  const ValkyrieMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Перевірка від Valkyrie"
  /// ```
  String get valkyrie_check => """Перевірка від Valkyrie""";

  /// ```dart
  /// "Перевіряє BSSID роутера (MAC-адресу бездротового інтерфейсу) в базах Valkyrie."
  /// ```
  String get valkyrie_check_sub =>
      """Перевіряє BSSID роутера (MAC-адресу бездротового інтерфейсу) в базах Valkyrie.""";

  /// ```dart
  /// "Знайдено"
  /// ```
  String get found => """Знайдено""";

  /// ```dart
  /// "Не знайдено"
  /// ```
  String get not_found => """Не знайдено""";

  /// ```dart
  /// """
  /// Перевіряє, чи є BSSID роутера (MAC-адреса бездротового інтерфейсу) в базах Valkyrie.
  ///
  ///   - **Знайдено** - розташування роутера може бути видно в інтернеті.
  ///   - **Не знайдено** - BSSID немає в базі, принаймні поки що.
  ///
  /// Відомий BSSID може видати, де знаходяться підключені пристрої, а також маршрут рухомого роутера.
  /// Якщо безпека важлива, змінюйте його регулярно: приблизно з січня 2023 року після скидання
  /// до заводських налаштувань роутер отримує новий випадковий BSSID.
  /// """
  /// ```
  String get hint => """Перевіряє, чи є BSSID роутера (MAC-адреса бездротового інтерфейсу) в базах Valkyrie.

  - **Знайдено** - розташування роутера може бути видно в інтернеті.
  - **Не знайдено** - BSSID немає в базі, принаймні поки що.

Відомий BSSID може видати, де знаходяться підключені пристрої, а також маршрут рухомого роутера.
Якщо безпека важлива, змінюйте його регулярно: приблизно з січня 2023 року після скидання
до заводських налаштувань роутер отримує новий випадковий BSSID.
""";
}

class WifiMessagesUk extends WifiMessages {
  final MessagesUk _parent;
  const WifiMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Налаштувати"
  /// ```
  String get setup => """Налаштувати""";

  /// ```dart
  /// "Налаштувати Wi-Fi"
  /// ```
  String get setup_wifi => """Налаштувати Wi-Fi""";

  /// ```dart
  /// "Назва мережі"
  /// ```
  String get network_name => """Назва мережі""";

  /// ```dart
  /// "Пароль"
  /// ```
  String get password => """Пароль""";

  /// ```dart
  /// "Пропустити"
  /// ```
  String get skip => """Пропустити""";

  /// ```dart
  /// "Застосувати"
  /// ```
  String get apply => """Застосувати""";

  /// ```dart
  /// "Bypass"
  /// ```
  String get bypass => """Bypass""";

  /// ```dart
  /// "Налаштувати SSID та пароль"
  /// ```
  String get setup_ssid_and_password => """Налаштувати SSID та пароль""";

  /// ```dart
  /// "STARLINK/без пароля"
  /// ```
  String get keep_default_wifi_settings => """STARLINK/без пароля""";

  /// ```dart
  /// "Увімкнути режим Bypass"
  /// ```
  String get enable_bypass_mode => """Увімкнути режим Bypass""";

  /// ```dart
  /// "Ви обрали назву мережі "$ssid" та пароль "$pass". Вірно?"
  /// ```
  String setup_ssid_pass(ssid, pass) =>
      """Ви обрали назву мережі "$ssid" та пароль "$pass". Вірно?""";

  /// ```dart
  /// "Ви вирішили залишити назву мережі за замовчуванням "STARLINK" і без пароля. Вірно?"
  /// ```
  String get setup_default =>
      """Ви вирішили залишити назву мережі за замовчуванням "STARLINK" і без пароля. Вірно?""";

  /// ```dart
  /// "Ви обрали режим bypass. У цьому режимі роутер буде недоступний до скидання до заводських налаштувань. Підтвердити?"
  /// ```
  String get setup_bypass =>
      """Ви обрали режим bypass. У цьому режимі роутер буде недоступний до скидання до заводських налаштувань. Підтвердити?""";

  /// ```dart
  /// "8 символів або більше"
  /// ```
  String get more_8_chars => """8 символів або більше""";
}

class LiveMessagesUk extends LiveMessages {
  final MessagesUk _parent;
  const LiveMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Starlink Live"
  /// ```
  String get starlink_live => """Starlink Live""";

  /// ```dart
  /// "Перевірити оновлення"
  /// ```
  String get check_update => """Перевірити оновлення""";

  /// ```dart
  /// "Відключення"
  /// ```
  String get outages => """Відключення""";

  /// ```dart
  /// "Журнал подій"
  /// ```
  String get event_logs => """Журнал подій""";

  /// ```dart
  /// "... $n записів попереду ..."
  /// ```
  String n_records_before(n) => """... $n записів попереду ...""";

  /// ```dart
  /// "ID пристрою"
  /// ```
  String get event_device_id => """ID пристрою""";

  /// ```dart
  /// "Діапазон"
  /// ```
  String get event_band => """Діапазон""";

  /// ```dart
  /// "ID ретранслятора"
  /// ```
  String get event_repeater_id => """ID ретранслятора""";

  /// ```dart
  /// "ID ретрансляторів"
  /// ```
  String get event_repeater_ids => """ID ретрансляторів""";

  /// ```dart
  /// "Зміна"
  /// ```
  String get event_change => """Зміна""";

  /// ```dart
  /// "Мережі, що перекриваються"
  /// ```
  String get event_overlapping_bss => """Мережі, що перекриваються""";

  /// ```dart
  /// "Стан"
  /// ```
  String get status => """Стан""";

  /// ```dart
  /// "підключення"
  /// ```
  String get connecting => """підключення""";

  /// ```dart
  /// "повна через $t"
  /// ```
  String battery_full_in(t) => """повна через $t""";

  /// ```dart
  /// "залишилось $t"
  /// ```
  String battery_time_left(t) => """залишилось $t""";

  /// ```dart
  /// "Відкрити деталі якості сигналу"
  /// ```
  String get signal_quality_details => """Відкрити деталі якості сигналу""";
}

class HeaderMessagesUk extends HeaderMessages {
  final MessagesUk _parent;
  const HeaderMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Загальне"
  /// ```
  String get general => """Загальне""";

  /// ```dart
  /// "Сигнал"
  /// ```
  String get signal => """Сигнал""";

  /// ```dart
  /// "Мережа"
  /// ```
  String get network => """Мережа""";

  /// ```dart
  /// "Попередження"
  /// ```
  String get alerts => """Попередження""";

  /// ```dart
  /// "Про пристрій"
  /// ```
  String get device_info => """Про пристрій""";

  /// ```dart
  /// "Налаштування"
  /// ```
  String get config => """Налаштування""";

  /// ```dart
  /// "GNSS"
  /// ```
  String get gnss_stats => """GNSS""";

  /// ```dart
  /// "Антена"
  /// ```
  String get antenna => """Антена""";

  /// ```dart
  /// "Готовність модулів"
  /// ```
  String get ready_states => """Готовність модулів""";

  /// ```dart
  /// "Час ініціалізації (сек)"
  /// ```
  String get init_duration => """Час ініціалізації (сек)""";

  /// ```dart
  /// "Мережі"
  /// ```
  String get networks => """Мережі""";

  /// ```dart
  /// "Завантаження"
  /// ```
  String get boot => """Завантаження""";

  /// ```dart
  /// "Клієнт"
  /// ```
  String get client => """Клієнт""";

  /// ```dart
  /// "Функції"
  /// ```
  String get features => """Функції""";

  /// ```dart
  /// "Під'єднані роутери"
  /// ```
  String get connected_routers => """Під'єднані роутери""";

  /// ```dart
  /// "Операції"
  /// ```
  String get actions => """Операції""";

  /// ```dart
  /// "Живлення"
  /// ```
  String get power => """Живлення""";

  /// ```dart
  /// "Сервіс"
  /// ```
  String get service => """Сервіс""";
}

class TabsMessagesUk extends TabsMessages {
  final MessagesUk _parent;
  const TabsMessagesUk(this._parent) : super(_parent);
  AppTabsMessagesUk get app => AppTabsMessagesUk(this);
}

class AppTabsMessagesUk extends AppTabsMessages {
  final TabsMessagesUk _parent;
  const AppTabsMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Невідомо"
  /// ```
  String get unknown => """Невідомо""";

  /// ```dart
  /// "Версія додатку"
  /// ```
  String get app_version => """Версія додатку""";

  /// ```dart
  /// "Середовище додатку"
  /// ```
  String get app_environment => """Середовище додатку""";

  /// ```dart
  /// "Номер зборки додатку"
  /// ```
  String get app_build => """Номер зборки додатку""";

  /// ```dart
  /// "Хеш додатку"
  /// ```
  String get app_hash => """Хеш додатку""";

  /// ```dart
  /// "Час додатку"
  /// ```
  String get app_timestamp => """Час додатку""";

  /// ```dart
  /// "Операційна система платформи"
  /// ```
  String get platform_os => """Операційна система платформи""";

  /// ```dart
  /// "Версія операційної системи"
  /// ```
  String get platform_os_version => """Версія операційної системи""";

  /// ```dart
  /// "Пристрій"
  /// ```
  String get device => """Пристрій""";

  /// ```dart
  /// "Модель пристрою"
  /// ```
  String get device_model => """Модель пристрою""";

  /// ```dart
  /// "ID пристрою"
  /// ```
  String get device_id => """ID пристрою""";

  /// ```dart
  /// "Час пристрою"
  /// ```
  String get device_timestamp => """Час пристрою""";

  /// ```dart
  /// "Час роботи пристрою"
  /// ```
  String get device_uptime => """Час роботи пристрою""";

  /// ```dart
  /// "IP-адреса Wi-Fi"
  /// ```
  String get wifi_ip_address => """IP-адреса Wi-Fi""";

  /// ```dart
  /// "Тип локального з'єднання"
  /// ```
  String get local_connection_type => """Тип локального з'єднання""";

  /// ```dart
  /// "Швидкість локального з'єднання"
  /// ```
  String get local_connection_speed => """Швидкість локального з'єднання""";

  /// ```dart
  /// "Використовується VPN"
  /// ```
  String get is_vpn => """Використовується VPN""";

  /// ```dart
  /// "Підключено"
  /// ```
  String get is_connected => """Підключено""";

  /// ```dart
  /// "Інтернет присутній"
  /// ```
  String get internet_available => """Інтернет присутній""";

  /// ```dart
  /// "З'єднання через Starlink"
  /// ```
  String get connected_via_starlink => """З'єднання через Starlink""";

  /// ```dart
  /// "Режим bypass роутера Starlink"
  /// ```
  String get starlink_router_bypass_mode => """Режим bypass роутера Starlink""";

  /// ```dart
  /// "Локальна IP адреса"
  /// ```
  String get local_ip_address => """Локальна IP адреса""";

  /// ```dart
  /// "IP адреса шлюзу"
  /// ```
  String get gateway_ip_address => """IP адреса шлюзу""";

  /// ```dart
  /// "Публічна IP адреса"
  /// ```
  String get public_ip_address => """Публічна IP адреса""";

  /// ```dart
  /// "SSID Wi-Fi"
  /// ```
  String get wifi_ssid => """SSID Wi-Fi""";

  /// ```dart
  /// "BSSID Wi-Fi"
  /// ```
  String get wifi_bssid => """BSSID Wi-Fi""";

  /// ```dart
  /// "Частота Wi-Fi"
  /// ```
  String get wifi_frequency => """Частота Wi-Fi""";

  /// ```dart
  /// "Рівень сигналу Wi-Fi"
  /// ```
  String get wifi_signal_strength => """Рівень сигналу Wi-Fi""";

  /// ```dart
  /// "Сенсори"
  /// ```
  String get sensors => """Сенсори""";

  /// ```dart
  /// "Доступно"
  /// ```
  String get available => """Доступно""";

  /// ```dart
  /// "Активно"
  /// ```
  String get active => """Активно""";
}

class OnlineMessagesUk extends OnlineMessages {
  final MessagesUk _parent;
  const OnlineMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Інтернет"
  /// ```
  String get internet => """Інтернет""";

  /// ```dart
  /// "Інтернет через Starlink"
  /// ```
  String get starlink_internet => """Інтернет через Starlink""";
}

class GrpcMessagesUk extends GrpcMessages {
  final MessagesUk _parent;
  const GrpcMessagesUk(this._parent) : super(_parent);
  DeviceInfoGrpcMessagesUk get DeviceInfo => DeviceInfoGrpcMessagesUk(this);
  BootInfoGrpcMessagesUk get BootInfo => BootInfoGrpcMessagesUk(this);
  DishOutageGrpcMessagesUk get DishOutage => DishOutageGrpcMessagesUk(this);
  DishGpsStatsGrpcMessagesUk get DishGpsStats =>
      DishGpsStatsGrpcMessagesUk(this);
  DishBatteryStatsGrpcMessagesUk get DishBatteryStats =>
      DishBatteryStatsGrpcMessagesUk(this);
  DishUsbcStatsGrpcMessagesUk get DishUsbcStats =>
      DishUsbcStatsGrpcMessagesUk(this);
  DishReadyStatesGrpcMessagesUk get DishReadyStates =>
      DishReadyStatesGrpcMessagesUk(this);
  DishInitDurationGrpcMessagesUk get DishInitDuration =>
      DishInitDurationGrpcMessagesUk(this);
  DishConfigGrpcMessagesUk get DishConfig => DishConfigGrpcMessagesUk(this);
  DishObstructionStatsGrpcMessagesUk get DishObstructionStats =>
      DishObstructionStatsGrpcMessagesUk(this);
  DishGetStatusGrpcMessagesUk get DishGetStatus =>
      DishGetStatusGrpcMessagesUk(this);
  AlignmentStatsGrpcMessagesUk get AlignmentStats =>
      AlignmentStatsGrpcMessagesUk(this);
  ClientNameGrpcMessagesUk get ClientName => ClientNameGrpcMessagesUk(this);
  NetworkGrpcMessagesUk get Network => NetworkGrpcMessagesUk(this);
  BasicServiceSetGrpcMessagesUk get BasicServiceSet =>
      BasicServiceSetGrpcMessagesUk(this);
  WifiConfigGrpcMessagesUk get WifiConfig => WifiConfigGrpcMessagesUk(this);
  PingMetricsGrpcMessagesUk get PingMetrics => PingMetricsGrpcMessagesUk(this);
  RxTxStatsGrpcMessagesUk get RxTxStats => RxTxStatsGrpcMessagesUk(this);
  WifiClientGrpcMessagesUk get WifiClient => WifiClientGrpcMessagesUk(this);
  WifiGetStatusGrpcMessagesUk get WifiGetStatus =>
      WifiGetStatusGrpcMessagesUk(this);
}

class DeviceInfoGrpcMessagesUk extends DeviceInfoGrpcMessages {
  final GrpcMessagesUk _parent;
  const DeviceInfoGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Id"
  /// ```
  String get id => """Id""";

  /// ```dart
  /// "Версія апаратна"
  /// ```
  String get hardware_version => """Версія апаратна""";

  /// ```dart
  /// "Версія прошивки"
  /// ```
  String get software_version => """Версія прошивки""";

  /// ```dart
  /// "Код країни"
  /// ```
  String get country_code => """Код країни""";

  /// ```dart
  /// "UTC зміщення, с"
  /// ```
  String get utc_offset_s => """UTC зміщення, с""";

  /// ```dart
  /// "Розділи прошивки однакові"
  /// ```
  String get software_partitions_equal => """Розділи прошивки однакові""";

  /// ```dart
  /// "Development hardware"
  /// ```
  String get is_dev => """Development hardware""";

  /// ```dart
  /// "Кількість завантажень"
  /// ```
  String get bootcount => """Кількість завантажень""";

  /// ```dart
  /// "Anti-Rollback version"
  /// ```
  String get anti_rollback_version => """Anti-Rollback version""";

  /// ```dart
  /// "is_hitl"
  /// ```
  String get is_hitl => """is_hitl""";

  /// ```dart
  /// "Версія прошивки (з заводу)"
  /// ```
  String get manufactured_version => """Версія прошивки (з заводу)""";

  /// ```dart
  /// "generation_number"
  /// ```
  String get generation_number => """generation_number""";

  /// ```dart
  /// "Вбудований роутер"
  /// ```
  String get dish_cohoused => """Вбудований роутер""";

  /// ```dart
  /// "Дата прошивки"
  /// ```
  String get x_build_date => """Дата прошивки""";

  /// ```dart
  /// "Часова зона"
  /// ```
  String get x_timezone => """Часова зона""";
}

class BootInfoGrpcMessagesUk extends BootInfoGrpcMessages {
  final GrpcMessagesUk _parent;
  const BootInfoGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Остання причина"
  /// ```
  String get last_reason => """Остання причина""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///
  /// - **UNKNOWN**
  /// - **FORGOTTEN** - Причину завантаження не зафіксовано.
  /// - **POWER_CYCLE** - Пристрій було вимкнено та увімкнено.
  /// - **COMMAND** - Перезавантаження за командою.
  /// - **SOFTWARE_UPDATE** - Перезавантаження після оновлення прошивки.
  /// - **CONFIG_UPDATE** - Перезавантаження після зміни конфігурації.
  /// - **UPTIME_FDIR** - Перезавантаження через виявлення помилки uptime.
  /// - **REPEATER_FDIR** - Перезавантаження через виявлення помилки ретранслятора.
  /// - **AVIATION_ETH_WAN_FDIR** - Перезавантаження через помилку авіаційного Ethernet WAN.
  /// - **KERNEL_PANIC** - Перезавантаження через kernel panic.
  /// - **MCU_BRINGUP_FAILED_FDIR** - Перезавантаження через помилку ініціалізації MCU.
  /// - **AVIATION_OUTAGE_FDIR** - Перезавантаження через авіаційний збій.
  /// - **SOFTWARE_WATCHDOG** - Перезавантаження через програмний watchdog.
  /// - **INTENTIONAL_KERNEL_PANIC** - Навмисний kernel panic для діагностики.
  /// - **HARDWARE_WATCHDOG** - Перезавантаження через апаратний watchdog.
  /// - **REPEATER_UNTRUSTED_FDIR** - Перезавантаження через ненадійний ретранслятор.
  /// """
  /// ```
  String get last_reason__hint => """Можливі варіанти:

- **UNKNOWN**
- **FORGOTTEN** - Причину завантаження не зафіксовано.
- **POWER_CYCLE** - Пристрій було вимкнено та увімкнено.
- **COMMAND** - Перезавантаження за командою.
- **SOFTWARE_UPDATE** - Перезавантаження після оновлення прошивки.
- **CONFIG_UPDATE** - Перезавантаження після зміни конфігурації.
- **UPTIME_FDIR** - Перезавантаження через виявлення помилки uptime.
- **REPEATER_FDIR** - Перезавантаження через виявлення помилки ретранслятора.
- **AVIATION_ETH_WAN_FDIR** - Перезавантаження через помилку авіаційного Ethernet WAN.
- **KERNEL_PANIC** - Перезавантаження через kernel panic.
- **MCU_BRINGUP_FAILED_FDIR** - Перезавантаження через помилку ініціалізації MCU.
- **AVIATION_OUTAGE_FDIR** - Перезавантаження через авіаційний збій.
- **SOFTWARE_WATCHDOG** - Перезавантаження через програмний watchdog.
- **INTENTIONAL_KERNEL_PANIC** - Навмисний kernel panic для діагностики.
- **HARDWARE_WATCHDOG** - Перезавантаження через апаратний watchdog.
- **REPEATER_UNTRUSTED_FDIR** - Перезавантаження через ненадійний ретранслятор.
""";

  /// ```dart
  /// "$reason, разів"
  /// ```
  String reason_count(reason) => """$reason, разів""";
}

class DishOutageGrpcMessagesUk extends DishOutageGrpcMessages {
  final GrpcMessagesUk _parent;
  const DishOutageGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Причина"
  /// ```
  String get cause => """Причина""";

  /// ```dart
  /// """
  /// Причина, чому тарілка не на зв'язку. Можливі варіанти:
  ///
  /// - **UNKNOWN**
  /// - **BOOTING** - Тарілка намагається ініціалізувати з'єднання з супутниками.
  ///   Не повинно висіти в такому стані занадто довго. Найбільше часу, зазвичай, займає пошук GPS.
  /// - **STOWED** - Тарілка складена для упаковки та зберігання.
  /// - **THERMAL_SHUTDOWN** - Тарілка перегріта. В режимі очікування до зниження температури.
  /// - **NO_SCHEDULE** - Тарілці знадобилося більше часу, ніж очікувалося, щоб отримати
  ///   налаштування від мережі Starlink.
  /// - **NO_SATS** - Не було доступних супутників Starlink для зв'язку.
  /// - **OBSTRUCTED** - Забагато перешкод. Тарілці потрібен вільний огляд неба: конус 110° навколо
  ///   напрямку, куди вона дивиться (140° для тарілок High Performance).
  /// - **NO_DOWNLINK** - Канал передачі даних з супутників не ініціалізовано.
  /// - **NO_PINGS** - Тарілка не отримує пінгів від мережі.
  /// - **ACTUATOR_ACTIVITY** - Приводи тарілки рухаються (нахил або обертання).
  /// - **CABLE_TEST** - Тарілка виконує тест кабелю.
  /// - **SLEEPING** - Тарілка в режимі сну (енергозбереження).
  /// - **SKY_SEARCH** - Тарілка шукає супутники в небі.
  /// - **INHIBIT_RF** - Радіо тарілки (фазовану решітку) вимкнено вручну, наприклад, кнопкою Inhibit RF.
  /// """
  /// ```
  String get cause__hint =>
      """Причина, чому тарілка не на зв'язку. Можливі варіанти:

- **UNKNOWN**
- **BOOTING** - Тарілка намагається ініціалізувати з'єднання з супутниками.
  Не повинно висіти в такому стані занадто довго. Найбільше часу, зазвичай, займає пошук GPS.
- **STOWED** - Тарілка складена для упаковки та зберігання.
- **THERMAL_SHUTDOWN** - Тарілка перегріта. В режимі очікування до зниження температури.
- **NO_SCHEDULE** - Тарілці знадобилося більше часу, ніж очікувалося, щоб отримати
  налаштування від мережі Starlink.
- **NO_SATS** - Не було доступних супутників Starlink для зв'язку.
- **OBSTRUCTED** - Забагато перешкод. Тарілці потрібен вільний огляд неба: конус 110° навколо
  напрямку, куди вона дивиться (140° для тарілок High Performance).
- **NO_DOWNLINK** - Канал передачі даних з супутників не ініціалізовано.
- **NO_PINGS** - Тарілка не отримує пінгів від мережі.
- **ACTUATOR_ACTIVITY** - Приводи тарілки рухаються (нахил або обертання).
- **CABLE_TEST** - Тарілка виконує тест кабелю.
- **SLEEPING** - Тарілка в режимі сну (енергозбереження).
- **SKY_SEARCH** - Тарілка шукає супутники в небі.
- **INHIBIT_RF** - Радіо тарілки (фазовану решітку) вимкнено вручну, наприклад, кнопкою Inhibit RF.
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

class DishGpsStatsGrpcMessagesUk extends DishGpsStatsGrpcMessages {
  final GrpcMessagesUk _parent;
  const DishGpsStatsGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "GPS дійсний"
  /// ```
  String get gps_valid => """GPS дійсний""";

  /// ```dart
  /// "Чи отримала тарілка дійсний GPS-фікс."
  /// ```
  String get gps_valid__hint => """Чи отримала тарілка дійсний GPS-фікс.""";

  /// ```dart
  /// "GPS супутники"
  /// ```
  String get gps_sats => """GPS супутники""";

  /// ```dart
  /// "Кількість GPS-супутників, які наразі бачить тарілка."
  /// ```
  String get gps_sats__hint =>
      """Кількість GPS-супутників, які наразі бачить тарілка.""";

  /// ```dart
  /// "Немає супутників після першого фіксу"
  /// ```
  String get no_sats_after_ttff => """Немає супутників після першого фіксу""";

  /// ```dart
  /// "Чи було втрачено видимість GPS-супутників після першого фіксу (TTFF). Може вказувати на проблеми з GPS-антеною."
  /// ```
  String get no_sats_after_ttff__hint =>
      """Чи було втрачено видимість GPS-супутників після першого фіксу (TTFF). Може вказувати на проблеми з GPS-антеною.""";

  /// ```dart
  /// "GPS ігнорується"
  /// ```
  String get inhibit_gps => """GPS ігнорується""";

  /// ```dart
  /// "Тарілка ігнорує власний GPS і використовує інше джерело розташування."
  /// ```
  String get inhibit_gps__hint =>
      """Тарілка ігнорує власний GPS і використовує інше джерело розташування.""";

  /// ```dart
  /// "Стан фільтра позиціонування"
  /// ```
  String get pnt_filter_convergence_state => """Стан фільтра позиціонування""";

  /// ```dart
  /// """
  /// Стан фільтра позиціювання, навігації та часу (PNT) тарілки. Можливі варіанти:
  ///
  /// - **FILTER_RESET** - Фільтр скинуто, оцінювання ще не почалося.
  /// - **FILTER_UNCONVERGED** - Працює, але ще не зійшовся.
  /// - **FILTER_CONVERGED** - Зійшовся; оцінка стабільна.
  /// - **FILTER_FAULTED** - Збій фільтра.
  /// - **FILTER_INVALID** - Некоректний стан.
  /// """
  /// ```
  String get pnt_filter_convergence_state__hint => """Стан фільтра позиціювання, навігації та часу (PNT) тарілки. Можливі варіанти:

- **FILTER_RESET** - Фільтр скинуто, оцінювання ще не почалося.
- **FILTER_UNCONVERGED** - Працює, але ще не зійшовся.
- **FILTER_CONVERGED** - Зійшовся; оцінка стабільна.
- **FILTER_FAULTED** - Збій фільтра.
- **FILTER_INVALID** - Некоректний стан.
""";
}

class DishBatteryStatsGrpcMessagesUk extends DishBatteryStatsGrpcMessages {
  final GrpcMessagesUk _parent;
  const DishBatteryStatsGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Заряд батареї"
  /// ```
  String get state_of_charge => """Заряд батареї""";

  /// ```dart
  /// "Заряджання"
  /// ```
  String get is_charging => """Заряджання""";

  /// ```dart
  /// "Джерело живлення"
  /// ```
  String get power_source => """Джерело живлення""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///
  /// - **usbc** - Антена живиться через порт USB-C.
  /// - **battery** - Антена працює від акумулятора.
  /// - **usbc_and_battery** - Використовуються і живлення USB-C, і акумулятор.
  /// """
  /// ```
  String get power_source__hint => """Можливі варіанти:

- **usbc** - Антена живиться через порт USB-C.
- **battery** - Антена працює від акумулятора.
- **usbc_and_battery** - Використовуються і живлення USB-C, і акумулятор.
""";

  /// ```dart
  /// "Акумулятор підключено"
  /// ```
  String get battery_attached => """Акумулятор підключено""";

  /// ```dart
  /// "Чи підключено акумулятор. Starlink Mini 2 може працювати й без нього."
  /// ```
  String get battery_attached__hint =>
      """Чи підключено акумулятор. Starlink Mini 2 може працювати й без нього.""";

  /// ```dart
  /// "Потужність акумулятора, Вт"
  /// ```
  String get power_w => """Потужність акумулятора, Вт""";

  /// ```dart
  /// "Поточна потужність акумулятора за даними антени. Протокол не уточнює, чи відрізняється знак значення під час заряджання й розряджання."
  /// ```
  String get power_w__hint =>
      """Поточна потужність акумулятора за даними антени. Протокол не уточнює, чи відрізняється знак значення під час заряджання й розряджання.""";

  /// ```dart
  /// "Час до повного заряду"
  /// ```
  String get time_to_charge_minutes => """Час до повного заряду""";

  /// ```dart
  /// "Час до розряду"
  /// ```
  String get time_to_empty_minutes => """Час до розряду""";

  /// ```dart
  /// "Температура акумулятора, °C"
  /// ```
  String get temperature_c => """Температура акумулятора, °C""";
}

class DishUsbcStatsGrpcMessagesUk extends DishUsbcStatsGrpcMessages {
  final GrpcMessagesUk _parent;
  const DishUsbcStatsGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Потужність USB-C, Вт"
  /// ```
  String get power_w => """Потужність USB-C, Вт""";

  /// ```dart
  /// "Поточна потужність на порту USB-C антени."
  /// ```
  String get power_w__hint => """Поточна потужність на порту USB-C антени.""";

  /// ```dart
  /// "Макс. потужність USB-C, Вт"
  /// ```
  String get max_power_w => """Макс. потужність USB-C, Вт""";

  /// ```dart
  /// "Максимальна потужність, яку може віддати підключений блок живлення USB-C. Для Starlink Mini Starlink рекомендує джерело USB-PD на 100 Вт (20 В / 5 А)."
  /// ```
  String get max_power_w__hint =>
      """Максимальна потужність, яку може віддати підключений блок живлення USB-C. Для Starlink Mini Starlink рекомендує джерело USB-PD на 100 Вт (20 В / 5 А).""";

  /// ```dart
  /// "Виявлено джерело живлення USB-C"
  /// ```
  String get source_detected => """Виявлено джерело живлення USB-C""";

  /// ```dart
  /// "Підключений до порту USB-C блок живлення заряджає або живить антену."
  /// ```
  String get source_detected__hint =>
      """Підключений до порту USB-C блок живлення заряджає або живить антену.""";

  /// ```dart
  /// "Живлення пристрою через USB-C"
  /// ```
  String get sink_detected => """Живлення пристрою через USB-C""";

  /// ```dart
  /// "Антена віддає живлення через порт USB-C підключеному пристрою, працюючи як павербанк (Starlink Mini 2)."
  /// ```
  String get sink_detected__hint =>
      """Антена віддає живлення через порт USB-C підключеному пристрою, працюючи як павербанк (Starlink Mini 2).""";
}

class DishReadyStatesGrpcMessagesUk extends DishReadyStatesGrpcMessages {
  final GrpcMessagesUk _parent;
  const DishReadyStatesGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Тактовий генератор"
  /// ```
  String get cady => """Тактовий генератор""";

  /// ```dart
  /// "Інтерфейс шини RFFE"
  /// ```
  String get scp => """Інтерфейс шини RFFE""";

  /// ```dart
  /// "Модем L1L2"
  /// ```
  String get l1l2 => """Модем L1L2""";

  /// ```dart
  /// "Інтерфейс Xilinx XPHY"
  /// ```
  String get xphy => """Інтерфейс Xilinx XPHY""";

  /// ```dart
  /// "Цифрові формувачі променя"
  /// ```
  String get aap => """Цифрові формувачі променя""";

  /// ```dart
  /// "Радіочастотний тракт"
  /// ```
  String get rf => """Радіочастотний тракт""";
}

class DishInitDurationGrpcMessagesUk extends DishInitDurationGrpcMessages {
  final GrpcMessagesUk _parent;
  const DishInitDurationGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Визначення орієнтації"
  /// ```
  String get attitudeInitialization => """Визначення орієнтації""";

  /// ```dart
  /// "Час, за який тарілка визначила свою орієнтацію (де верх і як вона нахилена)."
  /// ```
  String get attitudeInitialization_hint =>
      """Час, за який тарілка визначила свою орієнтацію (де верх і як вона нахилена).""";

  /// ```dart
  /// "Перший сигнал супутника"
  /// ```
  String get burstDetected => """Перший сигнал супутника""";

  /// ```dart
  /// "Час, за який тарілка вперше почула сигнал супутника Starlink."
  /// ```
  String get burstDetected_hint =>
      """Час, за який тарілка вперше почула сигнал супутника Starlink.""";

  /// ```dart
  /// "Збіжність EKF"
  /// ```
  String get ekfConverged => """Збіжність EKF""";

  /// ```dart
  /// "Час, за який оцінка орієнтації тарілки (фільтр EKF) стала стабільною."
  /// ```
  String get ekfConverged_hint =>
      """Час, за який оцінка орієнтації тарілки (фільтр EKF) стала стабільною.""";

  /// ```dart
  /// "Перший CPlane"
  /// ```
  String get firstCplane => """Перший CPlane""";

  /// ```dart
  /// "Час, за який тарілка отримала від супутника перший пакет керування (control plane)."
  /// ```
  String get firstCplane_hint =>
      """Час, за який тарілка отримала від супутника перший пакет керування (control plane).""";

  /// ```dart
  /// "Перший пінг PoP"
  /// ```
  String get firstPopPing => """Перший пінг PoP""";

  /// ```dart
  /// "Час до першого пінгу до наземної точки присутності (PoP)."
  /// ```
  String get firstPopPing_hint =>
      """Час до першого пінгу до наземної точки присутності (PoP).""";

  /// ```dart
  /// "GPS готовий"
  /// ```
  String get gpsValid => """GPS готовий""";

  /// ```dart
  /// "Час, за який тарілка отримала коректну позицію GPS."
  /// ```
  String get gpsValid_hint =>
      """Час, за який тарілка отримала коректну позицію GPS.""";

  /// ```dart
  /// "Перше входження в мережу"
  /// ```
  String get initialNetworkEntry => """Перше входження в мережу""";

  /// ```dart
  /// "Час, за який тарілка вперше приєдналася до мережі Starlink."
  /// ```
  String get initialNetworkEntry_hint =>
      """Час, за який тарілка вперше приєдналася до мережі Starlink.""";

  /// ```dart
  /// "Розклад мережі"
  /// ```
  String get networkSchedule => """Розклад мережі""";

  /// ```dart
  /// "Час, за який тарілка отримала перший розклад мережі (коли й з яким супутником працювати)."
  /// ```
  String get networkSchedule_hint =>
      """Час, за який тарілка отримала перший розклад мережі (коли й з яким супутником працювати).""";

  /// ```dart
  /// "RF готовий"
  /// ```
  String get rfReady => """RF готовий""";

  /// ```dart
  /// "Час, за який антена (RF, XPHY, SCP) завершила ініціалізацію без помилок."
  /// ```
  String get rfReady_hint =>
      """Час, за який антена (RF, XPHY, SCP) завершила ініціалізацію без помилок.""";

  /// ```dart
  /// "Стабільне з'єднання"
  /// ```
  String get stableConnection => """Стабільне з'єднання""";

  /// ```dart
  /// "Час, за який з'єднання з мережею стало стабільним."
  /// ```
  String get stableConnection_hint =>
      """Час, за який з'єднання з мережею стало стабільним.""";
}

class DishConfigGrpcMessagesUk extends DishConfigGrpcMessages {
  final GrpcMessagesUk _parent;
  const DishConfigGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Танення снігу"
  /// ```
  String get snow_melt_mode => """Танення снігу""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///
  /// - **AUTO** - Автоматично: вмикає нагрівання, коли виявлено сніг.
  /// - **ALWAYS_ON** - Попереднє нагрівання: тримає тарілку теплою, щоб сніг не накопичувався; більше енергоспоживання.
  /// - **ALWAYS_OFF** - Вимкнено: не використовує додаткову енергію для танення снігу.
  /// """
  /// ```
  String get snow_melt_mode__hint => """Можливі варіанти:

- **AUTO** - Автоматично: вмикає нагрівання, коли виявлено сніг.
- **ALWAYS_ON** - Попереднє нагрівання: тримає тарілку теплою, щоб сніг не накопичувався; більше енергоспоживання.
- **ALWAYS_OFF** - Вимкнено: не використовує додаткову енергію для танення снігу.
""";

  /// ```dart
  /// "Режим запиту розташування"
  /// ```
  String get location_request_mode => """Режим запиту розташування""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///  - **NONE** - Starlink не публікує своє місцезнаходження в локальну мережу.
  ///  - **LOCAL** - Starlink публікує своє місцезнаходження локальній мережі через DHCP та API.
  ///
  /// Щоб змінити це налаштування, вам потрібний оригінальний додаток Starlink з залогіненим обліковим записом,
  /// доступом до Інтернету та доступом до Starlink. Ви можете знайти це налаштування в
  /// *Advanced* -> *Debug Data* -> *Allow access on local network*.
  /// """
  /// ```
  String get location_request_mode__hint => """Можливі варіанти:
 - **NONE** - Starlink не публікує своє місцезнаходження в локальну мережу.
 - **LOCAL** - Starlink публікує своє місцезнаходження локальній мережі через DHCP та API.

Щоб змінити це налаштування, вам потрібний оригінальний додаток Starlink з залогіненим обліковим записом,
доступом до Інтернету та доступом до Starlink. Ви можете знайти це налаштування в
*Advanced* -> *Debug Data* -> *Allow access on local network*.
""";

  /// ```dart
  /// "Режим вирівнювання"
  /// ```
  String get level_dish_mode => """Режим вирівнювання""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///
  /// - **TILT_LIKE_NORMAL** - Автоматично (рекомендовано): тарілка сама націлюється для найкращої роботи.
  /// - **FORCE_LEVEL** - Плоский: найкраще, якщо тарілку часто вмикають під час руху. Вона може бути
  ///   не зовсім плоскою, щоб стікали сніг і дощ.
  /// """
  /// ```
  String get level_dish_mode__hint => """Можливі варіанти:

- **TILT_LIKE_NORMAL** - Автоматично (рекомендовано): тарілка сама націлюється для найкращої роботи.
- **FORCE_LEVEL** - Плоский: найкраще, якщо тарілку часто вмикають під час руху. Вона може бути
  не зовсім плоскою, щоб стікали сніг і дощ.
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
  /// "Режим сну"
  /// ```
  String get power_save_mode => """Режим сну""";

  /// ```dart
  /// "Для Starlink можна налаштувати режим сну. Starlink не надає Інтернет і не топить сніг під час сну."
  /// ```
  String get power_save_mode__hint =>
      """Для Starlink можна налаштувати режим сну. Starlink не надає Інтернет і не топить сніг під час сну.""";

  /// ```dart
  /// "Час перезавантаження для оновлення"
  /// ```
  String get swupdate_reboot_hour => """Час перезавантаження для оновлення""";

  /// ```dart
  /// "Тарілка перезавантажується, щоб встановити завантажені оновлення, у проміжку близько цієї години за місцевим часом антени. Її можна вибрати в додатку Starlink; типово це близько 3:00."
  /// ```
  String get swupdate_reboot_hour__hint =>
      """Тарілка перезавантажується, щоб встановити завантажені оновлення, у проміжку близько цієї години за місцевим часом антени. Її можна вибрати в додатку Starlink; типово це близько 3:00.""";

  /// ```dart
  /// "Автовимкнення після втрати зовнішнього живлення"
  /// ```
  String get loss_of_ext_power_auto_off =>
      """Автовимкнення після втрати зовнішнього живлення""";

  /// ```dart
  /// "Якщо ввімкнено, антена, що працює від акумулятора, вимикається, коли зовнішнього живлення немає протягом вказаного часу. Поведінку виведено з протоколу; причина перезавантаження після такого вимкнення — BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF."
  /// ```
  String get loss_of_ext_power_auto_off__hint =>
      """Якщо ввімкнено, антена, що працює від акумулятора, вимикається, коли зовнішнього живлення немає протягом вказаного часу. Поведінку виведено з протоколу; причина перезавантаження після такого вимкнення — BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF.""";

  /// ```dart
  /// "Автовимкнення без сигналу супутників"
  /// ```
  String get no_burst_auto_off => """Автовимкнення без сигналу супутників""";

  /// ```dart
  /// "Якщо ввімкнено, антена, що працює від акумулятора, вимикається, якщо протягом вказаного часу не отримує сигналів (bursts) від супутників, щоб зберегти заряд за відсутності сервісу. Поведінку виведено з протоколу; причина перезавантаження після такого вимкнення — BATTERY_NO_BURST_AUTO_OFF."
  /// ```
  String get no_burst_auto_off__hint =>
      """Якщо ввімкнено, антена, що працює від акумулятора, вимикається, якщо протягом вказаного часу не отримує сигналів (bursts) від супутників, щоб зберегти заряд за відсутності сервісу. Поведінку виведено з протоколу; причина перезавантаження після такого вимкнення — BATTERY_NO_BURST_AUTO_OFF.""";
}

class DishObstructionStatsGrpcMessagesUk
    extends DishObstructionStatsGrpcMessages {
  final GrpcMessagesUk _parent;
  const DishObstructionStatsGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Частка перешкод за даними антени"
  /// ```
  String get fraction_obstructed => """Частка перешкод за даними антени""";

  /// ```dart
  /// "Частка перешкод за даними антени. Її розрахунок тут не визначено; це не виміряна площа неба й не відсоток заблокованих комірок карти."
  /// ```
  String get fraction_obstructed__hint =>
      """Частка перешкод за даними антени. Її розрахунок тут не визначено; це не виміряна площа неба й не відсоток заблокованих комірок карти.""";

  /// ```dart
  /// "Time valid"
  /// ```
  String get valid_s => """Time valid""";

  /// ```dart
  /// "Тривалість, протягом якої дані про перешкоди збирались і вважаються дійсними."
  /// ```
  String get valid_s__hint =>
      """Тривалість, протягом якої дані про перешкоди збирались і вважаються дійсними.""";

  /// ```dart
  /// "Є перешкода"
  /// ```
  String get currently_obstructed => """Є перешкода""";

  /// ```dart
  /// "Чи заблокований наразі сигнал тарілки перешкодою."
  /// ```
  String get currently_obstructed__hint =>
      """Чи заблокований наразі сигнал тарілки перешкодою.""";

  /// ```dart
  /// "Середній час тривалих перешкод"
  /// ```
  String get avg_prolonged_obstruction_duration_s =>
      """Середній час тривалих перешкод""";

  /// ```dart
  /// "Середня тривалість тривалих перешкод сигналу."
  /// ```
  String get avg_prolonged_obstruction_duration_s__hint =>
      """Середня тривалість тривалих перешкод сигналу.""";

  /// ```dart
  /// "Середній час між тривалими перешкодами"
  /// ```
  String get avg_prolonged_obstruction_interval_s =>
      """Середній час між тривалими перешкодами""";

  /// ```dart
  /// "Середній час між тривалими перешкодами."
  /// ```
  String get avg_prolonged_obstruction_interval_s__hint =>
      """Середній час між тривалими перешкодами.""";

  /// ```dart
  /// "Average prolonged obstruction valid"
  /// ```
  String get avg_prolonged_obstruction_valid =>
      """Average prolonged obstruction valid""";

  /// ```dart
  /// "Чи зібрано достатньо даних для надійної статистики тривалих перешкод."
  /// ```
  String get avg_prolonged_obstruction_valid__hint =>
      """Чи зібрано достатньо даних для надійної статистики тривалих перешкод.""";

  /// ```dart
  /// "Тривалість перешкоди"
  /// ```
  String get time_obstructed => """Тривалість перешкоди""";

  /// ```dart
  /// "Загальна частка часу, протягом якого сигнал тарілки був заблокований перешкодами."
  /// ```
  String get time_obstructed__hint =>
      """Загальна частка часу, протягом якого сигнал тарілки був заблокований перешкодами.""";

  /// ```dart
  /// "Patches valid"
  /// ```
  String get patches_valid => """Patches valid""";

  /// ```dart
  /// "Чи містять патчі карти перешкод дійсні дані."
  /// ```
  String get patches_valid__hint =>
      """Чи містять патчі карти перешкод дійсні дані.""";
}

class DishGetStatusGrpcMessagesUk extends DishGetStatusGrpcMessages {
  final GrpcMessagesUk _parent;
  const DishGetStatusGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Час після завантаження"
  /// ```
  String get uptime_s => """Час після завантаження""";

  /// ```dart
  /// "Якість сигналу"
  /// ```
  String get signal_quality => """Якість сигналу""";

  /// ```dart
  /// """
  /// Якість сигналу, яку повідомляє тарілка, у відсотках: 0 % означає, що сигналу немає, 100 % — ідеальний сигнал. Тарілка надсилає значення від 0 до 1. Це не сире значення SNR, і спосіб розрахунку не задокументовано.
  ///
  /// Кольори — оцінка застосунку: зелений від 80 %, жовтий від 25 %, червоний нижче 25 %. Наприклад, Starlink Mini під деревами показує приблизно 50–70 %.
  /// """
  /// ```
  String get signal_quality__hint => """Якість сигналу, яку повідомляє тарілка, у відсотках: 0 % означає, що сигналу немає, 100 % — ідеальний сигнал. Тарілка надсилає значення від 0 до 1. Це не сире значення SNR, і спосіб розрахунку не задокументовано.

Кольори — оцінка застосунку: зелений від 80 %, жовтий від 25 %, червоний нижче 25 %. Наприклад, Starlink Mini під деревами показує приблизно 50–70 %.
""";

  /// ```dart
  /// "Час роботи тарілки від останнього перезавантаження."
  /// ```
  String get uptime_s__hint =>
      """Час роботи тарілки від останнього перезавантаження.""";

  /// ```dart
  /// "Час до першого непорожнього слота"
  /// ```
  String get seconds_to_first_nonempty_slot =>
      """Час до першого непорожнього слота""";

  /// ```dart
  /// "Час до наступного запланованого слота зв'язку тарілки з супутником."
  /// ```
  String get seconds_to_first_nonempty_slot__hint =>
      """Час до наступного запланованого слота зв'язку тарілки з супутником.""";

  /// ```dart
  /// "Частка часу с перешкодами"
  /// ```
  String get fraction_obstructed => """Частка часу с перешкодами""";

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
  /// "Обмеження швидкості (download)"
  /// ```
  String get dlBandwidthRestrictedReason =>
      """Обмеження швидкості (download)""";

  /// ```dart
  /// "Обмеження швидкості (upload)"
  /// ```
  String get ulBandwidthRestrictedReason => """Обмеження швидкості (upload)""";

  /// ```dart
  /// """
  /// Чому тарілка обмежує швидкість у цьому напрямку. Можливі варіанти:
  ///
  /// - **NO_LIMIT** - Без обмежень.
  /// - **OVERAGE_LIMIT** - Закінчився обсяг високошвидкісних даних.
  /// - **LOW_SPEED_POLICY_LIMIT** - Тарифний план з низькою швидкістю.
  /// """
  /// ```
  String get bandwidth_restricted__hint =>
      """Чому тарілка обмежує швидкість у цьому напрямку. Можливі варіанти:

- **NO_LIMIT** - Без обмежень.
- **OVERAGE_LIMIT** - Закінчився обсяг високошвидкісних даних.
- **LOW_SPEED_POLICY_LIMIT** - Тарифний план з низькою швидкістю.
""";

  /// ```dart
  /// "Сегмент облікового запису"
  /// ```
  String get account_shard => """Сегмент облікового запису""";

  /// ```dart
  /// "NAT"
  /// ```
  String get nat_flag => """NAT""";

  /// ```dart
  /// "Режим налагодження користувача"
  /// ```
  String get user_debug_mode_enabled => """Режим налагодження користувача""";

  /// ```dart
  /// "Тарифіковане з'єднання"
  /// ```
  String get treat_as_metered => """Тарифіковане з'єднання""";

  /// ```dart
  /// "Радіо в очікуванні перед вимкненням"
  /// ```
  String get battery_ut_power_off_rf_idle_active =>
      """Радіо в очікуванні перед вимкненням""";

  /// ```dart
  /// "Антена перевела радіо в режим очікування, ймовірно, у межах автоматичного вимкнення під час роботи від акумулятора. Значення виведено з назви поля."
  /// ```
  String get battery_ut_power_off_rf_idle_active__hint =>
      """Антена перевела радіо в режим очікування, ймовірно, у межах автоматичного вимкнення під час роботи від акумулятора. Значення виведено з назви поля.""";

  /// ```dart
  /// "Радіо в очікуванні: недостатньо живлення"
  /// ```
  String get battery_ut_insufficient_power_rf_idle_active =>
      """Радіо в очікуванні: недостатньо живлення""";

  /// ```dart
  /// "Антена перевела радіо в режим очікування через недостатнє живлення, наприклад слабке джерело USB-C або низький заряд акумулятора. Значення виведено з назви поля."
  /// ```
  String get battery_ut_insufficient_power_rf_idle_active__hint =>
      """Антена перевела радіо в режим очікування через недостатнє живлення, наприклад слабке джерело USB-C або низький заряд акумулятора. Значення виведено з назви поля.""";

  /// ```dart
  /// "Швидкість отримання"
  /// ```
  String get downlink_throughput_bps => """Швидкість отримання""";

  /// ```dart
  /// "Швидкість відправлення"
  /// ```
  String get uplink_throughput_bps => """Швидкість відправлення""";

  /// ```dart
  /// "Втрати пінгу до PoP"
  /// ```
  String get pop_ping_drop_rate => """Втрати пінгу до PoP""";

  /// ```dart
  /// "Затримка пінгу до PoP, мс"
  /// ```
  String get pop_ping_latency_ms => """Затримка пінгу до PoP, мс""";

  /// ```dart
  /// """
  /// Мережа Starlink, грубо кажучи, складається з таких компонентів:
  /// - Користувацькі термінали (UT)
  /// - Супутники (SAT)
  /// - Наземні станції (які фізично з'єднуються з супутниками)
  /// - Точки присутності (PoP) (що з'єднуються наемними станціями через оптоволокно та маршрутизують мережевий трафік в Інтернет)
  ///
  /// **PoP Ping Latency** вказує на час, необхідний для передачі пакета з користувацького терміналу до точки присутності і назад.
  ///
  /// **PoP Ping Drop Rate** вказує на частку пакетів, які втрачаються під час передачі між користувацьким терміналом та точкою присутності.
  /// """
  /// ```
  String get pop_ping__hint =>
      """Мережа Starlink, грубо кажучи, складається з таких компонентів:
- Користувацькі термінали (UT)
- Супутники (SAT)
- Наземні станції (які фізично з'єднуються з супутниками)
- Точки присутності (PoP) (що з'єднуються наемними станціями через оптоволокно та маршрутизують мережевий трафік в Інтернет)

**PoP Ping Latency** вказує на час, необхідний для передачі пакета з користувацького терміналу до точки присутності і назад.

**PoP Ping Drop Rate** вказує на частку пакетів, які втрачаються під час передачі між користувацьким терміналом та точкою присутності.
""";

  /// ```dart
  /// "Складання в процесі"
  /// ```
  String get stow_requested => """Складання в процесі""";

  /// ```dart
  /// "Чи було надіслано команду складання. У складеному стані тарілка згортається для зберігання або транспортування."
  /// ```
  String get stow_requested__hint =>
      """Чи було надіслано команду складання. У складеному стані тарілка згортається для зберігання або транспортування.""";

  /// ```dart
  /// "Азимут тарілки, град"
  /// ```
  String get boresight_azimuth_deg => """Азимут тарілки, град""";

  /// ```dart
  /// "Горизонтальний кут компасу, в якому наразі спрямована антенна панель тарілки, в градусах."
  /// ```
  String get boresight_azimuth_deg__hint =>
      """Горизонтальний кут компасу, в якому наразі спрямована антенна панель тарілки, в градусах.""";

  /// ```dart
  /// "Кут підйому тарілки, град"
  /// ```
  String get boresight_elevation_deg => """Кут підйому тарілки, град""";

  /// ```dart
  /// "Вертикальний кут, під яким наразі спрямована антенна панель тарілки відносно горизонту, в градусах."
  /// ```
  String get boresight_elevation_deg__hint =>
      """Вертикальний кут, під яким наразі спрямована антенна панель тарілки відносно горизонту, в градусах.""";

  /// ```dart
  /// "Швидкість Ethernet, Mbps"
  /// ```
  String get eth_speed_mbps => """Швидкість Ethernet, Mbps""";

  /// ```dart
  /// "Швидкість з'єднання між тарілкою і роутером. Очікується 1000 Мбіт/с; нижча швидкість зазвичай означає пошкоджений кабель або роз'єм."
  /// ```
  String get eth_speed_mbps__hint =>
      """Швидкість з'єднання між тарілкою і роутером. Очікується 1000 Мбіт/с; нижча швидкість зазвичай означає пошкоджений кабель або роз'єм.""";

  /// ```dart
  /// "Клас мобільності"
  /// ```
  String get mobility_class => """Клас мобільності""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///
  /// - **STATIONARY** - Тарілка встановлена на фіксованому місці (домашнє використання).
  /// - **NOMADIC** - Тарілку можна переміщувати між локаціями, але не використовувати під час руху.
  /// - **MOBILE** - Тарілка використовується під час руху (човни, будинки на колесах тощо).
  /// """
  /// ```
  String get mobility_class__hint => """Можливі варіанти:

- **STATIONARY** - Тарілка встановлена на фіксованому місці (домашнє використання).
- **NOMADIC** - Тарілку можна переміщувати між локаціями, але не використовувати під час руху.
- **MOBILE** - Тарілка використовується під час руху (човни, будинки на колесах тощо).
""";

  /// ```dart
  /// "SNR вище за рівень шуму"
  /// ```
  String get is_snr_above_noise_floor => """SNR вище за рівень шуму""";

  /// ```dart
  /// "Чи перевищує відношення сигнал/шум мінімальний поріг, необхідний для надійного зв'язку."
  /// ```
  String get is_snr_above_noise_floor__hint =>
      """Чи перевищує відношення сигнал/шум мінімальний поріг, необхідний для надійного зв'язку.""";

  /// ```dart
  /// "Клас сервісу"
  /// ```
  String get class_of_service => """Клас сервісу""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///
  /// - **UNKNOWN**
  /// - **CONSUMER** - Домашній план Starlink.
  /// - **BUSINESS** - План Starlink Business.
  /// - **BUSINESS_PLUS** - План Starlink Business Plus з підвищеним пріоритетом.
  /// - **COMMERCIAL_AVIATION** - Авіаційний план Starlink для комерційних літаків.
  /// """
  /// ```
  String get class_of_service__hint => """Можливі варіанти:

- **UNKNOWN**
- **CONSUMER** - Домашній план Starlink.
- **BUSINESS** - План Starlink Business.
- **BUSINESS_PLUS** - План Starlink Business Plus з підвищеним пріоритетом.
- **COMMERCIAL_AVIATION** - Авіаційний план Starlink для комерційних літаків.
""";

  /// ```dart
  /// "Стан оновлення"
  /// ```
  String get software_update_state => """Стан оновлення""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///
  /// - **UNKNOWN**
  /// - **IDLE** - Оновлення не виконується.
  /// - **FETCHING** - Завантаження нового оновлення.
  /// - **PRE_CHECK** - Виконання перевірок перед оновленням.
  /// - **WRITING** - Запис оновлення на розділ.
  /// - **POST_CHECK** - Перевірка після оновлення.
  /// - **REBOOT_REQUIRED** - Оновлення готове, потрібне перезавантаження.
  /// - **DISABLED** - Оновлення вимкнено.
  /// - **FAULTED** - Помилка процесу оновлення.
  /// """
  /// ```
  String get software_update_state__hint => """Можливі варіанти:

- **UNKNOWN**
- **IDLE** - Оновлення не виконується.
- **FETCHING** - Завантаження нового оновлення.
- **PRE_CHECK** - Виконання перевірок перед оновленням.
- **WRITING** - Запис оновлення на розділ.
- **POST_CHECK** - Перевірка після оновлення.
- **REBOOT_REQUIRED** - Оновлення готове, потрібне перезавантаження.
- **DISABLED** - Оновлення вимкнено.
- **FAULTED** - Помилка процесу оновлення.
""";

  /// ```dart
  /// "Перезавантаження для оновлення можливе через"
  /// ```
  String get seconds_until_swupdate_reboot_possible =>
      """Перезавантаження для оновлення можливе через""";

  /// ```dart
  /// "Час, після якого антена може перезавантажитися для встановлення оновлення. Якщо такого перезавантаження не очікується, антена повідомляє -1. Значення виведено з назви поля."
  /// ```
  String get seconds_until_swupdate_reboot_possible__hint =>
      """Час, після якого антена може перезавантажитися для встановлення оновлення. Якщо такого перезавантаження не очікується, антена повідомляє -1. Значення виведено з назви поля.""";

  /// ```dart
  /// "SNR стабільно низький"
  /// ```
  String get is_snr_persistently_low => """SNR стабільно низький""";

  /// ```dart
  /// "Чи було відношення сигнал/шум стабільно нижче допустимого рівня. Може вказувати на перешкоди або проблеми з обладнанням."
  /// ```
  String get is_snr_persistently_low__hint =>
      """Чи було відношення сигнал/шум стабільно нижче допустимого рівня. Може вказувати на перешкоди або проблеми з обладнанням.""";

  /// ```dart
  /// "Наявність приводу"
  /// ```
  String get has_actuators => """Наявність приводу""";

  /// ```dart
  /// "Чи має тарілка моторизовані приводи для нахилу та обертання."
  /// ```
  String get has_actuators__hint =>
      """Чи має тарілка моторизовані приводи для нахилу та обертання.""";

  /// ```dart
  /// "Стан приводів"
  /// ```
  String get actuator_state => """Стан приводів""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///
  /// - **IDLE** - Приводи в стані спокою, тарілка в нормальній робочій позиції.
  /// - **FULL_TILT** - Тарілка повністю нахилена.
  /// - **ROTATE** - Тарілка обертається.
  /// - **TILT** - Тарілка нахиляється.
  /// - **UNWRAP_POSITIVE** - Тарілка розмотує кабелі в позитивному напрямку.
  /// - **UNWRAP_NEGATIVE** - Тарілка розмотує кабелі в негативному напрямку.
  /// - **TILT_TO_STOWED** - Тарілка нахиляється в складене (плоске) положення.
  /// - **FAULTED** - Привід несправний, потребує уваги.
  /// - **WAIT_TIL_STATIC** - Очікування, поки тарілка стане нерухомою.
  /// - **DRIVE_TO_MOBILE_POSITION** - Переміщення в мобільну робочу позицію.
  /// - **MOBILE_WAIT** - Очікування в мобільному режимі.
  /// """
  /// ```
  String get actuator_state__hint => """Можливі варіанти:

- **IDLE** - Приводи в стані спокою, тарілка в нормальній робочій позиції.
- **FULL_TILT** - Тарілка повністю нахилена.
- **ROTATE** - Тарілка обертається.
- **TILT** - Тарілка нахиляється.
- **UNWRAP_POSITIVE** - Тарілка розмотує кабелі в позитивному напрямку.
- **UNWRAP_NEGATIVE** - Тарілка розмотує кабелі в негативному напрямку.
- **TILT_TO_STOWED** - Тарілка нахиляється в складене (плоске) положення.
- **FAULTED** - Привід несправний, потребує уваги.
- **WAIT_TIL_STATIC** - Очікування, поки тарілка стане нерухомою.
- **DRIVE_TO_MOBILE_POSITION** - Переміщення в мобільну робочу позицію.
- **MOBILE_WAIT** - Очікування в мобільному режимі.
""";

  /// ```dart
  /// "Стан сервісу"
  /// ```
  String get disablement_code => """Стан сервісу""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///
  /// - **UNKNOWN_STATE**
  /// - **OKAY** - Сервіс працює нормально.
  /// - **NO_ACTIVE_ACCOUNT** - Немає активного облікового запису Starlink для цієї тарілки. В Україні
  ///   це також може означати, що термінал не зареєстровано в органах державної влади.
  /// - **TOO_FAR_FROM_SERVICE_ADDRESS** - Тарілка занадто далеко від зареєстрованої адреси обслуговування.
  /// - **IN_OCEAN** - Розташування тарілки визначено як океан.
  /// - **BLOCKED_COUNTRY** - Сервіс Starlink недоступний у цій країні.
  /// - **DATA_OVERAGE_SANDBOX_POLICY** - Ліміт даних перевищено.
  /// - **CELL_IS_DISABLED** - Стільник Starlink, що обслуговує цю зону, вимкнено.
  /// - **ROAM_RESTRICTED** - Роумінг обмежений для цього плану або місця.
  /// - **UNKNOWN_LOCATION** - Тарілка не може визначити своє місцезнаходження.
  /// - **ACCOUNT_DISABLED** - Обліковий запис Starlink вимкнено. В Україні це також може означати,
  ///   що термінал не зареєстровано в органах державної влади.
  /// - **UNSUPPORTED_VERSION** - Версія прошивки тарілки більше не підтримується.
  /// - **MOVING_TOO_FAST_FOR_POLICY** - Тарілка рухається швидше, ніж дозволено планом обслуговування.
  /// - **UNDER_AVIATION_FLYOVER_LIMITS** - Нижче мінімальної висоти або швидкості для авіаційного обслуговування.
  /// - **BLOCKED_AREA** - Тарілка знаходиться в обмеженій або заблокованій зоні.
  /// - **OUTSIDE_HOME_REGION** - Обслуговування обмежено, оскільки тарілка перебуває поза домашнім регіоном.
  /// """
  /// ```
  String get disablement_code__hint => """Можливі варіанти:

- **UNKNOWN_STATE**
- **OKAY** - Сервіс працює нормально.
- **NO_ACTIVE_ACCOUNT** - Немає активного облікового запису Starlink для цієї тарілки. В Україні
  це також може означати, що термінал не зареєстровано в органах державної влади.
- **TOO_FAR_FROM_SERVICE_ADDRESS** - Тарілка занадто далеко від зареєстрованої адреси обслуговування.
- **IN_OCEAN** - Розташування тарілки визначено як океан.
- **BLOCKED_COUNTRY** - Сервіс Starlink недоступний у цій країні.
- **DATA_OVERAGE_SANDBOX_POLICY** - Ліміт даних перевищено.
- **CELL_IS_DISABLED** - Стільник Starlink, що обслуговує цю зону, вимкнено.
- **ROAM_RESTRICTED** - Роумінг обмежений для цього плану або місця.
- **UNKNOWN_LOCATION** - Тарілка не може визначити своє місцезнаходження.
- **ACCOUNT_DISABLED** - Обліковий запис Starlink вимкнено. В Україні це також може означати,
  що термінал не зареєстровано в органах державної влади.
- **UNSUPPORTED_VERSION** - Версія прошивки тарілки більше не підтримується.
- **MOVING_TOO_FAST_FOR_POLICY** - Тарілка рухається швидше, ніж дозволено планом обслуговування.
- **UNDER_AVIATION_FLYOVER_LIMITS** - Нижче мінімальної висоти або швидкості для авіаційного обслуговування.
- **BLOCKED_AREA** - Тарілка знаходиться в обмеженій або заблокованій зоні.
- **OUTSIDE_HOME_REGION** - Обслуговування обмежено, оскільки тарілка перебуває поза домашнім регіоном.
""";

  /// ```dart
  /// "Причина перезавантаження"
  /// ```
  String get reboot_reason => """Причина перезавантаження""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///
  /// - **NONE**
  /// - **MANUAL** - Перезавантаження ініційоване користувачем вручну.
  /// - **LOSS_OF_COMM** - Перезавантаження через втрату зв'язку з мережею.
  /// - **SWUPDATE_NOW** - Негайне перезавантаження для оновлення.
  /// - **SWUPDATE_SCHEDULED** - Заплановане перезавантаження для оновлення.
  /// - **APP** - Перезавантаження через додаток Starlink.
  /// - **EMC** - Перезавантаження через підсистему EMC.
  /// - **FACTORY_RESET** - Перезавантаження після скидання до заводських налаштувань.
  /// - **TEST_CASE** - Перезавантаження через тестовий сценарій.
  /// - **THERMAL_POWER_CUT** - Перезавантаження через захист від перегріву.
  /// - **CRITICAL_PROCESS_DIED** - Критичний процес завершився аварійно.
  /// - **NO_RF_READY** - RF front end не вдалося ініціалізувати.
  /// - **POSTPONED_LOSS_OF_COMM** - Відкладене перезавантаження після втрати зв'язку.
  /// - **SWUPDATE_STATIONARY** - Оновлення прошивки в стаціонарному режимі.
  /// - **AAP_CRASH** - Збій цифрового формувача променя (AAP).
  /// - **XP70_SACS** - Збій підсистеми XP70 SACS.
  /// - **INE_FAILED** - Помилка початкового входу в мережу.
  /// - **KERNEL_TAINTED** - Ядро було забруднене (наприклад, помилка модуля).
  /// - **MINI2_AUTO_OFF** - Застаріла причина автоматичного вимкнення.
  /// - **BATTERY_AUTO_OFF** - Застаріла причина автоматичного вимкнення, пов'язаного з роботою від акумулятора (замінена двома причинами нижче).
  /// - **BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF** - Антена вимкнулася сама під час роботи від акумулятора після втрати зовнішнього живлення. Див. *Автовимкнення після втрати зовнішнього живлення* у розділі конфігурації.
  /// - **BATTERY_NO_BURST_AUTO_OFF** - Антена вимкнулася сама під час роботи від акумулятора, не отримуючи сигналу супутників. Див. *Автовимкнення без сигналу супутників* у розділі конфігурації.
  /// - **BUTTON_POWER_OFF** - Антену вимкнули кнопкою живлення.
  /// - **MCU_BUTTON_POWER_OFF** - Вимкнення кнопкою, оброблене мікроконтролером керування живленням антени (MCU). Відмінність від BUTTON_POWER_OFF не задокументована.
  /// """
  /// ```
  String get reboot_reason__hint => """Можливі варіанти:

- **NONE**
- **MANUAL** - Перезавантаження ініційоване користувачем вручну.
- **LOSS_OF_COMM** - Перезавантаження через втрату зв'язку з мережею.
- **SWUPDATE_NOW** - Негайне перезавантаження для оновлення.
- **SWUPDATE_SCHEDULED** - Заплановане перезавантаження для оновлення.
- **APP** - Перезавантаження через додаток Starlink.
- **EMC** - Перезавантаження через підсистему EMC.
- **FACTORY_RESET** - Перезавантаження після скидання до заводських налаштувань.
- **TEST_CASE** - Перезавантаження через тестовий сценарій.
- **THERMAL_POWER_CUT** - Перезавантаження через захист від перегріву.
- **CRITICAL_PROCESS_DIED** - Критичний процес завершився аварійно.
- **NO_RF_READY** - RF front end не вдалося ініціалізувати.
- **POSTPONED_LOSS_OF_COMM** - Відкладене перезавантаження після втрати зв'язку.
- **SWUPDATE_STATIONARY** - Оновлення прошивки в стаціонарному режимі.
- **AAP_CRASH** - Збій цифрового формувача променя (AAP).
- **XP70_SACS** - Збій підсистеми XP70 SACS.
- **INE_FAILED** - Помилка початкового входу в мережу.
- **KERNEL_TAINTED** - Ядро було забруднене (наприклад, помилка модуля).
- **MINI2_AUTO_OFF** - Застаріла причина автоматичного вимкнення.
- **BATTERY_AUTO_OFF** - Застаріла причина автоматичного вимкнення, пов'язаного з роботою від акумулятора (замінена двома причинами нижче).
- **BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF** - Антена вимкнулася сама під час роботи від акумулятора після втрати зовнішнього живлення. Див. *Автовимкнення після втрати зовнішнього живлення* у розділі конфігурації.
- **BATTERY_NO_BURST_AUTO_OFF** - Антена вимкнулася сама під час роботи від акумулятора, не отримуючи сигналу супутників. Див. *Автовимкнення без сигналу супутників* у розділі конфігурації.
- **BUTTON_POWER_OFF** - Антену вимкнули кнопкою живлення.
- **MCU_BUTTON_POWER_OFF** - Вимкнення кнопкою, оброблене мікроконтролером керування живленням антени (MCU). Відмінність від BUTTON_POWER_OFF не задокументована.
""";
}

class AlignmentStatsGrpcMessagesUk extends AlignmentStatsGrpcMessages {
  final GrpcMessagesUk _parent;
  const AlignmentStatsGrpcMessagesUk(this._parent) : super(_parent);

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
  /// "Азимут тарілки, град"
  /// ```
  String get boresight_azimuth_deg => """Азимут тарілки, град""";

  /// ```dart
  /// "Кут підйому тарілки, град"
  /// ```
  String get boresight_elevation_deg => """Кут підйому тарілки, град""";

  /// ```dart
  /// "Attitude estimation state"
  /// ```
  String get attitude_estimation_state => """Attitude estimation state""";

  /// ```dart
  /// """
  /// Можливі варіанти:
  ///
  /// - **FILTER_RESET** - Фільтр орієнтації скинуто, оцінка ще не розпочата.
  /// - **FILTER_UNCONVERGED** - Фільтр орієнтації працює, але ще не збігся.
  /// - **FILTER_CONVERGED** - Фільтр орієнтації збігся, оцінка положення стабільна.
  /// - **FILTER_FAULTED** - Помилка фільтра орієнтації.
  /// - **FILTER_INVALID** - Стан фільтра орієнтації недійсний.
  /// """
  /// ```
  String get attitude_estimation_state__hint => """Можливі варіанти:

- **FILTER_RESET** - Фільтр орієнтації скинуто, оцінка ще не розпочата.
- **FILTER_UNCONVERGED** - Фільтр орієнтації працює, але ще не збігся.
- **FILTER_CONVERGED** - Фільтр орієнтації збігся, оцінка положення стабільна.
- **FILTER_FAULTED** - Помилка фільтра орієнтації.
- **FILTER_INVALID** - Стан фільтра орієнтації недійсний.
""";

  /// ```dart
  /// "Attitude uncertainty, deg"
  /// ```
  String get attitude_uncertainty_deg => """Attitude uncertainty, deg""";

  /// ```dart
  /// "Цільовий азимут, град"
  /// ```
  String get desired_boresight_azimuth_deg => """Цільовий азимут, град""";

  /// ```dart
  /// "Цільовий горизонтальний напрямок, в якому тарілка повинна бути спрямована для оптимального зв'язку з супутниками, в градусах."
  /// ```
  String get desired_boresight_azimuth_deg__hint =>
      """Цільовий горизонтальний напрямок, в якому тарілка повинна бути спрямована для оптимального зв'язку з супутниками, в градусах.""";

  /// ```dart
  /// "Цільовий кут підйому, град"
  /// ```
  String get desired_boresight_elevation_deg =>
      """Цільовий кут підйому, град""";

  /// ```dart
  /// "Цільовий вертикальний кут, під яким тарілка повинна бути спрямована для оптимального зв'язку з супутниками, в градусах."
  /// ```
  String get desired_boresight_elevation_deg__hint =>
      """Цільовий вертикальний кут, під яким тарілка повинна бути спрямована для оптимального зв'язку з супутниками, в градусах.""";
}

class ClientNameGrpcMessagesUk extends ClientNameGrpcMessages {
  final GrpcMessagesUk _parent;
  const ClientNameGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "mac_address"
  /// ```
  String get mac_address => """mac_address""";

  /// ```dart
  /// "given_name"
  /// ```
  String get given_name => """given_name""";
}

class NetworkGrpcMessagesUk extends NetworkGrpcMessages {
  final GrpcMessagesUk _parent;
  const NetworkGrpcMessagesUk(this._parent) : super(_parent);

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
  /// "DNS вимкнено"
  /// ```
  String get dns_disabled => """DNS вимкнено""";

  /// ```dart
  /// "Отримувати оренду DHCP"
  /// ```
  String get get_lease_dhcp => """Отримувати оренду DHCP""";

  /// ```dart
  /// "Маршрут за замовчуванням вимкнено"
  /// ```
  String get default_route_disabled => """Маршрут за замовчуванням вимкнено""";

  /// ```dart
  /// "Дія геозони"
  /// ```
  String get geofence_action => """Дія геозони""";
}

class BasicServiceSetGrpcMessagesUk extends BasicServiceSetGrpcMessages {
  final GrpcMessagesUk _parent;
  const BasicServiceSetGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "bssid"
  /// ```
  String get bssid => """bssid""";

  /// ```dart
  /// """
  /// Starlink BSSID спочатку починався з **74:24:9f**, але через проблеми з безпекою,
  ///  починаючи приблизно з січня 2023 року, маршрутизатори Starlink можуть обрати випадковий BSSID після скидання до заводських налаштувань.
  /// """
  /// ```
  String get bssid__hint => """Starlink BSSID спочатку починався з **74:24:9f**, але через проблеми з безпекою,
 починаючи приблизно з січня 2023 року, маршрутизатори Starlink можуть обрати випадковий BSSID після скидання до заводських налаштувань.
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

class WifiConfigGrpcMessagesUk extends WifiConfigGrpcMessages {
  final GrpcMessagesUk _parent;
  const WifiConfigGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Код країни"
  /// ```
  String get country_code => """Код країни""";

  /// ```dart
  /// "Налаштування завершено"
  /// ```
  String get setup_complete => """Налаштування завершено""";

  /// ```dart
  /// "Версія"
  /// ```
  String get version => """Версія""";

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
  /// "Кількість завантаженнь"
  /// ```
  String get boot_count => """Кількість завантаженнь""";

  /// ```dart
  /// "Перевизначена група мостової мережі"
  /// ```
  String get bridged_network_group_override =>
      """Перевизначена група мостової мережі""";

  /// ```dart
  /// "LAN-порт"
  /// ```
  String get lan_port => """LAN-порт""";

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

class PingMetricsGrpcMessagesUk extends PingMetricsGrpcMessages {
  final GrpcMessagesUk _parent;
  const PingMetricsGrpcMessagesUk(this._parent) : super(_parent);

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

class RxTxStatsGrpcMessagesUk extends RxTxStatsGrpcMessages {
  final GrpcMessagesUk _parent;
  const RxTxStatsGrpcMessagesUk(this._parent) : super(_parent);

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

class WifiClientGrpcMessagesUk extends WifiClientGrpcMessages {
  final GrpcMessagesUk _parent;
  const WifiClientGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "name"
  /// ```
  String get name => """name""";

  /// ```dart
  /// "Лінія $n"
  /// ```
  String link(n) => """Лінія $n""";

  /// ```dart
  /// "MAC адреса лінії"
  /// ```
  String get link_address => """MAC адреса лінії""";

  /// ```dart
  /// "Багатолінійний режим (MLO)"
  /// ```
  String get using_mlo => """Багатолінійний режим (MLO)""";

  /// ```dart
  /// "Чи використовує цей клієнт багатолінійний режим Wi-Fi."
  /// ```
  String get using_mlo__hint =>
      """Чи використовує цей клієнт багатолінійний режим Wi-Fi.""";

  /// ```dart
  /// "MAC адреса"
  /// ```
  String get mac_address => """MAC адреса""";

  /// ```dart
  /// "IP адреса"
  /// ```
  String get ip_address => """IP адреса""";

  /// ```dart
  /// "Рівень сигналу"
  /// ```
  String get signal_strength => """Рівень сигналу""";

  /// ```dart
  /// "rx_stats"
  /// ```
  String get rx_stats => """rx_stats""";

  /// ```dart
  /// "tx_stats"
  /// ```
  String get tx_stats => """tx_stats""";

  /// ```dart
  /// "Час підключення, с"
  /// ```
  String get associated_time_s => """Час підключення, с""";

  /// ```dart
  /// "mode_str"
  /// ```
  String get mode_str => """mode_str""";

  /// ```dart
  /// "Інтерфейс"
  /// ```
  String get iface => """Інтерфейс""";

  /// ```dart
  /// "Співвідношення сигнал/шум"
  /// ```
  String get snr => """Співвідношення сигнал/шум""";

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
  /// "Роль"
  /// ```
  String get role => """Роль""";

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
  /// "IPv6 адреси"
  /// ```
  String get ipv6_addresses => """IPv6 адреси""";

  /// ```dart
  /// "Отримано"
  /// ```
  String get x_rx_bytes => """Отримано""";

  /// ```dart
  /// "Передано"
  /// ```
  String get x_tx_bytes => """Передано""";
}

class WifiGetStatusGrpcMessagesUk extends WifiGetStatusGrpcMessages {
  final GrpcMessagesUk _parent;
  const WifiGetStatusGrpcMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Портал авторизації увімкнено"
  /// ```
  String get captive_portal_enabled => """Портал авторизації увімкнено""";

  /// ```dart
  /// "Час після завантаження"
  /// ```
  String get uptime_s => """Час після завантаження""";

  /// ```dart
  /// "WAN IPv4"
  /// ```
  String get ipv4_wan_address => """WAN IPv4""";

  /// ```dart
  /// "Публічна IPv4 адреса"
  /// ```
  String get public_ipv4 => """Публічна IPv4 адреса""";

  /// ```dart
  /// "Ping drop rate"
  /// ```
  String get ping_drop_rate => """Ping drop rate""";

  /// ```dart
  /// "Затримка пінгу в інтернет, мс"
  /// ```
  String get ping_latency_ms => """Затримка пінгу в інтернет, мс""";

  /// ```dart
  /// "Роутер пінгує інтернет багато разів на хвилину. Деяка втрата пінгів є нормою і не впливає на з'єднання."
  /// ```
  String get ping__hint =>
      """Роутер пінгує інтернет багато разів на хвилину. Деяка втрата пінгів є нормою і не впливає на з'єднання.""";

  /// ```dart
  /// "Авіаційний режим"
  /// ```
  String get is_aviation => """Авіаційний режим""";

  /// ```dart
  /// "Dish ping drop rate"
  /// ```
  String get dish_ping_drop_rate => """Dish ping drop rate""";

  /// ```dart
  /// "Затримка пінгу до тарілки, мс"
  /// ```
  String get dish_ping_latency_ms => """Затримка пінгу до тарілки, мс""";

  /// ```dart
  /// "Пінги між роутером і тарілкою через кабель; у Starlink Mini - між вбудованим роутером і антеною. Високі значення вказують на проблему з кабелем або з'єднанням."
  /// ```
  String get dish_ping__hint =>
      """Пінги між роутером і тарілкою через кабель; у Starlink Mini - між вбудованим роутером і антеною. Високі значення вказують на проблему з кабелем або з'єднанням.""";

  /// ```dart
  /// "PoP ping drop rate"
  /// ```
  String get pop_ping_drop_rate => """PoP ping drop rate""";

  /// ```dart
  /// "Затримка пінгу до PoP, мс"
  /// ```
  String get pop_ping_latency_ms => """Затримка пінгу до PoP, мс""";

  /// ```dart
  /// "Відповідає авіаційним вимогам"
  /// ```
  String get is_aviation_conformed => """Відповідає авіаційним вимогам""";

  /// ```dart
  /// "WAN IPv6"
  /// ```
  String get ipv6_wan_addresses => """WAN IPv6""";

  /// ```dart
  /// "Втрати пінгу до тарілки, 5 хв"
  /// ```
  String get dish_ping_drop_rate_5m => """Втрати пінгу до тарілки, 5 хв""";

  /// ```dart
  /// "has_client_index"
  /// ```
  String get has_client_index => """has_client_index""";

  /// ```dart
  /// "client_index"
  /// ```
  String get client_index => """client_index""";
}

class ObstructionsMessagesUk extends ObstructionsMessages {
  final MessagesUk _parent;
  const ObstructionsMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Карта перешкод"
  /// ```
  String get title => """Карта перешкод""";

  /// ```dart
  /// "Відкрити деталі перешкод"
  /// ```
  String get open_details => """Відкрити деталі перешкод""";

  /// ```dart
  /// "Добрий сигнал"
  /// ```
  String get clear => """Добрий сигнал""";

  /// ```dart
  /// "Немає сигналу"
  /// ```
  String get blocked => """Немає сигналу""";

  /// ```dart
  /// "Слабкий сигнал"
  /// ```
  String get reduced_signal => """Слабкий сигнал""";

  /// ```dart
  /// "Без спостережень"
  /// ```
  String get no_data => """Без спостережень""";

  /// ```dart
  /// "Отримано некоректну карту перешкод."
  /// ```
  String get invalid_map => """Отримано некоректну карту перешкод.""";

  /// ```dart
  /// "Цей знімок містить некоректну карту перешкод."
  /// ```
  String get invalid_map_capture =>
      """Цей знімок містить некоректну карту перешкод.""";

  /// ```dart
  /// "Очікуємо карту перешкод від антени."
  /// ```
  String get waiting => """Очікуємо карту перешкод від антени.""";

  /// ```dart
  /// "У цьому знімку немає карти перешкод."
  /// ```
  String get unavailable => """У цьому знімку немає карти перешкод.""";

  /// ```dart
  /// "Карта перешкод: $observed спостережуваних комірок, $blocked заблокованих."
  /// ```
  String map_semantics(observed, blocked) =>
      """Карта перешкод: $observed спостережуваних комірок, $blocked заблокованих.""";

  /// ```dart
  /// "Географічна північ угорі · карта відносно Землі."
  /// ```
  String get earth_frame =>
      """Географічна північ угорі · карта відносно Землі.""";

  /// ```dart
  /// "Карта відносно антени. Напрямки компасу недоступні."
  /// ```
  String get dish_frame =>
      """Карта відносно антени. Напрямки компасу недоступні.""";

  /// ```dart
  /// "Карта відносно антени · компас недоступний"
  /// ```
  String get dish_frame_short =>
      """Карта відносно антени · компас недоступний""";

  /// ```dart
  /// "Приблизно північ угорі · карта відносно антени"
  /// ```
  String get dish_frame_oriented =>
      """Приблизно північ угорі · карта відносно антени""";

  /// ```dart
  /// "Компас і сектори побудовано за азимутом антени, який вона повідомляє. Якщо антена рухалася або встановлена нестандартно (наприклад, повернута у власній площині), ці напрямки можуть бути неточними."
  /// ```
  String get dish_frame_hint =>
      """Компас і сектори побудовано за азимутом антени, який вона повідомляє. Якщо антена рухалася або встановлена нестандартно (наприклад, повернута у власній площині), ці напрямки можуть бути неточними.""";

  /// ```dart
  /// "Приблизно північ угорі · карта відносно антени"
  /// ```
  String get dish_frame_oriented_short =>
      """Приблизно північ угорі · карта відносно антени""";

  /// ```dart
  /// "Біла стрілка — напрямок антени; золотиста пунктирна — цільовий. Коротша стрілка означає напрямок ближче до вертикалі; крапка — майже вертикальний. Недоступні напрямки приховано. Стрілки не показують положення супутників."
  /// ```
  String get arrow_guide =>
      """Біла стрілка — напрямок антени; золотиста пунктирна — цільовий. Коротша стрілка означає напрямок ближче до вертикалі; крапка — майже вертикальний. Недоступні напрямки приховано. Стрілки не показують положення супутників.""";

  /// ```dart
  /// "Антена спрямована вниз, нижче горизонту. Перевірте її кріплення та орієнтацію."
  /// ```
  String get looking_downward =>
      """Антена спрямована вниз, нижче горизонту. Перевірте її кріплення та орієнтацію.""";

  /// ```dart
  /// "Система координат карти невідома. Напрямки компасу та стрілки недоступні."
  /// ```
  String get unknown_frame =>
      """Система координат карти невідома. Напрямки компасу та стрілки недоступні.""";

  /// ```dart
  /// "Придатних спостережень для відображення ще немає. Антена може ще будувати карту."
  /// ```
  String get gathering =>
      """Придатних спостережень для відображення ще немає. Антена може ще будувати карту.""";

  /// ```dart
  /// "На момент створення знімка спостереження карти були недоступні або ще не готові до відображення."
  /// ```
  String get gathering_capture =>
      """На момент створення знімка спостереження карти були недоступні або ще не готові до відображення.""";

  /// ```dart
  /// "Заблоковані комірки (% спостережуваних)"
  /// ```
  String get blocked_cells => """Заблоковані комірки (% спостережуваних)""";

  /// ```dart
  /// "Відсоток блокування = комірки без сигналу ÷ усі спостережувані комірки. Комірки зі слабким сигналом враховуються як спостережувані, а не заблоковані. Комірки без спостережень виключено. Це не відсоток площі неба чи часу з перешкодами."
  /// ```
  String get cells_hint =>
      """Відсоток блокування = комірки без сигналу ÷ усі спостережувані комірки. Комірки зі слабким сигналом враховуються як спостережувані, а не заблоковані. Комірки без спостережень виключено. Це не відсоток площі неба чи часу з перешкодами.""";

  /// ```dart
  /// "Джерело"
  /// ```
  String get source => """Джерело""";

  /// ```dart
  /// "Наживо"
  /// ```
  String get source_live => """Наживо""";

  /// ```dart
  /// "Імпортований знімок"
  /// ```
  String get source_imported => """Імпортований знімок""";

  /// ```dart
  /// "Знімок"
  /// ```
  String get source_stored => """Знімок""";

  /// ```dart
  /// "$age тому"
  /// ```
  String received_ago(age) => """$age тому""";

  /// ```dart
  /// "Останнє отримання карти"
  /// ```
  String get last_received => """Останнє отримання карти""";

  /// ```dart
  /// "Карту отримано до створення знімка"
  /// ```
  String get capture_map_age => """Карту отримано до створення знімка""";

  /// ```dart
  /// "Останнє отримання стану"
  /// ```
  String get status_received => """Останнє отримання стану""";

  /// ```dart
  /// "Стан отримано до створення знімка"
  /// ```
  String get capture_status_age => """Стан отримано до створення знімка""";

  /// ```dart
  /// "Часові дані недоступні"
  /// ```
  String get timing_unknown => """Часові дані недоступні""";

  /// ```dart
  /// "Час від отримання карти"
  /// ```
  String get map_age => """Час від отримання карти""";

  /// ```dart
  /// "Оновлення затримуються"
  /// ```
  String get delayed_short => """Оновлення затримуються""";

  /// ```dart
  /// "Оновлення карти затримуються. Показано останню отриману карту."
  /// ```
  String get delayed =>
      """Оновлення карти затримуються. Показано останню отриману карту.""";

  /// ```dart
  /// "Стан застарілий"
  /// ```
  String get status_delayed_short => """Стан застарілий""";

  /// ```dart
  /// "Часові дані стану недоступні"
  /// ```
  String get status_unknown_short => """Часові дані стану недоступні""";

  /// ```dart
  /// "Дані про стан антени застаріли. Орієнтацію та статистику стану приховано; спостереження карти залишаються доступними."
  /// ```
  String get status_delayed =>
      """Дані про стан антени застаріли. Орієнтацію та статистику стану приховано; спостереження карти залишаються доступними.""";

  /// ```dart
  /// "Дані про стан були застарілими вже на момент створення знімка. Орієнтацію та статистику стану приховано."
  /// ```
  String get status_delayed_capture =>
      """Дані про стан були застарілими вже на момент створення знімка. Орієнтацію та статистику стану приховано.""";

  /// ```dart
  /// "Час отримання стану недоступний. Поточну орієнтацію та статистику стану приховано."
  /// ```
  String get status_unknown =>
      """Час отримання стану недоступний. Поточну орієнтацію та статистику стану приховано.""";

  /// ```dart
  /// "Часові дані стану недоступні або приблизні. Орієнтація та статистика відображають дані наданого знімка."
  /// ```
  String get status_unknown_capture =>
      """Часові дані стану недоступні або приблизні. Орієнтація та статистика відображають дані наданого знімка.""";

  /// ```dart
  /// "Поточний стан перешкод"
  /// ```
  String get current_signal => """Поточний стан перешкод""";

  /// ```dart
  /// "Стан перешкод у знімку"
  /// ```
  String get captured_signal => """Стан перешкод у знімку""";

  /// ```dart
  /// "Антена повідомляє про перешкоду"
  /// ```
  String get signal_blocked => """Антена повідомляє про перешкоду""";

  /// ```dart
  /// "Про перешкоди не повідомлено"
  /// ```
  String get not_blocked => """Про перешкоди не повідомлено""";

  /// ```dart
  /// "Зафіксовано комірки без сигналу"
  /// ```
  String get recorded_obstructions => """Зафіксовано комірки без сигналу""";

  /// ```dart
  /// "Комірок без сигналу не зафіксовано"
  /// ```
  String get no_blocked_cells => """Комірок без сигналу не зафіксовано""";

  /// ```dart
  /// "Частка перешкод за даними антени"
  /// ```
  String get dish_fraction => """Частка перешкод за даними антени""";

  /// ```dart
  /// "Час із перешкодами (антена)"
  /// ```
  String get time_obstructed => """Час із перешкодами (антена)""";

  /// ```dart
  /// "Достовірність карти (антена)"
  /// ```
  String get map_validity => """Достовірність карти (антена)""";

  /// ```dart
  /// "Достовірна"
  /// ```
  String get map_valid => """Достовірна""";

  /// ```dart
  /// "Недостовірна"
  /// ```
  String get map_not_valid => """Недостовірна""";

  /// ```dart
  /// "Середня тривалість тривалих перешкод"
  /// ```
  String get average_duration => """Середня тривалість тривалих перешкод""";

  /// ```dart
  /// "Середній час між тривалими перешкодами"
  /// ```
  String get average_interval => """Середній час між тривалими перешкодами""";

  /// ```dart
  /// "Тривалість дійсних даних (антена)"
  /// ```
  String get collection_time => """Тривалість дійсних даних (антена)""";

  /// ```dart
  /// "Найбільша ділянка без сигналу"
  /// ```
  String get largest_patch => """Найбільша ділянка без сигналу""";

  /// ```dart
  /// "комірок"
  /// ```
  String get cells => """комірок""";

  /// ```dart
  /// "Орієнтація антени"
  /// ```
  String get orientation => """Орієнтація антени""";

  /// ```dart
  /// "Азимут антени"
  /// ```
  String get dish_bearing => """Азимут антени""";

  /// ```dart
  /// "Напрямок антени"
  /// ```
  String get dish_heading => """Напрямок антени""";

  /// ```dart
  /// "Кут піднесення антени"
  /// ```
  String get elevation => """Кут піднесення антени""";

  /// ```dart
  /// "Цільовий азимут"
  /// ```
  String get target_bearing => """Цільовий азимут""";

  /// ```dart
  /// "Цільове піднесення"
  /// ```
  String get target_elevation => """Цільове піднесення""";

  /// ```dart
  /// "Різниця азимутів"
  /// ```
  String get azimuth_difference => """Різниця азимутів""";

  /// ```dart
  /// "Різниця піднесень"
  /// ```
  String get elevation_difference => """Різниця піднесень""";

  /// ```dart
  /// "Коли антена спрямована майже вертикально вгору або вниз, її азимут погано визначений. Оцінюйте орієнтацію за кутом піднесення."
  /// ```
  String get heading_uncertain =>
      """Коли антена спрямована майже вертикально вгору або вниз, її азимут погано визначений. Оцінюйте орієнтацію за кутом піднесення.""";

  /// ```dart
  /// "Сектори з перешкодами"
  /// ```
  String get sectors => """Сектори з перешкодами""";

  /// ```dart
  /// "Підписи показують відсоток блокування та заблоковані / спостережувані комірки в секторах по 45°, починаючи від півночі. Комірки без спостережень і центральну виключено; малі вибірки не дають надійних висновків."
  /// ```
  String get sectors_hint =>
      """Підписи показують відсоток блокування та заблоковані / спостережувані комірки в секторах по 45°, починаючи від півночі. Комірки без спостережень і центральну виключено; малі вибірки не дають надійних висновків.""";

  /// ```dart
  /// "Угорі"
  /// ```
  String get top => """Угорі""";

  /// ```dart
  /// "Праворуч угорі"
  /// ```
  String get top_right => """Праворуч угорі""";

  /// ```dart
  /// "Праворуч"
  /// ```
  String get right => """Праворуч""";

  /// ```dart
  /// "Праворуч унизу"
  /// ```
  String get bottom_right => """Праворуч унизу""";

  /// ```dart
  /// "Унизу"
  /// ```
  String get bottom => """Унизу""";

  /// ```dart
  /// "Ліворуч унизу"
  /// ```
  String get bottom_left => """Ліворуч унизу""";

  /// ```dart
  /// "Ліворуч"
  /// ```
  String get left => """Ліворуч""";

  /// ```dart
  /// "Ліворуч угорі"
  /// ```
  String get top_left => """Ліворуч угорі""";

  /// ```dart
  /// "Як читати цю карту"
  /// ```
  String get reading_map => """Як читати цю карту""";

  /// ```dart
  /// "Кольори та спостереження"
  /// ```
  String get guide_signal => """Кольори та спостереження""";

  /// ```dart
  /// "Статистика"
  /// ```
  String get guide_statistics => """Статистика""";

  /// ```dart
  /// "Напрямки та орієнтація"
  /// ```
  String get guide_directions => """Напрямки та орієнтація""";

  /// ```dart
  /// "Збір і часові дані"
  /// ```
  String get guide_collection => """Збір і часові дані""";

  /// ```dart
  /// "Кольори показують сигнал, зафіксований під час з’єднань із супутниками з плином часу. Синій — добрий сигнал, червоний — сигналу немає. Проміжні відтінки між червоним, бурштиновим і синім означають слабкий сигнал. Сірий означає відсутність придатних спостережень, а не перешкоду."
  /// ```
  String get explanation =>
      """Кольори показують сигнал, зафіксований під час з’єднань із супутниками з плином часу. Синій — добрий сигнал, червоний — сигналу немає. Проміжні відтінки між червоним, бурштиновим і синім означають слабкий сигнал. Сірий означає відсутність придатних спостережень, а не перешкоду.""";

  /// ```dart
  /// "Смуга без спостережень може бути зоною геостаціонарного виключення, де Starlink не передає й не приймає сигнал, щоб уникнути завад. Інші прогалини можуть відповідати напрямкам, які антена ще не спостерігала."
  /// ```
  String get exclusion_hint =>
      """Смуга без спостережень може бути зоною геостаціонарного виключення, де Starlink не передає й не приймає сигнал, щоб уникнути завад. Інші прогалини можуть відповідати напрямкам, які антена ще не спостерігала.""";

  /// ```dart
  /// "Стійкі ділянки без сигналу можуть допомогти порівняти місця встановлення. Сама карта не визначає причину відсутності сигналу й не прогнозує перерви. Starlink може перемикатися на супутники у вільних напрямках, коли вони доступні."
  /// ```
  String get patterns_hint =>
      """Стійкі ділянки без сигналу можуть допомогти порівняти місця встановлення. Сама карта не визначає причину відсутності сигналу й не прогнозує перерви. Starlink може перемикатися на супутники у вільних напрямках, коли вони доступні.""";

  /// ```dart
  /// "Ділянка об’єднує комірки без сигналу зі спільним ребром. Їхня кількість не визначає розмір фізичної перешкоди. Відсотки карти й секторів не відповідають однаковим площам неба."
  /// ```
  String get patch_hint =>
      """Ділянка об’єднує комірки без сигналу зі спільним ребром. Їхня кількість не визначає розмір фізичної перешкоди. Відсотки карти й секторів не відповідають однаковим площам неба.""";

  /// ```dart
  /// "Частку перешкод окремо повідомляє антена. Її розрахунок може відрізнятися від відсотка заблокованих комірок карти."
  /// ```
  String get dish_fraction_hint =>
      """Частку перешкод окремо повідомляє антена. Її розрахунок може відрізнятися від відсотка заблокованих комірок карти.""";

  /// ```dart
  /// "Час із перешкодами — частка часу, протягом якої сигнал антени був перекритий, за даними антени. Вона повідомляється окремо від частки перешкод і відсотка заблокованих комірок карти."
  /// ```
  String get time_obstructed_hint =>
      """Час із перешкодами — частка часу, протягом якої сигнал антени був перекритий, за даними антени. Вона повідомляється окремо від частки перешкод і відсотка заблокованих комірок карти.""";

  /// ```dart
  /// "Достовірність карти — власна ознака антени для її карти перешкод. Вона показується, лише якщо антена її повідомляє; старіші прошивки цього не роблять."
  /// ```
  String get map_validity_hint =>
      """Достовірність карти — власна ознака антени для її карти перешкод. Вона показується, лише якщо антена її повідомляє; старіші прошивки цього не роблять.""";

  /// ```dart
  /// "Азимут відлічується за годинниковою стрілкою від географічної півночі (0°); схід — 90°. Кут піднесення відлічується від горизонту: 0° — горизонтально, 90° — вертикально вгору. Цільові кути — бажана орієнтація за даними антени. Різниці — цільовий кут мінус кут антени; різниця азимутів у межах ±180°."
  /// ```
  String get orientation_hint =>
      """Азимут відлічується за годинниковою стрілкою від географічної півночі (0°); схід — 90°. Кут піднесення відлічується від горизонту: 0° — горизонтально, 90° — вертикально вгору. Цільові кути — бажана орієнтація за даними антени. Різниці — цільовий кут мінус кут антени; різниця азимутів у межах ±180°.""";

  /// ```dart
  /// "Час отримання стосується відповідей із картою та станом, а не окремих спостережень у накопиченій карті."
  /// ```
  String get reception_hint =>
      """Час отримання стосується відповідей із картою та станом, а не окремих спостережень у накопиченій карті.""";

  /// ```dart
  /// "Карта заповнюється під час зв’язку антени із супутниками та продовжує оновлюватися. Початковий збір може тривати годинами; самі прогалини не свідчать про перешкоду."
  /// ```
  String get collection_hint =>
      """Карта заповнюється під час зв’язку антени із супутниками та продовжує оновлюватися. Початковий збір може тривати годинами; самі прогалини не свідчать про перешкоду.""";

  /// ```dart
  /// "Приблизно північ угорі · карта відносно антени"
  /// ```
  String get dish_frame_image =>
      """Приблизно північ угорі · карта відносно антени""";

  /// ```dart
  /// "Біла стрілка — антена · золотиста пунктирна — ціль"
  /// ```
  String get arrow_legend =>
      """Біла стрілка — антена · золотиста пунктирна — ціль""";

  /// ```dart
  /// "Сектори: % · заблоковані / спостережувані"
  /// ```
  String get sector_legend => """Сектори: % · заблоковані / спостережувані""";

  /// ```dart
  /// "Біля вертикалі азимут антени невизначений."
  /// ```
  String get heading_uncertain_short =>
      """Біля вертикалі азимут антени невизначений.""";
}

class SharingMessagesUk extends SharingMessages {
  final MessagesUk _parent;
  const SharingMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Формат"
  /// ```
  String get format => """Формат""";

  /// ```dart
  /// "Дані JSON"
  /// ```
  String get json => """Дані JSON""";

  /// ```dart
  /// "Зображення"
  /// ```
  String get screenshot => """Зображення""";

  /// ```dart
  /// "Повний діагностичний текст"
  /// ```
  String get full_text => """Повний діагностичний текст""";

  /// ```dart
  /// "Стислий текст для обліку"
  /// ```
  String get compact_text => """Стислий текст для обліку""";

  /// ```dart
  /// "Структуровані дані для імпорту в StarDebug або діагностичні інструменти."
  /// ```
  String get json_description =>
      """Структуровані дані для імпорту в StarDebug або діагностичні інструменти.""";

  /// ```dart
  /// "Антена, роутер, карта перешкод та історія в одному зображенні."
  /// ```
  String get screenshot_description =>
      """Антена, роутер, карта перешкод та історія в одному зображенні.""";

  /// ```dart
  /// "Зрозумілий текст зі станом пристроїв, налаштуваннями, подіями та діагностичними вимірюваннями."
  /// ```
  String get full_description =>
      """Зрозумілий текст зі станом пристроїв, налаштуваннями, подіями та діагностичними вимірюваннями.""";

  /// ```dart
  /// "Стислий обліковий запис обладнання з ідентифікаторами для реєстрації Starlink в Україні."
  /// ```
  String get compact_description =>
      """Стислий обліковий запис обладнання з ідентифікаторами для реєстрації Starlink в Україні.""";

  /// ```dart
  /// "Параметри приватності"
  /// ```
  String get privacy => """Параметри приватності""";

  /// ```dart
  /// "Виберіть, що приховати в усіх форматах."
  /// ```
  String get privacy_hint => """Виберіть, що приховати в усіх форматах.""";

  /// ```dart
  /// "Паролі та дані доступу не включаються до експорту."
  /// ```
  String get credentials_hint =>
      """Паролі та дані доступу не включаються до експорту.""";

  /// ```dart
  /// "Приховати ідентифікатори антени, роутера та реєстраційні номери"
  /// ```
  String get hide_ids =>
      """Приховати ідентифікатори антени, роутера та реєстраційні номери""";

  /// ```dart
  /// "Приховати MAC-адреси"
  /// ```
  String get hide_mac => """Приховати MAC-адреси""";

  /// ```dart
  /// "Приховати IP-адреси"
  /// ```
  String get hide_ip => """Приховати IP-адреси""";

  /// ```dart
  /// "Приховати місцезнаходження"
  /// ```
  String get hide_location => """Приховати місцезнаходження""";

  /// ```dart
  /// "Приховати клієнтів роутера"
  /// ```
  String get hide_clients => """Приховати клієнтів роутера""";

  /// ```dart
  /// "Ідентифікатори приховано"
  /// ```
  String get ids => """Ідентифікатори приховано""";

  /// ```dart
  /// "MAC-адреси приховано"
  /// ```
  String get mac => """MAC-адреси приховано""";

  /// ```dart
  /// "IP-адреси приховано"
  /// ```
  String get ip => """IP-адреси приховано""";

  /// ```dart
  /// "Місцезнаходження приховано"
  /// ```
  String get location => """Місцезнаходження приховано""";

  /// ```dart
  /// "Клієнтів роутера приховано"
  /// ```
  String get clients => """Клієнтів роутера приховано""";

  /// ```dart
  /// "Перегляд зображення"
  /// ```
  String get prepare => """Перегляд зображення""";

  /// ```dart
  /// "Спробувати знову"
  /// ```
  String get retry => """Спробувати знову""";

  /// ```dart
  /// "Збережено до $path"
  /// ```
  String saved(path) => """Збережено до $path""";

  /// ```dart
  /// "Оберіть формат"
  /// ```
  String get choose_format => """Оберіть формат""";

  /// ```dart
  /// "Зображення"
  /// ```
  String get image => """Зображення""";

  /// ```dart
  /// "Діагностика"
  /// ```
  String get diagnostics => """Діагностика""";

  /// ```dart
  /// "Облік"
  /// ```
  String get inventory => """Облік""";

  /// ```dart
  /// "Попередній перегляд"
  /// ```
  String get preview => """Попередній перегляд""";

  /// ```dart
  /// "Копіювати"
  /// ```
  String get copy => """Копіювати""";

  /// ```dart
  /// "Приховано категорій: $n"
  /// ```
  String hidden_count(n) => """Приховано категорій: $n""";

  /// ```dart
  /// "Натисніть категорію, щоб приховати або включити її в усіх форматах."
  /// ```
  String get hide_fields =>
      """Натисніть категорію, щоб приховати або включити її в усіх форматах.""";

  /// ```dart
  /// "ID"
  /// ```
  String get identifiers => """ID""";

  /// ```dart
  /// "Місце"
  /// ```
  String get location_label => """Місце""";

  /// ```dart
  /// "Клієнти роутера"
  /// ```
  String get clients_label => """Клієнти роутера""";

  /// ```dart
  /// "Приховано"
  /// ```
  String get hidden => """Приховано""";

  /// ```dart
  /// "Включено"
  /// ```
  String get included => """Включено""";

  /// ```dart
  /// "$field: $state"
  /// ```
  String field_visibility(field, state) => """$field: $state""";

  /// ```dart
  /// "Включити $field до експорту"
  /// ```
  String include_field(field) => """Включити $field до експорту""";
}

class DishAlertsMessagesUk extends DishAlertsMessages {
  final MessagesUk _parent;
  const DishAlertsMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Мотори заклинило"
  /// ```
  String get motors_stuck => """Мотори заклинило""";

  /// ```dart
  /// "Перевірте, чи нічого не заважає руху тарілки."
  /// ```
  String get motors_stuck__hint =>
      """Перевірте, чи нічого не заважає руху тарілки.""";

  /// ```dart
  /// "Starlink перегрівся"
  /// ```
  String get thermal_shutdown => """Starlink перегрівся""";

  /// ```dart
  /// "Тарілка вимкнулася, щоб охолонути, і знову під'єднається, щойно охолоне."
  /// ```
  String get thermal_shutdown__hint =>
      """Тарілка вимкнулася, щоб охолонути, і знову під'єднається, щойно охолоне.""";

  /// ```dart
  /// "Висока температура Starlink"
  /// ```
  String get thermal_throttle => """Висока температура Starlink""";

  /// ```dart
  /// "Тарілка гаряча і знижує продуктивність."
  /// ```
  String get thermal_throttle__hint =>
      """Тарілка гаряча і знижує продуктивність.""";

  /// ```dart
  /// "Непередбачене місце розташування"
  /// ```
  String get unexpected_location => """Непередбачене місце розташування""";

  /// ```dart
  /// "Використовуйте тарілку за зареєстрованою адресою."
  /// ```
  String get unexpected_location__hint =>
      """Використовуйте тарілку за зареєстрованою адресою.""";

  /// ```dart
  /// "Щогла не вертикальна"
  /// ```
  String get mast_not_near_vertical => """Щогла не вертикальна""";

  /// ```dart
  /// "Переконайтеся, що щоглу встановлено належним чином."
  /// ```
  String get mast_not_near_vertical__hint =>
      """Переконайтеся, що щоглу встановлено належним чином.""";

  /// ```dart
  /// "Повільне Ethernet-з'єднання"
  /// ```
  String get slow_ethernet_speeds => """Повільне Ethernet-з'єднання""";

  /// ```dart
  /// "Ethernet-з'єднання тарілки повільніше за 1 Гбіт/с. З'єднання може бути нестабільним або повільним; перевірте кабель і роз'єми."
  /// ```
  String get slow_ethernet_speeds__hint =>
      """Ethernet-з'єднання тарілки повільніше за 1 Гбіт/с. З'єднання може бути нестабільним або повільним; перевірте кабель і роз'єми.""";

  /// ```dart
  /// "Повільне Ethernet-з'єднання (100 Мбіт/с)"
  /// ```
  String get slow_ethernet_speeds_100 =>
      """Повільне Ethernet-з'єднання (100 Мбіт/с)""";

  /// ```dart
  /// "Ethernet-з'єднання тарілки працює на 100 Мбіт/с або повільніше. З'єднання може бути нестабільним або повільним; перевірте кабель і роз'єми."
  /// ```
  String get slow_ethernet_speeds_100__hint =>
      """Ethernet-з'єднання тарілки працює на 100 Мбіт/с або повільніше. З'єднання може бути нестабільним або повільним; перевірте кабель і роз'єми.""";

  /// ```dart
  /// "Готово до оновлення"
  /// ```
  String get install_pending => """Готово до оновлення""";

  /// ```dart
  /// "Оновлення програмного забезпечення готове і встановиться після перезавантаження."
  /// ```
  String get install_pending__hint =>
      """Оновлення програмного забезпечення готове і встановиться після перезавантаження.""";

  /// ```dart
  /// "Нагрівання"
  /// ```
  String get is_heating => """Нагрівання""";

  /// ```dart
  /// "Тарілка нагрівається, щоб розтопити сніг."
  /// ```
  String get is_heating__hint =>
      """Тарілка нагрівається, щоб розтопити сніг.""";

  /// ```dart
  /// "Блок живлення перегрівся"
  /// ```
  String get power_supply_thermal_throttle => """Блок живлення перегрівся""";

  /// ```dart
  /// "Starlink у режимі сну"
  /// ```
  String get is_power_save_idle => """Starlink у режимі сну""";

  /// ```dart
  /// "Тарілка спить за розкладом сну. Інтернету й танення снігу не буде, доки вона не прокинеться."
  /// ```
  String get is_power_save_idle__hint =>
      """Тарілка спить за розкладом сну. Інтернету й танення снігу не буде, доки вона не прокинеться.""";

  /// ```dart
  /// "Застаріла телеметрія бімформера"
  /// ```
  String get dbf_telem_stale => """Застаріла телеметрія бімформера""";

  /// ```dart
  /// "Низький струм моторів"
  /// ```
  String get low_motor_current => """Низький струм моторів""";

  /// ```dart
  /// "Сигнал слабший за очікуваний"
  /// ```
  String get lower_signal_than_predicted => """Сигнал слабший за очікуваний""";

  /// ```dart
  /// "Карту перешкод скинуто"
  /// ```
  String get obstruction_map_reset => """Карту перешкод скинуто""";

  /// ```dart
  /// "Виявлено воду (тарілка)"
  /// ```
  String get dish_water_detected => """Виявлено воду (тарілка)""";

  /// ```dart
  /// "Виявлено воду (роутер)"
  /// ```
  String get router_water_detected => """Виявлено воду (роутер)""";

  /// ```dart
  /// "Повільний порт роутера UPSU"
  /// ```
  String get upsu_router_port_slow => """Повільний порт роутера UPSU""";

  /// ```dart
  /// "Немає Ethernet-з'єднання"
  /// ```
  String get no_ethernet_link => """Немає Ethernet-з'єднання""";

  /// ```dart
  /// "На кабелі до тарілки немає сигналу. Переконайтеся, що кабель надійно вставлено, пристрої під'єднано до живлення і кабель не пошкоджено."
  /// ```
  String get no_ethernet_link__hint =>
      """На кабелі до тарілки немає сигналу. Переконайтеся, що кабель надійно вставлено, пристрої під'єднано до живлення і кабель не пошкоджено.""";
}

class RouterAlertsMessagesUk extends RouterAlertsMessages {
  final MessagesUk _parent;
  const RouterAlertsMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Роутер перегрівся"
  /// ```
  String get thermal_throttle => """Роутер перегрівся""";

  /// ```dart
  /// "Швидкість може бути нижчою за очікувану. Не ставте роутер під прямі сонячні промені."
  /// ```
  String get thermal_throttle__hint =>
      """Швидкість може бути нижчою за очікувану. Не ставте роутер під прямі сонячні промені.""";

  /// ```dart
  /// "Готово до оновлення"
  /// ```
  String get install_pending => """Готово до оновлення""";

  /// ```dart
  /// "Оновлення програмного забезпечення готове і встановиться після перезавантаження."
  /// ```
  String get install_pending__hint =>
      """Оновлення програмного забезпечення готове і встановиться після перезавантаження.""";

  /// ```dart
  /// "Щойно прошито (fused)"
  /// ```
  String get freshly_fused => """Щойно прошито (fused)""";

  /// ```dart
  /// "Повільне LAN-з'єднання (10 Мбіт/с)"
  /// ```
  String get lan_eth_slow_link_10 => """Повільне LAN-з'єднання (10 Мбіт/с)""";

  /// ```dart
  /// "Повільне LAN-з'єднання (100 Мбіт/с)"
  /// ```
  String get lan_eth_slow_link_100 => """Повільне LAN-з'єднання (100 Мбіт/с)""";

  /// ```dart
  /// "Погане кабельне з'єднання"
  /// ```
  String get wan_eth_poor_connection => """Погане кабельне з'єднання""";

  /// ```dart
  /// "Кабель до тарілки має погане з'єднання. Інтернет може бути нестабільним або дуже повільним."
  /// ```
  String get wan_eth_poor_connection__hint =>
      """Кабель до тарілки має погане з'єднання. Інтернет може бути нестабільним або дуже повільним.""";

  /// ```dart
  /// "Mesh часто змінюється"
  /// ```
  String get mesh_topology_changing_often => """Mesh часто змінюється""";

  /// ```dart
  /// "Ненадійне mesh-з'єднання"
  /// ```
  String get mesh_unreliable_backhaul => """Ненадійне mesh-з'єднання""";

  /// ```dart
  /// "Зв'язок mesh-вузла з основним роутером ненадійний. Перемістіть вузол ближче до основного роутера."
  /// ```
  String get mesh_unreliable_backhaul__hint =>
      """Зв'язок mesh-вузла з основним роутером ненадійний. Перемістіть вузол ближче до основного роутера.""";

  /// ```dart
  /// "Немає процесу RADIUS"
  /// ```
  String get radius_missing_process => """Немає процесу RADIUS""";

  /// ```dart
  /// "Апаратна проблема роутера"
  /// ```
  String get eth_switch_error => """Апаратна проблема роутера""";

  /// ```dart
  /// "Схоже, всередині роутера виникла проблема зі зв'язком."
  /// ```
  String get eth_switch_error__hint =>
      """Схоже, всередині роутера виникла проблема зі зв'язком.""";

  /// ```dart
  /// "Тарілка недоступна через PoE"
  /// ```
  String get poe_on_dish_unreachable => """Тарілка недоступна через PoE""";

  /// ```dart
  /// "Запобіжник PoE перегорів"
  /// ```
  String get poe_fuse_blown => """Запобіжник PoE перегорів""";

  /// ```dart
  /// "Перевантаження PoE за струмом"
  /// ```
  String get poe_router_overcurrent => """Перевантаження PoE за струмом""";

  /// ```dart
  /// "PoE вимкнено, струм номінальний"
  /// ```
  String get poe_off_current_nominal => """PoE вимкнено, струм номінальний""";

  /// ```dart
  /// "Завищена вхідна напруга PoE"
  /// ```
  String get poe_vin_overvoltage => """Завищена вхідна напруга PoE""";

  /// ```dart
  /// "Занижена вхідна напруга PoE"
  /// ```
  String get poe_vin_undervoltage => """Занижена вхідна напруга PoE""";

  /// ```dart
  /// "Великі втрати пінгу по кабелю"
  /// ```
  String get high_cable_ping_drop_rate => """Великі втрати пінгу по кабелю""";

  /// ```dart
  /// "Багато пінгів між роутером і тарілкою втрачається. Перевірте кабель і роз'єми."
  /// ```
  String get high_cable_ping_drop_rate__hint =>
      """Багато пінгів між роутером і тарілкою втрачається. Перевірте кабель і роз'єми.""";

  /// ```dart
  /// "Sandbox вимкнено"
  /// ```
  String get sandbox_disabled => """Sandbox вимкнено""";

  /// ```dart
  /// "Вимкнено, поки не в польоті"
  /// ```
  String get only_overflight_blocked => """Вимкнено, поки не в польоті""";

  /// ```dart
  /// "У цьому регіоні Starlink вимкнено, поки літак не в польоті."
  /// ```
  String get only_overflight_blocked__hint =>
      """У цьому регіоні Starlink вимкнено, поки літак не в польоті.""";

  /// ```dart
  /// "Мережу вимкнено"
  /// ```
  String get offline_networks_disabled => """Мережу вимкнено""";

  /// ```dart
  /// "Принаймні одну мережу Wi-Fi вимкнено, бо роутер не під'єднаний до інтернету."
  /// ```
  String get offline_networks_disabled__hint =>
      """Принаймні одну мережу Wi-Fi вимкнено, бо роутер не під'єднаний до інтернету.""";

  /// ```dart
  /// "Дротовий mesh не через WAN-порт"
  /// ```
  String get wired_mesh_not_using_wan_iface =>
      """Дротовий mesh не через WAN-порт""";
}

class EventsMessagesUk extends EventsMessages {
  final MessagesUk _parent;
  const EventsMessagesUk(this._parent) : super(_parent);

  /// ```dart
  /// "Невідома подія"
  /// ```
  String get unknown => """Невідома подія""";

  /// ```dart
  /// "Обладнання повідомило про подію, яку не вдалося класифікувати."
  /// ```
  String get unknown__hint =>
      """Обладнання повідомило про подію, яку не вдалося класифікувати.""";

  /// ```dart
  /// "Невідомий збій"
  /// ```
  String get outage_unknown => """Невідомий збій""";

  /// ```dart
  /// "Збій з невідомої причини."
  /// ```
  String get outage_unknown__hint => """Збій з невідомої причини.""";

  /// ```dart
  /// "Завантаження Starlink"
  /// ```
  String get outage_booting => """Завантаження Starlink""";

  /// ```dart
  /// "Тарілку увімкнено. Зв'язку не буде, доки вона не з'єднається із супутниками."
  /// ```
  String get outage_booting__hint =>
      """Тарілку увімкнено. Зв'язку не буде, доки вона не з'єднається із супутниками.""";

  /// ```dart
  /// "Складено"
  /// ```
  String get outage_stowed => """Складено""";

  /// ```dart
  /// "Тарілка була в складеному стані."
  /// ```
  String get outage_stowed__hint => """Тарілка була в складеному стані.""";

  /// ```dart
  /// "Вимкнення через перегрів"
  /// ```
  String get outage_thermal_shutdown => """Вимкнення через перегрів""";

  /// ```dart
  /// "Тарілка перегрілася і вимкнулася, щоб запобігти пошкодженню обладнання."
  /// ```
  String get outage_thermal_shutdown__hint =>
      """Тарілка перегрілася і вимкнулася, щоб запобігти пошкодженню обладнання.""";

  /// ```dart
  /// "Немає розкладу"
  /// ```
  String get outage_no_schedule => """Немає розкладу""";

  /// ```dart
  /// "Тарілці знадобилося більше часу, ніж очікувалося, щоб отримати налаштування від мережі Starlink."
  /// ```
  String get outage_no_schedule__hint =>
      """Тарілці знадобилося більше часу, ніж очікувалося, щоб отримати налаштування від мережі Starlink.""";

  /// ```dart
  /// "Немає доступних супутників"
  /// ```
  String get outage_no_sats => """Немає доступних супутників""";

  /// ```dart
  /// "Не було доступних супутників для зв'язку."
  /// ```
  String get outage_no_sats__hint =>
      """Не було доступних супутників для зв'язку.""";

  /// ```dart
  /// "Перешкоди"
  /// ```
  String get outage_obstructed => """Перешкоди""";

  /// ```dart
  /// "Дерево, стовп, дах чи інший об'єкт закрив огляд супутників. Starlink потрібен вільний огляд неба."
  /// ```
  String get outage_obstructed__hint =>
      """Дерево, стовп, дах чи інший об'єкт закрив огляд супутників. Starlink потрібен вільний огляд неба.""";

  /// ```dart
  /// "Не вдалося зв'язатися із супутником"
  /// ```
  String get outage_no_downlink => """Не вдалося зв'язатися із супутником""";

  /// ```dart
  /// "Тарілка не змогла встановити зв'язок із супутником. Причини: тимчасові перешкоди, негода або проблеми із супутником."
  /// ```
  String get outage_no_downlink__hint =>
      """Тарілка не змогла встановити зв'язок із супутником. Причини: тимчасові перешкоди, негода або проблеми із супутником.""";

  /// ```dart
  /// "Переривання з'єднання"
  /// ```
  String get outage_no_pings => """Переривання з'єднання""";

  /// ```dart
  /// "Втрачено з'єднання з інтернет-шлюзом. Короткі переривання зазвичай непомітні."
  /// ```
  String get outage_no_pings__hint =>
      """Втрачено з'єднання з інтернет-шлюзом. Короткі переривання зазвичай непомітні.""";

  /// ```dart
  /// "Режим сну"
  /// ```
  String get outage_sleeping => """Режим сну""";

  /// ```dart
  /// "Тарілка спала за розкладом сну."
  /// ```
  String get outage_sleeping__hint => """Тарілка спала за розкладом сну.""";

  /// ```dart
  /// "Рух заборонено"
  /// ```
  String get outage_moving_while_not_allowed => """Рух заборонено""";

  /// ```dart
  /// "Тарілка рухалася швидше, ніж дозволяє тарифний план, тому обслуговування обмежено."
  /// ```
  String get outage_moving_while_not_allowed__hint =>
      """Тарілка рухалася швидше, ніж дозволяє тарифний план, тому обслуговування обмежено.""";

  /// ```dart
  /// "Великі втрати пакетів (downlink)"
  /// ```
  String get high_downlink_packet_loss =>
      """Великі втрати пакетів (downlink)""";

  /// ```dart
  /// "Скидання роутера до заводських"
  /// ```
  String get router_factory_reset => """Скидання роутера до заводських""";

  /// ```dart
  /// "Налаштування роутера скинуто до заводських."
  /// ```
  String get router_factory_reset__hint =>
      """Налаштування роутера скинуто до заводських.""";

  /// ```dart
  /// "Роутер перезавантажено"
  /// ```
  String get router_reboot => """Роутер перезавантажено""";

  /// ```dart
  /// "Роутер було перезавантажено."
  /// ```
  String get router_reboot__hint => """Роутер було перезавантажено.""";

  /// ```dart
  /// "Роутер увімкнено"
  /// ```
  String get router_power_cycle => """Роутер увімкнено""";

  /// ```dart
  /// "Роутер увімкнувся."
  /// ```
  String get router_power_cycle__hint => """Роутер увімкнувся.""";

  /// ```dart
  /// "Налаштування роутера змінено"
  /// ```
  String get router_config_update => """Налаштування роутера змінено""";

  /// ```dart
  /// "Налаштування роутера оновлено. Це могло ненадовго вплинути на пристрої в мережі."
  /// ```
  String get router_config_update__hint =>
      """Налаштування роутера оновлено. Це могло ненадовго вплинути на пристрої в мережі.""";

  /// ```dart
  /// "Оновлення ПЗ роутера"
  /// ```
  String get router_software_update => """Оновлення ПЗ роутера""";

  /// ```dart
  /// "Роутер встановив оновлення програмного забезпечення і перезавантажився."
  /// ```
  String get router_software_update__hint =>
      """Роутер встановив оновлення програмного забезпечення і перезавантажився.""";

  /// ```dart
  /// "Роутер перегрівся"
  /// ```
  String get router_thermal_throttled => """Роутер перегрівся""";

  /// ```dart
  /// "Роутер перегрівся і сповільнився. Не ставте його під прямі сонячні промені."
  /// ```
  String get router_thermal_throttled__hint =>
      """Роутер перегрівся і сповільнився. Не ставте його під прямі сонячні промені.""";

  /// ```dart
  /// "Пошук супутників"
  /// ```
  String get outage_sky_search => """Пошук супутників""";

  /// ```dart
  /// "Тарілка шукала супутники для під'єднання."
  /// ```
  String get outage_sky_search__hint =>
      """Тарілка шукала супутники для під'єднання.""";

  /// ```dart
  /// "Перезавантаження через налаштування"
  /// ```
  String get router_reboot_config_update =>
      """Перезавантаження через налаштування""";

  /// ```dart
  /// "Публічну IP змінено"
  /// ```
  String get router_public_ipv4_change => """Публічну IP змінено""";

  /// ```dart
  /// "Публічна IP-адреса змінилася. Деякі застосунки могли ненадовго перерватися."
  /// ```
  String get router_public_ipv4_change__hint =>
      """Публічна IP-адреса змінилася. Деякі застосунки могли ненадовго перерватися.""";

  /// ```dart
  /// "Перешкоди через погоду"
  /// ```
  String get ut_alert_rain_snr_persistently_low => """Перешкоди через погоду""";

  /// ```dart
  /// "Негода погіршила якість сигналу. Можливі зниження швидкості та короткі перебої."
  /// ```
  String get ut_alert_rain_snr_persistently_low__hint =>
      """Негода погіршила якість сигналу. Можливі зниження швидкості та короткі перебої.""";

  /// ```dart
  /// "Кабель від'єднано"
  /// ```
  String get ut_alert_eth_no_link => """Кабель від'єднано""";

  /// ```dart
  /// "На кабелі до тарілки немає сигналу. Переконайтеся, що кабель надійно вставлено, пристрої під'єднано до живлення і кабель не пошкоджено."
  /// ```
  String get ut_alert_eth_no_link__hint =>
      """На кабелі до тарілки немає сигналу. Переконайтеся, що кабель надійно вставлено, пристрої під'єднано до живлення і кабель не пошкоджено.""";

  /// ```dart
  /// "Повільне Ethernet-з'єднання"
  /// ```
  String get ut_alert_eth_slow_link => """Повільне Ethernet-з'єднання""";

  /// ```dart
  /// "З'єднання між роутером і тарілкою погіршилося. Перевірте, чи кабель надійно вставлено і не пошкоджено."
  /// ```
  String get ut_alert_eth_slow_link__hint =>
      """З'єднання між роутером і тарілкою погіршилося. Перевірте, чи кабель надійно вставлено і не пошкоджено.""";

  /// ```dart
  /// "Повільне Ethernet-з'єднання (100 Мбіт/с)"
  /// ```
  String get ut_alert_eth_slow_link_100 =>
      """Повільне Ethernet-з'єднання (100 Мбіт/с)""";

  /// ```dart
  /// "З'єднання між роутером і тарілкою погіршилося. Перевірте, чи кабель надійно вставлено і не пошкоджено."
  /// ```
  String get ut_alert_eth_slow_link_100__hint =>
      """З'єднання між роутером і тарілкою погіршилося. Перевірте, чи кабель надійно вставлено і не пошкоджено.""";

  /// ```dart
  /// "Втрати пінгу до PoP (IPv4)"
  /// ```
  String get router_pop_ipv4_ping_drop => """Втрати пінгу до PoP (IPv4)""";

  /// ```dart
  /// "Втрати пінгу до PoP (IPv6)"
  /// ```
  String get router_pop_ipv6_ping_drop => """Втрати пінгу до PoP (IPv6)""";

  /// ```dart
  /// "Великі втрати пакетів на пристрої"
  /// ```
  String get router_lan_eth_high_packet_loss =>
      """Великі втрати пакетів на пристрої""";

  /// ```dart
  /// "Дротові пристрої в мережі мали великі втрати пакетів, можливо, через поганий кабель між роутером і пристроєм."
  /// ```
  String get router_lan_eth_high_packet_loss__hint =>
      """Дротові пристрої в мережі мали великі втрати пакетів, можливо, через поганий кабель між роутером і пристроєм.""";

  /// ```dart
  /// "Великі втрати пакетів до тарілки"
  /// ```
  String get router_wan_eth_high_packet_loss =>
      """Великі втрати пакетів до тарілки""";

  /// ```dart
  /// "Великі втрати пакетів на кабелі від роутера до тарілки."
  /// ```
  String get router_wan_eth_high_packet_loss__hint =>
      """Великі втрати пакетів на кабелі від роутера до тарілки.""";

  /// ```dart
  /// "Збій DHCP-сервера"
  /// ```
  String get router_dhcp_server_fail_to_start => """Збій DHCP-сервера""";

  /// ```dart
  /// "Роутер не міг видавати IP-адреси пристроям. Перезавантаження роутера має це виправити."
  /// ```
  String get router_dhcp_server_fail_to_start__hint =>
      """Роутер не міг видавати IP-адреси пристроям. Перезавантаження роутера має це виправити.""";

  /// ```dart
  /// "Закінчилися DHCP-адреси"
  /// ```
  String get router_dhcp_server_exhausted => """Закінчилися DHCP-адреси""";

  /// ```dart
  /// "У роутера закінчилися IP-адреси для нових пристроїв. Перезавантаження роутера має це виправити."
  /// ```
  String get router_dhcp_server_exhausted__hint =>
      """У роутера закінчилися IP-адреси для нових пристроїв. Перезавантаження роутера має це виправити.""";

  /// ```dart
  /// "Збій DNS-сервера (IPv4)"
  /// ```
  String get router_dns_ipv4_server_fail_to_start =>
      """Збій DNS-сервера (IPv4)""";

  /// ```dart
  /// "Без нього пристрої не можуть вийти в інтернет. Перезавантаження роутера має це виправити."
  /// ```
  String get router_dns_ipv4_server_fail_to_start__hint =>
      """Без нього пристрої не можуть вийти в інтернет. Перезавантаження роутера має це виправити.""";

  /// ```dart
  /// "Збій DNS-сервера (IPv6)"
  /// ```
  String get router_dns_ipv6_server_fail_to_start =>
      """Збій DNS-сервера (IPv6)""";

  /// ```dart
  /// "Без нього пристрої не можуть вийти в інтернет. Перезавантаження роутера має це виправити."
  /// ```
  String get router_dns_ipv6_server_fail_to_start__hint =>
      """Без нього пристрої не можуть вийти в інтернет. Перезавантаження роутера має це виправити.""";

  /// ```dart
  /// "Власний DNS заборонено"
  /// ```
  String get router_set_custom_dns_disallowed => """Власний DNS заборонено""";

  /// ```dart
  /// "Власний DNS дозволено"
  /// ```
  String get router_set_custom_dns_allowed => """Власний DNS дозволено""";

  /// ```dart
  /// "Досягнуто ліміту пристроїв Wi-Fi"
  /// ```
  String get router_max_wireless_clients =>
      """Досягнуто ліміту пристроїв Wi-Fi""";

  /// ```dart
  /// "Досягнуто ліміту пристроїв 5 ГГц (high)"
  /// ```
  String get router_max_5ghigh_wireless_clients =>
      """Досягнуто ліміту пристроїв 5 ГГц (high)""";

  /// ```dart
  /// "Mesh часто змінюється"
  /// ```
  String get router_mesh_topology_changing_often => """Mesh часто змінюється""";

  /// ```dart
  /// "Забагато з'єднань"
  /// ```
  String get router_conntrack_full => """Забагато з'єднань""";

  /// ```dart
  /// "Роутер досяг ліміту відстежуваних з'єднань. З'єднання можуть обриватися або сповільнюватися, доки їх кількість не зменшиться."
  /// ```
  String get router_conntrack_full__hint =>
      """Роутер досяг ліміту відстежуваних з'єднань. З'єднання можуть обриватися або сповільнюватися, доки їх кількість не зменшиться.""";

  /// ```dart
  /// "Втрати пінгу до тарілки"
  /// ```
  String get router_dish_ping_drop => """Втрати пінгу до тарілки""";

  /// ```dart
  /// "Пінги між роутером і тарілкою втрачалися."
  /// ```
  String get router_dish_ping_drop__hint =>
      """Пінги між роутером і тарілкою втрачалися.""";

  /// ```dart
  /// "Тарілка в LAN-порту"
  /// ```
  String get router_ut_connected_to_lan => """Тарілка в LAN-порту""";

  /// ```dart
  /// "Пристрій часто перепідключається"
  /// ```
  String get client_reconnecting_often =>
      """Пристрій часто перепідключається""";

  /// ```dart
  /// "Пристрій неодноразово від'єднувався, зазвичай через слабкий сигнал. Перемістіть його ближче до роутера."
  /// ```
  String get client_reconnecting_often__hint =>
      """Пристрій неодноразово від'єднувався, зазвичай через слабкий сигнал. Перемістіть його ближче до роутера.""";

  /// ```dart
  /// "Пристрій змінив діапазон Wi-Fi"
  /// ```
  String get client_switching_band => """Пристрій змінив діапазон Wi-Fi""";

  /// ```dart
  /// "Звичайна оптимізація Wi-Fi, але може спричинити коротке переривання."
  /// ```
  String get client_switching_band__hint =>
      """Звичайна оптимізація Wi-Fi, але може спричинити коротке переривання.""";

  /// ```dart
  /// "Пристрій перемикається між вузлами"
  /// ```
  String get client_switching_upstream_mac =>
      """Пристрій перемикається між вузлами""";

  /// ```dart
  /// "Пристрій перемкнувся на інший роутер або mesh-вузол. Це нормально, але може спричинити коротке переривання."
  /// ```
  String get client_switching_upstream_mac__hint =>
      """Пристрій перемкнувся на інший роутер або mesh-вузол. Це нормально, але може спричинити коротке переривання.""";

  /// ```dart
  /// "Mesh-з'єднання змінюється"
  /// ```
  String get router_mesh_connection_changing => """Mesh-з'єднання змінюється""";

  /// ```dart
  /// "Слабке mesh-з'єднання"
  /// ```
  String get mesh_backhaul_low_phy => """Слабке mesh-з'єднання""";

  /// ```dart
  /// "Mesh-вузол має слабкий зв'язок з основним роутером. Перемістіть його ближче або зменште перешкоди між ними."
  /// ```
  String get mesh_backhaul_low_phy__hint =>
      """Mesh-вузол має слабкий зв'язок з основним роутером. Перемістіть його ближче або зменште перешкоди між ними.""";

  /// ```dart
  /// "Сильні перешкоди Wi-Fi"
  /// ```
  String get router_high_overlapping_bss => """Сильні перешкоди Wi-Fi""";

  /// ```dart
  /// "Сусідні мережі Wi-Fi використовують ті самі канали. Може допомогти зміна розташування роутера."
  /// ```
  String get router_high_overlapping_bss__hint =>
      """Сусідні мережі Wi-Fi використовують ті самі канали. Може допомогти зміна розташування роутера.""";

  /// ```dart
  /// "Пристрій відкрив забагато з'єднань"
  /// ```
  String get client_excessive_network_connections =>
      """Пристрій відкрив забагато з'єднань""";

  /// ```dart
  /// "Пристрій відкрив надто багато з'єднань, наприклад, через пірингові програми чи шкідливе ПЗ. Це може перевантажити роутер."
  /// ```
  String get client_excessive_network_connections__hint =>
      """Пристрій відкрив надто багато з'єднань, наприклад, через пірингові програми чи шкідливе ПЗ. Це може перевантажити роутер.""";

  /// ```dart
  /// "Повільне з'єднання дротового пристрою"
  /// ```
  String get router_lan_eth_low_speed =>
      """Повільне з'єднання дротового пристрою""";

  /// ```dart
  /// "Радіо вимкнено"
  /// ```
  String get outage_inhibit_rf => """Радіо вимкнено""";

  /// ```dart
  /// "Фазовану решітку тарілки вимкнено вручну (Inhibit RF)."
  /// ```
  String get outage_inhibit_rf__hint =>
      """Фазовану решітку тарілки вимкнено вручну (Inhibit RF).""";

  /// ```dart
  /// "Нестабільне mesh-з'єднання"
  /// ```
  String get router_mesh_backhaul_flapping => """Нестабільне mesh-з'єднання""";

  /// ```dart
  /// "Зв'язок mesh-вузла з основним роутером нестабільний. Перезавантажте вузол або перемістіть його ближче."
  /// ```
  String get router_mesh_backhaul_flapping__hint =>
      """Зв'язок mesh-вузла з основним роутером нестабільний. Перезавантажте вузол або перемістіть його ближче.""";

  /// ```dart
  /// "Повідомлено про проблему"
  /// ```
  String get ut_alert_user_reported_issue => """Повідомлено про проблему""";

  /// ```dart
  /// "Про проблему повідомили із застосунку Starlink."
  /// ```
  String get ut_alert_user_reported_issue__hint =>
      """Про проблему повідомили із застосунку Starlink.""";

  /// ```dart
  /// "WAN-порт роутера не працює"
  /// ```
  String get router_wan_eth_down_fdir => """WAN-порт роутера не працює""";

  /// ```dart
  /// "Екстремальна температура акумулятора"
  /// ```
  String get ut_alert_battery_near_temp_shutdown =>
      """Екстремальна температура акумулятора""";

  /// ```dart
  /// "Акумулятор наблизився до температурної межі; тарілка може вимкнутися, щоб захистити його. Уникайте прямого сонця та сильного холоду."
  /// ```
  String get ut_alert_battery_near_temp_shutdown__hint =>
      """Акумулятор наблизився до температурної межі; тарілка може вимкнутися, щоб захистити його. Уникайте прямого сонця та сильного холоду.""";

  /// ```dart
  /// "Акумулятор не заряджається"
  /// ```
  String get ut_alert_battery_temp_charging_disabled =>
      """Акумулятор не заряджається""";

  /// ```dart
  /// "Температура акумулятора поза межами діапазону заряджання. Заряджання відновиться, коли вона повернеться до норми."
  /// ```
  String get ut_alert_battery_temp_charging_disabled__hint =>
      """Температура акумулятора поза межами діапазону заряджання. Заряджання відновиться, коли вона повернеться до норми.""";

  /// ```dart
  /// "Акумулятор заряджається повільно"
  /// ```
  String get ut_alert_battery_temp_charging_capped =>
      """Акумулятор заряджається повільно""";

  /// ```dart
  /// "Заряджання сповільнено, щоб захистити акумулятор від високої температури."
  /// ```
  String get ut_alert_battery_temp_charging_capped__hint =>
      """Заряджання сповільнено, щоб захистити акумулятор від високої температури.""";
}

Map<String, String> get messagesUkMap => {
  """general.lang""": """Українська""",
  """general.app_name""": """StarDebug""",
  """general.language""": """Мова""",
  """general.close""": """Закрити""",
  """general.cancel""": """Скасувати""",
  """general.next""": """Далі""",
  """general.back""": """Назад""",
  """general.save""": """Зберегти""",
  """general.no_changes""": """Немає змін""",
  """general.try_again""": """Повторити""",
  """general.loading""": """Завантаження ...""",
  """general.loading_error""": """Помилка завантаження""",
  """general.error_occured""": """Виникла помилка""",
  """general.refresh""": """Оновити""",
  """general.copied_to_clipboard""": """Скопійовано в буфер обміну""",
  """general.confirm""": """Підтвердити""",
  """general.reject""": """Відхилити""",
  """general.no_items""": """Пустий список""",
  """general.got_it""": """Зрозуміло""",
  """general.ok""": """OK""",
  """general.select_lang""": """Оберіть мову""",
  """general.change_language""": """Змінити мову""",
  """general.dish""": """Тарілка""",
  """general.router""": """Роутер""",
  """general.security""": """Безпека""",
  """general.device_app""": """Додаток""",
  """general.open_json_file""": """Відкрити JSON файл""",
  """general.open_clipboard""": """Відкрити JSON з буфера обміну""",
  """general.debug_data_viewer""": """Перегляд Debug Data""",
  """general.no_data_found""": """Дані не знайдено""",
  """general.dark_mode""": """Темна схема""",
  """general.online""": """Онлайн""",
  """general.version""": """Версія""",
  """general.charts""": """Графіки""",
  """general.save_debug_data""": """Зберегти Debug Data""",
  """general.to_clipboard""": """В буфер обміну""",
  """general.to_file""": """У файл""",
  """general.save_as""": """Зберегти як""",
  """general.share""": """Поділитись""",
  """general.view_in_app""": """Переглянути у додатку""",
  """general.reboot""": """Рестарт""",
  """general.stow""": """Скласти""",
  """general.unstow""": """Розкласти""",
  """general.inhibit_gps""": """Ігнорувати GPS""",
  """general.uninhibit_gps""": """Довіряти GPS""",
  """general.dump_created_time""": """Час створення дампу""",
  """general.no_alerts""": """Немає попереджень""",
  """general.confirmation""": """Підтвердження""",
  """general.just_now""": """Щойно""",
  """general.should_not_be_empty""": """Має бути заповненим""",
  """general.yes""": """так""",
  """general.no""": """ні""",
  """general.not_specified""": """не вказано""",
  """recent.search""": """Пошук""",
  """recent.no_options""": """Пустий список""",
  """my.my_starlinks""": """Мої Старлінки""",
  """my.snapshots""": """Знімки""",
  """my.delete_all_dished_prompt""": """Бажаєте видалити дані ВСІХ тарілок?""",
  """about.about""": """Про програму""",
  """about.about_starlink_for_ukraine""": """Про Народний Starlink""",
  """about.starlink_for_ukraine""": """Народний Starlink""",
  """about.starlink_for_ukraine_in_fb""": """Народний Starlink у Facebook""",
  """about.about_text""": """Додаток створений в рамках волонтерської ініціативи "**Народний Starlink**"
для потреб людей, що щодня працюють над тим, щоб зв'язок був доступний навіть в місцях,
які росія намагається перетворити на пустелю.
""",
  """about.project_on_github""": """Проект на GitHub""",
  """settings.settings""": """Налаштування""",
  """settings.auto_store_dish_log""": """Автозбереження знімків""",
  """settings.auto_store_dish_log_sub""":
      """Автоматично зберігати знімки з Starlink Live в Мої Старлінки""",
  """valkyrie.valkyrie_check""": """Перевірка від Valkyrie""",
  """valkyrie.valkyrie_check_sub""": """Перевіряє BSSID роутера (MAC-адресу бездротового інтерфейсу) в базах Valkyrie.""",
  """valkyrie.found""": """Знайдено""",
  """valkyrie.not_found""": """Не знайдено""",
  """valkyrie.hint""": """Перевіряє, чи є BSSID роутера (MAC-адреса бездротового інтерфейсу) в базах Valkyrie.

  - **Знайдено** - розташування роутера може бути видно в інтернеті.
  - **Не знайдено** - BSSID немає в базі, принаймні поки що.

Відомий BSSID може видати, де знаходяться підключені пристрої, а також маршрут рухомого роутера.
Якщо безпека важлива, змінюйте його регулярно: приблизно з січня 2023 року після скидання
до заводських налаштувань роутер отримує новий випадковий BSSID.
""",
  """wifi.setup""": """Налаштувати""",
  """wifi.setup_wifi""": """Налаштувати Wi-Fi""",
  """wifi.network_name""": """Назва мережі""",
  """wifi.password""": """Пароль""",
  """wifi.skip""": """Пропустити""",
  """wifi.apply""": """Застосувати""",
  """wifi.bypass""": """Bypass""",
  """wifi.setup_ssid_and_password""": """Налаштувати SSID та пароль""",
  """wifi.keep_default_wifi_settings""": """STARLINK/без пароля""",
  """wifi.enable_bypass_mode""": """Увімкнути режим Bypass""",
  """wifi.setup_default""": """Ви вирішили залишити назву мережі за замовчуванням "STARLINK" і без пароля. Вірно?""",
  """wifi.setup_bypass""": """Ви обрали режим bypass. У цьому режимі роутер буде недоступний до скидання до заводських налаштувань. Підтвердити?""",
  """wifi.more_8_chars""": """8 символів або більше""",
  """live.starlink_live""": """Starlink Live""",
  """live.check_update""": """Перевірити оновлення""",
  """live.outages""": """Відключення""",
  """live.event_logs""": """Журнал подій""",
  """live.event_device_id""": """ID пристрою""",
  """live.event_band""": """Діапазон""",
  """live.event_repeater_id""": """ID ретранслятора""",
  """live.event_repeater_ids""": """ID ретрансляторів""",
  """live.event_change""": """Зміна""",
  """live.event_overlapping_bss""": """Мережі, що перекриваються""",
  """live.status""": """Стан""",
  """live.connecting""": """підключення""",
  """live.signal_quality_details""": """Відкрити деталі якості сигналу""",
  """header.general""": """Загальне""",
  """header.signal""": """Сигнал""",
  """header.network""": """Мережа""",
  """header.alerts""": """Попередження""",
  """header.device_info""": """Про пристрій""",
  """header.config""": """Налаштування""",
  """header.gnss_stats""": """GNSS""",
  """header.antenna""": """Антена""",
  """header.ready_states""": """Готовність модулів""",
  """header.init_duration""": """Час ініціалізації (сек)""",
  """header.networks""": """Мережі""",
  """header.boot""": """Завантаження""",
  """header.client""": """Клієнт""",
  """header.features""": """Функції""",
  """header.connected_routers""": """Під'єднані роутери""",
  """header.actions""": """Операції""",
  """header.power""": """Живлення""",
  """header.service""": """Сервіс""",
  """tabs.app.unknown""": """Невідомо""",
  """tabs.app.app_version""": """Версія додатку""",
  """tabs.app.app_environment""": """Середовище додатку""",
  """tabs.app.app_build""": """Номер зборки додатку""",
  """tabs.app.app_hash""": """Хеш додатку""",
  """tabs.app.app_timestamp""": """Час додатку""",
  """tabs.app.platform_os""": """Операційна система платформи""",
  """tabs.app.platform_os_version""": """Версія операційної системи""",
  """tabs.app.device""": """Пристрій""",
  """tabs.app.device_model""": """Модель пристрою""",
  """tabs.app.device_id""": """ID пристрою""",
  """tabs.app.device_timestamp""": """Час пристрою""",
  """tabs.app.device_uptime""": """Час роботи пристрою""",
  """tabs.app.wifi_ip_address""": """IP-адреса Wi-Fi""",
  """tabs.app.local_connection_type""": """Тип локального з'єднання""",
  """tabs.app.local_connection_speed""": """Швидкість локального з'єднання""",
  """tabs.app.is_vpn""": """Використовується VPN""",
  """tabs.app.is_connected""": """Підключено""",
  """tabs.app.internet_available""": """Інтернет присутній""",
  """tabs.app.connected_via_starlink""": """З'єднання через Starlink""",
  """tabs.app.starlink_router_bypass_mode""":
      """Режим bypass роутера Starlink""",
  """tabs.app.local_ip_address""": """Локальна IP адреса""",
  """tabs.app.gateway_ip_address""": """IP адреса шлюзу""",
  """tabs.app.public_ip_address""": """Публічна IP адреса""",
  """tabs.app.wifi_ssid""": """SSID Wi-Fi""",
  """tabs.app.wifi_bssid""": """BSSID Wi-Fi""",
  """tabs.app.wifi_frequency""": """Частота Wi-Fi""",
  """tabs.app.wifi_signal_strength""": """Рівень сигналу Wi-Fi""",
  """tabs.app.sensors""": """Сенсори""",
  """tabs.app.available""": """Доступно""",
  """tabs.app.active""": """Активно""",
  """online.internet""": """Інтернет""",
  """online.starlink_internet""": """Інтернет через Starlink""",
  """grpc.DeviceInfo.id""": """Id""",
  """grpc.DeviceInfo.hardware_version""": """Версія апаратна""",
  """grpc.DeviceInfo.software_version""": """Версія прошивки""",
  """grpc.DeviceInfo.country_code""": """Код країни""",
  """grpc.DeviceInfo.utc_offset_s""": """UTC зміщення, с""",
  """grpc.DeviceInfo.software_partitions_equal""":
      """Розділи прошивки однакові""",
  """grpc.DeviceInfo.is_dev""": """Development hardware""",
  """grpc.DeviceInfo.bootcount""": """Кількість завантажень""",
  """grpc.DeviceInfo.anti_rollback_version""": """Anti-Rollback version""",
  """grpc.DeviceInfo.is_hitl""": """is_hitl""",
  """grpc.DeviceInfo.manufactured_version""": """Версія прошивки (з заводу)""",
  """grpc.DeviceInfo.generation_number""": """generation_number""",
  """grpc.DeviceInfo.dish_cohoused""": """Вбудований роутер""",
  """grpc.DeviceInfo.x_build_date""": """Дата прошивки""",
  """grpc.DeviceInfo.x_timezone""": """Часова зона""",
  """grpc.BootInfo.last_reason""": """Остання причина""",
  """grpc.BootInfo.last_reason__hint""": """Можливі варіанти:

- **UNKNOWN**
- **FORGOTTEN** - Причину завантаження не зафіксовано.
- **POWER_CYCLE** - Пристрій було вимкнено та увімкнено.
- **COMMAND** - Перезавантаження за командою.
- **SOFTWARE_UPDATE** - Перезавантаження після оновлення прошивки.
- **CONFIG_UPDATE** - Перезавантаження після зміни конфігурації.
- **UPTIME_FDIR** - Перезавантаження через виявлення помилки uptime.
- **REPEATER_FDIR** - Перезавантаження через виявлення помилки ретранслятора.
- **AVIATION_ETH_WAN_FDIR** - Перезавантаження через помилку авіаційного Ethernet WAN.
- **KERNEL_PANIC** - Перезавантаження через kernel panic.
- **MCU_BRINGUP_FAILED_FDIR** - Перезавантаження через помилку ініціалізації MCU.
- **AVIATION_OUTAGE_FDIR** - Перезавантаження через авіаційний збій.
- **SOFTWARE_WATCHDOG** - Перезавантаження через програмний watchdog.
- **INTENTIONAL_KERNEL_PANIC** - Навмисний kernel panic для діагностики.
- **HARDWARE_WATCHDOG** - Перезавантаження через апаратний watchdog.
- **REPEATER_UNTRUSTED_FDIR** - Перезавантаження через ненадійний ретранслятор.
""",
  """grpc.DishOutage.cause""": """Причина""",
  """grpc.DishOutage.cause__hint""":
      """Причина, чому тарілка не на зв'язку. Можливі варіанти:

- **UNKNOWN**
- **BOOTING** - Тарілка намагається ініціалізувати з'єднання з супутниками.
  Не повинно висіти в такому стані занадто довго. Найбільше часу, зазвичай, займає пошук GPS.
- **STOWED** - Тарілка складена для упаковки та зберігання.
- **THERMAL_SHUTDOWN** - Тарілка перегріта. В режимі очікування до зниження температури.
- **NO_SCHEDULE** - Тарілці знадобилося більше часу, ніж очікувалося, щоб отримати
  налаштування від мережі Starlink.
- **NO_SATS** - Не було доступних супутників Starlink для зв'язку.
- **OBSTRUCTED** - Забагато перешкод. Тарілці потрібен вільний огляд неба: конус 110° навколо
  напрямку, куди вона дивиться (140° для тарілок High Performance).
- **NO_DOWNLINK** - Канал передачі даних з супутників не ініціалізовано.
- **NO_PINGS** - Тарілка не отримує пінгів від мережі.
- **ACTUATOR_ACTIVITY** - Приводи тарілки рухаються (нахил або обертання).
- **CABLE_TEST** - Тарілка виконує тест кабелю.
- **SLEEPING** - Тарілка в режимі сну (енергозбереження).
- **SKY_SEARCH** - Тарілка шукає супутники в небі.
- **INHIBIT_RF** - Радіо тарілки (фазовану решітку) вимкнено вручну, наприклад, кнопкою Inhibit RF.
""",
  """grpc.DishOutage.start_timestamp_ns""": """Start timestamp, ns""",
  """grpc.DishOutage.duration_ns""": """Duration, ns""",
  """grpc.DishOutage.did_switch""": """Did switch""",
  """grpc.DishGpsStats.gps_valid""": """GPS дійсний""",
  """grpc.DishGpsStats.gps_valid__hint""":
      """Чи отримала тарілка дійсний GPS-фікс.""",
  """grpc.DishGpsStats.gps_sats""": """GPS супутники""",
  """grpc.DishGpsStats.gps_sats__hint""":
      """Кількість GPS-супутників, які наразі бачить тарілка.""",
  """grpc.DishGpsStats.no_sats_after_ttff""":
      """Немає супутників після першого фіксу""",
  """grpc.DishGpsStats.no_sats_after_ttff__hint""": """Чи було втрачено видимість GPS-супутників після першого фіксу (TTFF). Може вказувати на проблеми з GPS-антеною.""",
  """grpc.DishGpsStats.inhibit_gps""": """GPS ігнорується""",
  """grpc.DishGpsStats.inhibit_gps__hint""": """Тарілка ігнорує власний GPS і використовує інше джерело розташування.""",
  """grpc.DishGpsStats.pnt_filter_convergence_state""":
      """Стан фільтра позиціонування""",
  """grpc.DishGpsStats.pnt_filter_convergence_state__hint""": """Стан фільтра позиціювання, навігації та часу (PNT) тарілки. Можливі варіанти:

- **FILTER_RESET** - Фільтр скинуто, оцінювання ще не почалося.
- **FILTER_UNCONVERGED** - Працює, але ще не зійшовся.
- **FILTER_CONVERGED** - Зійшовся; оцінка стабільна.
- **FILTER_FAULTED** - Збій фільтра.
- **FILTER_INVALID** - Некоректний стан.
""",
  """grpc.DishBatteryStats.state_of_charge""": """Заряд батареї""",
  """grpc.DishBatteryStats.is_charging""": """Заряджання""",
  """grpc.DishBatteryStats.power_source""": """Джерело живлення""",
  """grpc.DishBatteryStats.power_source__hint""": """Можливі варіанти:

- **usbc** - Антена живиться через порт USB-C.
- **battery** - Антена працює від акумулятора.
- **usbc_and_battery** - Використовуються і живлення USB-C, і акумулятор.
""",
  """grpc.DishBatteryStats.battery_attached""": """Акумулятор підключено""",
  """grpc.DishBatteryStats.battery_attached__hint""": """Чи підключено акумулятор. Starlink Mini 2 може працювати й без нього.""",
  """grpc.DishBatteryStats.power_w""": """Потужність акумулятора, Вт""",
  """grpc.DishBatteryStats.power_w__hint""": """Поточна потужність акумулятора за даними антени. Протокол не уточнює, чи відрізняється знак значення під час заряджання й розряджання.""",
  """grpc.DishBatteryStats.time_to_charge_minutes""":
      """Час до повного заряду""",
  """grpc.DishBatteryStats.time_to_empty_minutes""": """Час до розряду""",
  """grpc.DishBatteryStats.temperature_c""": """Температура акумулятора, °C""",
  """grpc.DishUsbcStats.power_w""": """Потужність USB-C, Вт""",
  """grpc.DishUsbcStats.power_w__hint""":
      """Поточна потужність на порту USB-C антени.""",
  """grpc.DishUsbcStats.max_power_w""": """Макс. потужність USB-C, Вт""",
  """grpc.DishUsbcStats.max_power_w__hint""": """Максимальна потужність, яку може віддати підключений блок живлення USB-C. Для Starlink Mini Starlink рекомендує джерело USB-PD на 100 Вт (20 В / 5 А).""",
  """grpc.DishUsbcStats.source_detected""":
      """Виявлено джерело живлення USB-C""",
  """grpc.DishUsbcStats.source_detected__hint""": """Підключений до порту USB-C блок живлення заряджає або живить антену.""",
  """grpc.DishUsbcStats.sink_detected""": """Живлення пристрою через USB-C""",
  """grpc.DishUsbcStats.sink_detected__hint""": """Антена віддає живлення через порт USB-C підключеному пристрою, працюючи як павербанк (Starlink Mini 2).""",
  """grpc.DishReadyStates.cady""": """Тактовий генератор""",
  """grpc.DishReadyStates.scp""": """Інтерфейс шини RFFE""",
  """grpc.DishReadyStates.l1l2""": """Модем L1L2""",
  """grpc.DishReadyStates.xphy""": """Інтерфейс Xilinx XPHY""",
  """grpc.DishReadyStates.aap""": """Цифрові формувачі променя""",
  """grpc.DishReadyStates.rf""": """Радіочастотний тракт""",
  """grpc.DishInitDuration.attitudeInitialization""":
      """Визначення орієнтації""",
  """grpc.DishInitDuration.attitudeInitialization_hint""": """Час, за який тарілка визначила свою орієнтацію (де верх і як вона нахилена).""",
  """grpc.DishInitDuration.burstDetected""": """Перший сигнал супутника""",
  """grpc.DishInitDuration.burstDetected_hint""":
      """Час, за який тарілка вперше почула сигнал супутника Starlink.""",
  """grpc.DishInitDuration.ekfConverged""": """Збіжність EKF""",
  """grpc.DishInitDuration.ekfConverged_hint""": """Час, за який оцінка орієнтації тарілки (фільтр EKF) стала стабільною.""",
  """grpc.DishInitDuration.firstCplane""": """Перший CPlane""",
  """grpc.DishInitDuration.firstCplane_hint""": """Час, за який тарілка отримала від супутника перший пакет керування (control plane).""",
  """grpc.DishInitDuration.firstPopPing""": """Перший пінг PoP""",
  """grpc.DishInitDuration.firstPopPing_hint""":
      """Час до першого пінгу до наземної точки присутності (PoP).""",
  """grpc.DishInitDuration.gpsValid""": """GPS готовий""",
  """grpc.DishInitDuration.gpsValid_hint""":
      """Час, за який тарілка отримала коректну позицію GPS.""",
  """grpc.DishInitDuration.initialNetworkEntry""":
      """Перше входження в мережу""",
  """grpc.DishInitDuration.initialNetworkEntry_hint""":
      """Час, за який тарілка вперше приєдналася до мережі Starlink.""",
  """grpc.DishInitDuration.networkSchedule""": """Розклад мережі""",
  """grpc.DishInitDuration.networkSchedule_hint""": """Час, за який тарілка отримала перший розклад мережі (коли й з яким супутником працювати).""",
  """grpc.DishInitDuration.rfReady""": """RF готовий""",
  """grpc.DishInitDuration.rfReady_hint""": """Час, за який антена (RF, XPHY, SCP) завершила ініціалізацію без помилок.""",
  """grpc.DishInitDuration.stableConnection""": """Стабільне з'єднання""",
  """grpc.DishInitDuration.stableConnection_hint""":
      """Час, за який з'єднання з мережею стало стабільним.""",
  """grpc.DishConfig.snow_melt_mode""": """Танення снігу""",
  """grpc.DishConfig.snow_melt_mode__hint""": """Можливі варіанти:

- **AUTO** - Автоматично: вмикає нагрівання, коли виявлено сніг.
- **ALWAYS_ON** - Попереднє нагрівання: тримає тарілку теплою, щоб сніг не накопичувався; більше енергоспоживання.
- **ALWAYS_OFF** - Вимкнено: не використовує додаткову енергію для танення снігу.
""",
  """grpc.DishConfig.location_request_mode""": """Режим запиту розташування""",
  """grpc.DishConfig.location_request_mode__hint""": """Можливі варіанти:
 - **NONE** - Starlink не публікує своє місцезнаходження в локальну мережу.
 - **LOCAL** - Starlink публікує своє місцезнаходження локальній мережі через DHCP та API.

Щоб змінити це налаштування, вам потрібний оригінальний додаток Starlink з залогіненим обліковим записом,
доступом до Інтернету та доступом до Starlink. Ви можете знайти це налаштування в
*Advanced* -> *Debug Data* -> *Allow access on local network*.
""",
  """grpc.DishConfig.level_dish_mode""": """Режим вирівнювання""",
  """grpc.DishConfig.level_dish_mode__hint""": """Можливі варіанти:

- **TILT_LIKE_NORMAL** - Автоматично (рекомендовано): тарілка сама націлюється для найкращої роботи.
- **FORCE_LEVEL** - Плоский: найкраще, якщо тарілку часто вмикають під час руху. Вона може бути
  не зовсім плоскою, щоб стікали сніг і дощ.
""",
  """grpc.DishConfig.power_save_start_minutes""":
      """Power save start minutes""",
  """grpc.DishConfig.power_save_duration_minutes""":
      """Power save duration minutes""",
  """grpc.DishConfig.power_save_mode""": """Режим сну""",
  """grpc.DishConfig.power_save_mode__hint""": """Для Starlink можна налаштувати режим сну. Starlink не надає Інтернет і не топить сніг під час сну.""",
  """grpc.DishConfig.swupdate_reboot_hour""":
      """Час перезавантаження для оновлення""",
  """grpc.DishConfig.swupdate_reboot_hour__hint""": """Тарілка перезавантажується, щоб встановити завантажені оновлення, у проміжку близько цієї години за місцевим часом антени. Її можна вибрати в додатку Starlink; типово це близько 3:00.""",
  """grpc.DishConfig.loss_of_ext_power_auto_off""":
      """Автовимкнення після втрати зовнішнього живлення""",
  """grpc.DishConfig.loss_of_ext_power_auto_off__hint""": """Якщо ввімкнено, антена, що працює від акумулятора, вимикається, коли зовнішнього живлення немає протягом вказаного часу. Поведінку виведено з протоколу; причина перезавантаження після такого вимкнення — BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF.""",
  """grpc.DishConfig.no_burst_auto_off""":
      """Автовимкнення без сигналу супутників""",
  """grpc.DishConfig.no_burst_auto_off__hint""": """Якщо ввімкнено, антена, що працює від акумулятора, вимикається, якщо протягом вказаного часу не отримує сигналів (bursts) від супутників, щоб зберегти заряд за відсутності сервісу. Поведінку виведено з протоколу; причина перезавантаження після такого вимкнення — BATTERY_NO_BURST_AUTO_OFF.""",
  """grpc.DishObstructionStats.fraction_obstructed""":
      """Частка перешкод за даними антени""",
  """grpc.DishObstructionStats.fraction_obstructed__hint""": """Частка перешкод за даними антени. Її розрахунок тут не визначено; це не виміряна площа неба й не відсоток заблокованих комірок карти.""",
  """grpc.DishObstructionStats.valid_s""": """Time valid""",
  """grpc.DishObstructionStats.valid_s__hint""": """Тривалість, протягом якої дані про перешкоди збирались і вважаються дійсними.""",
  """grpc.DishObstructionStats.currently_obstructed""": """Є перешкода""",
  """grpc.DishObstructionStats.currently_obstructed__hint""":
      """Чи заблокований наразі сигнал тарілки перешкодою.""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_duration_s""":
      """Середній час тривалих перешкод""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_duration_s__hint""":
      """Середня тривалість тривалих перешкод сигналу.""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_interval_s""":
      """Середній час між тривалими перешкодами""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_interval_s__hint""":
      """Середній час між тривалими перешкодами.""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_valid""":
      """Average prolonged obstruction valid""",
  """grpc.DishObstructionStats.avg_prolonged_obstruction_valid__hint""": """Чи зібрано достатньо даних для надійної статистики тривалих перешкод.""",
  """grpc.DishObstructionStats.time_obstructed""": """Тривалість перешкоди""",
  """grpc.DishObstructionStats.time_obstructed__hint""": """Загальна частка часу, протягом якого сигнал тарілки був заблокований перешкодами.""",
  """grpc.DishObstructionStats.patches_valid""": """Patches valid""",
  """grpc.DishObstructionStats.patches_valid__hint""":
      """Чи містять патчі карти перешкод дійсні дані.""",
  """grpc.DishGetStatus.uptime_s""": """Час після завантаження""",
  """grpc.DishGetStatus.signal_quality""": """Якість сигналу""",
  """grpc.DishGetStatus.signal_quality__hint""": """Якість сигналу, яку повідомляє тарілка, у відсотках: 0 % означає, що сигналу немає, 100 % — ідеальний сигнал. Тарілка надсилає значення від 0 до 1. Це не сире значення SNR, і спосіб розрахунку не задокументовано.

Кольори — оцінка застосунку: зелений від 80 %, жовтий від 25 %, червоний нижче 25 %. Наприклад, Starlink Mini під деревами показує приблизно 50–70 %.
""",
  """grpc.DishGetStatus.uptime_s__hint""":
      """Час роботи тарілки від останнього перезавантаження.""",
  """grpc.DishGetStatus.seconds_to_first_nonempty_slot""":
      """Час до першого непорожнього слота""",
  """grpc.DishGetStatus.seconds_to_first_nonempty_slot__hint""":
      """Час до наступного запланованого слота зв'язку тарілки з супутником.""",
  """grpc.DishGetStatus.fraction_obstructed""": """Частка часу с перешкодами""",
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
      """Обмеження швидкості (download)""",
  """grpc.DishGetStatus.ulBandwidthRestrictedReason""":
      """Обмеження швидкості (upload)""",
  """grpc.DishGetStatus.bandwidth_restricted__hint""":
      """Чому тарілка обмежує швидкість у цьому напрямку. Можливі варіанти:

- **NO_LIMIT** - Без обмежень.
- **OVERAGE_LIMIT** - Закінчився обсяг високошвидкісних даних.
- **LOW_SPEED_POLICY_LIMIT** - Тарифний план з низькою швидкістю.
""",
  """grpc.DishGetStatus.account_shard""": """Сегмент облікового запису""",
  """grpc.DishGetStatus.nat_flag""": """NAT""",
  """grpc.DishGetStatus.user_debug_mode_enabled""":
      """Режим налагодження користувача""",
  """grpc.DishGetStatus.treat_as_metered""": """Тарифіковане з'єднання""",
  """grpc.DishGetStatus.battery_ut_power_off_rf_idle_active""":
      """Радіо в очікуванні перед вимкненням""",
  """grpc.DishGetStatus.battery_ut_power_off_rf_idle_active__hint""": """Антена перевела радіо в режим очікування, ймовірно, у межах автоматичного вимкнення під час роботи від акумулятора. Значення виведено з назви поля.""",
  """grpc.DishGetStatus.battery_ut_insufficient_power_rf_idle_active""":
      """Радіо в очікуванні: недостатньо живлення""",
  """grpc.DishGetStatus.battery_ut_insufficient_power_rf_idle_active__hint""": """Антена перевела радіо в режим очікування через недостатнє живлення, наприклад слабке джерело USB-C або низький заряд акумулятора. Значення виведено з назви поля.""",
  """grpc.DishGetStatus.downlink_throughput_bps""": """Швидкість отримання""",
  """grpc.DishGetStatus.uplink_throughput_bps""": """Швидкість відправлення""",
  """grpc.DishGetStatus.pop_ping_drop_rate""": """Втрати пінгу до PoP""",
  """grpc.DishGetStatus.pop_ping_latency_ms""": """Затримка пінгу до PoP, мс""",
  """grpc.DishGetStatus.pop_ping__hint""":
      """Мережа Starlink, грубо кажучи, складається з таких компонентів:
- Користувацькі термінали (UT)
- Супутники (SAT)
- Наземні станції (які фізично з'єднуються з супутниками)
- Точки присутності (PoP) (що з'єднуються наемними станціями через оптоволокно та маршрутизують мережевий трафік в Інтернет)

**PoP Ping Latency** вказує на час, необхідний для передачі пакета з користувацького терміналу до точки присутності і назад.

**PoP Ping Drop Rate** вказує на частку пакетів, які втрачаються під час передачі між користувацьким терміналом та точкою присутності.
""",
  """grpc.DishGetStatus.stow_requested""": """Складання в процесі""",
  """grpc.DishGetStatus.stow_requested__hint""": """Чи було надіслано команду складання. У складеному стані тарілка згортається для зберігання або транспортування.""",
  """grpc.DishGetStatus.boresight_azimuth_deg""": """Азимут тарілки, град""",
  """grpc.DishGetStatus.boresight_azimuth_deg__hint""": """Горизонтальний кут компасу, в якому наразі спрямована антенна панель тарілки, в градусах.""",
  """grpc.DishGetStatus.boresight_elevation_deg""":
      """Кут підйому тарілки, град""",
  """grpc.DishGetStatus.boresight_elevation_deg__hint""": """Вертикальний кут, під яким наразі спрямована антенна панель тарілки відносно горизонту, в градусах.""",
  """grpc.DishGetStatus.eth_speed_mbps""": """Швидкість Ethernet, Mbps""",
  """grpc.DishGetStatus.eth_speed_mbps__hint""": """Швидкість з'єднання між тарілкою і роутером. Очікується 1000 Мбіт/с; нижча швидкість зазвичай означає пошкоджений кабель або роз'єм.""",
  """grpc.DishGetStatus.mobility_class""": """Клас мобільності""",
  """grpc.DishGetStatus.mobility_class__hint""": """Можливі варіанти:

- **STATIONARY** - Тарілка встановлена на фіксованому місці (домашнє використання).
- **NOMADIC** - Тарілку можна переміщувати між локаціями, але не використовувати під час руху.
- **MOBILE** - Тарілка використовується під час руху (човни, будинки на колесах тощо).
""",
  """grpc.DishGetStatus.is_snr_above_noise_floor""":
      """SNR вище за рівень шуму""",
  """grpc.DishGetStatus.is_snr_above_noise_floor__hint""": """Чи перевищує відношення сигнал/шум мінімальний поріг, необхідний для надійного зв'язку.""",
  """grpc.DishGetStatus.class_of_service""": """Клас сервісу""",
  """grpc.DishGetStatus.class_of_service__hint""": """Можливі варіанти:

- **UNKNOWN**
- **CONSUMER** - Домашній план Starlink.
- **BUSINESS** - План Starlink Business.
- **BUSINESS_PLUS** - План Starlink Business Plus з підвищеним пріоритетом.
- **COMMERCIAL_AVIATION** - Авіаційний план Starlink для комерційних літаків.
""",
  """grpc.DishGetStatus.software_update_state""": """Стан оновлення""",
  """grpc.DishGetStatus.software_update_state__hint""": """Можливі варіанти:

- **UNKNOWN**
- **IDLE** - Оновлення не виконується.
- **FETCHING** - Завантаження нового оновлення.
- **PRE_CHECK** - Виконання перевірок перед оновленням.
- **WRITING** - Запис оновлення на розділ.
- **POST_CHECK** - Перевірка після оновлення.
- **REBOOT_REQUIRED** - Оновлення готове, потрібне перезавантаження.
- **DISABLED** - Оновлення вимкнено.
- **FAULTED** - Помилка процесу оновлення.
""",
  """grpc.DishGetStatus.seconds_until_swupdate_reboot_possible""":
      """Перезавантаження для оновлення можливе через""",
  """grpc.DishGetStatus.seconds_until_swupdate_reboot_possible__hint""": """Час, після якого антена може перезавантажитися для встановлення оновлення. Якщо такого перезавантаження не очікується, антена повідомляє -1. Значення виведено з назви поля.""",
  """grpc.DishGetStatus.is_snr_persistently_low""": """SNR стабільно низький""",
  """grpc.DishGetStatus.is_snr_persistently_low__hint""": """Чи було відношення сигнал/шум стабільно нижче допустимого рівня. Може вказувати на перешкоди або проблеми з обладнанням.""",
  """grpc.DishGetStatus.has_actuators""": """Наявність приводу""",
  """grpc.DishGetStatus.has_actuators__hint""":
      """Чи має тарілка моторизовані приводи для нахилу та обертання.""",
  """grpc.DishGetStatus.actuator_state""": """Стан приводів""",
  """grpc.DishGetStatus.actuator_state__hint""": """Можливі варіанти:

- **IDLE** - Приводи в стані спокою, тарілка в нормальній робочій позиції.
- **FULL_TILT** - Тарілка повністю нахилена.
- **ROTATE** - Тарілка обертається.
- **TILT** - Тарілка нахиляється.
- **UNWRAP_POSITIVE** - Тарілка розмотує кабелі в позитивному напрямку.
- **UNWRAP_NEGATIVE** - Тарілка розмотує кабелі в негативному напрямку.
- **TILT_TO_STOWED** - Тарілка нахиляється в складене (плоске) положення.
- **FAULTED** - Привід несправний, потребує уваги.
- **WAIT_TIL_STATIC** - Очікування, поки тарілка стане нерухомою.
- **DRIVE_TO_MOBILE_POSITION** - Переміщення в мобільну робочу позицію.
- **MOBILE_WAIT** - Очікування в мобільному режимі.
""",
  """grpc.DishGetStatus.disablement_code""": """Стан сервісу""",
  """grpc.DishGetStatus.disablement_code__hint""": """Можливі варіанти:

- **UNKNOWN_STATE**
- **OKAY** - Сервіс працює нормально.
- **NO_ACTIVE_ACCOUNT** - Немає активного облікового запису Starlink для цієї тарілки. В Україні
  це також може означати, що термінал не зареєстровано в органах державної влади.
- **TOO_FAR_FROM_SERVICE_ADDRESS** - Тарілка занадто далеко від зареєстрованої адреси обслуговування.
- **IN_OCEAN** - Розташування тарілки визначено як океан.
- **BLOCKED_COUNTRY** - Сервіс Starlink недоступний у цій країні.
- **DATA_OVERAGE_SANDBOX_POLICY** - Ліміт даних перевищено.
- **CELL_IS_DISABLED** - Стільник Starlink, що обслуговує цю зону, вимкнено.
- **ROAM_RESTRICTED** - Роумінг обмежений для цього плану або місця.
- **UNKNOWN_LOCATION** - Тарілка не може визначити своє місцезнаходження.
- **ACCOUNT_DISABLED** - Обліковий запис Starlink вимкнено. В Україні це також може означати,
  що термінал не зареєстровано в органах державної влади.
- **UNSUPPORTED_VERSION** - Версія прошивки тарілки більше не підтримується.
- **MOVING_TOO_FAST_FOR_POLICY** - Тарілка рухається швидше, ніж дозволено планом обслуговування.
- **UNDER_AVIATION_FLYOVER_LIMITS** - Нижче мінімальної висоти або швидкості для авіаційного обслуговування.
- **BLOCKED_AREA** - Тарілка знаходиться в обмеженій або заблокованій зоні.
- **OUTSIDE_HOME_REGION** - Обслуговування обмежено, оскільки тарілка перебуває поза домашнім регіоном.
""",
  """grpc.DishGetStatus.reboot_reason""": """Причина перезавантаження""",
  """grpc.DishGetStatus.reboot_reason__hint""": """Можливі варіанти:

- **NONE**
- **MANUAL** - Перезавантаження ініційоване користувачем вручну.
- **LOSS_OF_COMM** - Перезавантаження через втрату зв'язку з мережею.
- **SWUPDATE_NOW** - Негайне перезавантаження для оновлення.
- **SWUPDATE_SCHEDULED** - Заплановане перезавантаження для оновлення.
- **APP** - Перезавантаження через додаток Starlink.
- **EMC** - Перезавантаження через підсистему EMC.
- **FACTORY_RESET** - Перезавантаження після скидання до заводських налаштувань.
- **TEST_CASE** - Перезавантаження через тестовий сценарій.
- **THERMAL_POWER_CUT** - Перезавантаження через захист від перегріву.
- **CRITICAL_PROCESS_DIED** - Критичний процес завершився аварійно.
- **NO_RF_READY** - RF front end не вдалося ініціалізувати.
- **POSTPONED_LOSS_OF_COMM** - Відкладене перезавантаження після втрати зв'язку.
- **SWUPDATE_STATIONARY** - Оновлення прошивки в стаціонарному режимі.
- **AAP_CRASH** - Збій цифрового формувача променя (AAP).
- **XP70_SACS** - Збій підсистеми XP70 SACS.
- **INE_FAILED** - Помилка початкового входу в мережу.
- **KERNEL_TAINTED** - Ядро було забруднене (наприклад, помилка модуля).
- **MINI2_AUTO_OFF** - Застаріла причина автоматичного вимкнення.
- **BATTERY_AUTO_OFF** - Застаріла причина автоматичного вимкнення, пов'язаного з роботою від акумулятора (замінена двома причинами нижче).
- **BATTERY_LOSS_OF_EXT_POWER_AUTO_OFF** - Антена вимкнулася сама під час роботи від акумулятора після втрати зовнішнього живлення. Див. *Автовимкнення після втрати зовнішнього живлення* у розділі конфігурації.
- **BATTERY_NO_BURST_AUTO_OFF** - Антена вимкнулася сама під час роботи від акумулятора, не отримуючи сигналу супутників. Див. *Автовимкнення без сигналу супутників* у розділі конфігурації.
- **BUTTON_POWER_OFF** - Антену вимкнули кнопкою живлення.
- **MCU_BUTTON_POWER_OFF** - Вимкнення кнопкою, оброблене мікроконтролером керування живленням антени (MCU). Відмінність від BUTTON_POWER_OFF не задокументована.
""",
  """grpc.AlignmentStats.has_actuators""": """has_actuators""",
  """grpc.AlignmentStats.actuator_state""": """actuator_state""",
  """grpc.AlignmentStats.tilt_angle_deg""": """tilt_angle_deg""",
  """grpc.AlignmentStats.boresight_azimuth_deg""": """Азимут тарілки, град""",
  """grpc.AlignmentStats.boresight_elevation_deg""":
      """Кут підйому тарілки, град""",
  """grpc.AlignmentStats.attitude_estimation_state""":
      """Attitude estimation state""",
  """grpc.AlignmentStats.attitude_estimation_state__hint""":
      """Можливі варіанти:

- **FILTER_RESET** - Фільтр орієнтації скинуто, оцінка ще не розпочата.
- **FILTER_UNCONVERGED** - Фільтр орієнтації працює, але ще не збігся.
- **FILTER_CONVERGED** - Фільтр орієнтації збігся, оцінка положення стабільна.
- **FILTER_FAULTED** - Помилка фільтра орієнтації.
- **FILTER_INVALID** - Стан фільтра орієнтації недійсний.
""",
  """grpc.AlignmentStats.attitude_uncertainty_deg""":
      """Attitude uncertainty, deg""",
  """grpc.AlignmentStats.desired_boresight_azimuth_deg""":
      """Цільовий азимут, град""",
  """grpc.AlignmentStats.desired_boresight_azimuth_deg__hint""": """Цільовий горизонтальний напрямок, в якому тарілка повинна бути спрямована для оптимального зв'язку з супутниками, в градусах.""",
  """grpc.AlignmentStats.desired_boresight_elevation_deg""":
      """Цільовий кут підйому, град""",
  """grpc.AlignmentStats.desired_boresight_elevation_deg__hint""": """Цільовий вертикальний кут, під яким тарілка повинна бути спрямована для оптимального зв'язку з супутниками, в градусах.""",
  """grpc.ClientName.mac_address""": """mac_address""",
  """grpc.ClientName.given_name""": """given_name""",
  """grpc.Network.ipv4""": """ipv4""",
  """grpc.Network.client_isolation""": """client_isolation""",
  """grpc.Network.guest""": """guest""",
  """grpc.Network.landing""": """landing""",
  """grpc.Network.domain""": """domain""",
  """grpc.Network.dhcpv4_start""": """dhcpv4_start""",
  """grpc.Network.dns_disabled""": """DNS вимкнено""",
  """grpc.Network.get_lease_dhcp""": """Отримувати оренду DHCP""",
  """grpc.Network.default_route_disabled""":
      """Маршрут за замовчуванням вимкнено""",
  """grpc.Network.geofence_action""": """Дія геозони""",
  """grpc.BasicServiceSet.bssid""": """bssid""",
  """grpc.BasicServiceSet.bssid__hint""": """Starlink BSSID спочатку починався з **74:24:9f**, але через проблеми з безпекою,
 починаючи приблизно з січня 2023 року, маршрутизатори Starlink можуть обрати випадковий BSSID після скидання до заводських налаштувань.
""",
  """grpc.BasicServiceSet.ssid""": """ssid""",
  """grpc.BasicServiceSet.band""": """band""",
  """grpc.BasicServiceSet.disable""": """disable""",
  """grpc.BasicServiceSet.hidden""": """hidden""",
  """grpc.BasicServiceSet.iface_name""": """iface_name""",
  """grpc.BasicServiceSet.auth""": """auth""",
  """grpc.WifiConfig.country_code""": """Код країни""",
  """grpc.WifiConfig.setup_complete""": """Налаштування завершено""",
  """grpc.WifiConfig.version""": """Версія""",
  """grpc.WifiConfig.channel_2ghz""": """channel_2ghz""",
  """grpc.WifiConfig.channel_5ghz""": """channel_5ghz""",
  """grpc.WifiConfig.is_repeater""": """is_repeater""",
  """grpc.WifiConfig.boot_count""": """Кількість завантаженнь""",
  """grpc.WifiConfig.bridged_network_group_override""":
      """Перевизначена група мостової мережі""",
  """grpc.WifiConfig.lan_port""": """LAN-порт""",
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
  """grpc.WifiClient.link_address""": """MAC адреса лінії""",
  """grpc.WifiClient.using_mlo""": """Багатолінійний режим (MLO)""",
  """grpc.WifiClient.using_mlo__hint""":
      """Чи використовує цей клієнт багатолінійний режим Wi-Fi.""",
  """grpc.WifiClient.mac_address""": """MAC адреса""",
  """grpc.WifiClient.ip_address""": """IP адреса""",
  """grpc.WifiClient.signal_strength""": """Рівень сигналу""",
  """grpc.WifiClient.rx_stats""": """rx_stats""",
  """grpc.WifiClient.tx_stats""": """tx_stats""",
  """grpc.WifiClient.associated_time_s""": """Час підключення, с""",
  """grpc.WifiClient.mode_str""": """mode_str""",
  """grpc.WifiClient.iface""": """Інтерфейс""",
  """grpc.WifiClient.snr""": """Співвідношення сигнал/шум""",
  """grpc.WifiClient.psmode""": """psmode""",
  """grpc.WifiClient.channel_width""": """channel_width""",
  """grpc.WifiClient.upstream_mac_address""": """upstream_mac_address""",
  """grpc.WifiClient.role""": """Роль""",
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
  """grpc.WifiClient.ipv6_addresses""": """IPv6 адреси""",
  """grpc.WifiClient.x_rx_bytes""": """Отримано""",
  """grpc.WifiClient.x_tx_bytes""": """Передано""",
  """grpc.WifiGetStatus.captive_portal_enabled""":
      """Портал авторизації увімкнено""",
  """grpc.WifiGetStatus.uptime_s""": """Час після завантаження""",
  """grpc.WifiGetStatus.ipv4_wan_address""": """WAN IPv4""",
  """grpc.WifiGetStatus.public_ipv4""": """Публічна IPv4 адреса""",
  """grpc.WifiGetStatus.ping_drop_rate""": """Ping drop rate""",
  """grpc.WifiGetStatus.ping_latency_ms""": """Затримка пінгу в інтернет, мс""",
  """grpc.WifiGetStatus.ping__hint""": """Роутер пінгує інтернет багато разів на хвилину. Деяка втрата пінгів є нормою і не впливає на з'єднання.""",
  """grpc.WifiGetStatus.is_aviation""": """Авіаційний режим""",
  """grpc.WifiGetStatus.dish_ping_drop_rate""": """Dish ping drop rate""",
  """grpc.WifiGetStatus.dish_ping_latency_ms""":
      """Затримка пінгу до тарілки, мс""",
  """grpc.WifiGetStatus.dish_ping__hint""": """Пінги між роутером і тарілкою через кабель; у Starlink Mini - між вбудованим роутером і антеною. Високі значення вказують на проблему з кабелем або з'єднанням.""",
  """grpc.WifiGetStatus.pop_ping_drop_rate""": """PoP ping drop rate""",
  """grpc.WifiGetStatus.pop_ping_latency_ms""": """Затримка пінгу до PoP, мс""",
  """grpc.WifiGetStatus.is_aviation_conformed""":
      """Відповідає авіаційним вимогам""",
  """grpc.WifiGetStatus.ipv6_wan_addresses""": """WAN IPv6""",
  """grpc.WifiGetStatus.dish_ping_drop_rate_5m""":
      """Втрати пінгу до тарілки, 5 хв""",
  """grpc.WifiGetStatus.has_client_index""": """has_client_index""",
  """grpc.WifiGetStatus.client_index""": """client_index""",
  """obstructions.title""": """Карта перешкод""",
  """obstructions.open_details""": """Відкрити деталі перешкод""",
  """obstructions.clear""": """Добрий сигнал""",
  """obstructions.blocked""": """Немає сигналу""",
  """obstructions.reduced_signal""": """Слабкий сигнал""",
  """obstructions.no_data""": """Без спостережень""",
  """obstructions.invalid_map""": """Отримано некоректну карту перешкод.""",
  """obstructions.invalid_map_capture""":
      """Цей знімок містить некоректну карту перешкод.""",
  """obstructions.waiting""": """Очікуємо карту перешкод від антени.""",
  """obstructions.unavailable""": """У цьому знімку немає карти перешкод.""",
  """obstructions.earth_frame""":
      """Географічна північ угорі · карта відносно Землі.""",
  """obstructions.dish_frame""":
      """Карта відносно антени. Напрямки компасу недоступні.""",
  """obstructions.dish_frame_short""":
      """Карта відносно антени · компас недоступний""",
  """obstructions.dish_frame_oriented""":
      """Приблизно північ угорі · карта відносно антени""",
  """obstructions.dish_frame_hint""": """Компас і сектори побудовано за азимутом антени, який вона повідомляє. Якщо антена рухалася або встановлена нестандартно (наприклад, повернута у власній площині), ці напрямки можуть бути неточними.""",
  """obstructions.dish_frame_oriented_short""":
      """Приблизно північ угорі · карта відносно антени""",
  """obstructions.arrow_guide""": """Біла стрілка — напрямок антени; золотиста пунктирна — цільовий. Коротша стрілка означає напрямок ближче до вертикалі; крапка — майже вертикальний. Недоступні напрямки приховано. Стрілки не показують положення супутників.""",
  """obstructions.looking_downward""": """Антена спрямована вниз, нижче горизонту. Перевірте її кріплення та орієнтацію.""",
  """obstructions.unknown_frame""": """Система координат карти невідома. Напрямки компасу та стрілки недоступні.""",
  """obstructions.gathering""": """Придатних спостережень для відображення ще немає. Антена може ще будувати карту.""",
  """obstructions.gathering_capture""": """На момент створення знімка спостереження карти були недоступні або ще не готові до відображення.""",
  """obstructions.blocked_cells""":
      """Заблоковані комірки (% спостережуваних)""",
  """obstructions.cells_hint""": """Відсоток блокування = комірки без сигналу ÷ усі спостережувані комірки. Комірки зі слабким сигналом враховуються як спостережувані, а не заблоковані. Комірки без спостережень виключено. Це не відсоток площі неба чи часу з перешкодами.""",
  """obstructions.source""": """Джерело""",
  """obstructions.source_live""": """Наживо""",
  """obstructions.source_imported""": """Імпортований знімок""",
  """obstructions.source_stored""": """Знімок""",
  """obstructions.last_received""": """Останнє отримання карти""",
  """obstructions.capture_map_age""": """Карту отримано до створення знімка""",
  """obstructions.status_received""": """Останнє отримання стану""",
  """obstructions.capture_status_age""":
      """Стан отримано до створення знімка""",
  """obstructions.timing_unknown""": """Часові дані недоступні""",
  """obstructions.map_age""": """Час від отримання карти""",
  """obstructions.delayed_short""": """Оновлення затримуються""",
  """obstructions.delayed""":
      """Оновлення карти затримуються. Показано останню отриману карту.""",
  """obstructions.status_delayed_short""": """Стан застарілий""",
  """obstructions.status_unknown_short""": """Часові дані стану недоступні""",
  """obstructions.status_delayed""": """Дані про стан антени застаріли. Орієнтацію та статистику стану приховано; спостереження карти залишаються доступними.""",
  """obstructions.status_delayed_capture""": """Дані про стан були застарілими вже на момент створення знімка. Орієнтацію та статистику стану приховано.""",
  """obstructions.status_unknown""": """Час отримання стану недоступний. Поточну орієнтацію та статистику стану приховано.""",
  """obstructions.status_unknown_capture""": """Часові дані стану недоступні або приблизні. Орієнтація та статистика відображають дані наданого знімка.""",
  """obstructions.current_signal""": """Поточний стан перешкод""",
  """obstructions.captured_signal""": """Стан перешкод у знімку""",
  """obstructions.signal_blocked""": """Антена повідомляє про перешкоду""",
  """obstructions.not_blocked""": """Про перешкоди не повідомлено""",
  """obstructions.recorded_obstructions""":
      """Зафіксовано комірки без сигналу""",
  """obstructions.no_blocked_cells""": """Комірок без сигналу не зафіксовано""",
  """obstructions.dish_fraction""": """Частка перешкод за даними антени""",
  """obstructions.time_obstructed""": """Час із перешкодами (антена)""",
  """obstructions.map_validity""": """Достовірність карти (антена)""",
  """obstructions.map_valid""": """Достовірна""",
  """obstructions.map_not_valid""": """Недостовірна""",
  """obstructions.average_duration""":
      """Середня тривалість тривалих перешкод""",
  """obstructions.average_interval""":
      """Середній час між тривалими перешкодами""",
  """obstructions.collection_time""": """Тривалість дійсних даних (антена)""",
  """obstructions.largest_patch""": """Найбільша ділянка без сигналу""",
  """obstructions.cells""": """комірок""",
  """obstructions.orientation""": """Орієнтація антени""",
  """obstructions.dish_bearing""": """Азимут антени""",
  """obstructions.dish_heading""": """Напрямок антени""",
  """obstructions.elevation""": """Кут піднесення антени""",
  """obstructions.target_bearing""": """Цільовий азимут""",
  """obstructions.target_elevation""": """Цільове піднесення""",
  """obstructions.azimuth_difference""": """Різниця азимутів""",
  """obstructions.elevation_difference""": """Різниця піднесень""",
  """obstructions.heading_uncertain""": """Коли антена спрямована майже вертикально вгору або вниз, її азимут погано визначений. Оцінюйте орієнтацію за кутом піднесення.""",
  """obstructions.sectors""": """Сектори з перешкодами""",
  """obstructions.sectors_hint""": """Підписи показують відсоток блокування та заблоковані / спостережувані комірки в секторах по 45°, починаючи від півночі. Комірки без спостережень і центральну виключено; малі вибірки не дають надійних висновків.""",
  """obstructions.top""": """Угорі""",
  """obstructions.top_right""": """Праворуч угорі""",
  """obstructions.right""": """Праворуч""",
  """obstructions.bottom_right""": """Праворуч унизу""",
  """obstructions.bottom""": """Унизу""",
  """obstructions.bottom_left""": """Ліворуч унизу""",
  """obstructions.left""": """Ліворуч""",
  """obstructions.top_left""": """Ліворуч угорі""",
  """obstructions.reading_map""": """Як читати цю карту""",
  """obstructions.guide_signal""": """Кольори та спостереження""",
  """obstructions.guide_statistics""": """Статистика""",
  """obstructions.guide_directions""": """Напрямки та орієнтація""",
  """obstructions.guide_collection""": """Збір і часові дані""",
  """obstructions.explanation""": """Кольори показують сигнал, зафіксований під час з’єднань із супутниками з плином часу. Синій — добрий сигнал, червоний — сигналу немає. Проміжні відтінки між червоним, бурштиновим і синім означають слабкий сигнал. Сірий означає відсутність придатних спостережень, а не перешкоду.""",
  """obstructions.exclusion_hint""": """Смуга без спостережень може бути зоною геостаціонарного виключення, де Starlink не передає й не приймає сигнал, щоб уникнути завад. Інші прогалини можуть відповідати напрямкам, які антена ще не спостерігала.""",
  """obstructions.patterns_hint""": """Стійкі ділянки без сигналу можуть допомогти порівняти місця встановлення. Сама карта не визначає причину відсутності сигналу й не прогнозує перерви. Starlink може перемикатися на супутники у вільних напрямках, коли вони доступні.""",
  """obstructions.patch_hint""": """Ділянка об’єднує комірки без сигналу зі спільним ребром. Їхня кількість не визначає розмір фізичної перешкоди. Відсотки карти й секторів не відповідають однаковим площам неба.""",
  """obstructions.dish_fraction_hint""": """Частку перешкод окремо повідомляє антена. Її розрахунок може відрізнятися від відсотка заблокованих комірок карти.""",
  """obstructions.time_obstructed_hint""": """Час із перешкодами — частка часу, протягом якої сигнал антени був перекритий, за даними антени. Вона повідомляється окремо від частки перешкод і відсотка заблокованих комірок карти.""",
  """obstructions.map_validity_hint""": """Достовірність карти — власна ознака антени для її карти перешкод. Вона показується, лише якщо антена її повідомляє; старіші прошивки цього не роблять.""",
  """obstructions.orientation_hint""": """Азимут відлічується за годинниковою стрілкою від географічної півночі (0°); схід — 90°. Кут піднесення відлічується від горизонту: 0° — горизонтально, 90° — вертикально вгору. Цільові кути — бажана орієнтація за даними антени. Різниці — цільовий кут мінус кут антени; різниця азимутів у межах ±180°.""",
  """obstructions.reception_hint""": """Час отримання стосується відповідей із картою та станом, а не окремих спостережень у накопиченій карті.""",
  """obstructions.collection_hint""": """Карта заповнюється під час зв’язку антени із супутниками та продовжує оновлюватися. Початковий збір може тривати годинами; самі прогалини не свідчать про перешкоду.""",
  """obstructions.dish_frame_image""":
      """Приблизно північ угорі · карта відносно антени""",
  """obstructions.arrow_legend""":
      """Біла стрілка — антена · золотиста пунктирна — ціль""",
  """obstructions.sector_legend""":
      """Сектори: % · заблоковані / спостережувані""",
  """obstructions.heading_uncertain_short""":
      """Біля вертикалі азимут антени невизначений.""",
  """sharing.format""": """Формат""",
  """sharing.json""": """Дані JSON""",
  """sharing.screenshot""": """Зображення""",
  """sharing.full_text""": """Повний діагностичний текст""",
  """sharing.compact_text""": """Стислий текст для обліку""",
  """sharing.json_description""": """Структуровані дані для імпорту в StarDebug або діагностичні інструменти.""",
  """sharing.screenshot_description""":
      """Антена, роутер, карта перешкод та історія в одному зображенні.""",
  """sharing.full_description""": """Зрозумілий текст зі станом пристроїв, налаштуваннями, подіями та діагностичними вимірюваннями.""",
  """sharing.compact_description""": """Стислий обліковий запис обладнання з ідентифікаторами для реєстрації Starlink в Україні.""",
  """sharing.privacy""": """Параметри приватності""",
  """sharing.privacy_hint""": """Виберіть, що приховати в усіх форматах.""",
  """sharing.credentials_hint""":
      """Паролі та дані доступу не включаються до експорту.""",
  """sharing.hide_ids""":
      """Приховати ідентифікатори антени, роутера та реєстраційні номери""",
  """sharing.hide_mac""": """Приховати MAC-адреси""",
  """sharing.hide_ip""": """Приховати IP-адреси""",
  """sharing.hide_location""": """Приховати місцезнаходження""",
  """sharing.hide_clients""": """Приховати клієнтів роутера""",
  """sharing.ids""": """Ідентифікатори приховано""",
  """sharing.mac""": """MAC-адреси приховано""",
  """sharing.ip""": """IP-адреси приховано""",
  """sharing.location""": """Місцезнаходження приховано""",
  """sharing.clients""": """Клієнтів роутера приховано""",
  """sharing.prepare""": """Перегляд зображення""",
  """sharing.retry""": """Спробувати знову""",
  """sharing.choose_format""": """Оберіть формат""",
  """sharing.image""": """Зображення""",
  """sharing.diagnostics""": """Діагностика""",
  """sharing.inventory""": """Облік""",
  """sharing.preview""": """Попередній перегляд""",
  """sharing.copy""": """Копіювати""",
  """sharing.hide_fields""":
      """Натисніть категорію, щоб приховати або включити її в усіх форматах.""",
  """sharing.identifiers""": """ID""",
  """sharing.location_label""": """Місце""",
  """sharing.clients_label""": """Клієнти роутера""",
  """sharing.hidden""": """Приховано""",
  """sharing.included""": """Включено""",
  """dishAlerts.motors_stuck""": """Мотори заклинило""",
  """dishAlerts.motors_stuck__hint""":
      """Перевірте, чи нічого не заважає руху тарілки.""",
  """dishAlerts.thermal_shutdown""": """Starlink перегрівся""",
  """dishAlerts.thermal_shutdown__hint""": """Тарілка вимкнулася, щоб охолонути, і знову під'єднається, щойно охолоне.""",
  """dishAlerts.thermal_throttle""": """Висока температура Starlink""",
  """dishAlerts.thermal_throttle__hint""":
      """Тарілка гаряча і знижує продуктивність.""",
  """dishAlerts.unexpected_location""": """Непередбачене місце розташування""",
  """dishAlerts.unexpected_location__hint""":
      """Використовуйте тарілку за зареєстрованою адресою.""",
  """dishAlerts.mast_not_near_vertical""": """Щогла не вертикальна""",
  """dishAlerts.mast_not_near_vertical__hint""":
      """Переконайтеся, що щоглу встановлено належним чином.""",
  """dishAlerts.slow_ethernet_speeds""": """Повільне Ethernet-з'єднання""",
  """dishAlerts.slow_ethernet_speeds__hint""": """Ethernet-з'єднання тарілки повільніше за 1 Гбіт/с. З'єднання може бути нестабільним або повільним; перевірте кабель і роз'єми.""",
  """dishAlerts.slow_ethernet_speeds_100""":
      """Повільне Ethernet-з'єднання (100 Мбіт/с)""",
  """dishAlerts.slow_ethernet_speeds_100__hint""": """Ethernet-з'єднання тарілки працює на 100 Мбіт/с або повільніше. З'єднання може бути нестабільним або повільним; перевірте кабель і роз'єми.""",
  """dishAlerts.install_pending""": """Готово до оновлення""",
  """dishAlerts.install_pending__hint""": """Оновлення програмного забезпечення готове і встановиться після перезавантаження.""",
  """dishAlerts.is_heating""": """Нагрівання""",
  """dishAlerts.is_heating__hint""":
      """Тарілка нагрівається, щоб розтопити сніг.""",
  """dishAlerts.power_supply_thermal_throttle""":
      """Блок живлення перегрівся""",
  """dishAlerts.is_power_save_idle""": """Starlink у режимі сну""",
  """dishAlerts.is_power_save_idle__hint""": """Тарілка спить за розкладом сну. Інтернету й танення снігу не буде, доки вона не прокинеться.""",
  """dishAlerts.dbf_telem_stale""": """Застаріла телеметрія бімформера""",
  """dishAlerts.low_motor_current""": """Низький струм моторів""",
  """dishAlerts.lower_signal_than_predicted""":
      """Сигнал слабший за очікуваний""",
  """dishAlerts.obstruction_map_reset""": """Карту перешкод скинуто""",
  """dishAlerts.dish_water_detected""": """Виявлено воду (тарілка)""",
  """dishAlerts.router_water_detected""": """Виявлено воду (роутер)""",
  """dishAlerts.upsu_router_port_slow""": """Повільний порт роутера UPSU""",
  """dishAlerts.no_ethernet_link""": """Немає Ethernet-з'єднання""",
  """dishAlerts.no_ethernet_link__hint""": """На кабелі до тарілки немає сигналу. Переконайтеся, що кабель надійно вставлено, пристрої під'єднано до живлення і кабель не пошкоджено.""",
  """routerAlerts.thermal_throttle""": """Роутер перегрівся""",
  """routerAlerts.thermal_throttle__hint""": """Швидкість може бути нижчою за очікувану. Не ставте роутер під прямі сонячні промені.""",
  """routerAlerts.install_pending""": """Готово до оновлення""",
  """routerAlerts.install_pending__hint""": """Оновлення програмного забезпечення готове і встановиться після перезавантаження.""",
  """routerAlerts.freshly_fused""": """Щойно прошито (fused)""",
  """routerAlerts.lan_eth_slow_link_10""":
      """Повільне LAN-з'єднання (10 Мбіт/с)""",
  """routerAlerts.lan_eth_slow_link_100""":
      """Повільне LAN-з'єднання (100 Мбіт/с)""",
  """routerAlerts.wan_eth_poor_connection""": """Погане кабельне з'єднання""",
  """routerAlerts.wan_eth_poor_connection__hint""": """Кабель до тарілки має погане з'єднання. Інтернет може бути нестабільним або дуже повільним.""",
  """routerAlerts.mesh_topology_changing_often""": """Mesh часто змінюється""",
  """routerAlerts.mesh_unreliable_backhaul""": """Ненадійне mesh-з'єднання""",
  """routerAlerts.mesh_unreliable_backhaul__hint""": """Зв'язок mesh-вузла з основним роутером ненадійний. Перемістіть вузол ближче до основного роутера.""",
  """routerAlerts.radius_missing_process""": """Немає процесу RADIUS""",
  """routerAlerts.eth_switch_error""": """Апаратна проблема роутера""",
  """routerAlerts.eth_switch_error__hint""":
      """Схоже, всередині роутера виникла проблема зі зв'язком.""",
  """routerAlerts.poe_on_dish_unreachable""":
      """Тарілка недоступна через PoE""",
  """routerAlerts.poe_fuse_blown""": """Запобіжник PoE перегорів""",
  """routerAlerts.poe_router_overcurrent""":
      """Перевантаження PoE за струмом""",
  """routerAlerts.poe_off_current_nominal""":
      """PoE вимкнено, струм номінальний""",
  """routerAlerts.poe_vin_overvoltage""": """Завищена вхідна напруга PoE""",
  """routerAlerts.poe_vin_undervoltage""": """Занижена вхідна напруга PoE""",
  """routerAlerts.high_cable_ping_drop_rate""":
      """Великі втрати пінгу по кабелю""",
  """routerAlerts.high_cable_ping_drop_rate__hint""": """Багато пінгів між роутером і тарілкою втрачається. Перевірте кабель і роз'єми.""",
  """routerAlerts.sandbox_disabled""": """Sandbox вимкнено""",
  """routerAlerts.only_overflight_blocked""": """Вимкнено, поки не в польоті""",
  """routerAlerts.only_overflight_blocked__hint""":
      """У цьому регіоні Starlink вимкнено, поки літак не в польоті.""",
  """routerAlerts.offline_networks_disabled""": """Мережу вимкнено""",
  """routerAlerts.offline_networks_disabled__hint""": """Принаймні одну мережу Wi-Fi вимкнено, бо роутер не під'єднаний до інтернету.""",
  """routerAlerts.wired_mesh_not_using_wan_iface""":
      """Дротовий mesh не через WAN-порт""",
  """events.unknown""": """Невідома подія""",
  """events.unknown__hint""":
      """Обладнання повідомило про подію, яку не вдалося класифікувати.""",
  """events.outage_unknown""": """Невідомий збій""",
  """events.outage_unknown__hint""": """Збій з невідомої причини.""",
  """events.outage_booting""": """Завантаження Starlink""",
  """events.outage_booting__hint""": """Тарілку увімкнено. Зв'язку не буде, доки вона не з'єднається із супутниками.""",
  """events.outage_stowed""": """Складено""",
  """events.outage_stowed__hint""": """Тарілка була в складеному стані.""",
  """events.outage_thermal_shutdown""": """Вимкнення через перегрів""",
  """events.outage_thermal_shutdown__hint""": """Тарілка перегрілася і вимкнулася, щоб запобігти пошкодженню обладнання.""",
  """events.outage_no_schedule""": """Немає розкладу""",
  """events.outage_no_schedule__hint""": """Тарілці знадобилося більше часу, ніж очікувалося, щоб отримати налаштування від мережі Starlink.""",
  """events.outage_no_sats""": """Немає доступних супутників""",
  """events.outage_no_sats__hint""":
      """Не було доступних супутників для зв'язку.""",
  """events.outage_obstructed""": """Перешкоди""",
  """events.outage_obstructed__hint""": """Дерево, стовп, дах чи інший об'єкт закрив огляд супутників. Starlink потрібен вільний огляд неба.""",
  """events.outage_no_downlink""": """Не вдалося зв'язатися із супутником""",
  """events.outage_no_downlink__hint""": """Тарілка не змогла встановити зв'язок із супутником. Причини: тимчасові перешкоди, негода або проблеми із супутником.""",
  """events.outage_no_pings""": """Переривання з'єднання""",
  """events.outage_no_pings__hint""": """Втрачено з'єднання з інтернет-шлюзом. Короткі переривання зазвичай непомітні.""",
  """events.outage_sleeping""": """Режим сну""",
  """events.outage_sleeping__hint""": """Тарілка спала за розкладом сну.""",
  """events.outage_moving_while_not_allowed""": """Рух заборонено""",
  """events.outage_moving_while_not_allowed__hint""": """Тарілка рухалася швидше, ніж дозволяє тарифний план, тому обслуговування обмежено.""",
  """events.high_downlink_packet_loss""":
      """Великі втрати пакетів (downlink)""",
  """events.router_factory_reset""": """Скидання роутера до заводських""",
  """events.router_factory_reset__hint""":
      """Налаштування роутера скинуто до заводських.""",
  """events.router_reboot""": """Роутер перезавантажено""",
  """events.router_reboot__hint""": """Роутер було перезавантажено.""",
  """events.router_power_cycle""": """Роутер увімкнено""",
  """events.router_power_cycle__hint""": """Роутер увімкнувся.""",
  """events.router_config_update""": """Налаштування роутера змінено""",
  """events.router_config_update__hint""": """Налаштування роутера оновлено. Це могло ненадовго вплинути на пристрої в мережі.""",
  """events.router_software_update""": """Оновлення ПЗ роутера""",
  """events.router_software_update__hint""": """Роутер встановив оновлення програмного забезпечення і перезавантажився.""",
  """events.router_thermal_throttled""": """Роутер перегрівся""",
  """events.router_thermal_throttled__hint""": """Роутер перегрівся і сповільнився. Не ставте його під прямі сонячні промені.""",
  """events.outage_sky_search""": """Пошук супутників""",
  """events.outage_sky_search__hint""":
      """Тарілка шукала супутники для під'єднання.""",
  """events.router_reboot_config_update""":
      """Перезавантаження через налаштування""",
  """events.router_public_ipv4_change""": """Публічну IP змінено""",
  """events.router_public_ipv4_change__hint""": """Публічна IP-адреса змінилася. Деякі застосунки могли ненадовго перерватися.""",
  """events.ut_alert_rain_snr_persistently_low""": """Перешкоди через погоду""",
  """events.ut_alert_rain_snr_persistently_low__hint""": """Негода погіршила якість сигналу. Можливі зниження швидкості та короткі перебої.""",
  """events.ut_alert_eth_no_link""": """Кабель від'єднано""",
  """events.ut_alert_eth_no_link__hint""": """На кабелі до тарілки немає сигналу. Переконайтеся, що кабель надійно вставлено, пристрої під'єднано до живлення і кабель не пошкоджено.""",
  """events.ut_alert_eth_slow_link""": """Повільне Ethernet-з'єднання""",
  """events.ut_alert_eth_slow_link__hint""": """З'єднання між роутером і тарілкою погіршилося. Перевірте, чи кабель надійно вставлено і не пошкоджено.""",
  """events.ut_alert_eth_slow_link_100""":
      """Повільне Ethernet-з'єднання (100 Мбіт/с)""",
  """events.ut_alert_eth_slow_link_100__hint""": """З'єднання між роутером і тарілкою погіршилося. Перевірте, чи кабель надійно вставлено і не пошкоджено.""",
  """events.router_pop_ipv4_ping_drop""": """Втрати пінгу до PoP (IPv4)""",
  """events.router_pop_ipv6_ping_drop""": """Втрати пінгу до PoP (IPv6)""",
  """events.router_lan_eth_high_packet_loss""":
      """Великі втрати пакетів на пристрої""",
  """events.router_lan_eth_high_packet_loss__hint""": """Дротові пристрої в мережі мали великі втрати пакетів, можливо, через поганий кабель між роутером і пристроєм.""",
  """events.router_wan_eth_high_packet_loss""":
      """Великі втрати пакетів до тарілки""",
  """events.router_wan_eth_high_packet_loss__hint""":
      """Великі втрати пакетів на кабелі від роутера до тарілки.""",
  """events.router_dhcp_server_fail_to_start""": """Збій DHCP-сервера""",
  """events.router_dhcp_server_fail_to_start__hint""": """Роутер не міг видавати IP-адреси пристроям. Перезавантаження роутера має це виправити.""",
  """events.router_dhcp_server_exhausted""": """Закінчилися DHCP-адреси""",
  """events.router_dhcp_server_exhausted__hint""": """У роутера закінчилися IP-адреси для нових пристроїв. Перезавантаження роутера має це виправити.""",
  """events.router_dns_ipv4_server_fail_to_start""":
      """Збій DNS-сервера (IPv4)""",
  """events.router_dns_ipv4_server_fail_to_start__hint""": """Без нього пристрої не можуть вийти в інтернет. Перезавантаження роутера має це виправити.""",
  """events.router_dns_ipv6_server_fail_to_start""":
      """Збій DNS-сервера (IPv6)""",
  """events.router_dns_ipv6_server_fail_to_start__hint""": """Без нього пристрої не можуть вийти в інтернет. Перезавантаження роутера має це виправити.""",
  """events.router_set_custom_dns_disallowed""": """Власний DNS заборонено""",
  """events.router_set_custom_dns_allowed""": """Власний DNS дозволено""",
  """events.router_max_wireless_clients""":
      """Досягнуто ліміту пристроїв Wi-Fi""",
  """events.router_max_5ghigh_wireless_clients""":
      """Досягнуто ліміту пристроїв 5 ГГц (high)""",
  """events.router_mesh_topology_changing_often""": """Mesh часто змінюється""",
  """events.router_conntrack_full""": """Забагато з'єднань""",
  """events.router_conntrack_full__hint""": """Роутер досяг ліміту відстежуваних з'єднань. З'єднання можуть обриватися або сповільнюватися, доки їх кількість не зменшиться.""",
  """events.router_dish_ping_drop""": """Втрати пінгу до тарілки""",
  """events.router_dish_ping_drop__hint""":
      """Пінги між роутером і тарілкою втрачалися.""",
  """events.router_ut_connected_to_lan""": """Тарілка в LAN-порту""",
  """events.client_reconnecting_often""":
      """Пристрій часто перепідключається""",
  """events.client_reconnecting_often__hint""": """Пристрій неодноразово від'єднувався, зазвичай через слабкий сигнал. Перемістіть його ближче до роутера.""",
  """events.client_switching_band""": """Пристрій змінив діапазон Wi-Fi""",
  """events.client_switching_band__hint""": """Звичайна оптимізація Wi-Fi, але може спричинити коротке переривання.""",
  """events.client_switching_upstream_mac""":
      """Пристрій перемикається між вузлами""",
  """events.client_switching_upstream_mac__hint""": """Пристрій перемкнувся на інший роутер або mesh-вузол. Це нормально, але може спричинити коротке переривання.""",
  """events.router_mesh_connection_changing""": """Mesh-з'єднання змінюється""",
  """events.mesh_backhaul_low_phy""": """Слабке mesh-з'єднання""",
  """events.mesh_backhaul_low_phy__hint""": """Mesh-вузол має слабкий зв'язок з основним роутером. Перемістіть його ближче або зменште перешкоди між ними.""",
  """events.router_high_overlapping_bss""": """Сильні перешкоди Wi-Fi""",
  """events.router_high_overlapping_bss__hint""": """Сусідні мережі Wi-Fi використовують ті самі канали. Може допомогти зміна розташування роутера.""",
  """events.client_excessive_network_connections""":
      """Пристрій відкрив забагато з'єднань""",
  """events.client_excessive_network_connections__hint""": """Пристрій відкрив надто багато з'єднань, наприклад, через пірингові програми чи шкідливе ПЗ. Це може перевантажити роутер.""",
  """events.router_lan_eth_low_speed""":
      """Повільне з'єднання дротового пристрою""",
  """events.outage_inhibit_rf""": """Радіо вимкнено""",
  """events.outage_inhibit_rf__hint""":
      """Фазовану решітку тарілки вимкнено вручну (Inhibit RF).""",
  """events.router_mesh_backhaul_flapping""": """Нестабільне mesh-з'єднання""",
  """events.router_mesh_backhaul_flapping__hint""": """Зв'язок mesh-вузла з основним роутером нестабільний. Перезавантажте вузол або перемістіть його ближче.""",
  """events.ut_alert_user_reported_issue""": """Повідомлено про проблему""",
  """events.ut_alert_user_reported_issue__hint""":
      """Про проблему повідомили із застосунку Starlink.""",
  """events.router_wan_eth_down_fdir""": """WAN-порт роутера не працює""",
  """events.ut_alert_battery_near_temp_shutdown""":
      """Екстремальна температура акумулятора""",
  """events.ut_alert_battery_near_temp_shutdown__hint""": """Акумулятор наблизився до температурної межі; тарілка може вимкнутися, щоб захистити його. Уникайте прямого сонця та сильного холоду.""",
  """events.ut_alert_battery_temp_charging_disabled""":
      """Акумулятор не заряджається""",
  """events.ut_alert_battery_temp_charging_disabled__hint""": """Температура акумулятора поза межами діапазону заряджання. Заряджання відновиться, коли вона повернеться до норми.""",
  """events.ut_alert_battery_temp_charging_capped""":
      """Акумулятор заряджається повільно""",
  """events.ut_alert_battery_temp_charging_capped__hint""": """Заряджання сповільнено, щоб захистити акумулятор від високої температури.""",
};
