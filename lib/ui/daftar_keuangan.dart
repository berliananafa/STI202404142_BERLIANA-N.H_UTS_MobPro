import 'package:flutter/material.dart';
import 'tambah_keuangan.dart';
import 'detail_keuangan.dart';

class DaftarKeuanganPage extends StatefulWidget {
  const DaftarKeuanganPage({Key? key}) : super(key: key);

  @override
  State<DaftarKeuanganPage> createState() => _DaftarKeuanganPageState();
}

class _DaftarKeuanganPageState extends State<DaftarKeuanganPage> {
  List<Map<String, dynamic>> daftarKeuangan = [
    {
      'nama': 'Dekorasi',
      'jumlah': 500000,
      'kategori': 'Event',
      'status': 'Belum Dibayar'
    },
    {
      'nama': 'Konsumsi',
      'jumlah': 750000,
      'kategori': 'Catering',
      'status': 'Sudah Dibayar'
    },
  ];

  void _hapusItem(int index) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Data"),
        content: const Text("Apakah kamu yakin ingin menghapus data ini?"),
        actions: [
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context, false),
          ),
          TextButton(
            child:
                const Text("Hapus", style: TextStyle(color: Colors.redAccent)),
            onPressed: () => Navigator.pop(context, true),
          ),
        ],
      ),
    );

    if (konfirmasi == true) {
      setState(() {
        daftarKeuangan.removeAt(index);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Data berhasil dihapus!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFAACC),
        title: const Text(
          'Daftar Keuangan 💰',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () async {
              final newItem = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TambahKeuanganPage()),
              );

              if (newItem != null) {
                setState(() {
                  daftarKeuangan.add(newItem as Map<String, dynamic>);
                });
              }
            },
          ),
        ],
      ),
      backgroundColor: const Color(0xFFFFF5F7),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: daftarKeuangan.length,
        itemBuilder: (context, index) {
          final item = daftarKeuangan[index];
          return Card(
            color: const Color(0xFFFFE6EB),
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.account_balance_wallet,
                  color: Colors.pinkAccent),
              title: Text(
                item['nama'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.pinkAccent,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Kategori: ${item['kategori']}"),
                  Text("Jumlah: Rp ${item['jumlah']}"),
                  Text(
                    "Status: ${item['status']}",
                    style: TextStyle(
                      color: item['status'] == 'Sudah Dibayar'
                          ? Colors.green
                          : Colors.redAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.purpleAccent),
                    onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailKeuanganPage(
                            keuangan: item,
                            index: index,
                          ),
                        ),
                      );

                      if (result != null) {
                        setState(() {
                          daftarKeuangan[index]['status'] = result;
                        });
                      }
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () => _hapusItem(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
