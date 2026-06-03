import 'package:flutter/material.dart';

class LayananKelilingPage extends StatefulWidget {
  const LayananKelilingPage({super.key});

  @override
  State<LayananKelilingPage> createState() => _LayananKelilingPageState();
}

class _LayananKelilingPageState extends State<LayananKelilingPage> {
  int selectedIndex = 0;

  final List<String> dates = ["21/01/2024", "25/01/2024", "28/01/2024", "30/01/2024"];

  final Map<String, List<Map<String, String>>> dataMobil = {
    "21/01/2024": [
      {"title": "Mobil 01", "lokasi": "Mangir Lor & Sendangsari", "jam": "08:00 - 12:00"},
      {"title": "Mobil 02", "lokasi": "Bantul Kota", "jam": "13:00 - 17:00"},
    ],
    "25/01/2024": [
      {"title": "Mobil 03", "lokasi": "Kasihan", "jam": "09:00 - 15:00"},
    ],
    "28/01/2024": [
      {"title": "Mobil 04", "lokasi": "Sewon", "jam": "10:00 - 14:00"},
      {"title": "Mobil 05", "lokasi": "Jetis", "jam": "15:00 - 18:00"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    final selectedDate = dates[selectedIndex];
    final mobilHariIni = dataMobil[selectedDate] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              color: Colors.white,
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context); // atau pushAndRemoveUntil
                    },
                    child: const Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        "Layanan Keliling",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                ],
              ),
            ),

            /// ================= TANGGAL =================
            const SizedBox(height: 16),
            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: dates.length,
                itemBuilder: (context, index) {
                  final isActive = index == selectedIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: isActive
                            ? const Color(0xFF003F73)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isActive
                              ? const Color(0xFF003F73)
                              : Colors.grey.shade300,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.calendar_month,
                            size: 18,
                            color: isActive ? Colors.yellow : Colors.grey,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            dates[index],
                            style: TextStyle(
                              color: isActive ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            /// ================= LIST MOBIL DINAMIS =================
            Expanded(
              child: mobilHariIni.isEmpty
                  ? const Center(
                      child: Text(
                        "Tidak ada jadwal.",
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: mobilHariIni.length,
                      itemBuilder: (context, index) {
                        final mobil = mobilHariIni[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: MobilCard(
                            title: mobil["title"]!,
                            lokasi: mobil["lokasi"]!,
                            jam: mobil["jam"]!,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ================= MOBIL CARD =================
class MobilCard extends StatelessWidget {
  final String title;
  final String lokasi;
  final String jam;

  const MobilCard({
    super.key, 
    required this.title, 
    required this.lokasi,
    required this.jam,
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.06),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10,),

              Text(title, style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E3440),
              ),),

              const SizedBox(height: 14,),

              Row(
                children: [
                  const Icon(Icons.location_on_outlined, size: 20, color: Color.fromARGB(255, 33, 35, 37),),
                  const SizedBox(width: 8,),
                  Expanded(
                    child: Text(
                      lokasi,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF003F73),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(jam, style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),),
            ),
          ),
        ],
      ),
    );
  }
}
