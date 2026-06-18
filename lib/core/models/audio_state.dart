class AudioState {
  final bool isPlaying;
  final String? currentSongUrl;

  const AudioState({required this.isPlaying, required this.currentSongUrl});

  AudioState copyWith({bool? isPlaying, String? currentSongUrl}) {
    return AudioState(
      isPlaying: isPlaying ?? this.isPlaying,
      currentSongUrl: currentSongUrl ?? this.currentSongUrl,
    );
  }
}
