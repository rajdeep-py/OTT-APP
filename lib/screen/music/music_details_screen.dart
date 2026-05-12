import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../models/music.dart';
import '../../widgets/app_bar.dart';
import '../../cards/music/music_header_card.dart';
import '../../cards/music/music_suggestions_card.dart';
import '../../notifier/audio_player_notifier.dart';
import '../../providers/music_provider.dart';

class MusicDetailsScreen extends ConsumerStatefulWidget {
  final Music music;

  const MusicDetailsScreen({super.key, required this.music});

  @override
  ConsumerState<MusicDetailsScreen> createState() => _MusicDetailsScreenState();
}

class _MusicDetailsScreenState extends ConsumerState<MusicDetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(audioPlayerProvider.notifier).playAudio(
        id: widget.music.id,
        title: widget.music.title,
        artist: widget.music.artist,
        posterUrl: widget.music.posterUrl,
        audioUrl: widget.music.audioUrl,
        album: widget.music.category,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final isPlaying = ref.watch(audioPlayerProvider);
    final allSongs = ref.watch(musicProvider).songs;
    final suggestions = allSongs.where((s) => s.id != widget.music.id).toList();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
        title: "",
        showBackButton: true,
        onBackTap: () => Navigator.pop(context),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            MusicHeaderCard(
              music: widget.music,
              isPlaying: isPlaying,
              onPlayToggle: () => ref.read(audioPlayerProvider.notifier).togglePlay(),
            ),
            AppTheme.sectionVerticalGap,
            MusicSuggestionsCard(suggestions: suggestions),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
