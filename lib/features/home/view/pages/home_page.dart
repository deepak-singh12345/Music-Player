import 'package:client/core/services/audio_player_service.dart';
import 'package:client/core/viewmodel/audio_viewmodel.dart';
import 'package:client/features/home/view/pages/upload_song_page.dart';
import 'package:client/features/home/viewmodel/song_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final songsAsync = ref.watch(getAllSongsProvider);

    final audioState = ref.watch(audioViewmodelProvider);

    print(
      'UI => playing=${audioState.isPlaying}, current=${audioState.currentSongUrl}',
    );

    return Scaffold(
      backgroundColor: Color(0xff131313),
      appBar: AppBar(
        backgroundColor: Color(0xff131313),
        scrolledUnderElevation: 0,
        title: Text(
          'Melody',
          style: TextStyle(
            fontSize: 24,
            color: Color(0xffC0C1FF),
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const UploadSongPage()),
              );
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: songsAsync.when(
        data: (songs) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(getAllSongsProvider);
              await ref.read(getAllSongsProvider.future);
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Good Evening',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Color(0xffE5E2E1),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'All Songs',
                  style: TextStyle(fontSize: 20, color: Color(0xffE5E2E1)),
                ),

                const SizedBox(height: 16),

                ...songs.map((song) {
                  final isCurrentSong =
                      audioState.currentSongUrl == song.audioUrl;

                  final isPlaying = isCurrentSong && audioState.isPlaying;

                  print(
                    'song=${song.name} current=$isCurrentSong playing=$isPlaying',
                  );
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      color: const Color(0xff1E1E1E),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                song.thumbnailUrl,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 60,
                                    height: 60,
                                    alignment: Alignment.center,
                                    color: Colors.grey.shade800,
                                    child: const Icon(
                                      Icons.music_note,
                                      color: Colors.white,
                                    ),
                                  );
                                },
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    song.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    song.artist,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xffA0A0A0),
                                      fontSize: 14,
                                    ),
                                  ),

                                  const SizedBox(height: 2),

                                  Text(
                                    song.genre,
                                    style: const TextStyle(
                                      color: Color(0xff7C7C7C),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              onPressed: () async {
                                final audioVM = ref.read(
                                  audioViewmodelProvider.notifier,
                                );

                                final currentState = ref.read(
                                  audioViewmodelProvider,
                                );

                                final isCurrentSong =
                                    currentState.currentSongUrl ==
                                    song.audioUrl;

                                final isPlayingCurrentSong =
                                    isCurrentSong && currentState.isPlaying;

                                if (isPlayingCurrentSong) {
                                  await audioVM.pausesong();
                                } else {
                                  await audioVM.playSong(song.audioUrl);
                                }
                              },
                              icon: Text(
                                isPlaying ? 'PAUSE' : 'PLAY',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        },

        loading: () => const Center(child: CircularProgressIndicator()),

        error: (error, stackTrace) => Center(child: Text(error.toString())),
      ),
    );
  }
}
