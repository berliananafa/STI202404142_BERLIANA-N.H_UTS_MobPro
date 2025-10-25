import 'package:flutter/material.dart';
import 'detail_event_page.dart';
import 'tambah_event_page.dart';

class DaftarEventPage extends StatefulWidget {
  const DaftarEventPage({Key? key}) : super(key: key);

  @override
  State<DaftarEventPage> createState() => _DaftarEventPageState();
}

class _DaftarEventPageState extends State<DaftarEventPage> {
  List<Map<String, dynamic>> events = [
    {
      'nama': 'Ulang Tahun',
      'tanggal': '12-12-2025',
      'lokasi': 'Rumah Daun',
      'status': 'Belum Selesai'
    },
    {
      'nama': 'Wedding Day',
      'tanggal': '25-10-2025',
      'lokasi': 'Hotel Alana Jogja',
      'status': 'Belum Selesai'
    },
    {
      'nama': 'Meeting Team',
      'tanggal': '5 Jan 2026',
      'lokasi': 'Kantor Utama',
      'status': 'Belum Selesai'
    },
  ];

  void _hapusEvent(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Hapus Event?',
          style:
              TextStyle(fontWeight: FontWeight.bold, color: Colors.pinkAccent),
        ),
        content: const Text('Yakin ingin menghapus event ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pinkAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              setState(() {
                events.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFAACC),
        title: const Text(
          'Daftar Event 🎉',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () async {
              final newEvent = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TambahEventPage()),
              );
              if (newEvent != null) {
                setState(() {
                  events.add(newEvent as Map<String, dynamic>);
                });
              }
            },
          ),
        ],
      ),
      backgroundColor: const Color(0xFFFFF5F7),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          return Card(
            elevation: 5,
            shadowColor: Colors.pink.shade100,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            margin: const EdgeInsets.only(bottom: 16),
            color: const Color(0xFFFFE6EB),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading:
                  const Icon(Icons.event, color: Colors.pinkAccent, size: 32),
              title: Text(
                event['nama'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.pinkAccent,
                  fontSize: 18,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("📅 ${event['tanggal']}",
                      style: const TextStyle(color: Colors.black54)),
                  Text("📍 ${event['lokasi']}",
                      style: const TextStyle(color: Colors.black54)),
                  Text(
                    "Status: ${event['status']}",
                    style: TextStyle(
                      color: event['status'] == 'Selesai'
                          ? Colors.green
                          : Colors.redAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              trailing: Wrap(
                spacing: 8,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.orangeAccent),
                    tooltip: 'Edit Event',
                    onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailEventPage(
                            event: event,
                            index: index,
                          ),
                        ),
                      );

                      if (result != null) {
                        setState(() {
                          events[index] = result;
                        });
                      }
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    tooltip: 'Hapus Event',
                    onPressed: () => _hapusEvent(index),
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
