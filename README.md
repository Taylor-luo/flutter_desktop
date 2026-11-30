# flutter_desktop

基于 Flutter (macOS) 的桌面端应用初始化项目。

## 技术栈

- **Flutter 3.50 / Dart 3.14** (macOS Desktop)
- **状态管理**: `flutter_riverpod`
- **路由导航**: `go_router` (`StatefulShellRoute` 保持侧边栏各分支状态)
- **窗口管理**: `window_manager` (初始窗口尺寸 `1200×800`、最小尺寸 `900×600`、居中显示、窗口置顶)
- **主题系统**: Material 3 亮色 / 暗色 / 跟随系统切换

## 目录结构

```text
lib/
├── main.dart                         # 应用入口与窗口初始化
├── app/
│   ├── app.dart                      # 根组件 (MaterialApp.router)
│   ├── router/
│   │   └── app_router.dart           # GoRouter 路由与分支配置
│   └── theme/
│       ├── app_theme.dart            # Material 3 明暗主题定义
│       └── theme_provider.dart       # Riverpod 主题状态管理
├── core/
│   ├── constants/
│   │   └── app_constants.dart        # 窗口尺寸与布局常量
│   └── window/
│       └── desktop_window_config.dart # window_manager 初始化封装
├── shared/
│   └── widgets/
│       └── app_shell.dart            # 可折叠桌面侧边栏与主容器
└── features/
    ├── home/presentation/home_page.dart
    ├── workspace/presentation/workspace_page.dart
    └── settings/presentation/settings_page.dart
```

## 常用命令

```bash
# 获取依赖
flutter pub get

# 在 macOS 上运行
flutter run -d macos

# 静态代码检查
flutter analyze

# 运行单元测试 / Widget 测试
flutter test
```