import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../logic/grade_cubit.dart';
import '../models/grade_state.dart';
import 'grade_cubit.dart';
import 'grade_state.dart';

class GradeScreen extends StatelessWidget {
  const GradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GradeCubit>();
    return Scaffold(
      appBar: AppBar(title: const Text('Final Grade Calculator')),
      body: BlocBuilder<GradeCubit, GradeState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildSlider(context, 'Participation', state.participation,
                        (v) => cubit.updateValue('participation', v)),
                const SizedBox(height: 8),
                const Text('Homework Grades',
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ..._buildHomeworkSliders(context, state, cubit),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                        onPressed: cubit.addHomework,
                        child: const Text('Add')),
                    const SizedBox(width: 8),
                    ElevatedButton(
                        onPressed: cubit.removeHomework,
                        child: const Text('Remove')),
                    const SizedBox(width: 8),
                    ElevatedButton(
                        onPressed: cubit.resetHomework,
                        child: const Text('Reset')),
                  ],
                ),
                _buildSlider(context, 'Presentation', state.presentation,
                        (v) => cubit.updateValue('presentation', v)),
                _buildSlider(context, 'Midterm 1', state.midterm1,
                        (v) => cubit.updateValue('midterm1', v)),
                _buildSlider(context, 'Midterm 2', state.midterm2,
                        (v) => cubit.updateValue('midterm2', v)),
                _buildSlider(context, 'Final Project', state.finalProject,
                        (v) => cubit.updateValue('finalProject', v)),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: cubit.calculate,
                  child: const Text('CALCULATE'),
                ),
                const SizedBox(height: 20),
                Text('Final Grade: ${state.result.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
          );
        },
      ),
    );
  }

  List<Widget> _buildHomeworkSliders(
      BuildContext context, GradeState state, GradeCubit cubit) {
    return [
      for (int i = 0; i < state.homework.length; i++)
        Row(
          children: [
            Expanded(
              child: Slider(
                min: 0,
                max: 100,
                divisions: 100,
                label: state.homework[i].toStringAsFixed(0),
                value: state.homework[i],
                onChanged: (v) => cubit.updateHomework(i, v),
              ),
            ),
            Text(state.homework[i].toStringAsFixed(0)),
          ],
        ),
    ];
  }

  Widget _buildSlider(
      BuildContext context, String label, double value, ValueChanged<double> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label (${value.toStringAsFixed(0)})',
            style: const TextStyle(fontWeight: FontWeight.w600)),
        Slider(
          min: 0,
          max: 100,
          divisions: 100,
          label: value.toStringAsFixed(0),
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
