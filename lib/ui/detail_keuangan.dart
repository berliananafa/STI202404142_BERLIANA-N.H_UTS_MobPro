import 'package:flutter/material.dart';

class DetailKeuanganPage extends StatefulWidget {
  final Map<String, dynamic> keuangan;
  final int index;

  const DetailKeuanganPage({Key? key, required this.keuangan, required this.index});

  @override
  State<DetailKeuanganPage> createState() => _DetailKeuanganPageState();
}

class _DetailKeuanganPageState extends State<DetailKeuanganPage> {
  late String statusPembayaran;

  @override
  void initState() {
    super.initState();
    statusPembayaran = widget.keuangan['status'] ?? 'Belum Dibayar';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFAACC),
        title: const Text(
          'Detail Keuangan',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context, statusPembayaran);
          },
        ),
      ),
      backgroundColor: const Color(0xFFFFF5F7),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(Icons.account_balance, size: 80, color: Colors.pinkAccent),
            ),
            const SizedBox(height: 20),
            Text(
              "Nama: ${widget.keuangan['nama']}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.pinkAccent,
              ),
            ),
            const SizedBox(height: 10),
            Text("Kategori: ${widget.keuangan['kategori']}"),
            Text("Jumlah: Rp ${widget.keuangan['jumlah']}"),
            const SizedBox(height: 20),
            const Text(
              "Status Pembayaran:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.pinkAccent,
              ),
            ),
            const SizedBox(height: 10),
            DropdownButton<String>(
              value: statusPembayaran,
              items: <String>['Belum Dibayar', 'Sudah Dibayar']
                  .map((String value) => DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      ))
                  .toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    statusPembayaran = newValue;
                  });
                }
              },
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context, statusPembayaran);
                },
                child: const Text('Simpan Perubahan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
