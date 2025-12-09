import 'package:flutter/material.dart';
import 'mahasiswa.dart';
import 'form_mahasiswa.dart';
import 'detail_mahasiswa.dart';

class HalamanList extends StatefulWidget {
  const HalamanList({super.key});

  @override
  State<HalamanList> createState() => _HalamanListState();
}

class _HalamanListState extends State<HalamanList> {
  List<Mahasiswa> listMahasiswa = [];

  void _bukaForm({Mahasiswa? data, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FormMahasiswa(dataEdit: data)),
    );

    if (result != null && result is Mahasiswa) {
      setState(() {
        if (index != null) {
          listMahasiswa[index] = result;
        } else {
          listMahasiswa.add(result);
        }
      });
    }
  }

  void _hapusData(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Data?"),
        content: Text(
          "Yakin ingin menghapus data ${listMahasiswa[index].nama}?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                listMahasiswa.removeAt(index);
              });
              Navigator.pop(ctx);
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe8f5e9), // Hijau soft pastel
      appBar: AppBar(
        title: const Text("DAFTAR MAHASISWA"),
        backgroundColor: const Color(0xff2e7d32), // Hijau tua
        foregroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
            tooltip: "Keluar",
          ),
        ],
      ),

      body: listMahasiswa.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.folder_off_outlined,
                    size: 80,
                    color: Colors.green[300], // Hijau soft
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Belum ada data",
                    style: TextStyle(color: Colors.green[700]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: listMahasiswa.length,
              itemBuilder: (context, index) {
                final mhs = listMahasiswa[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: const Color(0xff2e7d32), // Hijau tua
                      child: Text(
                        mhs.nama.isNotEmpty ? mhs.nama[0].toUpperCase() : "?",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      mhs.nama,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xff2e7d32), // Hijau tua
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("NPM: ${mhs.npm}"),
                          Text("Prodi: ${mhs.prodi}"),
                        ],
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailMahasiswa(mahasiswa: mhs),
                        ),
                      );
                    },
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Color(0xff2e7d32),
                          ), // Hijau tua
                          onPressed: () => _bukaForm(data: mhs, index: index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _hapusData(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff2e7d32), // Hijau tua
        foregroundColor: Colors.white,
        onPressed: () => _bukaForm(),
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }
}
