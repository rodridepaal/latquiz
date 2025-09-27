import 'package:flutter/material.dart';
import 'package:olah_data/models/game_store_model.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatelessWidget {
  final GameStore game;
  const DetailPage({super.key, required this.game});

  Future<void> _launchUrl(String url, BuildContext context) async {
    final uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tidak dapat membuka URL: $url')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Terjadi error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 40, 56),
      appBar: AppBar(
        title: Text(game.name),
        backgroundColor: const Color.fromARGB(255, 42, 71, 94),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: const Color.fromARGB(255, 42, 71, 94), width: 2),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6.0),
                child: Image.network(
                  game.imageUrls[0],
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              game.name,
              style: const TextStyle(
                fontSize: 28, 
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 199, 213, 224),
              ),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 42, 71, 94),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "${game.reviewAverage}",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 102, 192, 244),
                        ),
                      ),
                      const Text(
                        "Average Rating",
                        style: TextStyle(fontSize: 12, color: Color.fromARGB(255, 199, 213, 224)),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "${game.reviewCount}",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFC7D5E0),
                        ),
                      ),
                      const Text(
                        "Total Reviews",
                        style: TextStyle(fontSize: 12, color: Color.fromARGB(255, 199, 213, 224)),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        game.price,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 102, 192, 244),
                        ),
                      ),
                      const Text(
                        "Price",
                        style: TextStyle(fontSize: 12, color: Color.fromARGB(255, 199, 213, 224)),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 42, 71, 94),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Tags: ${game.tags.join(', ')}",
                    style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 199, 213, 224)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Release Date: ${game.releaseDate}",
                    style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 199, 213, 224)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              "Deskripsi Gamw",
              style: TextStyle(
                fontSize: 20, 
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 199, 213, 224),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 42, 71, 94),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                game.about,
                style: const TextStyle(
                  fontSize: 16, 
                  height: 1.5,
                  color: Color.fromARGB(255, 199, 213, 224),
                ),
                textAlign: TextAlign.justify,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () => _launchUrl(game.linkStore, context),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: const Color.fromARGB(255, 106, 197, 249),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: const Text(
                "Visit Store oage",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
