import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_bar.dart';
import '../../cards/music/music_category_card.dart';
import '../../cards/podcast/podcast_category_card.dart';
import '../../providers/music_provider.dart';
import '../../providers/podcast_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final musicState = ref.watch(musicProvider);
    final podcastState = ref.watch(podcastProvider);

    return Scaffold(
      appBar: const CustomAppBar(
        title: "Sonix Home",
        subtitle: "FEEL THE RYTHM",
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AppTheme.sectionVerticalGap,

            // Trending Music Section
            MusicCategoryCard(
              heading: "For You",
              title: "Trending Music",
              songs: musicState.songs.take(2).toList(),
            ),

            AppTheme.sectionVerticalGap,

            // Featured Podcasts Section
            PodcastCategoryCard(
              heading: "Explore",
              title: "Top Podcasts",
              podcasts: podcastState.podcasts.take(2).toList(),
            ),

            AppTheme.sectionVerticalGap,

            // Another Music Section
            MusicCategoryCard(
              heading: "New Releases",
              title: "Fresh Tracks",
              songs: musicState.songs.skip(1).toList(),
            ),

            const SizedBox(height: 120), // Padding for bottom nav
          ],
        ),
      ),
    );
  }
}
