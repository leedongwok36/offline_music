import 'package:flutter/material.dart';
import '../models/song_model.dart';
import 'now_playing_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Song currentSong = songList[0];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212), // Màu nền tối giống hình 1
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: 60),
              // Phần icon trái tim và tiêu đề "Liked Songs"
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Icon(Icons.favorite, color: Colors.white, size: 30),
                    SizedBox(width: 15),
                    Text("Your Playlist", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: songList.length,
                  itemBuilder: (context, index) {
                    final song = songList[index];
                    return ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: Image.asset(song.imagePath, width: 50, height: 50, fit: BoxFit.cover),
                      ),
                      title: Text(song.title, style: TextStyle(color: Colors.white)),
                      subtitle: Text(song.artist, style: TextStyle(color: Colors.grey)),
                      trailing: Icon(Icons.more_vert, color: Colors.white),
                      onTap: () {
                        setState(() { currentSong = song; });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
          // Mini Player nằm ở dưới cùng
          Align(
            alignment: Alignment.bottomCenter,
            child: GestureDetector(
              onTap: () {
                // Nhấn vào Mini Player để mở Full Player (Hình 2)
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => PlayerScreen(song: currentSong),
                ));
              },
              child: Container(
                margin: EdgeInsets.all(10),
                height: 70,
                decoration: BoxDecoration(
                  color: Color(0xFF2A2A2A),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: Image.asset(currentSong.imagePath, width: 50, height: 50, fit: BoxFit.cover),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(currentSong.title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          Text(currentSong.artist, style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    Icon(Icons.bluetooth, color: Colors.green, size: 20),
                    IconButton(icon: Icon(Icons.play_arrow, color: Colors.white), onPressed: () {}),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}