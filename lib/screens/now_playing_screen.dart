import 'package:flutter/material.dart';
import '../models/song_model.dart';

class PlayerScreen extends StatelessWidget {
  final Song song;
  const PlayerScreen({super.key, required this.song});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          // Gradient đúng theo màu sắc hình 2 (Tối dần xuống dưới)
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4D3A6D), Color(0xFF121212)],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 50),
            // Nút thu nhỏ bên trái - Khi nhấn quay về Mini Player (Pop screen)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 35),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text("NOW PLAYING", style: TextStyle(color: Colors.white, letterSpacing: 1.5, fontSize: 12)),
                  Icon(Icons.more_horiz, color: Colors.white),
                ],
              ),
            ),
            Spacer(),
            // Ảnh bìa Album lớn
            Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(image: AssetImage(song.imagePath), fit: BoxFit.cover),
                boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 20, offset: Offset(0, 10))],
              ),
            ),
            Spacer(),
            // Tên bài hát và Ca sĩ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(song.title, style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                      Text(song.artist, style: TextStyle(color: Colors.grey, fontSize: 18)),
                    ],
                  ),
                  Icon(Icons.favorite_border, color: Colors.white, size: 30),
                ],
              ),
            ),
            // Thanh tiến trình (Slider)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              child: Column(
                children: [
                  Slider(value: 0.3, onChanged: (v) {}, activeColor: Colors.white, inactiveColor: Colors.white24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("1:20", style: TextStyle(color: Colors.grey, fontSize: 12)),
                        Text("3:45", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Bộ điều khiển: Shuffle, Prev, Play/Pause, Next, Repeat
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.shuffle, color: Colors.green, size: 28),
                  Icon(Icons.skip_previous, color: Colors.white, size: 45),
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.play_arrow, color: Colors.black, size: 40),
                  ),
                  Icon(Icons.skip_next, color: Colors.white, size: 45),
                  Icon(Icons.repeat, color: Colors.white, size: 28),
                ],
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}