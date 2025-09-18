import '../entities/movie.dart';
import '../entities/event.dart';

abstract class MovieRepository {
  Future<List<Movie>> getMoviesByCategory(String category);
  Future<List<Event>> getUpcomingEvents();
  Future<Movie> getMovieById(String id);
}