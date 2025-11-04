import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/connectivity_service.dart';

class DaftarWisataPage extends StatefulWidget {
  final String kota;
  const DaftarWisataPage({super.key, required this.kota});

  @override
  State<DaftarWisataPage> createState() => _DaftarWisataPageState();
}

class _DaftarWisataPageState extends State<DaftarWisataPage> {
  List<Map<String, dynamic>> wisataList = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    bool online = await ConnectivityService.checkConnection();

    if (!online && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            "Tidak ada koneksi internet. Menampilkan data lokal.",
          ),
          backgroundColor: Colors.deepOrangeAccent.shade100,
        ),
      );
    }

    final allData = {
      'Jakarta': ['Monas', 'Dufan', 'Kota Tua'],
      'Bandung': ['Lembang', 'Alun-Alun Bandung', 'Farm House'],
      'Bali': ['Tanah Lot', 'Kuta Beach', 'Ubud'],
      'Yogyakarta': ['Malioboro', 'Candi Prambanan', 'Pantai Parangtritis']
    };

    wisataList = (allData[widget.kota] ?? [])
        .map((w) => {'nama': w, 'favorit': false})
        .toList();

    setState(() {});
  }

  Future<void> _simpanFavorit(String nama) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favorit = prefs.getStringList('favorit') ?? [];
    if (!favorit.contains(nama)) favorit.add(nama);
    await prefs.setStringList('favorit', favorit);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$nama ditambahkan ke Favorit 💖'),
        backgroundColor: Colors.greenAccent.shade200,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f5fd),
      appBar: AppBar(
        backgroundColor: const Color(0xff4a3aff),
        title: Text(
          "Wisata di ${widget.kota}",
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: wisataList.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: ListView.builder(
                itemCount: wisataList.length,
                itemBuilder: (context, index) {
                  final wisata = wisataList[index];
                  return _buildWisataCard(wisata['nama']);
                },
              ),
            ),
    );
  }

  Widget _buildWisataCard(String nama) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        title: Text(
          nama,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xff333333),
          ),
        ),
        subtitle: const Text("Destinasi populer di Indonesia"),
        trailing: IconButton(
          icon: const Icon(Icons.favorite_border, color: Colors.pinkAccent),
          onPressed: () => _simpanFavorit(nama),
        ),
      ),
    );
  }
}
