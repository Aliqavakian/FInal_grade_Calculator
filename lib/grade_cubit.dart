import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/grade_repository.dart';
import '../models/grade_state.dart';
import 'grade_state.dart';
import 'repository.dart';

class GradeCubit extends Cubit<GradeState> {
  final GradeRepository repository;

  GradeCubit(this.repository) : super(const GradeState());

  void loadSavedGrades() {
    emit(repository.loadGrades());
  }

  void updateValue(String field, double value) {
    switch (field) {
      case 'participation':
        emit(state.copyWith(participation: value));
        break;
      case 'presentation':
        emit(state.copyWith(presentation: value));
        break;
      case 'midterm1':
        emit(state.copyWith(midterm1: value));
        break;
      case 'midterm2':
        emit(state.copyWith(midterm2: value));
        break;
      case 'finalProject':
        emit(state.copyWith(finalProject: value));
        break;
    }
    repository.saveGrades(state);
  }

  void updateHomework(int index, double value) {
    final hw = List<double>.from(state.homework);
    if (index >= 0 && index < hw.length) hw[index] = value;
    emit(state.copyWith(homework: hw));
    repository.saveGrades(state);
  }

  void addHomework() {
    if (state.homework.length < 10) {
      emit(state.copyWith(homework: [...state.homework, 100]));
      repository.saveGrades(state);
    }
  }

  void removeHomework() {
    if (state.homework.length > 1) {
      emit(state.copyWith(homework: List.of(state.homework)..removeLast()));
      repository.saveGrades(state);
    }
  }

  void resetHomework() {
    emit(state.copyWith(homework: [100, 100, 100, 100]));
    repository.saveGrades(state);
  }

  void calculate() {
    final hwAvg = state.homework.isEmpty
        ? 0
        : state.homework.reduce((a, b) => a + b) / state.homework.length;

    final result = state.participation * 0.1 +
        hwAvg * 0.2 +
        state.presentation * 0.1 +
        state.midterm1 * 0.1 +
        state.midterm2 * 0.2 +
        state.finalProject * 0.3;

    emit(state.copyWith(result: result));
    repository.saveGrades(state);
  }
}
