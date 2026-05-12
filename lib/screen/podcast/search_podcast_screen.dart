import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_bar.dart';
import '../../providers/podcast_provider.dart';
import 'package:go_router/go_router.dart';

class SearchPodcastScreen extends ConsumerWidget {
  const SearchPodcastScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final podcastState = ref.watch(podcastProvider);

    return Scaffold(
      appBar: CustomAppBar(
        title: "Search",
        subtitle: "FIND YOUR FAVORITE PODCASTS",
        showBackButton: true,
        onBackTap: () => context.pop(),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              decoration: AppTheme.cardDecoration,
              child: const TextField(
                style: TextStyle(color: AppTheme.textPrimary),
                decoration: InputDecoration(
                  hintText: "Search titles, creators...",
                  hintStyle: TextStyle(color: AppTheme.textMuted),
                  prefixIcon: Icon(IconsaxPlusLinear.search_normal_1, color: AppTheme.textSecondary),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: podcastState.podcasts.length,
              itemBuilder: (context, index) {
                final podcast = podcastState.podcasts[index];
                return _buildSearchResult(context, podcast);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResult(BuildContext context, dynamic podcast) {
    return ListTile(
      onTap: () => context.push('/podcast-detail', extra: podcast),
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          podcast.posterUrl,
          width: 56,
          height: 56,
          fit: BoxFit.cover,
        ),
      ),
      title: Text(
        podcast.title,
        style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
      ),
      subtitle: Text(
        podcast.podcaster,
        style: const TextStyle(color: AppTheme.textSecondary),
      ),
      trailing: const Icon(IconsaxPlusLinear.arrow_right_3, size: 16, color: AppTheme.textMuted),
    );
  }
}
