class AppUser {
  final String id;
  final String name;
  final String email;
  final String profilePic;
  final int dailyGoalMin;
  final int weeklyGoalMin;
  final String department;
  final String grade;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.profilePic = '',
    this.dailyGoalMin = 60,
    this.weeklyGoalMin = 420,
    this.department = '',
    this.grade = '',
  });

  factory AppUser.fromMap(Map<String, dynamic> map, String id) {
    return AppUser(
      id: id,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      profilePic: map['profilePic'] ?? '',
      dailyGoalMin: map['dailyGoalMin'] ?? 60,
      weeklyGoalMin: map['weeklyGoalMin'] ?? 420,
      department: map['department'] ?? '',
      grade: map['grade'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'profilePic': profilePic,
      'dailyGoalMin': dailyGoalMin,
      'weeklyGoalMin': weeklyGoalMin,
      'department': department,
      'grade': grade,
    };
  }

  AppUser copyWith({
    String? id,
    String? name,
    String? email,
    String? profilePic,
    int? dailyGoalMin,
    int? weeklyGoalMin,
    String? department,
    String? grade,
  }) {
    return AppUser(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profilePic: profilePic ?? this.profilePic,
      dailyGoalMin: dailyGoalMin ?? this.dailyGoalMin,
      weeklyGoalMin: weeklyGoalMin ?? this.weeklyGoalMin,
      department: department ?? this.department,
      grade: grade ?? this.grade,
    );
  }
}
