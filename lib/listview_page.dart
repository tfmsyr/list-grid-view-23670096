import 'package:flutter/material.dart';

class ListViewPage extends StatelessWidget {
  const ListViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pengiriman = [
      {"tujuan": "Surabaya", "barang": "Semen"},
      {"tujuan": "Malang", "barang": "Baja Ringan"},
      {"tujuan": "Denpasar", "barang": "Keramik"},
      {"tujuan": "Yogyakarta", "barang": "Cat Dinding"},
      {"tujuan": "Semarang", "barang": "Kayu Lapis"},
      {"tujuan": "Bandung", "barang": "Pipa PVC"},
      {"tujuan": "Jakarta", "barang": "Pasir & Batu"},
      {"tujuan": "Probolinggo", "barang": "Kaca"},
      {"tujuan": "Madiun", "barang": "Genteng"},
      {"tujuan": "Solo", "barang": "Triplek"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pengiriman Barang'),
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
        child: ListView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: pengiriman.length,
          itemBuilder: (context, index) {
            final item = pengiriman[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: ListTile(
                leading: const Icon(
                  Icons.local_shipping,
                  color: Colors.blueAccent,
                  size: 36,
                ),
                title: Text(
                  item["tujuan"]!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                subtitle: Text(
                  "Barang: ${item["barang"]}",
                  style: const TextStyle(fontSize: 15),
                ),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Pengiriman ke ${item["tujuan"]} (${item["barang"]})',
                      ),
                      duration: const Duration(seconds: 1),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
