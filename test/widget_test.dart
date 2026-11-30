import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:semana6_202610/main.dart';

void main() {
  testWidgets(
    'Móvil (500×823): feed, simulador de links, detalle y Explorar sin overflows',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(500, 823);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const TokTikApp());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.text('Interstellar'), findsWidgets);

      await tester.tap(find.byIcon(Icons.link_rounded));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));

      expect(find.text('Simulador de Deep Links'), findsOneWidget);
      expect(find.text('toktik://movie/dune-2'), findsOneWidget);

      await tester.tap(find.text('toktik://movie/dune-2'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byTooltip('Volver'), findsOneWidget);
      expect(find.text('Dune: Parte Dos'), findsWidgets);

      await tester.tap(find.byTooltip('Volver'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      await tester.tap(find.text('Explorar'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Cartelera TokTik'), findsOneWidget);
      expect(find.textContaining('columnas'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Tablet (1000×800): usa NavigationRail en lugar de NavigationBar',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1000, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const TokTikApp());
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
