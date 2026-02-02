# App Update Checker

A Flutter package for handling force and optional app updates with fully customizable UI.

## Features

- Check for app updates using semantic versioning
- Support for force updates (required) and optional updates
- Fully customizable dialog UI (colors, texts, icons, styling)
- Platform-aware store launching (App Store / Play Store)
- Widget wrapper for automatic update checking
- RTL language support
- Custom callbacks for update and later actions

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  app_update_checker:
    git:
      url: https://github.com/yourusername/app_update_checker.git
```

## Usage

### Basic Usage

```dart
import 'package:app_update_checker/app_update_checker.dart';

// Check for updates
final result = await AppUpdateChecker.checkUpdate(
  UpdateConfig(
    latestVersion: '2.0.0',
    minVersion: '1.5.0',
    iosAppStoreUrl: 'https://apps.apple.com/app/id123456',
    androidPlayStoreUrl: 'https://play.google.com/store/apps/details?id=com.example',
  ),
);

// Handle result
if (result.status == UpdateStatus.required) {
  AppUpdateChecker.showUpdateDialog(context, isRequired: true, config: config);
} else if (result.status == UpdateStatus.optional) {
  AppUpdateChecker.showUpdateDialog(context, isRequired: false, config: config);
}
```

### Check and Show Dialog Automatically

```dart
await AppUpdateChecker.checkAndShowDialog(
  context,
  config: UpdateConfig(
    latestVersion: '2.0.0',
    minVersion: '1.5.0',
    iosAppStoreUrl: 'https://apps.apple.com/app/id123456',
    androidPlayStoreUrl: 'https://play.google.com/store/apps/details?id=com.example',
  ),
);
```

### Customized Dialog

```dart
AppUpdateChecker.showUpdateDialog(
  context,
  isRequired: true,
  config: config,
  dialogConfig: UpdateDialogConfig(
    title: 'Update Required',
    message: 'Please update to continue using the app.',
    updateButtonText: 'Update Now',
    laterButtonText: 'Later',
    backgroundColor: Colors.white,
    updateButtonColor: Color(0xFFF2C032),
    updateButtonTextColor: Colors.black,
    borderRadius: 16,
    icon: Icon(Icons.system_update, size: 64, color: Colors.amber),
    titleStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  ),
);
```

### RTL / Arabic Example

```dart
AppUpdateChecker.showUpdateDialog(
  context,
  isRequired: true,
  config: config,
  dialogConfig: UpdateDialogConfig(
    title: 'تحديث مطلوب',
    message: 'يرجى تحديث التطبيق للمتابعة',
    updateButtonText: 'تحديث الآن',
    backgroundColor: Colors.white,
    updateButtonColor: Colors.green,
  ),
);
```

### Widget Wrapper

Wrap your widget to automatically check for updates when the widget is mounted:

```dart
UpdateCheckerWidget(
  config: UpdateConfig(
    latestVersion: '2.0.0',
    minVersion: '1.5.0',
    iosAppStoreUrl: 'https://apps.apple.com/app/id123456',
    androidPlayStoreUrl: 'https://play.google.com/store/apps/details?id=com.example',
  ),
  forceUpdateDialogConfig: UpdateDialogConfig(
    title: 'Critical Update',
    updateButtonColor: Colors.red,
  ),
  optionalUpdateDialogConfig: UpdateDialogConfig(
    title: 'New Version Available',
    updateButtonColor: Colors.blue,
  ),
  onUpdateCheckComplete: (result) {
    print('Update check complete: ${result.status}');
  },
  child: MyHomePage(),
)
```

### Custom Callbacks

```dart
AppUpdateChecker.showUpdateDialog(
  context,
  isRequired: false,
  config: config,
  dialogConfig: UpdateDialogConfig(
    onUpdatePressed: () {
      // Custom update action
      print('Update pressed');
      Navigator.of(context).pop();
    },
    onLaterPressed: () {
      // Custom later action
      print('Later pressed');
      Navigator.of(context).pop();
    },
  ),
);
```