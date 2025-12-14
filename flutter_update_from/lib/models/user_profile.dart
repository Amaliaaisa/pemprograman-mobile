class UserProfile {
  String? fullName;
  String email;
  String? phoneNumber;
  String? bio;
  DateTime? birthDate;
  String? gender;
  String? photoUrl;
  String? address;
  String? education;
  List<String>? interests;

  UserProfile({
    this.fullName,
    required this.email,
    this.phoneNumber,
    this.bio,
    this.birthDate,
    this.gender,
    this.photoUrl,
    this.address,
    this.education,
    this.interests,
  });

  int? get age {
    if (birthDate == null) return null;
    final now = DateTime.now();
    return now.year - birthDate!.year - 
      (now.month > birthDate!.month || 
       (now.month == birthDate!.month && now.day >= birthDate!.day) ? 0 : 1);
  }

  // Copy with method for updating
  UserProfile copyWith({
    String? fullName,
    String? email,
    String? phoneNumber,
    String? bio,
    DateTime? birthDate,
    String? gender,
    String? photoUrl,
    String? address,
    String? education,
    List<String>? interests,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      bio: bio ?? this.bio,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      photoUrl: photoUrl ?? this.photoUrl,
      address: address ?? this.address,
      education: education ?? this.education,
      interests: interests ?? this.interests,
    );
  }
}