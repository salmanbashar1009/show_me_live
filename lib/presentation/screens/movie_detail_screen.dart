import 'package:flutter/material.dart';
import '../../data/entities/movie.dart';
import '../../data/repositories/movie_repository.dart';
import '../../data/repositories/movie_repository_impl.dart';
import '../widgets/card_base.dart';
import '../widgets/movie_card.dart';
import '../widgets/action_button.dart';
import 'home_screen.dart';

class MovieDetailScreen extends StatefulWidget {
  final String movieId;

  const MovieDetailScreen({super.key, required this.movieId});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  final MovieRepository _movieRepository = MovieRepositoryImpl();
  Movie? _movie;
  List<Movie> _recommendedMovies = [];
  bool _isLoading = true;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final results = await Future.wait([
        _movieRepository.getMovieById(widget.movieId),
        _movieRepository.getMoviesByCategory('recommended'),
      ]);
      setState(() {
        _movie = results[0] as Movie; // Explicit cast to Movie
        _recommendedMovies = results[1] as List<Movie>; // Explicit cast to List<Movie>
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Error loading data')));
    }
  }

  void _handleAction(String action) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$action coming soon!')));
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading || _movie == null) {
      return const Scaffold(
        backgroundColor: Color(0xFF0A0A0A),
        body: Center(child: CircularProgressIndicator(color: Colors.blue)),
      );
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardBase(
              height: 500,
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage(_movie!.posterUrl), fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    top: 32,
                    left: 16,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 200,
                      alignment: Alignment.bottomLeft,
                      padding: const EdgeInsets.all(24),
                      decoration:  BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.transparent,Colors.black.withAlpha(150), Colors.black],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),

                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_movie!.title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                              Wrap(
                                children: [
                                  for (int i = 0; i < _movie!.rating; i++)
                                    const Icon(Icons.star, color: Colors.amber, size: 16),
                                  SizedBox(width: 10,),
                                  Text('${_movie!.rating}/5', style: TextStyle(color: Colors.grey[400], fontSize: 14)),
                                ],
                              ),
                            ],
                          )),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                // padding: const EdgeInsets.all(8),
                                child: GestureDetector(
                                  onTap: (){},
                                  child: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.black,),
                                )
                                ),
                              const SizedBox(height: 8),
                              Text('10k', style: TextStyle(color: Colors.grey[400], fontSize: 14)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_movie!.genre, style: TextStyle(color: Colors.grey[400], fontSize: 14)),
                  const SizedBox(height: 16),
                  Text('Genre: ${_movie!.genre}', style: const TextStyle(color: Colors.white, fontSize: 16)),
                  const SizedBox(height: 16),
                  Text(_movie!.description, style: TextStyle(color: Colors.grey[400], fontSize: 14)),
                  const SizedBox(height: 24),
                  Row(children: [TextButton(onPressed: () => _handleAction('Watch Trailer'), child: const Text('Watch Trailer', style: TextStyle(color: Colors.blue)))])
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ElevatedButton(
                onPressed: () => _handleAction('Purchase'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[600], shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28))),
                child: const Text('Purchase Now', style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ActionButton(icon: _isFavorite ? Icons.favorite : Icons.favorite_border, label: 'Favorite', onTap: () => setState(() => _isFavorite = !_isFavorite)),
                  const VerticalDivider(color: Colors.grey, width: 1, thickness: 1),
                  ActionButton(icon: Icons.star_border, label: 'Rate', onTap: () => _handleAction('Rate')),
                  const VerticalDivider(color: Colors.grey, width: 1, thickness: 1),
                  ActionButton(icon: Icons.share, label: 'Share', onTap: () => _handleAction('Share')),
                ],
              ),
            ),
            const SizedBox(height: 24),
            CardBase(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _recommendedMovies.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: MovieCard(movie: _recommendedMovies[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}