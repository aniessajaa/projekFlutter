import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    title: "92202075 - Form Input Lanjutan",
    home: BelajarForm(),
  ));
}

class BelajarForm extends StatefulWidget {
  const BelajarForm({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _BelajarFormState createState() => _BelajarFormState();
}

class _BelajarFormState extends State<BelajarForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Arie Gunawan - Form Input"),
      ),
      body: Form(
        key: _formKey,
        child: Container(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Field NIM
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukkan NIM Anda",
                  labelText: "NIM",
                  icon: Icon(Icons.history),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'NIM tidak boleh kosong';
                  }
                  return null;
                },
              ),
              // Field Nama Lengkap
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukkan Nama Lengkap Anda",
                  labelText: "Nama Lengkap",
                  icon: Icon(Icons.people),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  return null;
                },
              ),
              // Field Tempat Lahir
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukkan Tempat Lahir Anda",
                  labelText: "Tempat Lahir",
                  icon: Icon(Icons.home),
                ),
              ),
              // Field Tanggal Lahir
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukkan Tanggal Lahir Anda",
                  labelText: "Tanggal Lahir",
                  icon: Icon(Icons.calendar_month),
                ),
              ),
              // Field Alamat
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukkan Alamat Anda",
                  labelText: "Alamat",
                  icon: Icon(Icons.room),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: ElevatedButton(
                  onPressed: () {
                    // Validasi akan mengembalikan true jika form valid, atau false jika tidak
                    if (_formKey.currentState!.validate()) {
                      // Proses data
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Processing Data')),
                      );
                    }
                  },
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}