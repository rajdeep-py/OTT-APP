import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../theme/app_theme.dart';

class SupportBottomSheet extends StatelessWidget {
  const SupportBottomSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const SupportBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        border: Border.all(color: Colors.white.withAlpha(13)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.textMuted.withAlpha(51),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          AppTheme.sectionVerticalGap,
          Text(
            "Customer Support",
            style: AppTheme.darkTheme.textTheme.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            "We're here to help you with any issues you're facing.",
            style: AppTheme.descriptionStyle,
          ),
          AppTheme.sectionVerticalGap,
          _buildSupportOption(
            icon: IconsaxPlusBold.call,
            title: "Call us",
            subtitle: "+91 1800 123 4567",
            onTap: () {},
          ),
          AppTheme.verticalGap,
          _buildSupportOption(
            icon: IconsaxPlusBold.messages_1,
            title: "Live Chat",
            subtitle: "Chat with our support team",
            onTap: () {},
          ),
          AppTheme.verticalGap,
          _buildSupportOption(
            icon: IconsaxPlusBold.sms,
            title: "Email Support",
            subtitle: "support@sonix.app",
            onTap: () {},
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.textMuted.withAlpha(26),
              foregroundColor: AppTheme.textPrimary,
            ),
            child: const Text("CLOSE"),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardColor.withAlpha(51),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withAlpha(13)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withAlpha(26),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppTheme.primaryColor),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(IconsaxPlusLinear.arrow_right_3, size: 16, color: AppTheme.textMuted),
          ],
        ),
      ),
    );
  }
}
