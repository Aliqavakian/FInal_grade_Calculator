import 'package:final_grade_calculator/repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'grade_cubit.dart';
import 'grade_screen.dart';
import 'logic/grade_cubit.dart';
import 'data/grade_repository.dart';
import 'presentation/grade_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('gradesBox');
  runApp(const GradeApp());
}

class GradeApp extends StatelessWidget {
  const GradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = GradeRepository(Hive.box('gradesBox'));

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Final Grade Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (_) => GradeCubit(repo)..loadSavedGrades(),
        child: const GradeScreen(),
      ),
    );
  }
}
