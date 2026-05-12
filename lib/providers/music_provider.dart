import 'package:flutter_riverpod/legacy.dart';
import '../notifier/music_notifier.dart';

final musicProvider = StateNotifierProvider<MusicNotifier, MusicState>((ref) {
  return MusicNotifier();
});
