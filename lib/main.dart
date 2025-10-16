import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shipping_address/module/address/binding/address_binding.dart';
import 'module/address/views/address_list_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Shipping Address App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      initialBinding: AddressBinding(),
      home: const AddressListPage(),
    );
  }
}

