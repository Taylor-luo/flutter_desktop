import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/theme_provider.dart';

/// Starter overview page demonstrating desktop layout and Riverpod integration.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('概览')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            '欢迎使用 Flutter Desktop',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '已为你预置 macOS 桌面端窗口管理、侧边栏导航、明暗主题切换与 Riverpod 状态管理。',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _InfoCard(
                icon: Icons.window_rounded,
                title: '窗口管理',
                subtitle: 'window_manager 已配置初始尺寸 (1200×800) 与最小尺寸 (900×600)',
              ),
              _InfoCard(
                icon: Icons.route_rounded,
                title: '桌面路由',
                subtitle: 'go_router + StatefulShellRoute 保持各页面状态不丢失',
              ),
              _InfoCard(
                icon: Icons.palette_outlined,
                title: '当前主题',
                subtitle: switch (themeMode) {
                  ThemeMode.system => '跟随系统 (System)',
                  ThemeMode.light => '亮色模式 (Light)',
                  ThemeMode.dark => '暗色模式 (Dark)',
                },
              ),
              const _InfoCard(
                icon: Icons.bolt_rounded,
                title: '状态管理',
                subtitle: 'flutter_riverpod 3.x 已就绪，可按 feature 模块扩展',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 280,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: theme.colorScheme.primary),
              const SizedBox(height: 12),
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
