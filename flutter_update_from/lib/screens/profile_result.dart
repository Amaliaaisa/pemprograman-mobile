import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/user_profile.dart';

class ProfileResultScreen extends StatelessWidget {
  final UserProfile userProfile;
  
  const ProfileResultScreen({
    Key? key,
    required this.userProfile,
  }) : super(key: key);

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, List<Widget> children) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Calculate completeness
    int filledFields = 0;
    if (userProfile.fullName != null && userProfile.fullName!.isNotEmpty) filledFields++;
    if (userProfile.phoneNumber != null && userProfile.phoneNumber!.isNotEmpty) filledFields++;
    if (userProfile.gender != null && userProfile.gender!.isNotEmpty) filledFields++;
    if (userProfile.birthDate != null) filledFields++;
    if (userProfile.bio != null && userProfile.bio!.isNotEmpty) filledFields++;
    if (userProfile.address != null && userProfile.address!.isNotEmpty) filledFields++;
    if (userProfile.education != null && userProfile.education!.isNotEmpty) filledFields++;
    
    final completeness = ((filledFields / 7) * 100).toInt();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        centerTitle: true,
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Header
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.blue[100],
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 50,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      userProfile.fullName ?? 'Nama Belum Diisi',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      userProfile.email,
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: Colors.green[700],
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '$completeness% Lengkap',
                            style: TextStyle(
                              color: Colors.green[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Stats
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.2,
              children: [
                _buildStatCard(
                  '$completeness%',
                  'Kelengkapan',
                  Colors.blue,
                ),
                _buildStatCard(
                  '${userProfile.interests?.length ?? 0}',
                  'Minat',
                  Colors.pink,
                ),
                _buildStatCard(
                  userProfile.age?.toString() ?? '-',
                  'Umur',
                  Colors.orange,
                ),
                _buildStatCard(
                  'Aktif',
                  'Status',
                  Colors.green,
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Personal Info
            _buildInfoCard(
              'Informasi Pribadi',
              [
                _buildInfoItem(
                  Icons.phone,
                  'Telepon',
                  userProfile.phoneNumber ?? 'Belum diisi',
                ),
                _buildInfoItem(
                  Icons.transgender,
                  'Jenis Kelamin',
                  userProfile.gender ?? 'Belum diisi',
                ),
                if (userProfile.birthDate != null)
                  _buildInfoItem(
                    Icons.cake,
                    'Tanggal Lahir',
                    DateFormat('dd MMMM yyyy').format(userProfile.birthDate!),
                  ),
                _buildInfoItem(
                  Icons.location_on,
                  'Alamat',
                  userProfile.address ?? 'Belum diisi',
                ),
                _buildInfoItem(
                  Icons.school,
                  'Pendidikan',
                  userProfile.education ?? 'Belum diisi',
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Bio
            if (userProfile.bio != null && userProfile.bio!.isNotEmpty)
              _buildInfoCard(
                'Tentang Saya',
                [
                  Text(
                    userProfile.bio!,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            
            // Interests
            if (userProfile.interests != null && userProfile.interests!.isNotEmpty)
              Column(
                children: [
                  const SizedBox(height: 20),
                  _buildInfoCard(
                    'Minat & Hobi',
                    [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: userProfile.interests!.map((interest) {
                          return Chip(
                            label: Text(interest),
                            backgroundColor: Colors.blue[50],
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
              ),
            
            const SizedBox(height: 30),
            
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue,
                      side: const BorderSide(color: Colors.blue),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.edit, size: 20),
                        SizedBox(width: 8),
                        Text('EDIT PROFIL'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Profil berhasil dibagikan!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.share, size: 20),
                        SizedBox(width: 8),
                        Text('BAGIKAN'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Footer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.security, color: Colors.green, size: 16),
                      SizedBox(width: 8),
                      Text(
                        'Data aman tersimpan di perangkat',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Terakhir diperbarui: ${DateFormat('dd MMMM yyyy HH:mm').format(DateTime.now())}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}