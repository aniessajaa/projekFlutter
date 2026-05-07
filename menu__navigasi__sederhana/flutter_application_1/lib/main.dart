import 'package:flutter/material.dart';

void main() => runApp(MyApp());

// ignore: use_key_in_widget_constructors
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '92202075 - Menu Navigasi',
      home: HomePage(),
      // Definisi rute navigasi antar halaman
      routes: {
        '/about': (context) => AboutPage(),
        '/contact': (context) => ContactPage(),
        '/gallery': (context) => GalleryPage(),
      },
    );
  }
}

// ignore: use_key_in_widget_constructors
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Arie Gunawan - Menu Navigasi'),
      ),
      // Widget Drawer untuk menu samping
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            // Menu Beranda
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Beranda'),
              onTap: () {
                Navigator.pop(context); // Menutup drawer
              },
            ),
            // Menu Tentang Kami
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Tentang Kami'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/about');
              },
            ),
            // Menu Hubungi Kami
            ListTile(
              leading: const Icon(Icons.contact_phone),
              title: const Text('Hubungi Kami'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/contact');
              },
            ),
            // Menu Galeri
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text('Galeri'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/gallery');
              },
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text('Ini adalah halaman Beranda'),
      ),
    );
  }
}

// Halaman-halaman tujuan navigasi
// ignore: use_key_in_widget_constructors
class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Kami')),
      body: const Center(child: Text('Ini adalah halaman Tentang Kami')),
    );
  }
}

// ignore: use_key_in_widget_constructors
class ContactPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hubungi Kami')),
      body: const Center(child: Text('Ini adalah halaman Hubungi Kami')),
    );
  }
}

// ignore: use_key_in_widget_constructors
class GalleryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Galeri')),
      body: const Center(child: Text('Ini adalah halaman Galeri')),
    );
  }
}