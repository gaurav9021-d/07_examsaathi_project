class ExamDetail {
  final String id;
  final String name;
  final String fullName;
  final String conductingBody;
  final String category;
  final String description;
  final Map<String, dynamic> eligibility;
  final Map<String, dynamic> importantDates;
  final Map<String, dynamic> links;
  final List<Map<String, dynamic>> formFillingGuide;
  final List<Map<String, dynamic>> requiredDocuments;
  final String vacancies;
  final String? statusLabel;
  final bool isAlertStatus;

  ExamDetail({
    required this.id,
    required this.name,
    this.fullName = '',
    required this.conductingBody,
    required this.category,
    required this.description,
    required this.eligibility,
    required this.importantDates,
    required this.links,
    required this.formFillingGuide,
    required this.requiredDocuments,
    this.vacancies = '',
    this.statusLabel,
    this.isAlertStatus = false,
  });

  factory ExamDetail.fromMap(Map<String, dynamic> map) {
    return ExamDetail(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      fullName: map['fullName'] ?? '',
      conductingBody: map['conductingBody'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      eligibility: Map<String, dynamic>.from(map['eligibility'] ?? {}),
      importantDates: Map<String, dynamic>.from(map['importantDates'] ?? {}),
      links: Map<String, dynamic>.from(map['links'] ?? {}),
      formFillingGuide: List<Map<String, dynamic>>.from(
          (map['formFillingGuide'] as List? ?? []).map((e) => Map<String, dynamic>.from(e))),
      requiredDocuments: List<Map<String, dynamic>>.from(
          (map['requiredDocuments'] as List? ?? []).map((e) => Map<String, dynamic>.from(e))),
      vacancies: map['vacancies'] ?? '',
      statusLabel: map['statusLabel'],
      isAlertStatus: map['isAlertStatus'] ?? false,
    );
  }
}
