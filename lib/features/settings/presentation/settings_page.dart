import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/theme_provider.dart';
import '../../../core/window/desktop_window_config.dart';

/// Application settings page for theme and desktop window preferences.
class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  bool _alwaysOnTop = false;

  void _toggleAlwaysOnTop(bool value) {
    setState(() => _alwaysOnTop = value);
    DesktopWindowConfig.setAlwaysOnTop(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('设置')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '外观',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('主题模式'),
                              SizedBox(height: 4),
                              Text('切换亮色、暗色或跟随系统外观'),
                            ],
                          ),
                        ),
                        SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment(
                              value: ThemeMode.system,
                              label: Text('系统'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.light,
                              label: Text('亮色'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.dark,
                              label: Text('暗色'),
                            ),
                          ],
                          selected: {themeMode},
                          onSelectionChanged: (selection) {
                            ref
                                .read(themeModeProvider.notifier)
                                .setThemeMode(selection.first);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  '窗口',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  child: SwitchListTile(
                    title: const Text('窗口置顶'),
                    subtitle: const Text('使应用窗口始终保持在其他窗口之上'),
                    value: _alwaysOnTop,
                    onChanged: _toggleAlwaysOnTop,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
