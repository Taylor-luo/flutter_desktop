import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:window_manager/window_manager.dart';

import '../constants/app_constants.dart';

/// Configures desktop window properties (size, constraints, title, centering).
abstract final class DesktopWindowConfig {
  static bool get isDesktop =>
      !kIsWeb && (Platform.isMacOS || Platform.isWindows || Platform.isLinux);

  static void init() {
    if (!isDesktop) return;

    final window = WindowManager.instance.getCurrent();
    if (window == null) return;

    window.title = AppConstants.appName;
    window.setSize(AppConstants.defaultWindowSize.toNative(), false);
    window.minimumSize = AppConstants.minWindowSize.toNative();
    window.center();
    window.show();
    window.focus();
  }

  static void setAlwaysOnTop(bool value) {
    if (!isDesktop) return;
    try {
      final window = WindowManager.instance.getCurrent();
      if (window != null) {
        window.isAlwaysOnTop = value;
      }
    } catch (_) {
      // Ignore in non-windowed environments such as widget tests.
    }
  }
}
