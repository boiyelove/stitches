class Song {
  final String id;
  final String title;
  final String artist;
  final String url;
  final String? albumArt;
  final Duration duration;

  const Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.url,
    this.albumArt,
    required this.duration,
  });
}

