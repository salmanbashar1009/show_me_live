import 'package:flutter/material.dart';
import '../entities/movie.dart';
import '../entities/event.dart';
import 'movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository {
  @override
  Future<List<Movie>> getMoviesByCategory(String category) async {
    await Future.delayed(Duration(milliseconds: 500));

    return [
      Movie(
        id: '1',
        title: 'Title Lorem Ipsum',
        rating: 5.0,
        genre: 'Drama, Action',
        description: 'A thrilling story that captivates audiences',
        posterUrl: 'assets/images/movie-1.png',
        cast: ['Actor 1', 'Actor 2', 'Actor 3'],
        director: 'Director Name',
        likes: 150,
      ),
      Movie(
        id: '2',
        title: 'Title Lorem Ipsum',
        rating: 4.8,
        genre: 'Comedy, Romance',
        description: 'A heartwarming comedy for all ages',
        posterUrl: 'assets/images/movie-2.png',
        cast: ['Actor 4', 'Actor 5', 'Actor 6'],
        director: 'Director Name 2',
        likes: 200,
      ),
      Movie(
        id: '3',
        title: 'Title Lorem Ipsum',
        rating: 4.8,
        genre: 'Thriller, Mystery',
        description: 'A mind-bending thriller that keeps you guessing',
        posterUrl: 'assets/images/movie-1.png',
        cast: ['Actor 7', 'Actor 8', 'Actor 9'],
        director: 'Director Name 3',
        likes: 180,
      ),
      Movie(
        id: '3',
        title: 'Title Lorem Ipsum',
        rating: 4.8,
        genre: 'Thriller, Mystery',
        description: 'A mind-bending thriller that keeps you guessing',
        posterUrl: 'assets/images/movie-2.png',
        cast: ['Actor 7', 'Actor 8', 'Actor 9'],
        director: 'Director Name 3',
        likes: 180,
      ),
      Movie(
        id: '3',
        title: 'Title Lorem Ipsum',
        rating: 4.8,
        genre: 'Thriller, Mystery',
        description: 'A mind-bending thriller that keeps you guessing',
        posterUrl: 'assets/images/movie-1.png',
        cast: ['Actor 7', 'Actor 8', 'Actor 9'],
        director: 'Director Name 3',
        likes: 180,
      ),
    ];
  }

  @override
  Future<List<Event>> getUpcomingEvents() async {
    await Future.delayed(Duration(milliseconds: 300));

    return [
      Event(
        id: '1',
        title: 'EVENTS',
        imageUrl: 'assets/images/event.png',
        backgroundColor: Colors.purple,
      ),
      Event(
        id: '2',
        title: '',
        imageUrl: 'assets/images/event-1.png',
        backgroundColor: Colors.orange,
      ),
      Event(
        id: '3',
        title: '',
        imageUrl: 'assets/images/event.png',
        backgroundColor: Colors.blue,
      ),
      Event(
        id: '2',
        title: '',
        imageUrl: 'assets/images/event-1.png',
        backgroundColor: Colors.orange,
      ),
      Event(
        id: '3',
        title: '',
        imageUrl: 'assets/images/event.png',
        backgroundColor: Colors.blue,
      ),
    ];
  }

  @override
  Future<Movie> getMovieById(String id) async {
    await Future.delayed(Duration(milliseconds: 300));

    return Movie(
      id: id,
      title: 'IN THE LOST LANDS 2025',
      rating: 4.0,
      genre: 'Mysterious - Action - Thrill',
      description: 'a film by Adrian which tells the story of a man who is approached by a woman in his dream who says that he is his life guide',
      posterUrl: 'assets/images/movie-1.png',
      cast: ['Rafael Gusikowski', 'Stella Spencer', 'Maurice Cruickshank II', 'Christie Mertz', 'Janis Kuhlman'],
      director: 'Adrian',
      likes: 10000,
    );
  }
}