import 'package:flutter_riverpod/legacy.dart';
import '../notifier/home_notifier.dart';

final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  return HomeNotifier();
});
