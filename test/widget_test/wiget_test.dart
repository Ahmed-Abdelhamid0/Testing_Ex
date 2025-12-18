import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_testing/screens/widget_test_example.dart';

void main() {
  testWidgets('Login Screen contains username and password fields', (WidgetTester tester) async {

    await tester.pumpWidget(MaterialApp(home: WidgetTestExample()));

    expect(find.byType(TextField), findsNWidgets(2)); 
    expect(find.byType(ElevatedButton), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
  });

  testWidgets('Tapping the Login button works', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: WidgetTestExample()));

    final buttonFinder = find.byType(ElevatedButton);
    expect(buttonFinder, findsOneWidget);

    await tester.tap(buttonFinder);
    await tester.pump(); 

   
  });

  testWidgets('Username input works', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: WidgetTestExample()));

    await tester.enterText(find.byType(TextField).first, 'testuser');
    expect(find.byType(TextField).first, findsOneWidget);
    
    expect(find.byType(TextField).first, findsOneWidget);
    expect((tester.widget<TextField>(find.byType(TextField).first).controller?.text), 'testuser');
  });

  testWidgets('Password input works', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: WidgetTestExample()));

    await tester.enterText(find.byType(TextField).last, 'testpass');

    expect(find.byType(TextField).last, findsOneWidget);
    expect((tester.widget<TextField>(find.byType(TextField).last).controller?.text), 'testpass');
  });
}