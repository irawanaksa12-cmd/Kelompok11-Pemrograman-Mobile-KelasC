
import 'package:flutter/foundation.dart';

import '../models/report_model.dart';
import 'report_service.dart';

class AppState extends ChangeNotifier {
  final List<ReportModel> _reports =
      ReportService().getInitialReports();

  bool isAdmin = false;

  // Status Dark Mode
  bool isDarkMode = false;

  String userName = 'Andi Pratama';
  String userEmail = 'mahasiswa@kampus.ac.id';

  int get totalReports => _reports.length;

  List<ReportModel> get reports =>
      List.unmodifiable(_reports);

  List<ReportModel> get myReports =>
      _reports.where((r) => r.reporter == userName).toList();

  int countByStatus(String status) =>
      _reports.where((r) => r.status == status).length;

  // Mengubah tema aplikasi
  void toggleDarkMode(bool value) {
    isDarkMode = value;
    notifyListeners();
  }

  // Login pengguna
  void login({
    required bool admin,
    String? name,
  }) {
    isAdmin = admin;

    userName = name ??
        (admin ? 'Admin Fasilitas' : 'Andi Pratama');

    userEmail = admin
        ? 'admin@kampus.ac.id'
        : 'mahasiswa@kampus.ac.id';

    notifyListeners();
  }

  // Menambahkan laporan
  void addReport({
    required String title,
    required String category,
    required String location,
    required String description,
  }) {
    _reports.insert(
      0,
      ReportModel(
        id: 'LAP-${(_reports.length + 1).toString().padLeft(3, '0')}',
        title: title,
        category: category,
        location: location,
        description: description,
        reporter: userName,
        date: '29 Nov 2026',
        status: 'Menunggu',
      ),
    );

    notifyListeners();
  }

  // Memperbarui status laporan
  void updateReport(
    String id,
    String status,
    String note,
  ) {
    final index = _reports.indexWhere(
      (r) => r.id == id,
    );

    if (index >= 0) {
      _reports[index] = _reports[index].copyWith(
        status: status,
        adminNote: note,
      );
    }

    notifyListeners();
  }
}
