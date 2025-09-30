import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:latihan_quiz/models/movie_list.dart';

class DetailPage extends StatelessWidget {
  final MovieModel movie;

  const DetailPage({super.key, required this.movie});

  Future<void> _launchURL() async {
    final uri = Uri.parse(movie.movieUrl);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Gagal membuka URL");
    }
  }

  void _showFullPoster(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(backgroundColor: Colors.black),
          body: Center(
            child: InteractiveViewer(
              child: Image.network(movie.imgUrl, fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.pink.shade400,
        title: Text(
          movie.title,
          style: GoogleFonts.poppins(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => _showFullPoster(context),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  movie.imgUrl,
                  width: double.infinity,
                  height: 400,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "${movie.title} (${movie.year})",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.pink.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Genre: ${movie.genre}",
              style: GoogleFonts.poppins(color: Colors.black87),
            ),
            Text(
              "Director: ${movie.director}",
              style: GoogleFonts.poppins(color: Colors.black87),
            ),
            const SizedBox(height: 8),
            Text(
              "Casts:",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: Colors.pink.shade400,
              ),
            ),
            ...movie.casts.map(
              (c) => Text(
                "• $c",
                style: GoogleFonts.poppins(color: Colors.black87),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Rating: ⭐ ${movie.rating}",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Synopsis",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.pink.shade400,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              movie.synopsis,
              style: GoogleFonts.poppins(
                color: Colors.black87,
                height: 1.5,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink.shade400,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _launchURL,
                child: Text(
                  "Lihat Selengkapnya",
                  style: GoogleFonts.poppins(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
