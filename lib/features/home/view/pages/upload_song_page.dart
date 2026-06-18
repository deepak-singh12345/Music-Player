import 'package:client/core/failure/failure.dart';
import 'package:client/core/utils.dart';
import 'package:client/features/home/viewmodel/song_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

class UploadSongPage extends ConsumerStatefulWidget {
  const UploadSongPage({super.key});

  @override
  ConsumerState<UploadSongPage> createState() => _UploadSongPageState();
}

class _UploadSongPageState extends ConsumerState<UploadSongPage> {
  final _formKey = GlobalKey<FormState>();
  final songNameController = TextEditingController();
  final artistController = TextEditingController();
  final genreController = TextEditingController();
  DateTime? selectedDate;

  File? selectedAudio;
  File? selectedThumbnail;

  late final ProviderSubscription subscription;

  @override
  void initState() {
    super.initState();

    subscription = ref.listenManual(songViewModelProvider, (previous, next) {
      if (next is AsyncData) {
        final song = next.value;

        if (song != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Song Uploaded successfully')),
          );
          Navigator.pop(context);
        }
      } else if (next is AsyncError) {
        final error = next.error;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              error is AppFailure ? error.message : 'Something went wrong',
            ),
          ),
        );
      }
    });
  }

  Future<void> selectDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  @override
  void dispose() {
    subscription.close();
    songNameController.dispose();
    artistController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final uploadState = ref.watch(songViewModelProvider);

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
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Upload your music',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Color(0xffE5E2E1),
                  ),
                ),
                Text(
                  'Share your sounds with the world. Supported formats MP3, WAV, FLAC',
                  style: TextStyle(fontSize: 14, color: Color(0xffC7C4D7)),
                ),

                const SizedBox(height: 20),

                GestureDetector(
                  onTap: () async {
                    final audio = await pickAudio();

                    if (audio != null) {
                      setState(() {
                        selectedAudio = audio;
                      });
                    }
                  },
                  child: DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      radius: Radius.circular(8),
                      dashPattern: [5, 5],
                      strokeWidth: 2,
                      padding: EdgeInsets.all(16),
                      color: Color(0xff464554),
                    ),
                    child: SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xff2A2A2A),
                            ),
                            child: Icon(
                              CupertinoIcons.add_circled,
                              color: Color(0xffC0C1FF),
                              size: 40,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            selectedAudio == null
                                ? 'Click to add audio'
                                : selectedAudio!.path.split('/').last,
                            style: TextStyle(
                              fontSize: 20,
                              color: Color(0xffE5E2E1),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Maximym file size: 50MB',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xffC7C4D7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Song Title',
                  style: TextStyle(fontSize: 12, color: Color(0XFFC7C4D7)),
                ),
                const SizedBox(height: 5),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xff2A2A2A),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextFormField(
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter song name';
                      }
                      return null;
                    },
                    controller: songNameController,
                    style: TextStyle(color: Color(0xffE5E2E1)),
                    decoration: const InputDecoration(
                      hintText: 'e.g. Midnight City',
                      hintStyle: TextStyle(color: Color(0xff6B7280)),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                Text(
                  'Artist Name',
                  style: TextStyle(fontSize: 12, color: Color(0XFFC7C4D7)),
                ),
                const SizedBox(height: 5),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xff2A2A2A),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextFormField(
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter artist name';
                      }
                      return null;
                    },
                    controller: artistController,
                    style: TextStyle(color: Color(0xffE5E2E1)),
                    decoration: const InputDecoration(
                      hintText: 'e.g. Neon Horizon',
                      hintStyle: TextStyle(color: Color(0xff6B7280)),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                Text(
                  'Genre',
                  style: TextStyle(fontSize: 12, color: Color(0XFFC7C4D7)),
                ),
                const SizedBox(height: 5),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xff2A2A2A),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextFormField(
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter genre';
                      }
                      return null;
                    },
                    controller: genreController,
                    style: TextStyle(color: Color(0xffE5E2E1)),
                    decoration: const InputDecoration(
                      hintText: 'Electronic',
                      hintStyle: TextStyle(color: Color(0xffE5E2E1)),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                Text(
                  'Release Date',
                  style: TextStyle(fontSize: 12, color: Color(0XFFC7C4D7)),
                ),
                const SizedBox(height: 5),
                GestureDetector(
                  onTap: selectDate,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      selectedDate == null
                          ? 'Select Release Date'
                          : DateFormat('yyyy-MM-dd').format(selectedDate!),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                Text(
                  'Artwork [Poster]',
                  style: TextStyle(fontSize: 12, color: Color(0XFFC7C4D7)),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () async {
                        final image = await pickImage();

                        if (image != null) {
                          setState(() {
                            selectedThumbnail = image;
                          });
                        }
                      },
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: const Color(0xff201f1f),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: selectedThumbnail != null
                                  ? Image.file(
                                      selectedThumbnail!,
                                      width: 94,
                                      height: 94,
                                      fit: BoxFit.cover,
                                    )
                                  : Image.asset(
                                      'assets/images/select_img.png',
                                      width: 94,
                                      height: 94,
                                      fit: BoxFit.cover,
                                    ),
                            ),

                            const Icon(
                              CupertinoIcons.pencil,
                              color: Colors.white,
                              size: 32,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Upload a square image (min. 1000x1000px) for the best look on high res displays.',
                            style: TextStyle(
                              color: Color(0xffc7c4d7),
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            'Select File',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xffc0c1ff),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Divider(thickness: 1),
                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xffc0c1ff),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(50),
                      ),
                    ),
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      }
                      if (selectedAudio == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please select audio')),
                        );
                        return;
                      }
                      if (selectedThumbnail == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please select thumbnail'),
                          ),
                        );
                        return;
                      }
                      if (selectedDate == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please select release date'),
                          ),
                        );
                        return;
                      }

                      ref
                          .read(songViewModelProvider.notifier)
                          .uploadSong(
                            name: songNameController.text.trim(),
                            artist: artistController.text.trim(),
                            genre: genreController.text.trim(),
                            releaseDate: DateFormat(
                              'yyyy-MM-dd',
                            ).format(selectedDate!),
                            audio: selectedAudio!,
                            thumbnail: selectedThumbnail!,
                          );
                    },
                    child: uploadState.isLoading
                        ? const CircularProgressIndicator()
                        : const Text(
                            'Publish',
                            style: TextStyle(
                              fontSize: 20,
                              color: Color(0xff1000A9),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text(
                    'Save Draft',
                    style: TextStyle(fontSize: 12, color: Color(0xffc7c4d7)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
