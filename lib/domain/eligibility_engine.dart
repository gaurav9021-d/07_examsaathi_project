import 'package:flutter/material.dart';

class EligibilityEngine {
  /// Main logic to filter exams based on user-provided profile data.
  static List<Map<String, dynamic>> checkEligibility({
    required String? qualification,
    required String? stream,
    required String? category,
    required int? age,
    required List<Map<String, dynamic>> allExams,
  }) {
    // 1. Validation: Return empty if basic data is missing
    if (qualification == null || stream == null || category == null || age == null || age == 0) {
      return [];
    }

    try {
      return allExams.where((exam) {
        final Map<String, dynamic> eligibility = exam['eligibility'] ?? {};
        
        // --- Stream Match ---
        final List<dynamic> allowedStreams = eligibility['streamsAllowed'] ?? [];
        bool streamMatches = stream == "Any" || 
                           allowedStreams.contains("All Streams") || 
                           allowedStreams.contains(stream);
        
        if (!streamMatches) return false;

        // --- Age Match with Category Relaxation ---
        final String ageLimitStr = eligibility['ageLimit'] ?? "";
        int maxAge = _parseMaxAge(ageLimitStr);

        // If 'No age limit', everyone is eligible for age
        if (maxAge == 999) return true;

        // Apply relaxation based on category
        int allowedMaxAge = maxAge;
        if (category == "OBC") {
          allowedMaxAge += 3;
        } else if (category == "SC" || category == "ST") {
          allowedMaxAge += 5;
        }

        return age <= allowedMaxAge;
      }).toList();
    } catch (e) {
      debugPrint("EligibilityEngine Error: $e");
      return [];
    }
  }

  /// Extracts the maximum age integer from strings like "18 to 32 Years"
  static int _parseMaxAge(String ageLimitStr) {
    String lowerStr = ageLimitStr.toLowerCase();
    
    // Handle 'No Limit' cases
    if (lowerStr.contains("no strict") || lowerStr.contains("no age limit")) {
      return 999;
    }

    try {
      // Find all numbers in the string
      final RegExp regExp = RegExp(r'(\d+)');
      final Iterable<Match> matches = regExp.allMatches(ageLimitStr);
      
      if (matches.isNotEmpty) {
        // Usually the second number in "18 to 32" is the max age.
        // We take the last number found to be safe.
        return int.parse(matches.last.group(0)!);
      }
    } catch (e) {
      debugPrint("Age Parsing Error for '$ageLimitStr': $e");
    }
    
    return 30; // Sensible default fallback
  }
}
