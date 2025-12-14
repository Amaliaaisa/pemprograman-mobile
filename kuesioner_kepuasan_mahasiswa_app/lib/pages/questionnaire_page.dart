import 'package:flutter/material.dart';

class QuestionnairePage extends StatefulWidget {
  const QuestionnairePage({super.key});

  @override
  State<QuestionnairePage> createState() => _QuestionnairePageState();
}

class _QuestionnairePageState extends State<QuestionnairePage> {
  final Map<String, String> answers = {};

  final List<String> questions = [
    "Kebersihan lingkungan kampus",
    "Ketersediaan fasilitas ruang kelas",
    "Pelayanan akademik",
    "Kualitas internet kampus",
    "Fasilitas perpustakaan",
    "Keamanan lingkungan kampus",
    "Ketersediaan area parkir",
    "Kenyamanan ruang belajar",
    "Keramahan staf administrasi",
    "Kualitas kantin dan makanan",
  ];

  final List<String> options = [
    "Kurang",
    "Cukup",
    "Baik",
    "Sangat Baik"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF0077B6),
        title: const Text(
          "Kuisioner Kepuasan Mahasiswa",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Campus Feedback",
              style: TextStyle(
                fontSize: 26,
                color: Color(0xFF0077B6),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "Kuesioner Kepuasan Mahasiswa Fasilitas & Layanan Kampus",
              style: TextStyle(
                fontSize: 15,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            // ==== DAFTAR PERTANYAAN ====
            for (var q in questions) _buildQuestionCard(q),

            const SizedBox(height: 30),

            // ==== SUBMIT BUTTON ====
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0077B6),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (answers.length < questions.length) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Harap isi semua pertanyaan."),
                      ),
                    );
                    return;
                  }

                  // ==== Hitung rata-rata jawaban ====
                  double total = 0;
                  answers.forEach((key, value) {
                    switch (value) {
                      case "Kurang":
                        total += 1;
                        break;
                      case "Cukup":
                        total += 2;
                        break;
                      case "Baik":
                        total += 3;
                        break;
                      case "Sangat Baik":
                        total += 4;
                        break;
                    }
                  });
                  double rataRata = total / questions.length;

                  // ==== Navigasi ke halaman result dengan argumen ====
                  Navigator.pushNamed(context, '/result', arguments: rataRata);
                },
                child: const Text(
                  "Kirim Jawaban",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // ============================================================
  //                   WIDGET UNTUK 1 PERTANYAAN
  // ============================================================
  Widget _buildQuestionCard(String question) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 1,
            blurRadius: 6,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          for (var option in options)
            RadioListTile(
              title: Text(option),
              value: option,
              groupValue: answers[question],
              activeColor: const Color(0xFF0077B6),
              onChanged: (value) {
                setState(() {
                  answers[question] = value.toString();
                });
              },
            ),
        ],
      ),
    );
  }
}
