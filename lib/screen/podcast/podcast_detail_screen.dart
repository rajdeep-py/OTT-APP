import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../models/podcast.dart';
import '../../widgets/app_bar.dart';
import '../../cards/podcast/podcast_header_card.dart';
import '../../cards/podcast/podcast_suggestions_card.dart';
import '../../notifier/audio_player_notifier.dart';
import '../../providers/podcast_provider.dart';

class PodcastDetailScreen extends ConsumerStatefulWidget {
  final Podcast podcast;

  const PodcastDetailScreen({super.key, required this.podcast});

  @override
  ConsumerState<PodcastDetailScreen> createState() => _PodcastDetailScreenState();
}

class _PodcastDetailScreenState extends ConsumerState<PodcastDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Auto play when opening detail
    Future.microtask(() {
      ref.read(audioPlayerProvider.notifier).playPodcast(widget.podcast);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isPlaying = ref.watch(audioPlayerProvider);
    final allPodcasts = ref.watch(podcastProvider).podcasts;
    final suggestions = allPodcasts.where((p) => p.id != widget.podcast.id).toList();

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
            PodcastHeaderCard(
              podcast: widget.podcast,
              isPlaying: isPlaying,
              onPlayToggle: () => ref.read(audioPlayerProvider.notifier).togglePlay(),
            ),
            AppTheme.sectionVerticalGap,
            PodcastSuggestionsCard(suggestions: suggestions),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
