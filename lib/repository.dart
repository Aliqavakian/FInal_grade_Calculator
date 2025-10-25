import 'package:hive_flutter/hive_flutter.dart';
import '../models/grade_state.dart';
import 'grade_state.dart';

class GradeRepository {
  final Box _box;

  GradeRepository(this._box);

  GradeState loadGrades() {
    final saved = _box.get('grades');
    if (saved != null) {
      return GradeState.fromJson(Map<String, dynamic>.from(saved));
    }
    return const GradeState();
  }

  void saveGrades(GradeState state) {
    _box.put('grades', state.toJson());
  }
}
