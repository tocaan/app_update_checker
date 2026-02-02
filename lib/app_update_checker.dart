library app_update_checker;

import 'package:flutter/material.dart';

import 'src/models/dialog_config.dart';
import 'src/models/update_config.dart';
import 'src/models/update_result.dart';
import 'src/services/store_launcher.dart';
import 'src/services/version_checker.dart';
import 'src/widgets/update_dialog.dart';

// Export models
export 'src/models/dialog_config.dart';
export 'src/models/update_config.dart';
export 'src/models/update_result.dart';

// Export widgets
export 'src/widgets/update_checker_widget.dart';
export 'src/widgets/update_dialog.dart';

// Export services for advanced usage
export 'src/services/store_launcher.dart';
export 'src/services/version_checker.dart';

class AppUpdateChecker {
  AppUpdateChecker._();

  static Future<UpdateResult> checkUpdate(UpdateConfig config) {
    return VersionChecker.checkUpdate(config);
  }

  static Future<void> showUpdateDialog(
    BuildContext context, {
    required bool isRequired,
    required UpdateConfig config,
    UpdateDialogConfig? dialogConfig,
  }) {
    return UpdateDialog.show(
      context,
      isRequired: isRequired,
      config: config,
      dialogConfig: dialogConfig,
    );
  }

  static Future<bool> openStore(UpdateConfig config) {
    return StoreLauncher.openStore(config);
  }

  static String? getStoreUrl(UpdateConfig config) {
    return StoreLauncher.getStoreUrl(config);
  }

  static bool hasStoreUrl(UpdateConfig config) {
    return StoreLauncher.hasStoreUrl(config);
  }

  static Future<UpdateResult> checkAndShowDialog(
    BuildContext context, {
    required UpdateConfig config,
    UpdateDialogConfig? forceUpdateDialogConfig,
    UpdateDialogConfig? optionalUpdateDialogConfig,
  }) async {
    final result = await checkUpdate(config);

    if (!context.mounted) return result;

    switch (result.status) {
      case UpdateStatus.required:
        await showUpdateDialog(
          context,
          isRequired: true,
          config: config,
          dialogConfig: forceUpdateDialogConfig,
        );
        break;
      case UpdateStatus.optional:
        await showUpdateDialog(
          context,
          isRequired: false,
          config: config,
          dialogConfig: optionalUpdateDialogConfig,
        );
        break;
      case UpdateStatus.upToDate:
      case UpdateStatus.error:
        break;
    }

    return result;
  }
}
