import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_bar.dart';
import '../../cards/profile/profile_header_card.dart';
import '../../cards/profile/profile_options_card.dart';
import '../../providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.user;

    return Scaffold(
      appBar: const CustomAppBar(
        title: "Profile",
        subtitle: "MANAGE YOUR ACCOUNT",
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            AppTheme.verticalGap,
            if (user != null) ProfileHeaderCard(user: user),
            AppTheme.sectionVerticalGap,
            const ProfileOptionsCard(),
            const SizedBox(height: 120), // Space for floating bottom nav
          ],
        ),
      ),
    );
  }
}
