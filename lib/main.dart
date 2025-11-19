import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:laboratorul_unu/presentation/binding/product_binding.dart';
import 'presentation/pages/shop_home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Shop App',
      debugShowCheckedModeBanner: false,

      initialBinding: ProductBinding(),

      theme: ThemeData(
        primarySwatch: Colors.red,
        fontFamily: 'Metropolis',
      ),
      home: ShopHomePage(),
    );
  }
}
