import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Keeping light for consistency
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'ज्ञान भंडार (Videos)',
          style: GoogleFonts.poppins(
            color: const Color(0xFF1A1A1A),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          // Featured / Trending Section (Horizontal)
          SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _TrendingVideoCard(
                  title: 'जैविक खेती कैसे करें?',
                  duration: '10:25',
                  views: '1.2M views',
                  color: Colors.green.shade800,
                ),
                _TrendingVideoCard(
                  title: 'नया ट्रैक्टर लोन',
                  duration: '05:40',
                  views: '500K views',
                  color: Colors.blue.shade800,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 25),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'नवीनतम (Latest)',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 15),

          // Vertical Feed
          const _VideoListTile(
            title: 'गेहूं की फसल में पानी कब दें?',
            author: 'Dr. Ramesh Kumar',
            imageColor: Colors.orange,
          ),
          const _VideoListTile(
            title: 'कीटनाशक का सही प्रयोग',
            author: 'Kisan Call Center',
            imageColor: Colors.purple,
          ),
           const _VideoListTile(
            title: 'मंडी भाव आज के',
            author: 'Local Mandi Updates',
            imageColor: Colors.teal,
          ),
        ],
      ),
    );
  }
}

class _TrendingVideoCard extends StatelessWidget {
  final String title;
  final String duration;
  final String views;
  final Color color;

  const _TrendingVideoCard({
    required this.title,
    required this.duration,
    required this.views,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
            image: NetworkImage('https://images.unsplash.com/photo-1592982537447-6f2a6a0c7c18?q=80&w=2070&auto=format&fit=crop'), // Placeholder
            fit: BoxFit.cover,
            opacity: 0.6,
        ),
      ),
      child: Stack(
        children: [
          // Play Icon Center
          Center(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 30),
            ),
          ),
          // Info Bottom
          Positioned(
            bottom: 15,
            left: 15,
            right: 15,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      views,
                      style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        duration,
                        style: GoogleFonts.poppins(color: Colors.white, fontSize: 10),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VideoListTile extends StatelessWidget {
  final String title;
  final String author;
  final Color imageColor;

  const _VideoListTile({
    required this.title,
    required this.author,
    required this.imageColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Thumbnail
          Container(
            width: 100,
            height: 70,
            decoration: BoxDecoration(
              color: imageColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              image: const DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1628352081506-83c43123ed6d?q=80&w=2127&auto=format&fit=crop'),
                fit: BoxFit.cover,
              )
            ),
            child: const Center(
              child: Icon(Icons.play_circle_fill, color: Colors.white70, size: 30),
            ),
          ),
          const SizedBox(width: 15),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: const Color(0xFF1A1A1A),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  author,
                  style: GoogleFonts.poppins(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_vert_rounded, color: Colors.grey),
        ],
      ),
    );
  }
}