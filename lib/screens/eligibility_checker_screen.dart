import 'package:flutter/material.dart';
import '../data/mock_exams.dart';
import '../domain/eligibility_engine.dart';
import '../models/exam_detail.dart';
import '../theme/colors.dart';
import '../widgets/exam_card.dart';

class EligibilityCheckerScreen extends StatefulWidget {
  const EligibilityCheckerScreen({super.key});

  @override
  State<EligibilityCheckerScreen> createState() => _EligibilityCheckerScreenState();
}

class _EligibilityCheckerScreenState extends State<EligibilityCheckerScreen> {
  double _age = 21;
  String? _selectedDegree = 'Bachelor\'s Degree';
  String? _selectedStream = 'Any';
  String? _selectedCategory = 'General';
  
  List<Map<String, dynamic>> _eligibleExams = [];
  bool _hasChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGray,
      appBar: AppBar(
        leading: const Icon(Icons.menu, color: AppColors.primaryBlue),
        title: const Text('ExamSaathi', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: const [
          Center(
            child: Text(
              'EN|हिंदी',
              style: TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Eligibility Checker', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text(
              'Find the perfect government exams tailored to your profile in seconds.',
              style: TextStyle(color: AppColors.textGray),
            ),
            const SizedBox(height: 20),
            _buildFormCard(),
            const SizedBox(height: 32),
            
            if (_hasChecked) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Matching Exams (${_eligibleExams.length})', 
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const Icon(Icons.filter_list, color: AppColors.textGray),
                ],
              ),
              const SizedBox(height: 16),
              if (_eligibleExams.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text('No exams found for your criteria.', style: TextStyle(color: AppColors.textGray)),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _eligibleExams.length,
                  itemBuilder: (context, index) {
                    return ExamCard(exam: ExamDetail.fromMap(_eligibleExams[index]));
                  },
                ),
            ],
            
            const SizedBox(height: 32),
            Center(
              child: Column(
                children: [
                  const Icon(Icons.school_outlined, size: 64, color: AppColors.secondaryBlue),
                  const SizedBox(height: 16),
                  const Text(
                    'Keep your profile updated\nfor real-time notifications.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textGray),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildFormCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDropdown('Select Qualification', _selectedDegree, 
            ['Bachelor\'s Degree', 'Master\'s Degree', '12th Pass'], (val) => setState(() => _selectedDegree = val)),
          const SizedBox(height: 20),
          _buildDropdown('Stream', _selectedStream, 
            ['Any', 'Engineering', 'Science', 'Architecture', 'Data Science & AI'], (val) => setState(() => _selectedStream = val)),
          const SizedBox(height: 20),
          _buildDropdown('Category', _selectedCategory, 
            ['General', 'OBC', 'SC', 'ST'], (val) => setState(() => _selectedCategory = val)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Enter Age', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('${_age.toInt()}', style: const TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          Slider(
            value: _age,
            min: 18,
            max: 45,
            onChanged: (val) => setState(() => _age = val),
            activeColor: AppColors.primaryBlue,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _eligibleExams = EligibilityEngine.checkEligibility(
                  qualification: _selectedDegree,
                  stream: _selectedStream,
                  category: _selectedCategory,
                  age: _age.toInt(),
                  allExams: mockExamsData,
                );
                _hasChecked = true;
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.search, size: 20),
                SizedBox(width: 8),
                Text('Check My Eligibility'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(String label, String? value, List<String> items, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              items: items.map((String val) {
                return DropdownMenuItem<String>(
                  value: val,
                  child: Text(val),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
