import 'package:flutter_riverpod/legacy.dart';
import '../notifier/podcast_notifier.dart';

final podcastProvider = StateNotifierProvider<PodcastNotifier, PodcastState>((
  ref,
) {
  return PodcastNotifier();
});
