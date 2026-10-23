import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:project/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  group('bla', () {
    testWidgets('Teste todo', (tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));


      await tester.enterText(find.byType(TextField), 'Germany');
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.enterText(find.byType(TextField), '');
      await tester.pumpAndSettle();

      await tester.tap(find.text('France vs Germany'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.tap(find.text('Select Seats'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.tap(find.text('A3'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.tap(find.text('VIP3'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.tap(find.text('B2'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.tap(find.text('B1'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.tap(find.text('C2'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.tap(find.text('A2'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.tap(find.text('D2'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.tap(find.text('D3'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.tap(find.text('VIP3'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));

      await tester.tap(find.text('Confirm Seats'));
      await tester.pumpAndSettle();
      await Future.delayed(Duration(seconds: 5));
    });
  });
}
