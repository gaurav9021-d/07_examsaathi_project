import '../data/mock_exams.dart';
import '../models/exam_detail.dart';

class ExamRepository {
  Future<List<ExamDetail>> getExams() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return mockExamsData.map((e) => ExamDetail.fromMap(e)).toList();
  }
}
