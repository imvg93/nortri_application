import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../routes.dart';
import '../../providers/auth_provider.dart';
import '../../providers/socket_provider.dart';
import '../../providers/location_provider.dart';
import '../../utils/theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final socketProvider = Provider.of<SocketProvider>(context, listen: false);
    final locationProvider = Provider.of<LocationProvider>(context, listen: false);

    try {
      // Initialize authentication
      await authProvider.initializeAuth();

      // If user is authenticated, initialize socket connection
      if (authProvider.isAuthenticated) {
        socketProvider.initialize(authProvider);
      }

      // Initialize location services
      await locationProvider.getCurrentLocation();

      // Small delay for smooth UX
      await Future.delayed(const Duration(seconds: 1));

      _decideNavigation(authProvider);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error initializing app: $e');
      }
      _decideNavigation(authProvider);
    }
  }

  void _decideNavigation(AuthProvider authProvider) {
    if (!authProvider.isAuthenticated) {
      // Show Home Screen (Landing Page) first for unauthenticated users
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } else if (authProvider.user?.isKycCompleted != true) {
      Navigator.pushReplacementNamed(context, AppRoutes.profile);
    } else {
      // Navigate based on user type
      switch (authProvider.user?.userType) {
        case 'student':
          Navigator.pushReplacementNamed(context, AppRoutes.studentDashboard);
          break;
        case 'employer':
          Navigator.pushReplacementNamed(context, AppRoutes.employerDashboard);
          break;
        case 'admin':
          Navigator.pushReplacementNamed(context, AppRoutes.adminDashboard);
          break;
        default:
          Navigator.pushReplacementNamed(context, AppRoutes.jobs);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NorixColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo placeholder
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.work,
                size: 60,
                color: NorixColors.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Norix',
              style: NorixTypography.heading1.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Connecting Students with Opportunities',
              style: NorixTypography.body.copyWith(
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
