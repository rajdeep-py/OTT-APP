import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../theme/app_theme.dart';
import '../../models/music.dart';

class MusicHeaderCard extends StatelessWidget {
  final Music music;
  final bool isPlaying;
  final VoidCallback onPlayToggle;

  const MusicHeaderCard({
    super.key,
    required this.music,
    required this.isPlaying,
    required this.onPlayToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image with Gradient
        Container(
          height: MediaQuery.of(context).size.height * 0.55,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(music.posterUrl),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withAlpha(0),
                  Colors.white.withAlpha(100),
                  AppTheme.backgroundColor,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),

        // Content
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Music Info
                Text(
                  music.title,
                  textAlign: TextAlign.center,
                  style: AppTheme.darkTheme.textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  music.artist.toUpperCase(),
                  style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 32),

                // Player Controls
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(IconsaxPlusLinear.previous, size: 32),
                      onPressed: () {},
                      color: AppTheme.textPrimary,
                    ),
                    const SizedBox(width: 24),
                    GestureDetector(
                      onTap: onPlayToggle,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: const BoxDecoration(
                          color: AppTheme.primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isPlaying
                              ? IconsaxPlusBold.pause
                              : IconsaxPlusBold.play,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    IconButton(
                      icon: const Icon(IconsaxPlusLinear.next, size: 32),
                      onPressed: () {},
                      color: AppTheme.textPrimary,
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                // Actions
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildActionButton(
                      IconsaxPlusLinear.music_playlist,
                      "Playlist",
                    ),
                    const SizedBox(width: 40),
                    _buildActionButton(
                      IconsaxPlusLinear.document_download,
                      "Download",
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.textSecondary, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: AppTheme.textMuted, fontSize: 10),
        ),
      ],
    );
  }
}
