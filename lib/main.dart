import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'core/window/desktop_window_config.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DesktopWindowConfig.init();

  runApp(const ProviderScope(child: FlutterDesktopApp()));
}
