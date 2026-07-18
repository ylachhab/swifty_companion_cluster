class ProjectResult {
  final String name;
  final int? finalMark;
  final bool? validated; // true = passed, false = failed, null = not finished

  ProjectResult({required this.name, this.finalMark, this.validated});

  factory ProjectResult.fromJson(Map<String, dynamic> json) {
    return ProjectResult(
      name: json['project']?['name'] ?? '',
      finalMark: json['final_mark'],
      validated: json['validated?'],
    );
  }
}