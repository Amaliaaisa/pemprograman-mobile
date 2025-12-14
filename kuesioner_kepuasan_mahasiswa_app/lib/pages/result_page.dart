import 'package:flutter/material.dart';
import '../widgets/gradient_background.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double hasil = ModalRoute.of(context)!.settings.arguments as double;

    return Scaffold(
      body: GradientBackground(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 100, color: Colors.lightBlue),
              const SizedBox(height: 20),
              const Text(
                "Terima Kasih!",
                style: TextStyle(
                  fontSize: 28,
                  color: Color(0xFF0077B6),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Rata-rata Kepuasan Anda: ${hasil.toStringAsFixed(1)} / 5",
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 35),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.lightBlue),
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
                },
                child: const Text("Kembali ke Beranda", style: TextStyle(color: Colors.white)),
              )
            ],
          ),
        ),
      ),
    );
  }
}
