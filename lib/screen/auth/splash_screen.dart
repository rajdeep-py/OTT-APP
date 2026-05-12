import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<FloatingIcon> _floatingIcons = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

    // Generate floating icons
    for (int i = 0; i < 15; i++) {
      _floatingIcons.add(
        FloatingIcon(
          icon: _random.nextBool()
              ? IconsaxPlusBold.music
              : IconsaxPlusBold.microphone_2,
          offset: Offset(_random.nextDouble(), _random.nextDouble()),
          speed: _random.nextDouble() * 0.5 + 0.5,
          size: _random.nextDouble() * 20 + 20,
        ),
      );
    }

    Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        context.go('/login');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Stack(
        children: [
          // Background Animated Icons
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Stack(
                children: _floatingIcons.map((fi) {
                  final yPosition =
                      (fi.offset.dy + (_controller.value * fi.speed)) % 1.0;
                  return Positioned(
                    left: fi.offset.dx * MediaQuery.of(context).size.width,
                    top: yPosition * MediaQuery.of(context).size.height,
                    child: Opacity(
                      opacity: 0.1,
                      child: Icon(
                        fi.icon,
                        size: fi.size,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),

          // Central Content
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withAlpha(26),
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    'assets/Vikshu.png',
                    width: 200,
                    height: 200,
                    fit: BoxFit.contain,
                  ),
                ),
                AppTheme.verticalGap,

                Text(
                  "LIVE AUDIO • PODCASTS • MUSIC",
                  style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                    color: AppTheme.accentColor,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FloatingIcon {
  final IconData icon;
  final Offset offset;
  final double speed;
  final double size;

  FloatingIcon({
    required this.icon,
    required this.offset,
    required this.speed,
    required this.size,
  });
}
