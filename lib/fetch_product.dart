import 'dart:convert';

import'package:http/http.dart' as http;

Future<Product> fetchProduct(http.Client client) async{
final response = await client.get(Uri.parse('https://fakestoreapi.com/products/1'));

if(response.statusCode==200){
  return Product.fromJson(jsonDecode(response.body)as Map<String,dynamic>);
}else{
  throw Exception('Failed to Load Product');
}

}

class Product{
  final int id;
  final String title;
  final String category;

  const Product({required this.category,required this.id,required this.title});

  factory Product.fromJson(Map<String , dynamic> json){
    return Product(
      category: json['category'] as String, 
      id: json['id'] as int, 
      title: json['title']as String);
  }
}