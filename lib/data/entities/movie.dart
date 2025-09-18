class Movie {
  final String id;
  final String title;
  final double rating;
  final String genre;
  final String description;
  final String posterUrl;
  final List<String> cast;
  final String director;
  final int likes;

  Movie({
    required this.id,
    required this.title,
    required this.rating,
    required this.genre,
    required this.description,
    required this.posterUrl,
    required this.cast,
    required this.director,
    required this.likes,
  });
}