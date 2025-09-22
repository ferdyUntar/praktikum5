import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Profil',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProfilFormPage(),
    );
  }
}

class ProfilFormPage extends StatefulWidget {
  const ProfilFormPage({super.key});

  @override
  State<ProfilFormPage> createState() => _ProfilFormPageState();
}

class _ProfilFormPageState extends State<ProfilFormPage> {
  final TextEditingController _namaController = TextEditingController();

  String? _jenisKelamin;
  bool _hobiOlahraga = false;
  bool _hobiMusik = false;
  bool _hobiMembaca = false;
  bool _hobiGame = false;
  bool _setuju = false;

  void _submitForm() {
    if (_namaController.text.isEmpty || _jenisKelamin == null || !_setuju) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lengkapi semua data dan setujui syarat!")),
      );
      return;
    }

    List<String> hobi = [];
    if (_hobiOlahraga) hobi.add("Olahraga");
    if (_hobiMusik) hobi.add("Musik");
    if (_hobiMembaca) hobi.add("Membaca");
    if (_hobiGame) hobi.add("Bermain Game");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Data Profil Anda"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nama: ${_namaController.text}"),
            Text("Jenis Kelamin: $_jenisKelamin"),
            Text("Hobi: ${hobi.isNotEmpty ? hobi.join(', ') : '-'}"),
            Text("Menyetujui Syarat: ${_setuju ? 'Ya' : 'Tidak'}"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form Profil Sederhana")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: "Nama Lengkap",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // RadioButton
            const Text("Jenis Kelamin:"),
            Row(
              children: [
                Radio<String>(
                  value: "Laki-laki",
                  groupValue: _jenisKelamin,
                  onChanged: (value) {
                    setState(() {
                      _jenisKelamin = value;
                    });
                  },
                ),
                const Text("Laki-laki"),
                Radio<String>(
                  value: "Perempuan",
                  groupValue: _jenisKelamin,
                  onChanged: (value) {
                    setState(() {
                      _jenisKelamin = value;
                    });
                  },
                ),
                const Text("Perempuan"),
              ],
            ),

            const SizedBox(height: 16),
            const Text("Hobi:"),
            CheckboxListTile(
              value: _hobiOlahraga,
              title: const Text("Olahraga"),
              onChanged: (value) {
                setState(() => _hobiOlahraga = value!);
              },
            ),
            CheckboxListTile(
              value: _hobiMusik,
              title: const Text("Musik"),
              onChanged: (value) {
                setState(() => _hobiMusik = value!);
              },
            ),
            CheckboxListTile(
              value: _hobiMembaca,
              title: const Text("Membaca"),
              onChanged: (value) {
                setState(() => _hobiMembaca = value!);
              },
            ),
            CheckboxListTile(
              value: _hobiGame,
              title: const Text("Bermain Game"),
              onChanged: (value) {
                setState(() => _hobiGame = value!);
              },
            ),

            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text("Saya menyetujui Syarat dan Ketentuan"),
              value: _setuju,
              onChanged: (value) {
                setState(() => _setuju = value);
              },
            ),

            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _setuju ? _submitForm : null,
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
