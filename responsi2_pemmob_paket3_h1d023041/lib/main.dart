import 'package:flutter/material.dart';
import 'login_page.dart'; // Pastikan file ini nanti dibuat

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Responsi 2 Mobile Paket 3 (NIM)', // Ganti NIM kamu
      theme: ThemeData(
        // WAJIB: Warna Utama Coklat
        primarySwatch: Colors.brown, 
        primaryColor: Colors.brown,
        useMaterial3: false, // Biar tampilan lebih stabil ala Android lama
      ),
      home: const LoginPage(),
    );
  }
}