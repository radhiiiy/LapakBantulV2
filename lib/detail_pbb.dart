import 'package:flutter/material.dart';

class DetailPbbPage extends StatelessWidget {
  final Map<String, dynamic> data;

  const DetailPbbPage({super.key, required this.data});

  String formatRupiah(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// NOP
            Text(
              "No. NOP ${data['nop']}",
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),

            const SizedBox(height: 10),

            /// NAMA
            Text(
              data['nama'],
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF374151),
              ),
            ),

            const SizedBox(height: 10),

            /// ALAMAT
            Text(
              "Alamat Lengkap WP : ${data['alamat']}",
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),

            const SizedBox(height: 20),

            /// DETAIL DATA
            _item("Lokasi", data['alamat']),
            _item("Denda", "Rp ${formatRupiah(data['denda'])}"),
            _item("NJOP Bumi", "Rp ${formatRupiah(data['nominal'])}"),
            _item("NJOP Bangunan", "Rp ${formatRupiah(data['njopBangunan'])}"),
            _item("Luas Bumi", "${data['luasBumi']} m²"),
            _item("Luas Bangunan", "${data['luasBangunan']} m²"),

            const SizedBox(height: 10),

            /// STATUS
            const Text("Status", style: TextStyle(color: Colors.grey)),

            Container(
              margin: const EdgeInsets.only(top: 6),
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: data['status'] ? Colors.green : Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                data['status'] ? "Sudah Lunas" : "Belum Lunas",
                style: const TextStyle(color: Colors.white),
              ),
            ),

            const Spacer(),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF003F73),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {},
              child: const Text(
                "Bayar Pajak",
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 10),


            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  "Kembali",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 helper biar rapi
  Widget _item(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        Text(title, style: const TextStyle(color: Colors.grey)),
        Text(value),
      ],
    );
  }
}