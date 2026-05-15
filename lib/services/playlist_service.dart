import 'package:just_audio/just_audio.dart';

class PlayingService {
  // Khởi tạo bộ máy phát nhạc của just_audio
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Tạo getter để AudioProvider có thể truy cập và lắng nghe trạng thái (isPlaying)
  AudioPlayer get player => _audioPlayer;

  // Hàm tải nhạc từ Link URL (Online)
  Future<void> loadAudio(String url) async {
    try {
      await _audioPlayer.setUrl(url);
    } catch (e) {
      print("Lỗi tải nhạc trong PlayingService: $e");
    }
  }

  // Các hàm điều khiển cơ bản
  Future<void> play() async {
    await _audioPlayer.play();
  }

  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  Future<void> seek(Duration position) async {
    await _audioPlayer.seek(position);
  }
  
  // Hàm giải phóng bộ nhớ khi tắt app (rất quan trọng để không bị lỗi tràn RAM)
  Future<void> dispose() async {
    await _audioPlayer.dispose();
  }
}