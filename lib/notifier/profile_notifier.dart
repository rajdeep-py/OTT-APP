import 'package:flutter_riverpod/legacy.dart';
import '../models/user.dart';

class ProfileState {
  final User? user;
  final bool isLoading;

  ProfileState({this.user, this.isLoading = false});

  ProfileState copyWith({User? user, bool? isLoading}) {
    return ProfileState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier() : super(ProfileState());

  void setUser(User user) {
    state = state.copyWith(user: user);
  }

  void updateProfileName(String name) {
    // Logic to update name
  }
}
