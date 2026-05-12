import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_bar.dart';
import '../../cards/music/music_category_card.dart';
import '../../providers/music_provider.dart';

class ExploreMusicScreen extends ConsumerWidget {
  const ExploreMusicScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final musicState = ref.watch(musicProvider);
    final categories = ['Qawwali', 'Coke Studio', 'Ghazal'];

    return Scaffold(
      appBar: CustomAppBar(
        title: "Explore Music",
        subtitle: "YOUR PERSONAL STADIUM",
        actions: [
          IconButton(
            icon: const Icon(IconsaxPlusLinear.search_normal_1),
            onPressed: () => context.push('/music-search'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AppTheme.sectionVerticalGap,
            ...categories.map((cat) {
              final catSongs = musicState.songs
                  .where((s) => s.category == cat)
                  .toList();
              return Column(
                children: [
                  MusicCategoryCard(
                    heading: "Trending",
                    title: cat,
                    songs: catSongs,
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
