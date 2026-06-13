import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/exam_provider.dart';
import '../theme/colors.dart';
import '../widgets/exam_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<ExamProvider>().fetchExams(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGray,
      appBar: AppBar(
        leading: const Icon(Icons.menu, color: AppColors.primaryBlue),
        title: const Text('ExamSaathi', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          const Center(
            child: Text(
              'EN|हिंदी',
              style: TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 12),
          const CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.primaryBlue,
            child: Icon(Icons.person, size: 20, color: Colors.white),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Consumer<ExamProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Aapka Government\nExam Guide',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryBlue,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Form Filling, Dates, and AI Guidance',
                  style: TextStyle(fontSize: 16, color: AppColors.textGray),
                ),
                const SizedBox(height: 24),
                TextField(
                  onChanged: (value) => provider.setSearchQuery(value),
                  decoration: InputDecoration(
                    hintText: 'Search Any Exam',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: const Icon(Icons.mic, color: AppColors.primaryBlue),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildCategoryFilters(provider),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Trending Exams', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    TextButton(
                      onPressed: () {},
                      child: const Text('View All', style: TextStyle(color: AppColors.primaryBlue)),
                    ),
                  ],
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: provider.exams.length,
                  itemBuilder: (context, index) {
                    return ExamCard(exam: provider.exams[index]);
                  },
                ),
                const SizedBox(height: 16),
                _buildMissingDateCard(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryFilters(ExamProvider provider) {
    final categories = ['All', 'Engineering', 'Govt Jobs', 'State Level'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((category) {
          final isSelected = provider.selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ActionChip(
              label: Text(category),
              backgroundColor: isSelected ? AppColors.primaryBlue : Colors.grey[200],
              labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
              onPressed: () => provider.setCategory(category),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMissingDateCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFDDE6FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Missing a Date?',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
                ),
                SizedBox(height: 4),
                Text(
                  'Setup personalized alerts for your targeted exams.',
                  style: TextStyle(color: AppColors.textDark),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.primaryBlue, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.notifications_none, color: Colors.white),
          )
        ],
      ),
    );
  }
}
