import 'package:flutter/material.dart';
import 'absensi_page.dart';

void main() {
  runApp(const AbsensiApp());
}

class AbsensiApp extends StatelessWidget {
  const AbsensiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Absensi',
      debugShowCheckedModeBanner: false,
      home: const AbsensiPage(),
    );
  }
}
