import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_testing/screens/integration_test_example.dart';

import 'test_utils.dart';

void main() {
 group('App Test', (){
testWidgets('success login', (tester)async{

await tester.pumpWidget(IntegrationTestExample());
await login(tester, 'ahmed@gmail.com', '12345');
expect(find.byType(SuccessScreen), findsOneWidget);
});


 });
}