import 'package:swifty_companion_cluster/models/project_result.dart';
import 'package:swifty_companion_cluster/models/skill.dart';
import 'package:swifty_companion_cluster/models/project_result.dart';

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
    final cursusList = json['cursus_users'] as List?;
    final lastCursus = (cursusList != null && cursusList.isNotEmpty)
        ? cursusList.last
        : null;

    return User(
      login: json['login'] ?? '',
      fullName: json['displayname'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      imageUrl: json['image']?['versions']?['medium'] ?? '',
      location: json['location'],
      wallet: json['wallet'] ?? 0,
      correctionPoints: json['correction_point'] ?? 0,
      level: lastCursus != null
          ? (lastCursus['level'] as num).toDouble()
          : 0.0,
      skills: lastCursus['skills'] ?? [],
      projects: json['projects_users'] ?? [],
      // skills: lastCursus != null && lastCursus['skills'] != null
      //     ? (lastCursus['skills'] as List)
      //         .map<Skill>((skill) => Skill.fromJson(skill))
      //         .toList()
      //     : [],
      // projects: (json['projects_users'] as List?)
      //         ?.map<ProjectResult>((p) => ProjectResult.fromJson(p))
      //         .toList() ??
      //     [],
    );
  }
}