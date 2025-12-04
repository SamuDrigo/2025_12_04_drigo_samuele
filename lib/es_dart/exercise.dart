class Exercise {
  Exercise ({
    required this.name,
    required this.score,
    required this.submittedAt
  });

  final String name;
  final int score;
  final DateTime submittedAt;

  bool get isPAssed => score >= 60;
}