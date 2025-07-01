class MovieModel {
  final String image;
  final String title;
  final String subtitle;
  final String rating;
  final String? genre;
  final String? description;

  MovieModel(
      {required this.image,
      required this.title,
      required this.subtitle,
      required this.rating,
      this.genre,
      this.description});
}
