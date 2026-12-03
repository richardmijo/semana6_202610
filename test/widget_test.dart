import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:semana6_202610/core/state/app_state.dart';
import 'package:semana6_202610/main.dart';

Widget _buildTestApp() {
  return ChangeNotifierProvider(
    create: (_) => AppState(),
    child: const TokTikApp(),
  );
}

void main() {
  testWidgets(
      'Starter Kit en móvil (500×823) abre Simulador de Links y Explorar sin overflows',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(500, 823);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_buildTestApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Interstellar'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.link_rounded));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('Simulador de Deep Links'), findsOneWidget);
    expect(find.text('toktik://movie/dune-2'), findsOneWidget);

    await tester.tap(find.text('Dune: Parte Dos'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    await tester.tap(find.text('Explorar'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Cartelera TokTik'), findsOneWidget);
  });

  testWidgets('Starter Kit en horizontal (844×390) muestra NavigationRail y vista dividida',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_buildTestApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.text('Vista Expanded (≥ 840 dp)'), findsOneWidget);
  });
}
