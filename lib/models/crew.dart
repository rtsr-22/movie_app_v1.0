class Crew {
  final String name;
  final String job;

  Crew({required this.name, required this.job});

  factory Crew.fromJson(Map<String, dynamic> json) =>
      Crew(name: json['name'], job: json['job']);
}
