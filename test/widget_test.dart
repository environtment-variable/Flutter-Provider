import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toko_pak/cart_model.dart';
import 'package:toko_pak/main.dart';

void main() {
  testWidgets('Menyimpan dan menampilkan nama pengguna dari SharedPreferences',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CartModel(),
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Toko'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Rizky');
    await tester.tap(find.widgetWithText(FilledButton, 'Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Halo, Rizky!'), findsOneWidget);
  });
}