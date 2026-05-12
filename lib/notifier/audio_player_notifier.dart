import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import '../../models/podcast.dart';

class AudioPlayerNotifier extends StateNotifier<bool> {
  late AudioPlayer _player;

  AudioPlayerNotifier() : super(false) {
    _player = AudioPlayer();
    _player.playerStateStream.listen((state) {
      if (mounted) {
        this.state = state.playing;
      }
    });
  }

  Future<void> playAudio({
    required String id,
    required String title,
    required String artist,
    required String posterUrl,
    required String audioUrl,
    required String album,
  }) async {
    try {
      await _player.setAudioSource(
        AudioSource.uri(
          Uri.parse('asset:///$audioUrl'),
          tag: MediaItem(
            id: id,
            album: album,
            title: title,
            artist: artist,
            artUri: Uri.parse('asset:///$posterUrl'),
          ),
        ),
      );
      _player.play();
    } catch (e) {
      debugPrint("Error playing audio: $e");
    }
  }

  Future<void> playPodcast(Podcast podcast) async {
    await playAudio(
      id: podcast.id,
      title: podcast.title,
      artist: podcast.podcaster,
      posterUrl: podcast.posterUrl,
      audioUrl: podcast.audioUrl,
      album: podcast.category,
    );
  }

  void togglePlay() {
    if (_player.playing) {
      _player.pause();
    } else {
      _player.play();
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}

final audioPlayerProvider = StateNotifierProvider<AudioPlayerNotifier, bool>((
  ref,
) {
  return AudioPlayerNotifier();
});
