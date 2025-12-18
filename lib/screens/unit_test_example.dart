
import 'package:flutter/material.dart';
import 'package:flutter_testing/fetch_product.dart';
import 'package:http/http.dart' as http;

class UnitTestExample extends StatelessWidget {
  const UnitTestExample({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Unit Test',style: TextStyle(
            fontSize: 20,
            color: Colors.white,
          ),),
        ),
      
      body:  Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: FutureBuilder<Product>(
            future: fetchProduct(http.Client()), 
            builder: (context,snapshot){
              if(snapshot.hasData && snapshot.data !=null){
                Product product = snapshot.data!;
          
                return Card(
                  child: ListTile(
                    title: Text(product.title),
                    subtitle: Text('User Id : ${product.id}'),
                    leading: Text(product.category),
                  ),
                );
              }else if (snapshot.hasError){
               return Text('${snapshot.error}');
              }else {
                return CircularProgressIndicator();
              }
            }
            ),
        ),
      )
      
      ),
    );
  }
}