import 'package:just_audio/just_audio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'audio_player_service.g.dart';

@Riverpod(keepAlive: true)
AudioPlayerService audioPlayerService(Ref ref) {
  return AudioPlayerService();
}

class AudioPlayerService {
  final AudioPlayer _player = AudioPlayer();

  Future<void> playSong(String url) async {
    await _player.setUrl(url);
    await _player.play();
  }

  Future<void> pauseSong() async {
    await _player.pause();
  }

  Future<void> stopSong() async {
    await _player.stop();
  }

  AudioPlayer get player => _player;
}
