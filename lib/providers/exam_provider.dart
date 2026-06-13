import 'package:flutter/material.dart';
import '../models/exam_detail.dart';
import '../repositories/exam_repository.dart';

class ExamProvider with ChangeNotifier {
  final ExamRepository _repository = ExamRepository();
  List<ExamDetail> _exams = [];
  bool _isLoading = false;
  String _searchQuery = '';
  String _selectedCategory = 'All';

  List<ExamDetail> get exams {
    return _exams.where((exam) {
      final matchesSearch = exam.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          exam.conductingBody.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == 'All' || exam.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  Future<void> fetchExams() async {
    _isLoading = true;
    notifyListeners();
    try {
      _exams = await _repository.getExams();
    } catch (e) {
      debugPrint('Error fetching exams: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
}
