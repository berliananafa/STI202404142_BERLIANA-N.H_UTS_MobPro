import 'package:flutter/material.dart';

class TambahEventPage extends StatefulWidget {
  const TambahEventPage({Key? key}) : super(key: key);

  @override
  State<TambahEventPage> createState() => _TambahEventPageState();
}

class _TambahEventPageState extends State<TambahEventPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController tanggalController = TextEditingController();
  final TextEditingController lokasiController = TextEditingController();

  @override
  void dispose() {
    namaController.dispose();
    tanggalController.dispose();
    lokasiController.dispose();
    super.dispose();
  }

  // Fungsi untuk memilih tanggal dari kalender (tanpa intl)
  Future<void> _pilihTanggal(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      helpText: 'Pilih tanggal event',
      locale: const Locale('id', 'ID'),
    );

    if (picked != null) {
      setState(() {
        tanggalController.text =
            "${picked.day}-${picked.month}-${picked.year}";
      });
    }
  }

  void _simpanEvent() {
    if (namaController.text.isEmpty ||
        tanggalController.text.isEmpty ||
        lokasiController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harap isi semua data event!')),
      );
      return;
    }

    final newEvent = {
      'nama': namaController.text,
      'tanggal': tanggalController.text,
      'lokasi': lokasiController.text,
      'status': 'Belum Selesai',
    };

    Navigator.pop(context, newEvent); // kirim balik data ke daftar_event_page
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F7),
      appBar: AppBar(
        title: const Text('Tambah Event 🎉'),
        backgroundColor: const Color(0xFFFFAACC),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: InputDecoration(
                labelText: 'Nama Event',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: tanggalController,
              readOnly: true,
              onTap: () => _pilihTanggal(context),
              decoration: InputDecoration(
                labelText: 'Tanggal (pilih dari kalender)',
                suffixIcon: const Icon(Icons.calendar_today,
                    color: Colors.pinkAccent),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: lokasiController,
              decoration: InputDecoration(
                labelText: 'Lokasi',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _simpanEvent,
                child: const Text(
                  'Simpan Event',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
