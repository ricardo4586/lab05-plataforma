// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab_05/main.dart';

void main() {
  testWidgets('Test de Interacción con Productos', (WidgetTester tester) async {
    // Construye la app y dispara un frame.
    await tester.pumpWidget(MaterialApp(home: ProductoPage()));

    // Verifica que el total inicial es $0.00
    expect(find.text('TOTAL: \$0.00'), findsOneWidget);

    // Toca el ícono '+' para agregar un producto
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle(); // Espera a que el modal se abra

    // Rellena los campos para un nuevo producto
    await tester.enterText(find.byType(TextField).at(0), 'chicle');
    await tester.enterText(find.byType(TextField).at(1), '0.10');
    await tester.enterText(find.byType(TextField).at(2), '5');

    // Toca el botón 'Guardar'
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle(); // Espera a que el modal se cierre y la lista se actualice

    // Verifica que el producto 'chicle' y el nuevo total estén en la pantalla
    expect(find.text('chicle'), findsOneWidget);
    expect(find.text('TOTAL: \$0.50'), findsOneWidget);

    // Toca el ícono de eliminar
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle(); // Espera a que se muestre la alerta de confirmación

    // Verifica que la alerta de confirmación se muestra
    expect(find.text('Confirmar eliminación'), findsOneWidget);
    expect(find.text('chicle'), findsOneWidget); // El nombre del producto en la alerta

    // Toca el botón 'Eliminar' de la alerta
    await tester.tap(find.text('Eliminar'));
    await tester.pumpAndSettle(); // Espera a que el modal se cierre y la lista se actualice

    // Verifica que el producto ya no esté y el total vuelva a ser $0.00
    expect(find.text('chicle'), findsNothing);
    expect(find.text('TOTAL: \$0.00'), findsOneWidget);
  });
}