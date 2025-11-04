import 'package:flutter/material.dart';

class WisataCard extends StatelessWidget {
  final String nama;
  final VoidCallback onFavorit;

  const WisataCard({super.key, required this.nama, required this.onFavorit});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(nama),
        trailing: IconButton(
          icon: const Icon(Icons.favorite_border),
          onPressed: onFavorit,
        ),
      ),
    );
  }
}
