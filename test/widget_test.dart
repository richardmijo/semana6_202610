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
      'TokTik en móvil (500×823) usa Provider, Simulador de Links y go_router sin overflows',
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
    // Badge reactivo de Provider en la pestaña Perfil (arranca con 2 likes)
    expect(find.text('2'), findsOneWidget);

    // Quitar like en Feed -> Provider actualiza el badge de Perfil a 1 automáticamente
    await tester.tap(find.byIcon(Icons.favorite_rounded));
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('1'), findsOneWidget);

    // Abrir el Simulador de Deep Links y probar /movie/dune-2
    await tester.tap(find.byIcon(Icons.link_rounded));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('Simulador de Deep Links'), findsOneWidget);
    expect(find.text('toktik://movie/dune-2'), findsOneWidget);

    await tester.tap(find.text('Dune: Parte Dos'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('Dune: Parte Dos'), findsOneWidget);
  });

  testWidgets('TokTik en celular horizontal (844×390) no produce overflows',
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
