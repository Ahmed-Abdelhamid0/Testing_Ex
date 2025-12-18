import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_testing/screens/integration_test_example.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Login Screen integration test', (WidgetTester tester) async {
    await tester.pumpWidget( IntegrationTestExample());

    await tester.enterText(find.byKey(Key('usernameField')), 'testuser');
    
    await tester.enterText(find.byKey(Key('passwordField')), 'testpass');

    await tester.tap(find.byKey(Key('loginButton')));
    await tester.pumpAndSettle();

    expect(find.text('Login Successful!'), findsOneWidget);
  });
}