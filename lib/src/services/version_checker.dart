import 'package:package_info_plus/package_info_plus.dart';
import 'package:pub_semver/pub_semver.dart';

import '../models/update_config.dart';
import '../models/update_result.dart';

class VersionChecker {
  static Future<UpdateResult> checkUpdate(UpdateConfig config) async {
    try {
      final String currentVersionString;
      if (config.currentVersion != null) {
        currentVersionString = config.currentVersion!;
      } else {
        final packageInfo = await PackageInfo.fromPlatform();
        currentVersionString = packageInfo.version;
      }

      final currentVersion = _parseVersion(currentVersionString);
      final latestVersion = _parseVersion(config.latestVersion);
      final minVersion = _parseVersion(config.minVersion);

      if (currentVersion < minVersion) {
        return UpdateResult.required(
          currentVersion: currentVersionString,
          latestVersion: config.latestVersion,
          minVersion: config.minVersion,
        );
      } else if (currentVersion < latestVersion) {
        return UpdateResult.optional(
          currentVersion: currentVersionString,
          latestVersion: config.latestVersion,
        );
      } else {
        return UpdateResult.upToDate(
          currentVersion: currentVersionString,
          latestVersion: config.latestVersion,
        );
      }
    } catch (e) {
      return UpdateResult.error('Failed to check for updates: $e');
    }
  }

  static Version _parseVersion(String versionString) {
    var cleanVersion = versionString.trim();
    if (cleanVersion.toLowerCase().startsWith('v')) {
      cleanVersion = cleanVersion.substring(1);
    }

    final parts = cleanVersion.split('+');
    cleanVersion = parts[0];

    final preReleaseParts = cleanVersion.split('-');
    final versionPart = preReleaseParts[0];

    final versionNumbers = versionPart.split('.');
    while (versionNumbers.length < 3) {
      versionNumbers.add('0');
    }

    var normalizedVersion = versionNumbers.take(3).join('.');

    if (preReleaseParts.length > 1) {
      normalizedVersion += '-${preReleaseParts.sublist(1).join('-')}';
    }

    return Version.parse(normalizedVersion);
  }
}
