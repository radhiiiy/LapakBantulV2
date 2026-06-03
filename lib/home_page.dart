import 'package:flutter/material.dart';
import 'pbb_page.dart';
import 'layanan_keliling_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// ================= HEADER =================
              Container(
                width: double.infinity,
                height: 150,
                padding: const EdgeInsets.all(35),
                decoration: const BoxDecoration(color: Color(0xFF003F73)),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "LaPak Bantul",
                            style: TextStyle(
                              fontSize: 22,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            "Pusat layanan pajak terpadu",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 80,
                      height: 80,
                      decoration: const BoxDecoration(
                        color: Colors.yellow,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        "assets/images/lapakBantul.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),

              /// ================= GRID MENU =================
              Container(
                transform: Matrix4.translationValues(0, -20, 0),
                padding: const EdgeInsets.all(25),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.2,
                  children: [
                    _menuItem(
                      title: "PBB",
                      image: "assets/images/bphtb.png",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => PbbPage()),
                        );
                      },
                    ),
                    _menuItem(
                      title: "BPHTB",
                      image: "assets/images/bphtb.png",
                      onTap: () {},
                    ),
                    _menuItem(
                      title: "BPHTB",
                      image: "assets/images/bphtb.png",
                      onTap: () {},
                    ),
                    _menuItem(
                      title: "BPHTB",
                      image: "assets/images/bphtb.png",
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              /// ================= LAYANAN KELILING =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF003F73),
                    elevation: 0,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LayananKelilingPage(),
                      ),
                    );
                  },
                  child: Container(
                    height: 80,
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/images/mobil.png",
                          width: 40,
                          height: 40,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Layanan keliling",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Lihat jadwal layanan keliling",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right,
                            color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ),

              /// ================= INFORMASI PAJAK =================
              const SizedBox(height: 24),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(
                      "Informasi Pajak",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF003F73),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  children: [
                    _infoPajakItem(onTap: () {}),
                    Image.asset(
                      "assets/images/info_pajak.png",
                      width: 420,
                      height: 220,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= MENU ITEM (ElevatedButton) =================
  Widget _menuItem({
    required String title,
    required String image,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF2F5FB),
        elevation: 0,
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      onPressed: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, width: 80, height: 80),
          const SizedBox(height: 0),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF003F73),
            ),
          ),
        ],
      ),
    );
  }
}

/// ================= INFO PAJAK (OutlinedButton) =================
Widget _infoPajakItem({
  required VoidCallback onTap,
}) {
  return Padding(
    padding: const EdgeInsets.only(right: 12),
    child: OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: const Color(0xFFF2F5FB),
        side: BorderSide.none,
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      onPressed: onTap,
      child: Container(
        width: 420,
        height: 220,
      ),
    ),
  );
}