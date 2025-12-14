import 'package:flutter/material.dart';

class IdentityPage extends StatefulWidget {
  const IdentityPage({super.key});

  @override
  State<IdentityPage> createState() => _IdentityPageState();
}

class _IdentityPageState extends State<IdentityPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nimController = TextEditingController();
  final TextEditingController prodiController = TextEditingController();

  String? selectedFakultas;

  final List<String> fakultasList = [
    "Fakultas Adab dan Humaniora",
    "Fakultas Sains dan Teknologi",
    "Fakultas Ilmu Tarbiyah dan Keguruan",
    "Fakultas Syariah",
    "Fakultas Ushuluddin dan Studi Agama",
    "Fakultas Ekonomi dan Bisnis Islam",
    "Fakultas Dakwah",
    "Fakultas Kedokteran",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Identitas"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ✅ NAMA LENGKAP
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Lengkap",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // ✅ NIM
            TextField(
              controller: nimController,
              decoration: const InputDecoration(
                labelText: "NIM (Nomor Induk Mahasiswa)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // ✅ FAKULTAS
            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: "Fakultas",
                border: OutlineInputBorder(),
              ),
              value: selectedFakultas,
              items: fakultasList.map((f) {
                return DropdownMenuItem(
                  value: f,
                  child: Text(f),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedFakultas = value.toString();
                });
              },
            ),
            const SizedBox(height: 15),

            // ✅ PROGRAM STUDI
            TextField(
              controller: prodiController,
              decoration: const InputDecoration(
                labelText: "Program Studi",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            // ✅ BUTTON LANJUT
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/kuisioner');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(
                    horizontal: 40, vertical: 14),
              ),
              child: const Text(
                "Lanjut ke Kuisioner",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
