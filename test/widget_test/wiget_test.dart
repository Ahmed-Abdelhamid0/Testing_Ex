import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_testing/screens/widget_test_example.dart';

void main() {
  
testWidgets('test widget', (WidgetTester tester)async{
 await tester.pumpWidget(WidgetTestExample(title: 'R', message: 'M'));

 Finder titleFinder = find.text('R');
 Finder messageFinder = find.text('M');

 expect(titleFinder, findsOneWidget);
 expect(messageFinder, findsOneWidget);

});

}