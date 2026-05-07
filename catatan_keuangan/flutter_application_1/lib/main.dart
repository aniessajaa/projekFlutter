import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "92202075 - Catatan Keuangan Pribadi",
      home: Scaffold(
        // ignore: avoid_unnecessary_containers
        body: Container(
          // MENGGUNAKAN COLUMN KARENA ADA DUA OBJEK YANG INGIN DIPISAHKAN
          // PERTAMA ADALAH HEADER BESERTA SUMMARYNYA DAN YANG KEDUA ADALAH HISTORY
          child: Column(
            children: <Widget>[
              // KITA GUNAKAN STACK UNTUK MENGATUR POSITION HEADER SERTA CONTAINER UNTUK SUMMARY
              Stack(
                children: <Widget>[
                  backgroundHeader(),
                  summaryCash(),
                ],
              ),
              // BAGIAN INI AKAN MENAMPILKAN HISTORY PENGELUARAN
              cardDetail('Makan Siang', 'Beli Makan Di Warung Padang', '15.000', 'out'),
              cardDetail('Bonus', 'Dapat Hibah Penelitian', '30.000.000', 'in'),
              cardDetail('Beli Baju', 'Baju Kemeja Kantor', '250.000', 'out'),
            ],
          ),
        ),
      ),
    );
  }

  Widget cardDetail(title, description, price, type) {
    return Card(
      margin: const EdgeInsets.only(top: 15, left: 15, right: 15),
      elevation: 8,
      child: ListTile(
        leading: Icon(
          type == 'out'
              ? Icons.subdirectory_arrow_left
              : Icons.subdirectory_arrow_right,
          color: type == 'out' ? Colors.redAccent : Colors.lightGreen,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
        trailing: Text(
          "Rp " + price,
          style: TextStyle(
            color: type == 'out' ? Colors.redAccent : Colors.lightGreen,
          ),
        ),
      ),
    );
  }

  Widget summaryCash() {
    return Positioned(
      top: 180,
      left: 20,
      child: Container(
        width: 370,
        height: 140,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 30.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Column(
                children: const <Widget>[
                  Text("Penghasilan"),
                  Divider(),
                  Text(
                    "Rp 30.000.000",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Column(
                children: const <Widget>[
                  Text("Pengeluaran"),
                  Divider(),
                  Text(
                    "Rp 265.000",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget backgroundHeader() {
    return Container(
      height: 300,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.pinkAccent,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 60, left: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const <Widget>[
            Text(
              "Arie Gunawan",
              style: TextStyle(
                  fontSize: 25,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            ),
            Text(
              "081220810",
              style: TextStyle(fontSize: 15, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}