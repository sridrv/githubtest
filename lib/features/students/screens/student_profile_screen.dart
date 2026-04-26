import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentProfileScreen extends StatelessWidget {
  final Student student;

  const StudentProfileScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(student.name),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Info'),
              Tab(text: 'Attendance'),
              Tab(text: 'Fees'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildInfoTab(),
            const Center(child: Text('Attendance Data')),
            const Center(child: Text('Fees Data')),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTab() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Class: ${student.studentClass}'),
          const SizedBox(height: 10),
          Text('Parent Phone: ${student.parentPhone}'),
        ],
      ),
    );
  }
}
