import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatefulWidget {
  final Map<String, String> dosen;
  const DetailPage({super.key, required this.dosen});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late Map<String, String> _dosen;
  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _dosen = Map.from(widget.dosen);
    _isBookmarked = _dosen['bookmarked'] == 'true';
  }

  // Fungsi untuk membuka aplikasi email
  Future<void> _launchEmail(String email) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      query: Uri.encodeFull('subject=Halo ${_dosen['nama']}'),
    );

    try {
      bool launched = await launchUrl(emailUri);
      if (!launched) {
        throw Exception('Tidak dapat membuka aplikasi email.');
      }
    } catch (e) {
      debugPrint('Error saat membuka email: $e');
    }
  }

  // Fungsi untuk membuka WhatsApp
  Future<void> _launchWhatsApp(String phone) async {
    final Uri whatsappUri = Uri.parse('https://wa.me/$phone');

    try {
      bool launched = await launchUrl(whatsappUri);
      if (!launched) {
        throw Exception('Tidak dapat membuka WhatsApp.');
      }
    } catch (e) {
      debugPrint('Error saat membuka WhatsApp: $e');
    }
  }

  // Fungsi untuk toggle bookmark
  void _toggleBookmark() {
    setState(() {
      _isBookmarked = !_isBookmarked;
      _dosen['bookmarked'] = _isBookmarked.toString();
    });
    // Di sini Anda bisa menyimpan ke penyimpanan lokal atau database
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isBookmarked ? 'Ditambahkan ke bookmark' : 'Dihapus dari bookmark',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _dosen['nama']!,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.pink[100],
        actions: [
          IconButton(
            icon: Icon(
              _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: _isBookmarked ? Colors.red : Colors.white,
            ),
            onPressed: _toggleBookmark,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              // Foto Dosen
              CircleAvatar(
                radius: 70,
                backgroundImage: NetworkImage(_dosen['foto']!),
              ),
              const SizedBox(height: 20),

              // Nama Dosen
              Text(
                _dosen['nama']!,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.pinkAccent,
                ),
              ),
              const SizedBox(height: 8),

              // Rating
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    _dosen['rating']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Bidang Keahlian
              Text(
                'Bidang Keahlian: ${_dosen['keahlian']}',
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),
              const SizedBox(height: 20),

              // Email Dosen
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.email,
                    color: Color.fromARGB(255, 244, 99, 147),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _dosen['email']!,
                    style: const TextStyle(color: Colors.black54, fontSize: 15),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Telepon Dosen
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.phone,
                    color: Color.fromARGB(255, 244, 99, 147),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _dosen['telepon']!,
                    style: const TextStyle(color: Colors.black54, fontSize: 15),
                  ),
                ],
              ),
              const SizedBox(height: 25),

              // Tombol Hubungi via Email
              ElevatedButton.icon(
                onPressed: () => _launchEmail(_dosen['email']!),
                icon: const Icon(Icons.mail_outline),
                label: const Text(
                  'Hubungi via Email',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 241, 119, 160),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Tombol Hubungi via WhatsApp
              ElevatedButton.icon(
                onPressed: () => _launchWhatsApp(_dosen['telepon']!),
                icon: const Icon(Icons.message),
                label: const Text(
                  'Hubungi via WhatsApp',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
