import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/exam_provider.dart';
import '../theme/colors.dart';
import '../theme/text_styles.dart';
import '../widgets/exam_card.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGray,
      appBar: AppBar(
        title: const Text('Exam Calendar'),
        centerTitle: true,
      ),
      body: Consumer<ExamProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final sortedExams = provider.exams;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sortedExams.length,
            itemBuilder: (context, index) {
              final exam = sortedExams[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (index == 0 || _isNewMonth(sortedExams[index - 1], exam))
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Text(
                        _getMonth(exam),
                        style: AppTextStyles.titleLarge.copyWith(color: AppColors.primaryBlue),
                      ),
                    ),
                  ExamCard(exam: exam),
                ],
              );
            },
          );
        },
      ),
    );
  }

  bool _isNewMonth(dynamic prev, dynamic current) {
    return _getMonth(prev) != _getMonth(current);
  }

  String _getMonth(dynamic exam) {
    final date = exam.importantDates['examDate'] ?? '';
    if (date.contains('May')) return 'May 2026';
    if (date.contains('Sept')) return 'September 2026';
    if (date.contains('Oct')) return 'October 2026';
    if (date.contains('Feb')) return 'February 2027';
    return 'Upcoming';
  }
}
