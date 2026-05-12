import 'package:flutter_riverpod/legacy.dart';

class HomeState {
  final bool isLoading;

  HomeState({this.isLoading = false});
}

class HomeNotifier extends StateNotifier<HomeState> {
  HomeNotifier() : super(HomeState());
}
