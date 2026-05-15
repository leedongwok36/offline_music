import 'package:just_audio/just_audio.dart';

class AudioPlayerService {
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Getter để Provider có thể truy cập
  AudioPlayer get player => _audioPlayer;

  Future<void> loadAudio(String url) async {
    try {
      await _audioPlayer.setUrl(url);
    } catch (e) {
      print("Lỗi tải nhạc: $e");
    }
  }

  Future<void> play() async => await _audioPlayer.play();
  Future<void> pause() async => await _audioPlayer.pause();
  Future<void> seek(Duration position) async => await _audioPlayer.seek(position);
}