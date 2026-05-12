import 'package:flutter_riverpod/legacy.dart';
import '../models/podcast.dart';

class PodcastState {
  final List<Podcast> podcasts;
  final bool isLoading;
  final Podcast? selectedPodcast;

  PodcastState({
    this.podcasts = const [],
    this.isLoading = false,
    this.selectedPodcast,
  });

  PodcastState copyWith({
    List<Podcast>? podcasts,
    bool? isLoading,
    Podcast? selectedPodcast,
  }) {
    return PodcastState(
      podcasts: podcasts ?? this.podcasts,
      isLoading: isLoading ?? this.isLoading,
      selectedPodcast: selectedPodcast ?? this.selectedPodcast,
    );
  }
}

class PodcastNotifier extends StateNotifier<PodcastState> {
  PodcastNotifier() : super(PodcastState()) {
    _initPodcasts();
  }

  void _initPodcasts() {
    state = state.copyWith(
      podcasts: [
        Podcast(
          id: '1',
          title: 'Sufi Soul',
          podcaster: 'NFAK Tribute',
          posterUrl: 'assets/poster_nfak.jpeg',
          audioUrl: 'assets/music.mp3',
          category: 'Spiritual',
        ),
        Podcast(
          id: '2',
          title: 'Tech Talk',
          podcaster: 'Future Pulse',
          posterUrl: 'assets/poster_nfak.jpeg',
          audioUrl: 'assets/music.mp3',
          category: 'Technology',
        ),
        Podcast(
          id: '3',
          title: 'Daily Wisdom',
          podcaster: 'Mindful Life',
          posterUrl: 'assets/poster_nfak.jpeg',
          audioUrl: 'assets/music.mp3',
          category: 'Lifestyle',
        ),
      ],
    );
  }

  void selectPodcast(Podcast? podcast) {
    state = state.copyWith(selectedPodcast: podcast);
  }
}
