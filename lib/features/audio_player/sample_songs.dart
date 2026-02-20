import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/song.dart';

final sampleSongsProvider = Provider<List<Song>>((ref) {
  return [
    const Song(
      id: '1',
      title: 'Ambient Relaxation',
      artist: 'Sample Artist',
      url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
      duration: Duration(minutes: 3, seconds: 30),
    ),
    const Song(
      id: '2',
      title: 'Peaceful Morning',
      artist: 'Sample Artist',
      url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
      duration: Duration(minutes: 4, seconds: 15),
    ),
    const Song(
      id: '3',
      title: 'Focus Flow',
      artist: 'Sample Artist',
      url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
      duration: Duration(minutes: 3, seconds: 45),
    ),
  ];
});
