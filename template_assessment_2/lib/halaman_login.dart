import 'package:flutter/material.dart';
import 'halaman_dashboard.dart';

class HalamanLogin extends StatefulWidget {
  @override
  State<HalamanLogin> createState() {
    return _HalamanLoginState();
  }
}

class _HalamanLoginState extends State<HalamanLogin> {
  final TextEditingController namaController = TextEditingController(text: 'Hekall');

  // File: lib/halaman_login.dart

void prosesLogin() {
  // TODO 1: Ambil teks nama kasir dari controller dan hilangkan spasi
  String nama = namaController.text.trim();

  // TODO 2: Cek kondisi jika nama kosong berikan nilai default 'Kasir Bandung'
  if (nama.isEmpty) {
    nama = 'Petugas Bandung';
  }

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) {
        // TODO 4: Kirimkan argumen variabel nama ke parameter namaPengguna
        return HalamanDashboard(namaPengguna: nama);
      },
    ),
  );
}

//kesimpulan: HalamanLogin adalah halaman login yang memiliki TextField untuk memasukkan nama kasir. Ketika tombol login ditekan, prosesLogin() akan dijalankan untuk mengambil nama kasir, memeriksa apakah kosong, dan menavigasi ke HalamanDashboard dengan mengirimkan nama kasir sebagai argumen.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Ecobank'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.delete,
                size: 80,
                color: Colors.indigo,
              ),
              SizedBox(height: 16),
              Text(
                'Selamat Datang',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Ecobank Kota Bandung',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 32),
              TextField(
                controller: namaController,
                decoration: InputDecoration(
                  labelText: 'Nama Petugas / Pengguna',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: prosesLogin,
                icon: Icon(Icons.login),
                label: Text('Masuk ke Dashboard'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
