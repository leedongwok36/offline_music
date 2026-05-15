class PlaylistModel {
  final String id;
  final String name;
  final List<String> songIds; // Danh sách ID các bài hát
  final DateTime createdAt;
  final String? coverImage;

  PlaylistModel({
    required this.id,
    required this.name,
    required this.songIds,
    required this.createdAt,
    this.coverImage,
  });

  factory PlaylistModel.fromJson(Map<String, dynamic> json) {
    return PlaylistModel(
      id: json['id'],
      name: json['name'],
      // SỬA LỖI Ở ĐÂY: Ép kiểu List<dynamic> sang List<String>
      songIds: List<String>.from(json['songIds'] ?? []), 
      createdAt: DateTime.parse(json['createdAt']),
      coverImage: json['coverImage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'songIds': songIds,
      'createdAt': createdAt.toIso8601String(),
      'coverImage': coverImage,
    };
  }
}