class UpdateConfig {
  final String latestVersion;

  final String minVersion;

  final String? iosAppStoreUrl;

  final String? androidPlayStoreUrl;

  final String? currentVersion;

  const UpdateConfig({
    required this.latestVersion,
    required this.minVersion,
    this.iosAppStoreUrl,
    this.androidPlayStoreUrl,
    this.currentVersion,
  });

  UpdateConfig copyWith({
    String? latestVersion,
    String? minVersion,
    String? iosAppStoreUrl,
    String? androidPlayStoreUrl,
    String? currentVersion,
  }) {
    return UpdateConfig(
      latestVersion: latestVersion ?? this.latestVersion,
      minVersion: minVersion ?? this.minVersion,
      iosAppStoreUrl: iosAppStoreUrl ?? this.iosAppStoreUrl,
      androidPlayStoreUrl: androidPlayStoreUrl ?? this.androidPlayStoreUrl,
      currentVersion: currentVersion ?? this.currentVersion,
    );
  }
}
