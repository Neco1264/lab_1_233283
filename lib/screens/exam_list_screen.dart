import 'package:flutter/material.dart';

import '../models/exam_data.dart';
import '../widgets/exam_card.dart';
import 'exam_details_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exams = [...examList]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 233283'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 8),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          return ExamCard(
            exam: exam,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) => ExamDetailsScreen(exam: exam),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: SizedBox(
          height: 72,
          child: Center(
            child: Chip(
              avatar: const Icon(Icons.event_note),
              label: Text('Вкупно испити: ${exams.length}'),
            ),
          ),
        ),
      ),
    );
  }
}
