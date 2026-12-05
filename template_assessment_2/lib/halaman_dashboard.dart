import 'package:flutter/material.dart';
import 'models/item_penjualan.dart';
import 'tabs/tab_tarif.dart';
import 'tabs/tab_setoran.dart';
import 'tabs/tab_beranda.dart';
import 'halaman_detail_item.dart';
import 'halaman_login.dart';

class HalamanDashboard extends StatefulWidget {
  final String namaPengguna;

  HalamanDashboard({required this.namaPengguna});

  @override
  State<HalamanDashboard> createState() {
    return _HalamanDashboardState();
  }
}

class _HalamanDashboardState extends State<HalamanDashboard> {
  int indexNavigasi = 0;
  List<String> riwayatTransaksi = [];

  final List<ItemPenjualan> daftarItem = [
    ItemPenjualan(
      nama: 'Sampah Plastik',
      kategori: 'Plastik',
      harga: 4000,
      stok: 12,
      deskripsi: 'Harga sampah kategori plastik',
      foto: 'assets/images/ijin_kompe.jpeg',
    ),
    ItemPenjualan(
      nama: 'Sampah Kertas',
      kategori: 'Kertas',
      harga: 2500,
      stok: 25,
      deskripsi: 'Harga sampah kategori kertas',
      foto: 'assets/images/sunda.jpeg',
    ),
    ItemPenjualan(
      nama: 'Sampah Kaleng',
      kategori: 'Kaleng',
      harga: 6000,
      stok: 8,
      deskripsi: 'Harga Sampah Kategori Kaleng',
      foto: 'assets/images/adobe.jpeg',
    ),
    ItemPenjualan(
      nama: 'Sampah Basah',
      kategori: 'Basah',
      harga: 10000,
      stok: 5,
      deskripsi: 'Harga Sampah Kategori Basah',
      foto: 'assets/images/damn.jpeg',
    ),
    ItemPenjualan(
      nama: 'Sampah Kering',
      kategori: 'Kering',
      harga: 8000,
      stok: 10,
      deskripsi: 'Harga Sampah Kategori Kering',
      foto: 'assets/images/ngedit_terus.jpeg',
    ),
  ];

  Future<dynamic> navigasiKeDetail(ItemPenjualan item) {
    // TODO 8: Jalankan navigasi tumpukan dengan Navigator.push
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          // TODO 9: Suntikkan objek item ke constructor HalamanDetailItem
          return HalamanDetailItem(item: item);
        }
      )
    );
  }

  //kesimpulan: Kode ini mendefinisikan halaman dashboard yang menampilkan daftar item penjualan dalam bentuk grid. Halaman ini memiliki tiga tab: Katalog, Riwayat, dan Profil. Setiap tab menampilkan konten yang sesuai, dan pengguna dapat menavigasi ke halaman detail item dengan mengetuk kartu produk.

  void tangkapHasilTransaksi(ItemPenjualan item) async {
    final hasil = await navigasiKeDetail(item);

    if (hasil != null) {
      setState(() {
        riwayatTransaksi.insert(0, hasil.toString());
      });
    }
    
  }
  //kesimpulan: Fungsi tangkapHasilTransaksi digunakan untuk menangkap hasil transaksi dari halaman detail item. Ketika pengguna menavigasi ke halaman detail dan melakukan penjualan, hasil transaksi akan dikembalikan ke halaman dashboard. Jika hasil transaksi tidak null, maka akan ditambahkan ke daftar riwayat transaksi dan diperbarui di UI.

  void logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) {
          return HalamanLogin();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> halamanTab = [
      TabKatalog(
        daftarItem: daftarItem,
        onPilihItem: tangkapHasilTransaksi,
      ),
      TabRiwayat(
        riwayatTransaksi: riwayatTransaksi,
      ),
      TabProfil(
        namaPengguna: widget.namaPengguna,
        jumlahProduk: daftarItem.length,
        totalTransaksi: riwayatTransaksi.length,
        onLogout: logout,
      ),
    ];

    List<String> judulTab = [
      'Bandung EcoBank',
      'Setoran',
      'Profil',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(judulTab[indexNavigasi]),
      ),
      body: halamanTab[indexNavigasi],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indexNavigasi,
        onTap: (index) {
          setState(() {
            indexNavigasi = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Tarif',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.money),
            label: 'Setoran',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
        ],
      ),
    );
  }
}
