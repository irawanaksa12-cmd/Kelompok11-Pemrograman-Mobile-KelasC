class ReportModel {
  final String id;
  final String title;
  final String category;
  final String location;
  final String description;
  final String reporter;
  final String date;
  final String status;
  final String? adminNote;

  const ReportModel({
    required this.id,
    required this.title,
    required this.category,
    required this.location,
    required this.description,
    required this.reporter,
    required this.date,
    required this.status,
    this.adminNote,
  });

  ReportModel copyWith({String? status, String? adminNote}) => ReportModel(
    id: id, title: title, category: category, location: location,
    description: description, reporter: reporter, date: date,
    status: status ?? this.status, adminNote: adminNote ?? this.adminNote,
  );
}
