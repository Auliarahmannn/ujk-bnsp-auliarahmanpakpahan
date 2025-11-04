import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritPage extends StatefulWidget {
  const FavoritPage({super.key});

  @override
  State<FavoritPage> createState() => _FavoritPageState();
}

class _FavoritPageState extends State<FavoritPage> {
  List<String> favorit = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorit();
  }

  // 🔹 Ambil daftar favorit dari SharedPreferences
  Future<void> _loadFavorit() async {
    final prefs = await SharedPreferences.getInstance();
    await Future.delayed(const Duration(milliseconds: 300)); // efek loading
    setState(() {
      favorit = prefs.getStringList('favorit') ?? [];
      isLoading = false;
    });
  }

  // 🔹 Hapus salah satu item favorit
  Future<void> _hapusFavorit(String nama) async {
    final prefs = await SharedPreferences.getInstance();
    favorit.remove(nama);
    await prefs.setStringList('favorit', favorit);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$nama dihapus dari Favorit 🗑️'),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );

    _loadFavorit();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f5fd),
      appBar: AppBar(
        backgroundColor: const Color(0xff4a3aff),
        title: const Text(
          "Daftar Favorit 💖",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : favorit.isEmpty
              ? const Center(
                  child: Text(
                    "Belum ada wisata favorit",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadFavorit,
                  color: const Color(0xff4a3aff),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: favorit.length,
                    itemBuilder: (context, index) {
                      final nama = favorit[index];
                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          title: Text(
                            nama,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                              color: Color(0xff333333),
                            ),
                          ),
                          subtitle: const Text("Favorit kamu ❤️"),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline,
                                color: Colors.redAccent),
                            onPressed: () => _hapusFavorit(nama),
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
