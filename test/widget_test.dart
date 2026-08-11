// Prueba básica: la pantalla de inicio muestra los 10 ejercicios.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ejercicios_flutter/main.dart';

void main() {
  testWidgets('El menú muestra los ejercicios', (WidgetTester tester) async {
    await tester.pumpWidget(const EjerciciosApp());

    expect(find.text('Ejercicios Flutter'), findsOneWidget);
    expect(find.text('Tarjeta de presentación'), findsOneWidget);
    expect(find.byType(ListTile), findsWidgets);
  });

  testWidgets('El contador de personas suma y no baja de cero',
      (WidgetTester tester) async {
    await tester.pumpWidget(const EjerciciosApp());

    await tester.tap(find.text('Contador de personas'));
    await tester.pumpAndSettle();

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.text('Agregar'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Restar'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);

    // El botón de restar queda deshabilitado en cero.
    await tester.tap(find.text('Restar'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
  });
}
