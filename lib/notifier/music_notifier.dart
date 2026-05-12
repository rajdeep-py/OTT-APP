import 'package:flutter_riverpod/legacy.dart';
import '../models/music.dart';

class MusicState {
  final List<Music> songs;
  final bool isLoading;
  final Music? selectedMusic;

  MusicState({
    this.songs = const [],
    this.isLoading = false,
    this.selectedMusic,
  });

  MusicState copyWith({
    List<Music>? songs,
    bool? isLoading,
    Music? selectedMusic,
  }) {
    return MusicState(
      songs: songs ?? this.songs,
      isLoading: isLoading ?? this.isLoading,
      selectedMusic: selectedMusic ?? this.selectedMusic,
    );
  }
}

class MusicNotifier extends StateNotifier<MusicState> {
  MusicNotifier() : super(MusicState()) {
    _initMusic();
  }

  void _initMusic() {
    state = state.copyWith(
      songs: [
        Music(
          id: 'm1',
          title: 'Mere Rashke Qamar',
          artist: 'Nusrat Fateh Ali Khan',
          posterUrl: 'assets/poster_nfak.jpeg',
          audioUrl: 'assets/music.mp3',
          category: 'Qawwali',
        ),
        Music(
          id: 'm2',
          title: 'Afreen Afreen',
          artist: 'Rahat Fateh Ali Khan',
          posterUrl: 'assets/poster_nfak.jpeg',
          audioUrl: 'assets/music.mp3',
          category: 'Coke Studio',
        ),
        Music(
          id: 'm3',
          title: 'Tumhe Dillagi',
          artist: 'NFAK',
          posterUrl: 'assets/poster_nfak.jpeg',
          audioUrl: 'assets/music.mp3',
          category: 'Ghazal',
        ),
      ],
    );
  }

  void selectMusic(Music? music) {
    state = state.copyWith(selectedMusic: music);
  }
}
