import 'package:client/core/models/audio_state.dart';
import 'package:client/core/services/audio_player_service.dart';
import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'audio_viewmodel.g.dart';

@Riverpod(keepAlive: true)
class AudioViewmodel extends _$AudioViewmodel {
  @override
  AudioState build() {
    return const AudioState(isPlaying: false, currentSongUrl: null);
  }

  Future<void> playSong(String url) async {
    state = AudioState(isPlaying: true, currentSongUrl: url);

    final playerService = ref.read(audioPlayerServiceProvider);

    await playerService.playSong(url);

    print('AFTER $state');
  }

  Future<void> pausesong() async {
    final playerService = ref.read(audioPlayerServiceProvider);

    await playerService.pauseSong();

    state = state.copyWith(isPlaying: false);

    print('AFTER PAUSE: $state');
  }
}
