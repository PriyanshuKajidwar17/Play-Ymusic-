class Song {

  final String id;
  final String title;
  final String artist;
  final String imageUrl;
  final String audioUrl;

  Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.imageUrl,
    required this.audioUrl,
  });

  factory Song.fromJson(Map<String, dynamic> json) {

    return Song(
      id: json["trackId"].toString(),
      title: json["trackName"] ?? "Unknown Song",
      artist: json["artistName"] ?? "Unknown Artist",
      imageUrl: json["artworkUrl100"] ?? "",
      audioUrl: json["previewUrl"] ?? "",
    );

  }

}