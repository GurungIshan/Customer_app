import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_bloc.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_event.dart';
import 'package:record/record.dart';
import 'package:just_audio/just_audio.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

void showAudioRecorderPopup(BuildContext context) {
  final record = AudioRecorder();
  final player = AudioPlayer();

  String? recordedFilePath;
  bool isRecording = false;
  // ignore: unused_local_variable
  bool isPaused = false;
  bool isPlaying = false;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: const Text("Audio Recorder"),
            content: SizedBox(
              width: 250,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isRecording ? Icons.mic : Icons.mic_none,
                    size: 60,
                    color: isRecording ? Colors.red : Colors.grey,
                  ),
                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: Icon(
                          isRecording ? Icons.pause : Icons.fiber_manual_record,
                        ),
                        color: Colors.red,
                        iconSize: 36,
                        onPressed: () async {
                          if (!await Permission.microphone
                              .request()
                              .isGranted) {
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Microphone permission required"),
                              ),
                            );
                            return;
                          }

                          if (!isRecording) {
                            // start recording
                            final dir = "/storage/emulated/0/Download";
                            final path =
                                "$dir/audio_${DateTime.now().millisecondsSinceEpoch}.m4a";
                            await record.start(
                              const RecordConfig(
                                encoder: AudioEncoder.aacLc,
                                bitRate: 128000,
                                sampleRate: 44100,
                              ),
                              path: path,
                            );
                            setState(() {
                              isRecording = true;
                              recordedFilePath = path;
                            });
                          } else {
                            // pause recording
                            await record.pause();
                            setState(() {
                              isRecording = false;
                              isPaused = true;
                            });
                          }
                        },
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        icon: const Icon(Icons.stop),
                        color: Colors.black,
                        iconSize: 36,
                        onPressed: () async {
                          final path = await record.stop();
                          if (path != null) {
                            setState(() {
                              isRecording = false;
                              isPaused = false;
                              recordedFilePath = path;
                            });
                          }
                        },
                      ),
                    ],
                  ),

                  // Playback controls
                  if (recordedFilePath != null &&
                      File(recordedFilePath!).existsSync()) ...[
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: Icon(
                            isPlaying ? Icons.pause_circle : Icons.play_circle,
                          ),
                          iconSize: 40,
                          color: Colors.blueAccent,
                          onPressed: () async {
                            if (!isPlaying) {
                              await player.setFilePath(recordedFilePath!);
                              await player.play();
                              setState(() => isPlaying = true);
                              player.playerStateStream.listen((state) {
                                if (state.processingState ==
                                    ProcessingState.completed) {
                                  setState(() => isPlaying = false);
                                }
                              });
                            } else {
                              await player.pause();
                              setState(() => isPlaying = false);
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  await player.dispose();
                  await record.dispose();
                  if (!context.mounted) return;
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text("Cancel"),
              ),
              if (recordedFilePath != null)
                ElevatedButton(
                  onPressed: () async {
                    await player.dispose();
                    await record.dispose();
                    if (!context.mounted) return;
                    Navigator.pop(context);
                    Navigator.pop(context);

                    context.read<UploadBloc>().add(
                      UploadAudioEvent(recordedFilePath!),
                    );
                  },
                  child: const Text("Save"),
                ),
            ],
          );
        },
      );
    },
  );
}
