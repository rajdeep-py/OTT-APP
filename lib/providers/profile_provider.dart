import 'package:flutter_riverpod/legacy.dart';
import '../notifier/profile_notifier.dart';

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>((
  ref,
) {
  return ProfileNotifier();
});
