class User {
  String login;
  String fullName;
  String email;
  String? phone;
  String imageUrl;
  String? location;
  int wallet;
  int correctionPoints;
  double level;
  List<dynamic> skills;
  List<dynamic> projects;

  User({
    required this.login,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.imageUrl,
    required this.location,
    required this.wallet,
    required this.correctionPoints,
    required this.level,
    required this.skills,
    required this.projects,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    final List<dynamic> cursusList = json['cursus_users'];
    final lastCursus = cursusList.firstWhere(
      (cursus) => cursus['cursus_id'] == 21,
      orElse: () => cursusList.isNotEmpty ? cursusList[0] : {},
    );

    return User(
      login: json['login'] ?? '',
      fullName: json['displayname'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      imageUrl: json['image']?['versions']?['medium'] ?? '',
      location: json['location'],
      wallet: json['wallet'] ?? 0,
      correctionPoints: json['correction_point'] ?? 0,
      level: lastCursus != null ? (lastCursus['level'] as num).toDouble() : 0.0,
      skills: lastCursus['skills'] ?? [],
      projects: json['projects_users'] ?? [],
    );
  }
}
