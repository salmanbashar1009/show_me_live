import 'package:flutter/material.dart';

class VideoPlayScreen extends StatelessWidget {
  const VideoPlayScreen({super.key});

  final List<Map<String, dynamic>> movies = const [
    {
      'title': 'In The Lost Lands (2025)',
      'genre': 'Drama, mystery & thriller',
      'times': ['3:30 pm', '12:30 pm'],
      'image': 'assets/images/movie-1.png'
    },
    {
      'title': 'Rule Breakers (2025)',
      'genre': 'Drama and mystery',
      'times': ['2:30 pm'],
      'image': 'assets/images/movie-1.png'
    },
    {
      'title': 'Companion (2025)',
      'genre': 'Comedy, Horror, Drama, mystery & thriller',
      'times': ['7:30 pm', '1:30 pm'],
      'image': 'assets/images/movie-1.png'
    },
    {
      'title': 'Heart Eyes (2025)',
      'genre': 'Drama',
      'times': ['6:00 pm'],
      'image': 'assets/images/movie-1.png'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: Column(
        children: [
          // Video preview section
          Container(
            height: 250,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('assets/images/event.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Icon(Icons.play_circle_outline, size: 60, color: Colors.blue),
                ),
                Positioned(
                  top: 16,
                  left: 16,
                  child: Text('9:41', style: TextStyle(color: Colors.grey[400])),
                ),
                Positioned(
                  bottom: 8,
                  left: 8,
                  right: 8,
                  child: Row(
                    children: [
                      const Text('00:56', style: TextStyle(color: Colors.white)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: 0.2,
                          color: Colors.blue,
                          backgroundColor: Colors.white12,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('01:23:30', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Video title and description
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Video Name of Title text Here Input',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text(
                  'movie details here this is just demo text here Thanks in advance. Read more...',
                  style: TextStyle(color: Colors.grey[400], fontSize: 14),
                ),
              ],
            ),
          ),

          // Movie list
          Expanded(
            child: ListView.builder(
              itemCount: movies.length,
              itemBuilder: (_, index) {
                final movie = movies[index];
                return Container(
                  color: const Color(0xFF1A1A1A),
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  padding: const EdgeInsets.only(right: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        movie['image'],
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(movie['title'], style: const TextStyle(color: Colors.white)),
                            const SizedBox(height: 4),
                            Text(movie['genre'], style: TextStyle(color: Colors.grey[400])),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          for (var time in movie['times'])
                            Text(time, style: const TextStyle(color: Colors.blue)),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
