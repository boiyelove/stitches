enum RepeatMode { off, one, all }

class PlaybackState {
  final bool isPlaying;
  final bool isShuffled;
  final RepeatMode repeatMode;
  final Duration position;
  final Duration duration;
  final double volume;

  const PlaybackState({
    this.isPlaying = false,
    this.isShuffled = false,
    this.repeatMode = RepeatMode.off,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.volume = 1.0,
  });

  PlaybackState copyWith({
    bool? isPlaying,
    bool? isShuffled,
    RepeatMode? repeatMode,
    Duration? position,
    Duration? duration,
    double? volume,
  }) {
    return PlaybackState(
      isPlaying: isPlaying ?? this.isPlaying,
      isShuffled: isShuffled ?? this.isShuffled,
      repeatMode: repeatMode ?? this.repeatMode,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      volume: volume ?? this.volume,
    );
  }
}

