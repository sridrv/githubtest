import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/student.dart';

final studentListProvider = StateProvider<List<Student>>((ref) {
  return [
    Student(id: '1', name: 'Rahul', studentClass: '5-A', parentPhone: '9876543210'),
    Student(id: '2', name: 'Anjali', studentClass: '6-B', parentPhone: '9123456780'),
  ];
});
