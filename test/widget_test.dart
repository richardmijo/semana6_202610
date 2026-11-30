import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:semana6_202610/main.dart';

void main() {
  testWidgets('Starter Kit de TokTik arranca correctamente en el Feed',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const TokTikApp());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Interstellar'), findsOneWidget);

    await tester.tap(find.text('Explorar'));
    await tester.pumpAndSettle();

    expect(find.text('Cartelera TokTik'), findsOneWidget);
  });
}
