import 'package:flutter/material.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/jobs/jobs_screen.dart';
import 'screens/instant_job/instant_job_notification_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/home/student_home_screen.dart';

// Placeholder screens for now - will be implemented later
class EmployerDashboardPlaceholder extends StatelessWidget {
  const EmployerDashboardPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Employer Dashboard')),
      body: const Center(child: Text('Employer Dashboard - Coming Soon')),
    );
  }
}

class AdminDashboardPlaceholder extends StatelessWidget {
  const AdminDashboardPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: const Center(child: Text('Admin Dashboard - Coming Soon')),
    );
  }
}


class AppRoutes {
  // Main navigation
  static const String splash = '/splash';
  static const String home = '/home';
  static const String auth = '/auth'; // Login
  static const String signup = '/signup';
  static const String profile = '/profile';

  // Student routes
  static const String studentDashboard = '/student/dashboard';
  static const String jobs = '/jobs';
  static const String jobDetails = '/jobs/details';
  static const String studentApplications = '/student/applications';
  static const String instantJobNotification = '/student/instant-job-notification';

  // Employer routes
  static const String employerDashboard = '/employer/dashboard';
  static const String postJob = '/employer/post-job';
  static const String employerApplications = '/employer/applications';
  static const String instantJobCreate = '/employer/instant-job-create';

  // Admin routes
  static const String adminDashboard = '/admin/dashboard';
  static const String adminUsers = '/admin/users';
  static const String adminKycVerification = '/admin/kyc-verification';

  static final Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    home: (context) => const HomeScreen(),
    auth: (context) => const AuthScreen(),
    signup: (context) => const SignupScreen(),
    profile: (context) => const ProfileScreen(),
    jobs: (context) => const JobsScreen(),

    // Student routes
    studentDashboard: (context) => const StudentHomeScreen(),

    // Employer routes
    employerDashboard: (context) => const EmployerDashboardPlaceholder(),

    // Admin routes
    adminDashboard: (context) => const AdminDashboardPlaceholder(),

    // Instant job notification
    instantJobNotification: (context) => const InstantJobNotificationScreen(),
  };
}
