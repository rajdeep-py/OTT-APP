import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../notifier/audio_player_notifier.dart';
import '../providers/podcast_provider.dart';
import '../providers/music_provider.dart';

class SnackbarPlayer extends ConsumerWidget {
  const SnackbarPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPlaying = ref.watch(audioPlayerProvider);
    final podcastState = ref.watch(podcastProvider);
    final musicState = ref.watch(musicProvider);
    
    final currentPodcast = podcastState.selectedPodcast;
    final currentMusic = musicState.selectedMusic;

    if (currentPodcast == null && currentMusic == null) return const SizedBox.shrink();

    final String title = currentPodcast?.title ?? currentMusic?.title ?? "";
    final String subtitle = currentPodcast?.podcaster ?? currentMusic?.artist ?? "";
    final String posterUrl = currentPodcast?.posterUrl ?? currentMusic?.posterUrl ?? "";
    final String path = currentPodcast != null ? '/podcast-detail' : '/music-detail';
    final dynamic extra = currentPodcast ?? currentMusic;

    return GestureDetector(
      onTap: () => context.push(path, extra: extra),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black.withAlpha(13)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(20),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Poster
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                posterUrl,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            // Info
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            // Controls
            IconButton(
              icon: Icon(
                isPlaying ? IconsaxPlusBold.pause : IconsaxPlusBold.play,
                color: AppTheme.primaryColor,
              ),
              onPressed: () => ref.read(audioPlayerProvider.notifier).togglePlay(),
            ),
            IconButton(
              icon: const Icon(IconsaxPlusLinear.close_circle, size: 20),
              onPressed: () {
                ref.read(podcastProvider.notifier).selectPodcast(null);
                ref.read(musicProvider.notifier).selectMusic(null);
              },
              color: AppTheme.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
