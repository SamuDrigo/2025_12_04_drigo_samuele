class Review {
  Review({
    required this.title,
    this.description,
    required this.vote,
  }) : assert(vote >= 1 && vote <= 5, 'Il voto deve essere tra 1 e 5');

  final String title;
  final String? description;
  final int vote;
}
