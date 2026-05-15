class Song {
  final String title;
  final String artist;
  final String imagePath;
  final String audioPath;

  Song({
    required this.title,
    required this.artist,
    required this.imagePath,
    required this.audioPath,
  });
}

// DỮ LIỆU MẪU: Chỉnh sửa tại đây để khớp với file bạn up lên
List<Song> songList = [
  Song(
    title: "Tuyển bạn gái",
    artist: "Chillies",
    imagePath: "assets/image/tuyenbangai.jpg", // <--- THAY LINK HÌNH TƯƠNG ỨNG
    audioPath: "assets/audio/Tuyển Bạn Gái.mp3",   // <--- THAY LINK NHẠC TƯƠNG ỨNG
  ),
  Song(
    title: "Tấm Lòng Cửu Long",
    artist: "Ricky Strart",
    imagePath: "assets/audio/tamlongcuulong.jpg",
    audioPath: "assets/audio/Tấm Lòng Cửu Long.mp3",
  ),
  Song(
    title: "Hẹn hò nhưng không yêu",
    artist: "Remix",
    imagePath: "assets/image/henhonhungkoiu.jpg",
    audioPath: "assets/audio/Hẹn Hò Nhưng Không Yêu (Thazh x Đông Remix).mp3",
  ),
  Song(
    title: "Dạo bước HongKong",
    artist: "Remix",
    imagePath: "assets/image/henhonhungkoiu.jpg",
    audioPath: "assets/audio/Dạo Bước Hongkong 1999 _ 漫步香港1999.mp3",
  ),
  Song(
    title: "Hẹn ước xin khuất lời",
    artist: "Quốc Thiên",
    imagePath: "assets/image/henuocxinkhatloi.jpg",
    audioPath: "assets/audio/Hẹn Ước Xin Khuất Lời (Theme Song From _Hẹn Em Ngày Nhật Thực_).mp3",
  ),
];