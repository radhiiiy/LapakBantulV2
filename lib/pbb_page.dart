import 'package:flutter/material.dart';
import 'detail_pbb.dart';

class PbbPage extends StatefulWidget {
  const PbbPage({super.key});

  @override
  State<PbbPage> createState() => _PbbPageState();
}

class _PbbPageState extends State<PbbPage> {
  final TextEditingController nopController = TextEditingController();

  bool showData = false;

  final List<Map<String, dynamic>> pbbList = [
    {
      "nama": "AHMAD NABIL BAHROIN\nROGER SUMATRA",
      'tahun': '2023',
      'nop': '34.02.120.001.123-4567.0',
      'njopBangunan': 0,
      'alamat': 'Kab Bantul, Kec Sewon',
      'nominal': 250000,
      'denda': 15000,
      'luasBumi': 120,
      'luasBangunan': 90,
      'status': true,
    },
    {
      "nama": "NAMA NAMA NAMA\nROGER SUMATRA",
      'tahun': '2022',
      'nop': '34.02.120.001.123-4567.0',
      'njopBangunan': 100000,
      'alamat': 'Kab Bantul, Kec Sewon',
      'nominal': 230000,
      'denda': 10000,
      'luasBumi': 120,
      'luasBangunan': 85,
      'status': false,
    },
  ];

  List<Map<String, dynamic>> hasilPencarian = [];

  String formatRupiah(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );
  }

  void cekNOP() {
    String inputNOP = nopController.text;

    List<Map<String, dynamic>> hasil = pbbList.where((data) {
      return data["nop"].toString().contains(inputNOP);
    }).toList();

    setState(() {
      hasilPencarian = hasil;
      showData = hasil.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

    
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "PBB",
          style: TextStyle(color: Colors.black),
        ),
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// SEARCH
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue.shade900),
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: TextField(
                controller: nopController,
                onChanged: (value) => cekNOP(),
                decoration: const InputDecoration(
                  icon: Icon(Icons.search),
                  hintText: "Masukkan Nomor NOP",
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// DATA
            if (showData)
              Expanded(
                child: ListView.builder(
                  itemCount: hasilPencarian.length,
                  itemBuilder: (context, index) {
                    final item = hasilPencarian[index];

                    return Padding(
  padding: const EdgeInsets.only(bottom: 16),
  child: Stack(
    children: [
      
      Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "SPPT ${item['tahun']}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  const Icon(Icons.location_on_outlined,
                      size: 18, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(item['alamat']),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  const Icon(Icons.attach_money, size: 18),
                  const SizedBox(width: 8),
                  const Text("NJOP"),
                  const Spacer(),
                  Text(
                    formatRupiah(item['nominal']),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            DetailPbbPage(data: item),
                      ),
                    );
                  },
                  child: const Text("Lihat Detail"),
                ),
              ),
            ],
          ),
        ),
      ),

      /// STATUS
      Positioned(
        right: 0,
        top: 0,
        child: Container(
          padding: const EdgeInsets.symmetric(
              horizontal: 30, vertical: 4),
          decoration: BoxDecoration(
            color: item['status']
                ? Colors.green
                : Colors.red,
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
          ),
          child: Text(
            item['status'] ? "Lunas" : "Belum",
            style: const TextStyle(
              color: Colors.white,
            ),
          ),
        ),
      ),
    ],
  ),
);
                  },
                ),
              )
            else
              const Expanded(
                child: Center(
                  child: Text("Masukkan NOP"),
                ),
              ),
          ],
        ),
      ),
    );
  }
}