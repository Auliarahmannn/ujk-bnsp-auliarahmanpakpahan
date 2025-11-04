import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'daftar_wisata_page.dart';
import 'favorit_page.dart';

class PilihKotaPage extends StatefulWidget {
  const PilihKotaPage({super.key});

  @override
  State<PilihKotaPage> createState() => _PilihKotaPageState();
}

class _PilihKotaPageState extends State<PilihKotaPage> {
  final List<String> kotaList = ['Jakarta', 'Bandung', 'Bali', 'Yogyakarta'];
  String? selectedKota;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f5fd),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Info Wisata Indonesia 🌴",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff4a3aff),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Temukan destinasi menarik berdasarkan kota pilihanmu.",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 40),

              // Dropdown pilih kota
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: DropdownButton<String>(
                  isExpanded: true,
                  hint: const Text("Pilih Kota"),
                  value: selectedKota,
                  underline: const SizedBox(),
                  items: kotaList
                      .map((k) =>
                          DropdownMenuItem(value: k, child: Text(k)))
                      .toList(),
                  onChanged: (value) {
                    setState(() => selectedKota = value);
                  },
                ),
              ),

              const SizedBox(height: 30),

              // Tombol navigasi
              Center(
                child: Column(
                  children: [
                    ElevatedButton.icon(
                      onPressed: selectedKota == null
                          ? null
                          : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DaftarWisataPage(kota: selectedKota!),
                                ),
                              );
                            },
                      icon: const Icon(Icons.location_city),
                      label: const Text("Lihat Daftar Wisata"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff4a3aff),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 4,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const FavoritPage()),
                        );
                      },
                      icon: const Icon(Icons.favorite),
                      label: const Text("Lihat Favorit"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent.shade100,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final info = DeviceInfoPlugin();
                        final android = await info.androidInfo;
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                            title: const Text(
                              "Info Perangkat 📱",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            content: Text(
                                "Perangkat: ${android.model}\nVersi OS: ${android.version.release}"),
                          ),
                        );
                      },
                      icon: const Icon(Icons.info_outline),
                      label: const Text("Lihat Info Perangkat"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurpleAccent.shade100,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
