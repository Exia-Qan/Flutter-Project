import 'package:campusone/layouts/main_layout.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const CampusOneApp());
}

class CampusOneApp extends StatelessWidget {
  const CampusOneApp({super.key});


  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainLayout(),

    );
  }
}
