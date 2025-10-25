import 'package:flutter/material.dart';
import 'tambah_media_page.dart';
import 'dart:io';

class MediaPage extends StatefulWidget {
  const MediaPage({Key? key}) : super(key: key);

  @override
  State<MediaPage> createState() => _MediaPageState();
}

class _MediaPageState extends State<MediaPage> {
  List<String> photos = [
    'assets/images/images1.jpg',
    'assets/images/images2.jpg',
    'assets/images/images3.jpg',
    'assets/images/sample1.jpg',
  ];

  bool _isAsset(String path) => path.startsWith('assets/');

  void _hapusGambar(int index) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Foto"),
        content: const Text("Apakah kamu yakin ingin menghapus foto ini?"),
        actions: [
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context, false),
          ),
          TextButton(
            child: const Text(
              "Hapus",
              style: TextStyle(color: Colors.redAccent),
            ),
            onPressed: () => Navigator.pop(context, true),
          ),
        ],
      ),
    );

    if (konfirmasi == true) {
      setState(() {
        photos.removeAt(index);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Foto berhasil dihapus!")),
      );
    }
  }

  void _lihatDetail(String photoPath) {
    final imageProvider = _isAsset(photoPath)
        ? AssetImage(photoPath)
        : FileImage(File(photoPath)) as ImageProvider;

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🖼️ Foto tampil besar
            Container(
              height: 350,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink[200]!.withOpacity(0.5),
                    blurRadius: 8,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // 🔘 Tombol Tutup
            ElevatedButton.icon(
              icon: const Icon(Icons.close, color: Colors.white),
              label: const Text("Tutup", style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink[300],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: const Text(
          'Media Dokumentasi',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.pink[200],
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  "Galeri Foto Event 💖",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink[400],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 🔸 Grid Galeri
              Expanded(
                child: GridView.builder(
                  itemCount: photos.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) {
                    final photoPath = photos[index];
                    final imageProvider = _isAsset(photoPath)
                        ? AssetImage(photoPath)
                        : FileImage(File(photoPath)) as ImageProvider;

                    return Stack(
                      children: [
                        // 📸 Foto
                        GestureDetector(
                          onTap: () => _lihatDetail(photoPath),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.pink[200]!.withOpacity(0.5),
                                  blurRadius: 6,
                                  offset: const Offset(2, 4),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // 🗑️ Tombol Hapus di pojok kanan atas
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.8),
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Colors.redAccent, size: 22),
                              onPressed: () => _hapusGambar(index),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 15),

              // 🔸 Tombol Tambah Gambar
              Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink[300],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
                  ),
                  icon: const Icon(Icons.add_a_photo, color: Colors.white),
                  label: const Text(
                    "Tambah Dokumentasi",
                    style: TextStyle(color: Colors.white),
                  ),
                  onPressed: () async {
                    final newPhoto = await Navigator.push<String>(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TambahMediaPage(),
                      ),
                    );

                    if (newPhoto != null) {
                      setState(() {
                        photos.add(newPhoto);
                      });
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
