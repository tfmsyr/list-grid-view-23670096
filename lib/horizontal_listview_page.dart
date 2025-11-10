import 'package:flutter/material.dart';

class HorizontalListViewPage extends StatelessWidget {
  const HorizontalListViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> supirList = [
      {"nama": "Supir Andi", "warna": Colors.blueAccent},
      {"nama": "Supir Budi", "warna": Colors.green},
      {"nama": "Supir Candra", "warna": Colors.orange},
      {"nama": "Supir Dedi", "warna": Colors.redAccent},
      {"nama": "Supir Eko", "warna": Colors.purple},
      {"nama": "Supir Faisal", "warna": Colors.teal},
      {"nama": "Supir Guntur", "warna": Colors.indigo},
      {"nama": "Supir Hasan", "warna": Colors.brown},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Supir'),
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Container(
        margin: const EdgeInsets.symmetric(vertical: 20),
        height: 180,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: supirList.length,
          itemBuilder: (context, index) {
            final supir = supirList[index];
            return GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${supir["nama"]} dipilih'),
                    duration: const Duration(milliseconds: 900),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 10),
                width: 140,
                decoration: BoxDecoration(
                  color: supir["warna"],
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.local_shipping,
                        color: Colors.white, size: 50),
                    const SizedBox(height: 10),
                    Text(
                      supir["nama"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
