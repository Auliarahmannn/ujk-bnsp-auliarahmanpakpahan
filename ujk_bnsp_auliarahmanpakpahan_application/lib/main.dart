import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'pages/pilih_kota_page.dart';

void main() {
  runApp(const InfoWisataApp());
}

class InfoWisataApp extends StatefulWidget {
  const InfoWisataApp({super.key});

  @override
  State<InfoWisataApp> createState() => _InfoWisataAppState();
}

class _InfoWisataAppState extends State<InfoWisataApp> {
  double _x = 0;
  Color _bgColor = Colors.white;

  @override
  void initState() {
    super.initState();
    accelerometerEvents.listen((event) {
      setState(() {
        _x = event.x;
        if (_x > 2) {
          _bgColor = Colors.lightBlue.shade100;
        } else if (_x < -2) {
          _bgColor = Colors.orange.shade100;
        } else {
          _bgColor = Colors.white;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Info Wisata',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        backgroundColor: _bgColor,
        appBar: AppBar(title: const Text("Pilih Kota")),
        body: const PilihKotaPage(),
      ),
    );
  }
}
