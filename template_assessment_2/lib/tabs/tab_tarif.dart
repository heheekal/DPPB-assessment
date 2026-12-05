import 'package:flutter/material.dart';
import '../models/item_penjualan.dart';

class TabKatalog extends StatelessWidget {
  final List<ItemPenjualan> daftarItem;
  final Function(ItemPenjualan) onPilihItem;

  TabKatalog({
    required this.daftarItem,
    required this.onPilihItem,
  });

Widget buildProductCard(ItemPenjualan item) {
  return Card(
    clipBehavior: Clip.antiAlias,
    elevation: 2,
    child: InkWell(
      onTap: () {
        // TODO 5: Panggil fungsi callback onPilihItem dengan membawa parameter item
        onPilihItem(item);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(8),
              color: Colors.indigo.shade50,
              width: double.infinity,

                          // TODO 6: Tampilkan gambar produk dari properti item.foto
            child: Image.asset(
              item.foto,
              fit: BoxFit.contain,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TODO 7: Tampilkan teks nama produk dari properti item.nama
              Text(
                item.nama,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(
                'Rp ${item.harga}',
                style: TextStyle(color: Colors.green.shade700),
              ),
            ],
          ),
        ),
      ],
    ),
  ),
);
}
//kesimpulan: Kode ini mendefinisikan widget TabKatalog yang menampilkan daftar item penjualan dalam bentuk grid. Setiap item ditampilkan dalam kartu yang berisi gambar, nama, dan harga produk. Ketika kartu ditekan, fungsi callback onPilihItem dipanggil dengan item yang dipilih sebagai parameter.

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: daftarItem.length,
      itemBuilder: (context, index) {
        return buildProductCard(daftarItem[index]);
      },
    );
  }
}
