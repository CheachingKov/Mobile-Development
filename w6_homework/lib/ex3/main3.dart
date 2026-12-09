import 'package:flutter/material.dart';

const String dartImage = 'assets/ex3/dart.png';
const String flutterImage = 'assets/ex3/flutter.png';
const String firebaseImage = 'assets/ex3/firebase.png';

void main(){
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Products"),
        ),
        body: Container(
          color: Colors.blue,
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [

              ],
            )
          ),
        ), 
      ),
    ),
  );

}

enum Product {
  dart("Dart", "the best object language", dartImage),
  flutter("Flutter", "the best mobile widest library", flutterImage),
  firebase("Firebase", "the best cloud database", firebaseImage);

  final String title;
  final String description;
  final String image;

  const Product(this.title, this.description,  this.image);
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(10),
      ),
    );
  }
}