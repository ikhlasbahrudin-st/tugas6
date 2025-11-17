import 'package:flutter/material.dart';
import 'detail_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pertemuan 6',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      "name": "Laptop Lenovo Thinkpad",
      "category": "Elektronik",
      "price": "8.500.000",
      "image": "assets/produk1.jpeg",
    },
    {
      "name": "Smartphone Samsung A54",
      "category": "Elektronik",
      "price": "4.200.000",
      "image": "assets/produk2.jpeg",
    },
    {
      "name": "Headset JBL Bass",
      "category": "Aksesoris",
      "price": "550.000",
      "image": "assets/produk3.jpeg",
    },
    {
      "name": "Keyboard Mechanical RGB",
      "category": "Aksesoris",
      "price": "750.000",
      "image": "assets/produk4.jpeg",
    },
    {
      "name": "Mouse Logitech G102",
      "category": "Aksesoris",
      "price": "350.000",
      "image": "assets/produk5.jpeg",
    },
    {
      "name": "Kamera Canon EOS M100",
      "category": "Elektronik",
      "price": "6.800.000",
      "image": "assets/produk6.jpeg",
    },
    {
      "name": "Jam Tangan Casio",
      "category": "Fashion",
      "price": "420.000",
      "image": "assets/produk7.jpeg",
    },
    {
      "name": "Tas Ransel Eiger",
      "category": "Fashion",
      "price": "760.000",
      "image": "assets/produk8.jpeg",
    },
    {
      "name": "Sepatu Sneakers Nike",
      "category": "Fashion",
      "price": "1.200.000",
      "image": "assets/produk9.jpeg",
    },
    {
      "name": "Powerbank 20.000mAh",
      "category": "Elektronik",
      "price": "250.000",
      "image": "assets/produk10.jpeg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pertemuan 6 – List Produk"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.purple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            margin: EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  products[index]["image"],
                  width: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                products[index]["name"],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                "${products[index]['category']} • Rp ${products[index]['price']}",
              ),
              trailing: Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      name: products[index]["name"],
                      category: products[index]["category"],
                      price: products[index]["price"],
                      image: products[index]["image"],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
