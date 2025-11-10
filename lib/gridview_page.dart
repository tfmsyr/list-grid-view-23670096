import 'package:flutter/material.dart';

class GridViewPage extends StatelessWidget {
  const GridViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> trukList = [
      {
        "nama": "Truk A",
        "warna1": Colors.blueAccent,
        "warna2": Colors.lightBlue
      },
      {"nama": "Truk B", "warna1": Colors.green, "warna2": Colors.lightGreen},
      {"nama": "Truk C", "warna1": Colors.orange, "warna2": Colors.deepOrange},
      {"nama": "Truk D", "warna1": Colors.redAccent, "warna2": Colors.red},
      {"nama": "Truk E", "warna1": Colors.purple, "warna2": Colors.deepPurple},
      {"nama": "Truk F", "warna1": Colors.teal, "warna2": Colors.cyan},
      {"nama": "Truk G", "warna1": Colors.indigo, "warna2": Colors.blue},
      {"nama": "Truk H", "warna1": Colors.pink, "warna2": Colors.pinkAccent},
      {"nama": "Truk I", "warna1": Colors.brown, "warna2": Colors.orangeAccent},
      {"nama": "Truk J", "warna1": Colors.amber, "warna2": Colors.yellow},
      {"nama": "Truk K", "warna1": Colors.cyan, "warna2": Colors.teal},
      {"nama": "Truk L", "warna1": Colors.lime, "warna2": Colors.greenAccent},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Truk'),
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFe3f2fd), Color(0xFFbbdefb)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: GridView.builder(
            itemCount: trukList.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Dua kolom agar tampil besar dan proporsional
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              final truk = trukList[index];

              return GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${truk["nama"]} dipilih'),
                      duration: const Duration(milliseconds: 900),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [truk["warna1"], truk["warna2"]],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(2, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.local_shipping,
                        color: Colors.white,
                        size: 50,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        truk["nama"],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
