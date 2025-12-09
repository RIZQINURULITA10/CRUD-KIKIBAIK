import 'package:flutter/material.dart';
import 'mahasiswa.dart';

class FormMahasiswa extends StatefulWidget {
  final Mahasiswa? dataEdit;

  const FormMahasiswa({super.key, this.dataEdit});

  @override
  State<FormMahasiswa> createState() => _FormMahasiswaState();
}

class _FormMahasiswaState extends State<FormMahasiswa> {
  final _namaController = TextEditingController();
  final _alamatController = TextEditingController();
  final _npmController = TextEditingController();

  String? _selectedProdi;
  String? _selectedKelas;
  String? _selectedJK;

  // 🎨 Tema hijau utama
  final Color _primaryColor = const Color(0xff2e7d32); // Hijau tua

  final List<String> _listProdi = [
    "Informatika",
    "Teknologi Pangan",
    "Teknik Mesin",
    "Teknik Sipil",
    "Teknik Elektro",
  ];
  final List<String> _listKelas = ["A", "B", "C", "D"];
  final List<String> _listJK = ["Laki-Laki", "Perempuan"];

  @override
  void initState() {
    super.initState();
    if (widget.dataEdit != null) {
      _namaController.text = widget.dataEdit!.nama;
      _alamatController.text = widget.dataEdit!.alamat;
      _npmController.text = widget.dataEdit!.npm;

      if (_listProdi.contains(widget.dataEdit!.prodi))
        _selectedProdi = widget.dataEdit!.prodi;
      if (_listKelas.contains(widget.dataEdit!.kelas))
        _selectedKelas = widget.dataEdit!.kelas;
      if (_listJK.contains(widget.dataEdit!.jk))
        _selectedJK = widget.dataEdit!.jk;
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isEdit = widget.dataEdit != null;

    return Scaffold(
      backgroundColor: const Color(0xffe8f5e9), // Hijau soft pastel
      appBar: AppBar(
        title: Text(
          isEdit ? "EDIT DATA" : "INPUT DATA",
          style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        centerTitle: true,
        backgroundColor: _primaryColor, // hijau tua
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25.0),
        child: Column(
          children: [
            Card(
              elevation: 5,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  children: [
                    buildInput(_namaController, "Nama Lengkap", Icons.person),
                    buildInput(_alamatController, "Alamat", Icons.location_on),
                    buildInput(
                      _npmController,
                      "NPM",
                      Icons.badge,
                      isNumber: true,
                    ),

                    buildDropdown(
                      label: "Prodi",
                      value: _selectedProdi,
                      items: _listProdi,
                      icon: Icons.school,
                      onChange: (val) => setState(() => _selectedProdi = val),
                    ),
                    buildDropdown(
                      label: "Kelas",
                      value: _selectedKelas,
                      items: _listKelas,
                      icon: Icons.class_,
                      onChange: (val) => setState(() => _selectedKelas = val),
                    ),
                    buildDropdown(
                      label: "Jenis Kelamin",
                      value: _selectedJK,
                      items: _listJK,
                      icon: Icons.wc,
                      onChange: (val) => setState(() => _selectedJK = val),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Tombol simpan / update
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor, // Hijau tua
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 5,
                ),
                onPressed: () {
                  if (_namaController.text.isEmpty ||
                      _npmController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Nama dan NPM wajib diisi!"),
                      ),
                    );
                    return;
                  }

                  Mahasiswa dataInput = Mahasiswa(
                    nama: _namaController.text,
                    alamat: _alamatController.text,
                    npm: _npmController.text,
                    prodi: _selectedProdi ?? "-",
                    kelas: _selectedKelas ?? "-",
                    jk: _selectedJK ?? "-",
                  );

                  Navigator.pop(context, dataInput);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.save_rounded),
                    const SizedBox(width: 10),
                    Text(
                      isEdit ? "UPDATE DATA" : "SIMPAN DATA",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // INPUT FIELD
  Widget buildInput(
    TextEditingController c,
    String label,
    IconData icon, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: TextField(
        controller: c,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: _primaryColor),
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: _primaryColor, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  // DROPDOWN FIELD
  Widget buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required IconData icon,
    required Function(String?) onChange,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: _primaryColor),
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: _primaryColor, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        value: value,
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: onChange,
      ),
    );
  }
}
