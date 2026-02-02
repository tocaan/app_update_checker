import 'package:flutter/material.dart';

import '../models/dialog_config.dart';
import '../models/update_config.dart';
import '../models/update_result.dart';
import '../services/version_checker.dart';
import 'update_dialog.dart';

class UpdateCheckerWidget extends StatefulWidget {
  final Widget child;

  final UpdateConfig config;

  final UpdateDialogConfig? forceUpdateDialogConfig;

  final UpdateDialogConfig? optionalUpdateDialogConfig;

  final void Function(UpdateResult result)? onUpdateCheckComplete;

  final void Function(String error)? onError;

  final bool showDialogAutomatically;

  final Duration? checkDelay;

  const UpdateCheckerWidget({
    super.key,
    required this.child,
    required this.config,
    this.forceUpdateDialogConfig,
    this.optionalUpdateDialogConfig,
    this.onUpdateCheckComplete,
    this.onError,
    this.showDialogAutomatically = true,
    this.checkDelay,
  });

  @override
  State<UpdateCheckerWidget> createState() => _UpdateCheckerWidgetState();
}

class _UpdateCheckerWidgetState extends State<UpdateCheckerWidget> {
  bool _hasChecked = false;

  @override
  void initState() {
    super.initState();
    _scheduleUpdateCheck();
  }

  void _scheduleUpdateCheck() {
    if (widget.checkDelay != null) {
      Future.delayed(widget.checkDelay!, _checkForUpdates);
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkForUpdates();
      });
    }
  }

  Future<void> _checkForUpdates() async {
    if (_hasChecked || !mounted) return;
    _hasChecked = true;

    try {
      final result = await VersionChecker.checkUpdate(widget.config);

      widget.onUpdateCheckComplete?.call(result);

      if (!mounted) return;

      if (widget.showDialogAutomatically) {
        switch (result.status) {
          case UpdateStatus.required:
            await UpdateDialog.show(
              context,
              isRequired: true,
              config: widget.config,
              dialogConfig: widget.forceUpdateDialogConfig,
            );
            break;
          case UpdateStatus.optional:
            await UpdateDialog.show(
              context,
              isRequired: false,
              config: widget.config,
              dialogConfig: widget.optionalUpdateDialogConfig,
            );
            break;
          case UpdateStatus.upToDate:
          case UpdateStatus.error:
            break;
        }
      }

      if (result.status == UpdateStatus.error && result.errorMessage != null) {
        widget.onError?.call(result.errorMessage!);
      }
    } catch (e) {
      widget.onError?.call(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
