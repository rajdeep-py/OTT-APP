import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../theme/app_theme.dart';

class ProfileOptionsCard extends StatelessWidget {
  const ProfileOptionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.cardDecoration,
      child: Column(
        children: [
          _buildOption(
            icon: IconsaxPlusLinear.user_edit,
            title: "My Profile",
            onTap: () {},
          ),
          _buildDivider(),
          _buildOption(
            icon: IconsaxPlusLinear.notification,
            title: "Notifications",
            onTap: () {},
          ),
          _buildDivider(),
          _buildOption(
            icon: IconsaxPlusLinear.document_download,
            title: "My Downloads",
            onTap: () {},
          ),
          _buildDivider(),
          _buildOption(
            icon: IconsaxPlusLinear.music_playlist,
            title: "My Playlist",
            onTap: () {},
          ),
          _buildDivider(),
          _buildOption(
            icon: IconsaxPlusLinear.setting_2,
            title: "Settings",
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.textPrimary, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
            const Icon(
              IconsaxPlusLinear.arrow_right_3,
              size: 16,
              color: AppTheme.textMuted,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      indent: 56,
      endIndent: 20,
      color: Colors.black.withAlpha(13),
    );
  }
}
