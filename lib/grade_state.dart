class GradeState {
  final double participation;
  final List<double> homework;
  final double presentation;
  final double midterm1;
  final double midterm2;
  final double finalProject;
  final double result;

  const GradeState({
    this.participation = 100,
    this.homework = const [100, 100, 100, 100],
    this.presentation = 100,
    this.midterm1 = 100,
    this.midterm2 = 100,
    this.finalProject = 100,
    this.result = 100,
  });

  GradeState copyWith({
    double? participation,
    List<double>? homework,
    double? presentation,
    double? midterm1,
    double? midterm2,
    double? finalProject,
    double? result,
  }) {
    return GradeState(
      participation: participation ?? this.participation,
      homework: homework ?? this.homework,
      presentation: presentation ?? this.presentation,
      midterm1: midterm1 ?? this.midterm1,
      midterm2: midterm2 ?? this.midterm2,
      finalProject: finalProject ?? this.finalProject,
      result: result ?? this.result,
    );
  }

  Map<String, dynamic> toJson() => {
    'participation': participation,
    'homework': homework,
    'presentation': presentation,
    'midterm1': midterm1,
    'midterm2': midterm2,
    'finalProject': finalProject,
    'result': result,
  };

  factory GradeState.fromJson(Map<String, dynamic> json) {
    return GradeState(
      participation: (json['participation'] ?? 100).toDouble(),
      homework: (json['homework'] as List<dynamic>? ?? [100, 100, 100, 100])
          .map((e) => (e as num).toDouble())
          .toList(),
      presentation: (json['presentation'] ?? 100).toDouble(),
      midterm1: (json['midterm1'] ?? 100).toDouble(),
      midterm2: (json['midterm2'] ?? 100).toDouble(),
      finalProject: (json['finalProject'] ?? 100).toDouble(),
      result: (json['result'] ?? 100).toDouble(),
    );
  }
}
