import 'package:go_router/go_router.dart';
import '../features/students/screens/student_list_screen.dart';
import '../features/students/screens/add_student_screen.dart';
import '../features/students/screens/student_profile_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const StudentListScreen(),
    ),
    GoRoute(
      path: '/add-student',
      builder: (context, state) => const AddStudentScreen(),
    ),
    GoRoute(
      path: '/student-profile',
      builder: (context, state) {
        final student = state.extra;
        return StudentProfileScreen(student: student);
      },
    ),
  ],
);
