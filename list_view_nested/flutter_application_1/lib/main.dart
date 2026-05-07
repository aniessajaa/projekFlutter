import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    // menghilangkan label debug di kanan atas
    debugShowCheckedModeBanner: false,
    title: "92202075 - List View Nested",
    home: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // membuat title app bar berada di tengah atas
        title: const Center(child: Text("Arie Gunawan - List View Nested")),
      ),
      // bungkus semua widget di dalam listview terlebih dahulu
      // widget di dalam listview seperti padding, singlechildscrollview, dan listview
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 20, left: 15),
            child: Text("Headline News"),
          ),
          // SingleChildScrollView berfungsi untuk membuat widget dapat di-scroll
          // fungsinya hampir sama dengan listview
          SingleChildScrollView(
            // untuk mengubah arah scroll menjadi ke kanan
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 15, left: 15),
                  child: Container(
                    width: 200,
                    height: 150,
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: NetworkImage(
                          "https://cdn.pixabay.com/photo/2016/10/19/08/57/mountains-1752433_340.jpg",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 15, left: 15),
                  child: Container(
                    width: 200,
                    height: 150,
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: NetworkImage(
                          "https://cdn.pixabay.com/photo/2016/08/27/14/38/mountains-1624284_340.jpg",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 15, left: 15),
            child: Text("List All News"),
          ),
          // membuat listview di dalam listview
          // perhatikan beberapa properti di dalamnya untuk menghindari error
          ListView(
            // jika tidak menyetel properti shrinkWrap, ListView akan sebesar induknya
            // jika menyetelnya ke true, maka besarnya akan menyesuaikan dengan ukuran konten di dalamnya
            shrinkWrap: true,
            // membuat widget tidak dapat di-scroll sendiri
            // scrolling mengikuti parent
            physics: const NeverScrollableScrollPhysics(),
            children: [
              ListTile(
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: const BoxDecoration(
                    color: Colors.grey,
                    image: DecorationImage(
                      image: NetworkImage(
                        "https://cdn.pixabay.com/photo/2016/11/23/18/29/cloudy-1854241_340.jpg",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                title: const Text("judul pertama"),
                subtitle: const Text("deskripsi pertama"),
                trailing: const Icon(Icons.bookmark),
              ),
              ListTile(
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: const BoxDecoration(
                    color: Colors.grey,
                    image: DecorationImage(
                      image: NetworkImage(
                        "https://cdn.pixabay.com/photo/2016/11/23/18/29/cloudy-1854241_340.jpg",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                title: const Text("judul kedua"),
                subtitle: const Text("deskripsi kedua"),
                trailing: const Icon(Icons.bookmark),
              ),
            ],
          ),
        ],
      ),
    );
  }
}