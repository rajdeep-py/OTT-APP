import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_bar.dart';
import '../../cards/podcast/podcast_category_card.dart';
import '../../providers/podcast_provider.dart';

class ExplorePodcastScreen extends ConsumerWidget {
  const ExplorePodcastScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final podcastState = ref.watch(podcastProvider);

    // Group podcasts by category for display
    final categories = ['Spiritual', 'Technology', 'Lifestyle'];

    return Scaffold(
      appBar: CustomAppBar(
        title: "Explore Podcasts",
        subtitle: "DISCOVER NEW VOICES",
        actions: [
          IconButton(
            icon: const Icon(IconsaxPlusLinear.search_normal_1),
            onPressed: () => context.push('/search-podcast'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AppTheme.sectionVerticalGap,
            ...categories.map((cat) {
              final catPodcasts = podcastState.podcasts
                  .where((p) => p.category == cat)
                  .toList();
              return Column(
                children: [
                  PodcastCategoryCard(
                    heading: "Featured",
                    title: cat,
                    podcasts: catPodcasts,
                  ),
                  AppTheme.sectionVerticalGap,
                ],
              );
            }),
            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }
}
