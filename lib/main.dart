import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pages/input_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'GetX Interval Demo',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: InputPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
