import 'package:flutter_application_1/database/app_database.dart';
import 'package:flutter_application_1/database/note_repository.dart';
import 'package:flutter_application_1/home/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class HomeViewModel {
  final NoteRepository repo;

  HomeViewModel({required this.repo});

  Future<List<Note>> fetchList() => repo.getList();
}

class HomeCubit extends Cubit<HomeState> {
  final HomeViewModel vm;

  HomeCubit({required this.vm}) : super(HomeState.initial());

  Future<void> fetchList() async {
    try {
      final items = await vm.fetchList();
      if(items.isEmpty){
        emit(state.copyWith(items: [], isEmpty: true));
      } else {
        emit(state.copyWith(items: [], isEmpty: false));
      }
    } catch (e) {
      //добавить состояние ошибки
    }
  }
}