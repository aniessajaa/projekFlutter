import 'package:flutter/material.dart';
import '/employee.dart'; // Import halaman employee

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Karyawan CRUD',
      home: Employee(), // Mengarahkan ke class Employee
    );
  }
}