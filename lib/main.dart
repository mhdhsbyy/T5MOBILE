import 'package:flutter/material.dart';
import 'package:t5/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Produk",
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> products = [
      "iPhone 17",
      "Laptop Gaming",
      "Airpods",
      "KingFinix pgAdmin",
      "Mejikom"
    ];
    final List<String> images = [
      "ip17.png",
      "laptop.png",
      "airpods.png",
      "kingfinix.png",
      "mejikom.png",
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Produk"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          final image = images[index];
          return ListTile(
            title: Text(product),
            trailing: Icon(Icons.arrow_right_rounded),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    itemTitle: product,
                    imagePath: 'assets/images/' + image
                  ),
                ),
              );
            },
            leading: Image.asset('assets/images/' + image, width: 100, height: 100,),
          );
        },
      ),
    );
  }
}
