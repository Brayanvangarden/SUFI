import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sufi/features/products/presentation/widgets/product_form.dart';

void main() {
  Widget buildForm({
    Future<void> Function({
      required String name,
      String? description,
      String? brand,
      DateTime? expirationDate,
      required double currentQuantity,
      required double optimalQuantity,
      required double minimumQuantity,
      required int price,
      required String unit,
    })?
    onSubmit,
    double? initialCurrentQuantity,
    DateTime? initialExpirationDate,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: ProductForm(
            initialName: initialCurrentQuantity == null ? null : 'Arroz',
            initialExpirationDate: initialExpirationDate,
            initialCurrentQuantity: initialCurrentQuantity,
            initialOptimalQuantity: initialCurrentQuantity == null ? null : 5,
            initialMinimumQuantity: initialCurrentQuantity == null ? null : 1,
            initialPrice: initialCurrentQuantity == null ? null : 1000,
            initialUnit: initialCurrentQuantity == null ? null : 'kg',
            onSubmit: onSubmit,
          ),
        ),
      ),
    );
  }

  Future<void> fillValidValues(
    WidgetTester tester, {
    String minimum = '1',
  }) async {
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Arroz');
    await tester.enterText(fields.at(3), '2,5');
    await tester.enterText(fields.at(4), '5.0');
    await tester.enterText(fields.at(5), minimum);
    await tester.enterText(fields.at(6), '1500');
    await tester.enterText(fields.at(7), 'kg');
  }

  testWidgets('muestra errores por cantidades y precio obligatorios', (
    tester,
  ) async {
    await tester.pumpWidget(buildForm());
    await tester.ensureVisible(find.text('Guardar producto'));
    await tester.tap(find.text('Guardar producto'));
    await tester.pump();

    expect(find.text('Ingrese la cantidad actual.'), findsOneWidget);
    expect(find.textContaining('ptima.'), findsOneWidget);
    expect(find.textContaining('nima.'), findsOneWidget);
    expect(find.text('Ingrese el precio.'), findsOneWidget);
  });

  testWidgets('acepta coma y punto decimal y conserva precio entero', (
    tester,
  ) async {
    double? submittedCurrentQuantity;
    double? submittedOptimalQuantity;
    int? submittedPrice;
    await tester.pumpWidget(
      buildForm(
        onSubmit:
            ({
              required name,
              description,
              brand,
              expirationDate,
              required currentQuantity,
              required optimalQuantity,
              required minimumQuantity,
              required price,
              required unit,
            }) async {
              submittedCurrentQuantity = currentQuantity;
              submittedOptimalQuantity = optimalQuantity;
              submittedPrice = price;
            },
      ),
    );
    await fillValidValues(tester);
    await tester.ensureVisible(find.text('Guardar producto'));
    await tester.tap(find.text('Guardar producto'));
    await tester.pump();

    expect(submittedCurrentQuantity, 2.5);
    expect(submittedOptimalQuantity, 5);
    expect(submittedPrice, 1500);
  });

  testWidgets('rechaza una cantidad mÃ­nima mayor que la Ã³ptima', (
    tester,
  ) async {
    await tester.pumpWidget(buildForm());
    await fillValidValues(tester, minimum: '6');
    await tester.ensureVisible(find.text('Guardar producto'));
    await tester.tap(find.text('Guardar producto'));
    await tester.pump();

    expect(find.textContaining('no puede superar'), findsOneWidget);
  });

  testWidgets('rechaza cantidades negativas y precio decimal', (tester) async {
    await tester.pumpWidget(buildForm());
    await fillValidValues(tester);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(3), '-1');
    await tester.enterText(fields.at(6), '12,5');
    await tester.ensureVisible(find.text('Guardar producto'));
    await tester.tap(find.text('Guardar producto'));
    await tester.pump();

    expect(find.text('La cantidad no puede ser negativa.'), findsOneWidget);
    expect(find.textContaining('precio entero'), findsOneWidget);
  });

  testWidgets('bloquea la cantidad actual al editar', (tester) async {
    await tester.pumpWidget(buildForm(initialCurrentQuantity: 2.5));

    final currentQuantityField = tester.widget<TextField>(
      find.byType(TextField).at(3),
    );
    expect(currentQuantityField.readOnly, isTrue);
  });

  testWidgets('permite registrar y quitar la fecha de vencimiento', (
    tester,
  ) async {
    DateTime? submittedExpirationDate;
    await tester.pumpWidget(
      buildForm(
        initialCurrentQuantity: 2.5,
        initialExpirationDate: DateTime(2027, 1, 30),
        onSubmit:
            ({
              required name,
              description,
              brand,
              expirationDate,
              required currentQuantity,
              required optimalQuantity,
              required minimumQuantity,
              required price,
              required unit,
            }) async {
              submittedExpirationDate = expirationDate;
            },
      ),
    );

    expect(find.text('30/01/2027'), findsOneWidget);
    await tester.tap(find.byTooltip('Quitar fecha de vencimiento'));
    await tester.pump();
    expect(find.text('Sin fecha asignada'), findsOneWidget);

    await tester.ensureVisible(find.text('Guardar producto'));
    await tester.tap(find.text('Guardar producto'));
    await tester.pump();

    expect(submittedExpirationDate, isNull);
  });

  testWidgets('asigna la fecha seleccionada en el formulario', (tester) async {
    DateTime? submittedExpirationDate;
    final today = DateTime.now();
    await tester.pumpWidget(
      buildForm(
        onSubmit:
            ({
              required name,
              description,
              brand,
              expirationDate,
              required currentQuantity,
              required optimalQuantity,
              required minimumQuantity,
              required price,
              required unit,
            }) async {
              submittedExpirationDate = expirationDate;
            },
      ),
    );

    await tester.tap(find.byTooltip('Elegir fecha de vencimiento'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await fillValidValues(tester);
    await tester.ensureVisible(find.text('Guardar producto'));
    await tester.tap(find.text('Guardar producto'));
    await tester.pump();

    expect(
      submittedExpirationDate,
      DateTime(today.year, today.month, today.day),
    );
  });
}
