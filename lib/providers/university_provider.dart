import 'package:flutter/material.dart';
import '../db/university_db_helper.dart';
import '../models/university.dart';

class UniversityProvider extends ChangeNotifier {
  final List<University> _items = [];
  List<University> get items => _items;

  final UniversityDBHelper _dbHelper = UniversityDBHelper();

  Future<void> load() async {
    final data = await _dbHelper.getUniversities();
    _items
      ..clear()
      ..addAll(data);
    notifyListeners();
  }

  Future<void> addUniversity(University university) async {
    final id = await _dbHelper.insertUniversity(university);
    // ✅ เพิ่มรายการใหม่ต่อท้าย list โดยไม่ต้องโหลดใหม่
    final newUni = university.copyWith(id: id);
    _items.add(newUni);
    notifyListeners();
  }

  Future<void> updateUniversity(University university) async {
    await _dbHelper.updateUniversity(university);
    final index = _items.indexWhere((u) => u.id == university.id);
    if (index != -1) {
      _items[index] = university;
      notifyListeners();
    }
  }

  Future<void> deleteUniversity(int id) async {
    await _dbHelper.deleteUniversity(id);
    _items.removeWhere((u) => u.id == id);
    notifyListeners();
  }

  void search(String query) async {
    if (query.isEmpty) {
      await load();
    } else {
      final filtered = _items
          .where((u) =>
              u.name.toLowerCase().contains(query.toLowerCase()) ||
              u.city.toLowerCase().contains(query.toLowerCase()) ||
              u.type.toLowerCase().contains(query.toLowerCase()))
          .toList();
      _items
        ..clear()
        ..addAll(filtered);
      notifyListeners();
    }
  }
}
