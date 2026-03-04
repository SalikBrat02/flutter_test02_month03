import 'package:flutter_application_1/database/app_database.dart';

class HomeState {
  final List<Note> items;
  final bool isEmpty;

  const HomeState({required this.items, required this.isEmpty});

  factory HomeState.initial() => const HomeState(items: [], isEmpty: true);

  HomeState copyWith({
    List<Note>? items,
    bool? isEmpty,
  }) {
    return HomeState(items: items ?? this.items, isEmpty: isEmpty ?? this.isEmpty);
  }
}