## 1.2b85

### Enhancements:
- Show updated illustrations for more Starlink dish and router models.
- Orient dish-relative obstruction maps using the reported dish azimuth and show approximate compass directions.

## 1.2b83

### New Features:
- Add signal quality history graphs to the General and Dish tabs.
- Store the last 15 minutes of signal quality with snapshots and in Debug JSON imports and exports.
- Show battery charge, charging state, and time estimates on the General tab.
- Show power source, USB-C, and battery details in the dish power section.

### Enhancements:
- Show signal quality as a color-coded percentage.
- Update Starlink protocol support to 2026.11.16.

## 1.2b82

### New Features:
- Add obstruction maps to live, imported, and stored dish views.
- Add full diagnostic and compact inventory text reports alongside Debug JSON and screenshot exports in a unified sharing dialog.
- Add privacy options for IDs, MAC and IP addresses, location, and router clients across export formats.

### Enhancements:
- Preserve obstruction maps and capture timing in saved snapshots and Debug JSON imports and exports.
- Improve shareable images with obstruction details
- Create automatic snapshots when dish reboots are detected.

## 1.2b81

### Enhancements:
- Update Starlink protocol support to 2026.09.24.

### Fixes:
- Fix connection timeout settings for dish and router requests.

## 1.2b79

### New Features:
- Add Starlink Network settings with preset subnets and custom router or dish IPv4 addresses.

### Enhancements:
- Refresh navigation, settings, lists, data views, and light/dark themes.
- Improve internet, IPv6, and Starlink ISP checks with clearer progress and failure states.
- Update Starlink protocol support to 2026.08.08.

## 1.2b78

### New Features:
- Dish Inhibit RF.
- Other small changes

### Enhancements:
- Migrate Outages to Event Log.
- Improved fields descriptions.


## 1.2b76

### Enhancements:
- Update protocol version.
- Show bandwidth restrictions.
- Other small changes


## 1.2b75

### Enhancements:
- Small changes

## 1.2b74

### New Features:
- Show PowerIn history graph.
- Add InitializationDuration block.

### Enhancements:
- Show dish reboot reason if available.
- Support Debug Data format from 2024.33.0 app version (https://github.com/ertong/star-debug/issues/4).
- Miscellaneous improvements.

## 1.2b69

### Enhancements:
- Minor changes to support Mini dishes.

## 1.2b68

### New Features:

- Shareable Screenshots: You can now create sharable "screenshots" with all the current device data.

### Enhancements:

- Add raw proto data as base64 in exported Debug Data.

## 1.1b65

### Enhancements:

- Update protocol version.
- Show time labels on history charts.
- Improve property hints.
- Show dish outages log.

## 1.1b60

### New Features:

- Upgrade Starlink network detection.
- Allow to choose previous SSID/passwords while Router setup. Add password complexity visualization.
- Add Valkyrie check.
- [Experimental] Add Check Update button for a Router.

### Enhancements:

- Update metadata visualization.
- Extract app settings to dedicated page. 
- Allow to disable snapshots autosave in settings.

## 1.1b53

### New Features:

- Allow enabling Bypass mode on initial router setup.

### Enhancements:

- Fix issues with DebugData share. 

## 1.1b48

### New Features:

- Receive Starlink location data, if available (turned off by default).

### Enhancements:

- Improved Debug Data parsing 


## 1.1b43

### New Features:

- Introducing "My Starlinks" feature:
  - Snapshots of live device data and debug data can now be stored in the local application database.
  - Users can create snapshots of live data at any specific moment of interest.
  - Snapshots can be viewed or deleted at any time from the app.
  - Snapshot data can be shared as DebugData-compatible JSON.
- Windows desktop build is available now.

### Enhancements:

- Improved consistency between Live view and Debug Data view.
- Enhanced functionality of the online tester.
- Improved presentation of some values. Some of them receive helpful descriptions.
- Highlighted several new alerts for better visibility.

## 1.0b22

### New Features:

- Live Mode: Users can now view Starlink data directly from their hardware in real-time.

### Supported Functionality:

- Decode and view DebugData JSON copied or saved from the official Starlink app or web panel.
- Perform basic operations with the dish: Reboot, Stow, Unstow, GPS On/Off.
- Perform basic operations with the router: Reboot and basic Wi-Fi setup (if applicable).
- View telemetry available in DebugData, updated from Starlink online, including statuses, alerts, 
  basic stats, and current configurations.
- Create and share DebugData-compatible JSON data.
- Check the internet connection within the app.


## 1.0b6

### Initial Release:

- Basic functionality added to the app:
  - View human-readable DebugData for dish, router, and app.
  - Open DebugData from a file or clipboard.
