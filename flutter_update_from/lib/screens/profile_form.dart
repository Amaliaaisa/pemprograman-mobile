import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import '../models/user_profile.dart';
import 'profile_result.dart';

class ProfileFormScreen extends StatefulWidget {
  const ProfileFormScreen({Key? key}) : super(key: key);

  @override
  State<ProfileFormScreen> createState() => _ProfileFormScreenState();
}

class _ProfileFormScreenState extends State<ProfileFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final PageController _pageController = PageController();
  
  // Data
  String? _selectedGender;
  List<String> _selectedInterests = [];
  bool _isLoading = false;
  bool _isSaving = false;
  int _currentPage = 0;
  
  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _birthDateController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _educationController = TextEditingController();

  // Options
  final List<String> _genderOptions = [
    'Laki-laki',
    'Perempuan',
    'Lainnya',
    'Tidak ingin menyebutkan'
  ];

  final List<String> _interestOptions = [
    'Teknologi',
    'Seni',
    'Musik',
    'Olahraga',
    'Travel',
    'Membaca',
    'Memasak',
    'Fotografi',
    'Game',
    'Film'
  ];

  // Colors
  final Color _primaryColor = const Color(0xFF6C63FF);
  final Color _secondaryColor = const Color(0xFF4A44C6);
  final Color _accentColor = const Color(0xFFFF6584);

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    setState(() {
      _isLoading = true;
    });

    final prefs = await SharedPreferences.getInstance();

    // Load data
    _nameController.text = prefs.getString('name') ?? '';
    _emailController.text = prefs.getString('email') ?? 'user@example.com';
    _phoneController.text = prefs.getString('phone') ?? '';
    _bioController.text = prefs.getString('bio') ?? '';
    _addressController.text = prefs.getString('address') ?? '';
    _educationController.text = prefs.getString('education') ?? '';
    _selectedGender = prefs.getString('gender');

    // Birth date
    final birthDateStr = prefs.getString('birthDate');
    if (birthDateStr != null && birthDateStr.isNotEmpty) {
      try {
        final date = DateTime.parse(birthDateStr);
        _birthDateController.text = DateFormat('dd MMMM yyyy').format(date);
      } catch (e) {
        // Ignore error
      }
    }

    // Interests
    final interestsStr = prefs.getString('interests');
    if (interestsStr != null && interestsStr.isNotEmpty) {
      _selectedInterests = interestsStr.split(',');
    }

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _saveUserData() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('name', _nameController.text.trim());
    await prefs.setString('email', _emailController.text.trim());
    await prefs.setString('phone', _phoneController.text.trim());
    await prefs.setString('bio', _bioController.text.trim());
    await prefs.setString('address', _addressController.text.trim());
    await prefs.setString('education', _educationController.text.trim());
    
    if (_selectedGender != null) {
      await prefs.setString('gender', _selectedGender!);
    }
    
    if (_selectedInterests.isNotEmpty) {
      await prefs.setString('interests', _selectedInterests.join(','));
    }

    // Parse birth date
    final birthDateText = _birthDateController.text;
    if (birthDateText.isNotEmpty) {
      try {
        final date = DateFormat('dd MMMM yyyy').parse(birthDateText);
        await prefs.setString('birthDate', date.toIso8601String());
      } catch (e) {
        // Ignore error
      }
    }

    setState(() {
      _isSaving = false;
    });

    // Navigate to result page
    final userProfile = UserProfile(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      bio: _bioController.text.trim(),
      address: _addressController.text.trim(),
      education: _educationController.text.trim(),
      gender: _selectedGender,
      interests: _selectedInterests,
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileResultScreen(userProfile: userProfile),
      ),
    );
  }

  Future<void> _selectBirthDate() async {
    final initialDate = DateTime.now().subtract(const Duration(days: 365 * 20));
    
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      _birthDateController.text = DateFormat('dd MMMM yyyy').format(pickedDate);
    }
  }

  Widget _buildProfileImage() {
    return Center(
      child: Stack(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [_primaryColor, _secondaryColor],
              ),
              border: Border.all(color: Colors.white, width: 4),
            ),
            child: const Icon(
              Icons.person,
              size: 50,
              color: Colors.white,
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _accentColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: const Icon(
                Icons.camera_alt,
                size: 20,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    bool readOnly = false,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: readOnly,
          fillColor: readOnly ? Colors.grey[100] : null,
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildPage1() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildProfileImage(),
          const SizedBox(height: 30),
          
          _buildTextField(
            label: 'Nama Lengkap',
            controller: _nameController,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Nama lengkap harus diisi';
              }
              return null;
            },
          ),
          
          _buildTextField(
            label: 'Email',
            controller: _emailController,
            readOnly: true,
            keyboardType: TextInputType.emailAddress,
          ),
          
          _buildTextField(
            label: 'Nomor Telepon',
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            validator: (value) {
              if (value != null && value.isNotEmpty && value.length < 10) {
                return 'Nomor telepon minimal 10 digit';
              }
              return null;
            },
          ),
          
          _buildTextField(
            label: 'Bio',
            controller: _bioController,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildPage2() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Birth Date
          GestureDetector(
            onTap: _selectBirthDate,
            child: AbsorbPointer(
              child: _buildTextField(
                label: 'Tanggal Lahir',
                controller: _birthDateController,
                readOnly: true,
              ),
            ),
          ),
          
          // Gender Dropdown
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: DropdownButtonFormField<String>(
              value: _selectedGender,
              decoration: InputDecoration(
                labelText: 'Jenis Kelamin',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: _genderOptions.map((gender) {
                return DropdownMenuItem(
                  value: gender,
                  child: Text(gender),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedGender = value;
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Pilih jenis kelamin';
                }
                return null;
              },
            ),
          ),
          
          // Address
          _buildTextField(
            label: 'Alamat',
            controller: _addressController,
            maxLines: 2,
          ),
          
          // Education
          _buildTextField(
            label: 'Pendidikan',
            controller: _educationController,
          ),
          
          // Interests
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Minat & Hobi',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _interestOptions.map((interest) {
                    final isSelected = _selectedInterests.contains(interest);
                    return ChoiceChip(
                      label: Text(interest),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedInterests.add(interest);
                          } else {
                            _selectedInterests.remove(interest);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: _currentPage == 0 ? _primaryColor : Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '1',
              style: TextStyle(
                color: _currentPage == 0 ? Colors.white : Colors.grey[600],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Container(
          width: 40,
          height: 2,
          color: Colors.grey[300],
          margin: const EdgeInsets.symmetric(horizontal: 8),
        ),
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: _currentPage == 1 ? _primaryColor : Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '2',
              style: TextStyle(
                color: _currentPage == 1 ? Colors.white : Colors.grey[600],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Update Profil'),
        centerTitle: true,
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildStepIndicator(),
              const SizedBox(height: 20),
              
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (page) {
                    setState(() {
                      _currentPage = page;
                    });
                  },
                  children: [
                    _buildPage1(),
                    _buildPage2(),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              Row(
                children: [
                  if (_currentPage > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _primaryColor,
                          side: BorderSide(color: _primaryColor),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text('KEMBALI'),
                      ),
                    ),
                  if (_currentPage > 0) const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isSaving
                          ? null
                          : _currentPage == 0
                              ? () {
                                  _pageController.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                }
                              : _saveUserData,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: _isSaving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(_currentPage == 0 ? 'LANJUT' : 'SIMPAN'),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 10),
              Text(
                'Langkah ${_currentPage + 1} dari 2',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _birthDateController.dispose();
    _addressController.dispose();
    _educationController.dispose();
    _pageController.dispose();
    super.dispose();
  }
}