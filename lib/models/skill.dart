class Skill {
  final String name;
  final double level;

  Skill({
    required this.name,
    required this.level,
  });

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      name: json['name'] ?? '',
      level: (json['level'] as num).toDouble(),
    );
  }
}