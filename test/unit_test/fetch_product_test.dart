

import 'package:flutter_testing/fetch_product.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:test/test.dart';

import 'fetch_product_test.mocks.dart';

@GenerateMocks([http.Client])
void main (){
test('return an album if http call success', () async{
  MockClient mockClient =MockClient();

  when(mockClient.get(Uri.parse('https://fakestoreapi.com/products/1'),),).thenAnswer((_) async{
    return http.Response('{"id": 1 , "title": Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops , "category": men\'s clothing }', 200);
  }
  );

  expect(await fetchProduct(mockClient), isA<Product>());
});
}