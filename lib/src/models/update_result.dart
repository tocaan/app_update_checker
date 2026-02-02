enum UpdateStatus {
  required,
  optional,
  upToDate,
  error,
}

class UpdateResult {
  final UpdateStatus status;

  final String? currentVersion;

  final String? latestVersion;

  final String? minVersion;

  final String? errorMessage;

  const UpdateResult({
    required this.status,
    this.currentVersion,
    this.latestVersion,
    this.minVersion,
    this.errorMessage,
  });

  factory UpdateResult.error(String message) {
    return UpdateResult(
      status: UpdateStatus.error,
      errorMessage: message,
    );
  }

  factory UpdateResult.upToDate({
    required String currentVersion,
    required String latestVersion,
  }) {
    return UpdateResult(
      status: UpdateStatus.upToDate,
      currentVersion: currentVersion,
      latestVersion: latestVersion,
    );
  }

  factory UpdateResult.required({
    required String currentVersion,
    required String latestVersion,
    required String minVersion,
  }) {
    return UpdateResult(
      status: UpdateStatus.required,
      currentVersion: currentVersion,
      latestVersion: latestVersion,
      minVersion: minVersion,
    );
  }

  factory UpdateResult.optional({
    required String currentVersion,
    required String latestVersion,
  }) {
    return UpdateResult(
      status: UpdateStatus.optional,
      currentVersion: currentVersion,
      latestVersion: latestVersion,
    );
  }

  @override
  String toString() {
    return 'UpdateResult(status: $status, currentVersion: $currentVersion, '
        'latestVersion: $latestVersion, minVersion: $minVersion, '
        'errorMessage: $errorMessage)';
  }
}
