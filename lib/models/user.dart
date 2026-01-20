class User {
  final String id;
  final String email;
  final String role;
  final String userType;
  final String? name;
  final String? phone;
  final String? college;
  final String? skills;
  final String? availability;
  final Map<String, dynamic>? kycData;
  final String? kycStatus;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  User({
    required this.id,
    required this.email,
    required this.role,
    required this.userType,
    this.name,
    this.phone,
    this.college,
    this.skills,
    this.availability,
    this.kycData,
    this.kycStatus,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? json['id'],
      email: json['email'],
      role: json['role'],
      userType: json['userType'] ?? _deriveUserType(json['role']),
      name: json['name'],
      phone: json['phone'],
      college: json['college'],
      skills: json['skills'],
      availability: json['availability'],
      kycData: json['kycData'],
      kycStatus: json['kycStatus'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'email': email,
      'role': role,
      'userType': userType,
      'name': name,
      'phone': phone,
      'college': college,
      'skills': skills,
      'availability': availability,
      'kycData': kycData,
      'kycStatus': kycStatus,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  static String _deriveUserType(String role) {
    switch (role) {
      case 'student':
        return 'student';
      case 'individual':
      case 'corporate':
      case 'local':
        return 'employer';
      case 'admin':
        return 'admin';
      default:
        return 'student';
    }
  }

  bool get isStudent => userType == 'student';
  bool get isEmployer => userType == 'employer';
  bool get isAdmin => userType == 'admin';

  bool get isKycCompleted => kycStatus == 'approved';
  bool get isKycPending => kycStatus == 'pending';
  bool get isKycRejected => kycStatus == 'rejected';

  User copyWith({
    String? name,
    String? phone,
    String? college,
    String? skills,
    String? availability,
    Map<String, dynamic>? kycData,
    String? kycStatus,
    DateTime? updatedAt,
  }) {
    return User(
      id: id,
      email: email,
      role: role,
      userType: userType,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      college: college ?? this.college,
      skills: skills ?? this.skills,
      availability: availability ?? this.availability,
      kycData: kycData ?? this.kycData,
      kycStatus: kycStatus ?? this.kycStatus,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
