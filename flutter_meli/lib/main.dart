import 'package:flutter/material.dart';
import 'view/product_list_page.dart';

void main() {
  runApp(MaterialApp(
    home: ProductListPage(),
    theme: ThemeData(
      primarySwatch: Colors.yellow, 
      hintColor: Colors.grey,
    ), 
    debugShowCheckedModeBanner: false,
  ));
}