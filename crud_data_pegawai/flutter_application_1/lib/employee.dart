import 'package:flutter/material.dart';
import '/employee_model.dart'; // Import model data

class Employee extends StatelessWidget {
  // DUMMY DATA YANG AKAN DITAMPILKAN SEBELUM MELAKUKAN HIT KE API
  // ADAPUN FORMAT DATANYA MENGIKUTI STRUKTUR YANG SUDAH DITETAPKAN PADA EMPLOYEEMODEL
  final List<EmployeeModel> data = [
    EmployeeModel(
      id: "1",
      employeeName: "Deny Hidayatullah",
      employeeSalary: "320800",
      employeeAge: "54",
      profileImage: "",
    ),
    EmployeeModel(
      id: "2",
      employeeName: "ADea cantik",
      employeeSalary: "40000",
      employeeAge: "45",
      profileImage: "",
    ),
    EmployeeModel(
      id: "3",
      employeeName: "Sari Ningsih",
      employeeSalary: "120000",
      employeeAge: "60",
      profileImage: "",
    ),
    EmployeeModel(
      id: "4",
      employeeName: "Dhieka A. Lantana",
      employeeSalary: "28000",
      employeeAge: "37",
      profileImage: "",
    ),
  ];

  Employee({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Karyawan CRUD'),
      ),
      // ADAPUN UNTUK LOOPING DATA PEGAWAI, KITA GUNAKAN LISTVIEW BUILDER
      // KARENA WIDGET INI SUDAH DILENGKAPI DENGAN FITUR SCROLLING
      body: ListView.builder(
        itemCount: data.length, // MENGHITUNG JUMLAH DATA YANG AKAN DITAMPILKAN
        itemBuilder: (context, i) {
          // LOOPING DATA KEMUDIAN TAMPILKAN DATA PEGAWAI BERDASARKAN INDEX
          // YANG DISIMPAN DI DALAM VARIABLE I
          return Card(
            elevation: 8,
            child: ListTile(
              title: Text(
                data[i].employeeName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text('Umur: ${data[i].employeeAge}'),
              trailing: Text("\$${data[i].employeeSalary}"),
            ),
          );
        },
      ),
    );
  }
}