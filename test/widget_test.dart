import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_desktop/app/app.dart';

void main() {
  testWidgets('Desktop shell renders and navigates across sidebar branches', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ProviderScope(child: FlutterDesktopApp()));
    await tester.pumpAndSettle();

    // Initial route is HomePage.
    expect(find.text('欢迎使用 Flutter Desktop'), findsOneWidget);

    // Navigate to Workspace branch.
    await tester.tap(find.text('工作区'));
    await tester.pumpAndSettle();
    expect(find.text('业务工作区'), findsOneWidget);

    // Navigate to Settings branch and switch theme mode to Dark.
    await tester.tap(find.text('设置'));
    await tester.pumpAndSettle();
    expect(find.text('主题模式'), findsOneWidget);

    await tester.tap(find.text('暗色'));
    await tester.pumpAndSettle();

    // Return to HomePage and verify theme status updated.
    await tester.tap(find.text('概览'));
    await tester.pumpAndSettle();
    expect(find.text('暗色模式 (Dark)'), findsOneWidget);
  });
}
