import 'package:flutter/material.dart';
import '../../data/entities/movie.dart';
import '../../data/entities/event.dart';
import '../../data/repositories/movie_repository.dart';
import '../../data/repositories/movie_repository_impl.dart';
import '../widgets/app_header.dart';
import '../widgets/card_base.dart';
import '../widgets/event_card.dart';
import '../widgets/movie_card.dart';
import '../widgets/section_header.dart';
import 'movie_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MovieRepository _movieRepository = MovieRepositoryImpl();
  List<Movie> musicMovies = [];
  List<Movie> comedyMovies = [];
  List<Movie> influencerMovies = [];
  List<Event> upcomingEvents = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final results = await Future.wait([
        _movieRepository.getMoviesByCategory('music'),
        _movieRepository.getMoviesByCategory('comedy'),
        _movieRepository.getMoviesByCategory('influencer'),
        _movieRepository.getUpcomingEvents(),
      ]);
      setState(() {
        musicMovies = results[0] as List<Movie>; // Explicit cast to List<Movie>
        comedyMovies = results[1] as List<Movie>; // Explicit cast to List<Movie>
        influencerMovies = results[2] as List<Movie>; // Explicit cast to List<Movie>
        upcomingEvents = results[3] as List<Event>; // Explicit cast to List<Event>
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Error loading data')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator(color: Colors.blue))
            : Column(
          children: [
            AppHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(title: 'Upcoming Events'),
                    CardBase(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: upcomingEvents.length,
                        itemBuilder: (context, index) => Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: EventCard(event: upcomingEvents[index]),
                        ),
                      ),
                    ),
                    SectionHeader(title: 'Music'),
                    CardBase(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: musicMovies.length,
                        itemBuilder: (context, index) => Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: MovieCard(movie: musicMovies[index]),
                        ),
                      ),
                    ),
                    SectionHeader(title: 'Comedy'),
                    CardBase(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: comedyMovies.length,
                        itemBuilder: (context, index) => Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: MovieCard(movie: comedyMovies[index]),
                        ),
                      ),
                    ),
                    SectionHeader(title: 'Influencer'),
                    CardBase(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: influencerMovies.length,
                        itemBuilder: (context, index) => Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: MovieCard(movie: influencerMovies[index]),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}