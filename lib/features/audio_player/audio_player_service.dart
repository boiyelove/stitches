import 'package:just_audio/just_audio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/song.dart';
import '../../models/playback_state.dart';

class AudioPlayerService {
  final AudioPlayer _player = AudioPlayer();
  List<Song> _queue = [];
  int _currentIndex = 0;
  bool _isShuffled = false;
  RepeatMode _repeatMode = RepeatMode.off;

  AudioPlayer get player => _player;
  List<Song> get queue => _queue;
  int get currentIndex => _currentIndex;
  Song? get currentSong => _queue.isEmpty ? null : _queue[_currentIndex];

  Future<void> setQueue(List<Song> songs, {int startIndex = 0}) async {
    _queue = songs;
    _currentIndex = startIndex;
    if (_queue.isNotEmpty) {
      await _player.setUrl(_queue[_currentIndex].url);
    }
  }

  Future<void> play() async {
    await _player.play();
  }

  Future<void> pause() async {
    await _player.pause();
  }

  Future<void> next() async {
    if (_queue.isEmpty) return;

    if (_repeatMode == RepeatMode.one) {
      await _player.seek(Duration.zero);
      await _player.play();
      return;
    }

    if (_currentIndex < _queue.length - 1) {
      _currentIndex++;
    } else if (_repeatMode == RepeatMode.all) {
      _currentIndex = 0;
    } else {
      return;
    }

    await _player.setUrl(_queue[_currentIndex].url);
    await _player.play();
  }

  Future<void> previous() async {
    if (_queue.isEmpty) return;

    if (_currentIndex > 0) {
      _currentIndex--;
    } else if (_repeatMode == RepeatMode.all) {
      _currentIndex = _queue.length - 1;
    } else {
      return;
    }

    await _player.setUrl(_queue[_currentIndex].url);
    await _player.play();
  }

  Future<void> seek(Duration position) async {
    await _player.seek(position);
  }

  Future<void> setVolume(double volume) async {
    await _player.setVolume(volume);
  }

  void toggleShuffle() {
    _isShuffled = !_isShuffled;
    if (_isShuffled) {
      final currentSong = _queue[_currentIndex];
      _queue.shuffle();
      _currentIndex = _queue.indexOf(currentSong);
    }
  }

  void toggleRepeat() {
    _repeatMode = switch (_repeatMode) {
      RepeatMode.off => RepeatMode.all,
      RepeatMode.all => RepeatMode.one,
      RepeatMode.one => RepeatMode.off,
    };
  }

  void addToQueue(Song song) {
    _queue.add(song);
  }

  void removeFromQueue(int index) {
    if (index < _queue.length) {
      _queue.removeAt(index);
      if (index < _currentIndex) {
        _currentIndex--;
      }
    }
  }

  void dispose() {
    _player.dispose();
  }
}

final audioPlayerServiceProvider = Provider<AudioPlayerService>((ref) {
  final service = AudioPlayerService();
  ref.onDispose(() => service.dispose());
  return service;
});

class CurrentSongNotifier extends StateNotifier<Song?> {
  CurrentSongNotifier(this.ref) : super(null);

  final Ref ref;

  void updateSong() {
    state = ref.read(audioPlayerServiceProvider).currentSong;
  }
}

final currentSongProvider = StateNotifierProvider<CurrentSongNotifier, Song?>((ref) {
  return CurrentSongNotifier(ref);
});

final playerStateProvider = StreamProvider<PlaybackState>((ref) {
  final service = ref.watch(audioPlayerServiceProvider);
  final player = service.player;

  return player.playerStateStream.map((playerState) {
    return PlaybackState(
      isPlaying: playerState.playing,
      position: player.position,
      duration: player.duration ?? Duration.zero,
      volume: player.volume,
    );
  });
});

class QueueStateNotifier extends StateNotifier<List<Song>> {
  QueueStateNotifier(this.ref) : super([]);

  final Ref ref;

  void updateQueue() {
    state = ref.read(audioPlayerServiceProvider).queue;
  }
}

final queueStateProvider = StateNotifierProvider<QueueStateNotifier, List<Song>>((ref) {
  return QueueStateNotifier(ref);
});

