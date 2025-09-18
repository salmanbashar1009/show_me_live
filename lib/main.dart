import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:show_me_live/presentation/app.dart';

// // ==================== DOMAIN LAYER ====================
//
// // Entities
// class Movie {
//   final String id;
//   final String title;
//   final double rating;
//   final String genre;
//   final String description;
//   final String posterUrl;
//   final List<String> cast;
//   final String director;
//   final int likes;
//
//   Movie({
//     required this.id,
//     required this.title,
//     required this.rating,
//     required this.genre,
//     required this.description,
//     required this.posterUrl,
//     required this.cast,
//     required this.director,
//     required this.likes,
//   });
// }
//
// class Event {
//   final String id;
//   final String title;
//   final String imageUrl;
//   final Color backgroundColor;
//
//   Event({
//     required this.id,
//     required this.title,
//     required this.imageUrl,
//     required this.backgroundColor,
//   });
// }
//
// // Repository Interface
// abstract class MovieRepository {
//   Future<List<Movie>> getMoviesByCategory(String category);
//   Future<List<Event>> getUpcomingEvents();
//   Future<Movie> getMovieById(String id);
// }
//
// // ==================== DATA LAYER ====================
//
// class MovieRepositoryImpl implements MovieRepository {
//   @override
//   Future<List<Movie>> getMoviesByCategory(String category) async {
//     // Simulate API call
//     await Future.delayed(Duration(milliseconds: 500));
//
//     return [
//       Movie(
//         id: '1',
//         title: 'Title Lorem Ipsum',
//         rating: 5.0,
//         genre: 'Drama, Action',
//         description: 'A thrilling story that captivates audiences',
//         posterUrl: '',
//         cast: ['Actor 1', 'Actor 2', 'Actor 3'],
//         director: 'Director Name',
//         likes: 150,
//       ),
//       Movie(
//         id: '2',
//         title: 'Title Lorem Ipsum',
//         rating: 4.8,
//         genre: 'Comedy, Romance',
//         description: 'A heartwarming comedy for all ages',
//         posterUrl: '',
//         cast: ['Actor 4', 'Actor 5', 'Actor 6'],
//         director: 'Director Name 2',
//         likes: 200,
//       ),
//       Movie(
//         id: '3',
//         title: 'Title Lorem Ipsum',
//         rating: 4.8,
//         genre: 'Thriller, Mystery',
//         description: 'A mind-bending thriller that keeps you guessing',
//         posterUrl: '',
//         cast: ['Actor 7', 'Actor 8', 'Actor 9'],
//         director: 'Director Name 3',
//         likes: 180,
//       ),
//     ];
//   }
//
//   @override
//   Future<List<Event>> getUpcomingEvents() async {
//     await Future.delayed(Duration(milliseconds: 300));
//
//     return [
//       Event(
//         id: '1',
//         title: 'EVENTS',
//         imageUrl: '',
//         backgroundColor: Colors.purple,
//       ),
//       Event(
//         id: '2',
//         title: '',
//         imageUrl: '',
//         backgroundColor: Colors.orange,
//       ),
//       Event(
//         id: '3',
//         title: '',
//         imageUrl: '',
//         backgroundColor: Colors.blue,
//       ),
//     ];
//   }
//
//   @override
//   Future<Movie> getMovieById(String id) async {
//     await Future.delayed(Duration(milliseconds: 300));
//
//     return Movie(
//       id: id,
//       title: 'IN THE LOST LANDS 2025',
//       rating: 4.0,
//       genre: 'Mysterious - Action - Thrill',
//       description: 'a film by Adrian which tells the story of a man who is approached by a woman in his dream who says that he is his life guide',
//       posterUrl: '',
//       cast: ['Rafael Gusikowski', 'Stella Spencer', 'Maurice Cruickshank II', 'Christie Mertz', 'Janis Kuhlman'],
//       director: 'Adrian',
//       likes: 10000,
//     );
//   }
// }
//
// // ==================== PRESENTATION LAYER ====================
//
// // Main App
// class ShowMeLiveApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Show Me Live',
//       theme: ThemeData.dark().copyWith(
//         scaffoldBackgroundColor: Color(0xFF0A0A0A),
//         appBarTheme: AppBarTheme(
//           backgroundColor: Color(0xFF0A0A0A),
//           elevation: 0,
//           systemOverlayStyle: SystemUiOverlayStyle.light,
//         ),
//       ),
//       home: HomeScreen(),
//     );
//   }
// }
//
// // Home Screen
// class HomeScreen extends StatefulWidget {
//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   final MovieRepository _movieRepository = MovieRepositoryImpl();
//   int _selectedIndex = 0;
//
//   List<Movie> musicMovies = [];
//   List<Movie> comedyMovies = [];
//   List<Movie> influencerMovies = [];
//   List<Event> upcomingEvents = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }
//
//   void _loadData() async {
//     try {
//       final results = await Future.wait([
//         _movieRepository.getMoviesByCategory('music'),
//         _movieRepository.getMoviesByCategory('comedy'),
//         _movieRepository.getMoviesByCategory('influencer'),
//         _movieRepository.getUpcomingEvents(),
//       ]);
//
//       setState(() {
//         musicMovies = results[0] as List<Movie>;
//         comedyMovies = results[1] as List<Movie>;
//         influencerMovies = results[2] as List<Movie>;
//         upcomingEvents = results[3] as List<Event>;
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFF0A0A0A),
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildHeader(),
//             Expanded(
//               child: isLoading
//                   ? Center(child: CircularProgressIndicator(color: Colors.blue[600]))
//                   : SingleChildScrollView(
//                 padding: EdgeInsets.symmetric(horizontal: 16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: 20),
//                     _buildUpcomingEventsSection(),
//                     SizedBox(height: 30),
//                     _buildCategorySection("Music", musicMovies),
//                     SizedBox(height: 30),
//                     _buildCategorySection("Comedy", comedyMovies),
//                     SizedBox(height: 30),
//                     _buildCategorySection("Influencer", influencerMovies),
//                     SizedBox(height: 20),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//     );
//   }
//
//   Widget _buildHeader() {
//     return Container(
//       padding: EdgeInsets.all(16),
//       child: Row(
//         children: [
//           Container(
//             width: 60,
//             height: 40,
//             decoration: BoxDecoration(
//               color: Colors.blue[600],
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Center(
//               child: Text(
//                 'SHOW\nMe LiVE',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 10,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ),
//           SizedBox(width: 16),
//           Expanded(
//             child: Container(
//               height: 45,
//               decoration: BoxDecoration(
//                 color: Color(0xFF1A1A1A),
//                 borderRadius: BorderRadius.circular(25),
//               ),
//               child: Row(
//                 children: [
//                   SizedBox(width: 16),
//                   Icon(Icons.search, color: Colors.grey[400], size: 20),
//                   SizedBox(width: 12),
//                   Text(
//                     'Search by City, State, Zip',
//                     style: TextStyle(
//                       color: Colors.grey[400],
//                       fontSize: 14,
//                     ),
//                   ),
//                   Spacer(),
//                   Container(
//                     margin: EdgeInsets.only(right: 8),
//                     padding: EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.blue[600],
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Icon(
//                       Icons.tune,
//                       color: Colors.white,
//                       size: 16,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildUpcomingEventsSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               'UPCOMING EVENTS',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 letterSpacing: 1,
//               ),
//             ),
//             Row(
//               children: [
//                 Icon(Icons.chevron_left, color: Colors.grey[400]),
//                 Icon(Icons.chevron_right, color: Colors.grey[400]),
//               ],
//             ),
//           ],
//         ),
//         SizedBox(height: 16),
//         Container(
//           height: 120,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: upcomingEvents.length,
//             itemBuilder: (context, index) {
//               final event = upcomingEvents[index];
//               return Container(
//                 margin: EdgeInsets.only(right: 12),
//                 child: _buildEventCard(event),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildEventCard(Event event) {
//     final widths = [140.0, 200.0, 180.0];
//     final index = upcomingEvents.indexOf(event);
//
//     return Container(
//       width: widths[index % widths.length],
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [event.backgroundColor.withOpacity(0.8), event.backgroundColor],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: event.title.isNotEmpty
//           ? Center(
//         child: Text(
//           event.title,
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       )
//           : Container(),
//     );
//   }
//
//   Widget _buildCategorySection(String title, List<Movie> movies) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               title,
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             Row(
//               children: [
//                 Icon(Icons.chevron_left, color: Colors.grey[400]),
//                 Icon(Icons.chevron_right, color: Colors.grey[400]),
//               ],
//             ),
//           ],
//         ),
//         SizedBox(height: 16),
//         Container(
//           height: 200,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: movies.length,
//             itemBuilder: (context, index) {
//               return Container(
//                 margin: EdgeInsets.only(right: 12),
//                 child: _buildMovieCard(movies[index]),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildMovieCard(Movie movie) {
//     final colors = [Colors.brown[600], Colors.orange[600], Colors.grey[600]];
//     final colorIndex = int.parse(movie.id) % colors.length;
//
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => MovieDetailScreen(movieId: movie.id),
//           ),
//         );
//       },
//       child: Container(
//         width: 140,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               height: 140,
//               decoration: BoxDecoration(
//                 color: colors[colorIndex],
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Stack(
//                 children: [
//                   Positioned(
//                     top: 8,
//                     left: 8,
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                       decoration: BoxDecoration(
//                         color: Colors.black54,
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(Icons.star, color: Colors.yellow, size: 12),
//                           SizedBox(width: 2),
//                           Text(
//                             movie.rating.toString(),
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 10,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 8),
//             Text(
//               movie.title,
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//               ),
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return Container(
//       height: 80,
//       decoration: BoxDecoration(
//         color: Color(0xFF0A0A0A),
//         border: Border(
//           top: BorderSide(color: Colors.grey[800]!, width: 0.5),
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           _buildBottomNavItem(Icons.apps, 0, true),
//           _buildBottomNavItem(Icons.play_circle_outline, 1, false),
//           _buildBottomNavItem(Icons.live_tv, 2, false),
//           _buildBottomNavItem(Icons.notifications_none, 3, false),
//           _buildBottomNavItem(Icons.settings, 4, false),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBottomNavItem(IconData icon, int index, bool isSelected) {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           _selectedIndex = index;
//         });
//       },
//       child: Container(
//         padding: EdgeInsets.symmetric(vertical: 8),
//         child: Icon(
//           icon,
//           color: isSelected ? Colors.blue[600] : Colors.grey[400],
//           size: 28,
//         ),
//       ),
//     );
//   }
// }
//
// // Movie Detail Screen
// class MovieDetailScreen extends StatefulWidget {
//   final String movieId;
//
//   const MovieDetailScreen({Key? key, required this.movieId}) : super(key: key);
//
//   @override
//   _MovieDetailScreenState createState() => _MovieDetailScreenState();
// }
//
// class _MovieDetailScreenState extends State<MovieDetailScreen> {
//   final MovieRepository _movieRepository = MovieRepositoryImpl();
//   Movie? movie;
//   List<Movie> recommendedMovies = [];
//   bool isLoading = true;
//   bool isFavorite = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadMovieData();
//   }
//
//   void _loadMovieData() async {
//     try {
//       final results = await Future.wait([
//         _movieRepository.getMovieById(widget.movieId),
//         _movieRepository.getMoviesByCategory('recommended'),
//       ]);
//
//       setState(() {
//         movie = results[0] as Movie;
//         recommendedMovies = results[1] as List<Movie>;
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return Scaffold(
//         backgroundColor: Color(0xFF0A0A0A),
//         body: Center(
//           child: CircularProgressIndicator(color: Colors.blue[600]),
//         ),
//       );
//     }
//
//     if (movie == null) {
//       return Scaffold(
//         backgroundColor: Color(0xFF0A0A0A),
//         body: Center(
//           child: Text(
//             'Movie not found',
//             style: TextStyle(color: Colors.white),
//           ),
//         ),
//       );
//     }
//
//     return Scaffold(
//       backgroundColor: Color(0xFF0A0A0A),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildMovieHeader(),
//             _buildMovieInfo(),
//             _buildActionButtons(),
//             _buildCastSection(),
//             _buildRecommendedSection(),
//           ],
//         ),
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(),
//     );
//   }
//
//   Widget _buildMovieHeader() {
//     return Container(
//       height: 500,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             Colors.red[900]!.withOpacity(0.8),
//             Colors.red[700]!.withOpacity(0.6),
//             Colors.transparent,
//           ],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//       ),
//       child: Stack(
//         children: [
//           // Background image placeholder
//           Container(
//             width: double.infinity,
//             height: double.infinity,
//             decoration: BoxDecoration(
//               color: Colors.red[900]!.withOpacity(0.3),
//             ),
//           ),
//           // Status bar
//           Positioned(
//             top: 50,
//             left: 0,
//             right: 0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   margin: EdgeInsets.only(left: 16),
//                   child: GestureDetector(
//                     onTap: () => Navigator.pop(context),
//                     child: Icon(
//                       Icons.arrow_back_ios,
//                       color: Colors.white,
//                       size: 24,
//                     ),
//                   ),
//                 ),
//                 Container(
//                   margin: EdgeInsets.only(right: 16),
//                   child: Text(
//                     '9:41',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // Movie title and info
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               padding: EdgeInsets.all(24),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Colors.transparent,
//                     Colors.black.withOpacity(0.7),
//                     Colors.black,
//                   ],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Expanded(
//                         child: Text(
//                           movie!.title,
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 28,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                       Container(
//                         padding: EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.2),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Icon(
//                           Icons.favorite_border,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 12),
//                   Row(
//                     children: [
//                       ...List.generate(4, (index) => Icon(
//                         Icons.star,
//                         color: Colors.yellow,
//                         size: 20,
//                       )),
//                       Icon(
//                         Icons.star_border,
//                         color: Colors.yellow,
//                         size: 20,
//                       ),
//                       SizedBox(width: 8),
//                       Text(
//                         movie!.rating.toString(),
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                       Spacer(),
//                       Text(
//                         '${movie!.likes ~/ 1000}k',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildMovieInfo() {
//     return Padding(
//       padding: EdgeInsets.all(24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Drama, mystery & thriller',
//             style: TextStyle(
//               color: Colors.grey[400],
//               fontSize: 14,
//             ),
//           ),
//           SizedBox(height: 16),
//           RichText(
//             text: TextSpan(
//               children: [
//                 TextSpan(
//                   text: 'Genre: ',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 TextSpan(
//                   text: movie!.genre,
//                   style: TextStyle(
//                     color: Colors.grey[400],
//                     fontSize: 16,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 16),
//           Text(
//             movie!.description,
//             style: TextStyle(
//               color: Colors.grey[400],
//               fontSize: 14,
//               height: 1.5,
//             ),
//           ),
//           SizedBox(height: 24),
//           Row(
//             children: [
//               TextButton(
//                 onPressed: () {},
//                 child: Text(
//                   'Watch Trailer',
//                   style: TextStyle(color: Colors.blue[600]),
//                 ),
//               ),
//               SizedBox(width: 24),
//               TextButton(
//                 onPressed: () {},
//                 child: Text(
//                   'Other Videos',
//                   style: TextStyle(color: Colors.blue[600]),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildActionButtons() {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 24),
//       child: Column(
//         children: [
//           Container(
//             width: double.infinity,
//             height: 56,
//             child: ElevatedButton(
//               onPressed: () {},
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.blue[600],
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(28),
//                 ),
//               ),
//               child: Text(
//                 'Purchase Now',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 24),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               _buildActionButton(Icons.favorite_border, 'Favorite'),
//               Container(
//                 width: 1,
//                 height: 40,
//                 color: Colors.grey[700],
//               ),
//               _buildActionButton(Icons.star_border, 'Rate'),
//               Container(
//                 width: 1,
//                 height: 40,
//                 color: Colors.grey[700],
//               ),
//               _buildActionButton(Icons.share, 'Share'),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildActionButton(IconData icon, String label) {
//     return GestureDetector(
//       onTap: () {
//         if (label == 'Favorite') {
//           setState(() {
//             isFavorite = !isFavorite;
//           });
//         }
//       },
//       child: Column(
//         children: [
//           Icon(
//             icon,
//             color: Colors.grey[400],
//             size: 24,
//           ),
//           SizedBox(height: 4),
//           Text(
//             label,
//             style: TextStyle(
//               color: Colors.grey[400],
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCastSection() {
//     return Padding(
//       padding: EdgeInsets.all(24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           RichText(
//             text: TextSpan(
//               children: [
//                 TextSpan(
//                   text: 'Cast: ',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 TextSpan(
//                   text: movie!.cast.join(', '),
//                   style: TextStyle(
//                     color: Colors.grey[400],
//                     fontSize: 16,
//                   ),
//                 ),
//                 TextSpan(
//                   text: ' See More',
//                   style: TextStyle(
//                     color: Colors.blue[600],
//                     fontSize: 16,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildRecommendedSection() {
//     return Padding(
//       padding: EdgeInsets.all(24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'For you',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Row(
//                 children: [
//                   Icon(Icons.chevron_left, color: Colors.grey[400]),
//                   Icon(Icons.chevron_right, color: Colors.grey[400]),
//                 ],
//               ),
//             ],
//           ),
//           SizedBox(height: 16),
//           Container(
//             height: 200,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: recommendedMovies.length,
//               itemBuilder: (context, index) {
//                 return Container(
//                   margin: EdgeInsets.only(right: 12),
//                   child: _buildRecommendedCard(recommendedMovies[index]),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildRecommendedCard(Movie movie) {
//     final colors = [Colors.red[800], Colors.purple[600], Colors.brown[400]];
//     final colorIndex = int.parse(movie.id) % colors.length;
//
//     return Container(
//       width: 140,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             height: 140,
//             decoration: BoxDecoration(
//               color: colors[colorIndex],
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Stack(
//               children: [
//                 Positioned(
//                   top: 8,
//                   left: 8,
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                     decoration: BoxDecoration(
//                       color: Colors.black54,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(Icons.star, color: Colors.yellow, size: 12),
//                         SizedBox(width: 2),
//                         Text(
//                           movie.rating.toString(),
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 10,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 8),
//           Text(
//             movie.title,
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//             ),
//             maxLines: 2,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBottomNavigationBar() {
//     return Container(
//       height: 80,
//       decoration: BoxDecoration(
//         color: Color(0xFF0A0A0A),
//         border: Border(
//           top: BorderSide(color: Colors.grey[800]!, width: 0.5),
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           _buildBottomNavItem(Icons.apps, 0, false),
//           _buildBottomNavItem(Icons.play_circle_outline, 1, true),
//           _buildBottomNavItem(Icons.live_tv, 2, false),
//           _buildBottomNavItem(Icons.notifications_none, 3, false),
//           _buildBottomNavItem(Icons.settings, 4, false),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBottomNavItem(IconData icon, int index, bool isSelected) {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: 8),
//       child: Icon(
//         icon,
//         color: isSelected ? Colors.blue[600] : Colors.grey[400],
//         size: 28,
//       ),
//     );
//   }
// }

void main() {
  runApp(ShowMeLiveApp());
}