import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; // Đảm bảo bạn đã tạo file này trong thư mục screens

void main() {
  // Tên ở đây phải TRÙNG KHỚP với tên class bên dưới
  runApp(const OfflineMusicPlayerApp()); 
}

class OfflineMusicPlayerApp extends StatelessWidget {
  const OfflineMusicPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Offline Music Player',
      debugShowCheckedModeBanner: false,
      
      // Thiết lập Theme tối theo đúng tone màu của Hình 1 và Hình 2
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF1DB954), // Xanh Spotify
        scaffoldBackgroundColor: const Color(0xFF121212), // Nền đen
        
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
        ),
      ),
      
      // Chạy màn hình Home (Hình 1) đầu tiên
      home: HomeScreen(), 
    );
  }
}