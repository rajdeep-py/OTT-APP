import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screen/auth/splash_screen.dart';
import '../screen/auth/login_screen.dart';
import '../screen/profile/profile_screen.dart';
import '../screen/podcast/explore_podcast_screen.dart';
import '../screen/podcast/search_podcast_screen.dart';
import '../screen/podcast/podcast_detail_screen.dart';
import '../screen/music/explore_music_screen.dart';
import '../screen/music/music_details_screen.dart';
import '../screen/music/music_search_screen.dart';
import '../screen/home/home_screen.dart';
import '../models/podcast.dart';
import '../models/music.dart';
import '../widgets/bottom_nav_bar.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      
      // Stateful Shell Route for Bottom Nav
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return Scaffold(
            body: navigationShell,
            extendBody: true,
            bottomNavigationBar: CustomBottomNavBar(
              currentIndex: navigationShell.currentIndex,
              onTap: (index) => navigationShell.goBranch(index),
            ),
          );
        },
        branches: [
          // Home Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          // Music Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/music-explore',
                name: 'music-explore',
                builder: (context, state) => const ExploreMusicScreen(),
              ),
            ],
          ),
          // Podcast Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/podcast-explore',
                name: 'podcast-explore',
                builder: (context, state) => const ExplorePodcastScreen(),
              ),
            ],
          ),
          // Profile Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      // Non-Shell Routes (Detail screens)
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/search-podcast',
        name: 'search-podcast',
        builder: (context, state) => const SearchPodcastScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/podcast-detail',
        name: 'podcast-detail',
        builder: (context, state) {
          final podcast = state.extra as Podcast;
          return PodcastDetailScreen(podcast: podcast);
        },
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/music-search',
        name: 'music-search',
        builder: (context, state) => const MusicSearchScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/music-detail',
        name: 'music-detail',
        builder: (context, state) {
          final music = state.extra as Music;
          return MusicDetailsScreen(music: music);
        },
      ),
    ],
  );
}
