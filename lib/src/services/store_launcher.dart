import 'dart:io';

import 'package:url_launcher/url_launcher.dart';

import '../models/update_config.dart';

/// Service for launching the appropriate app store.
class StoreLauncher {
  /// Opens the appropriate store URL based on the current platform.
  ///
  /// On iOS, opens the App Store URL.
  /// On Android, opens the Play Store URL.
  ///
  /// Returns `true` if the store was opened successfully, `false` otherwise.
  static Future<bool> openStore(UpdateConfig config) async {
    final String? storeUrl = _getStoreUrl(config);

    if (storeUrl == null) {
      return false;
    }

    final uri = Uri.parse(storeUrl);

    if (await canLaunchUrl(uri)) {
      return await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }

    return false;
  }

  /// Gets the appropriate store URL based on the current platform.
  static String? _getStoreUrl(UpdateConfig config) {
    if (Platform.isIOS) {
      return config.iosAppStoreUrl;
    } else if (Platform.isAndroid) {
      return config.androidPlayStoreUrl;
    }
    return null;
  }

  /// Returns the store URL for the current platform without launching it.
  static String? getStoreUrl(UpdateConfig config) {
    return _getStoreUrl(config);
  }

  /// Checks if a store URL is available for the current platform.
  static bool hasStoreUrl(UpdateConfig config) {
    return _getStoreUrl(config) != null;
  }
}
