import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/socket_provider.dart';
import '../../providers/location_provider.dart';
import '../../utils/theme.dart';

class InstantJobNotificationScreen extends StatefulWidget {
  final String? jobId;

  const InstantJobNotificationScreen({
    super.key,
    this.jobId,
  });

  @override
  State<InstantJobNotificationScreen> createState() =>
      _InstantJobNotificationScreenState();
}

class _InstantJobNotificationScreenState
    extends State<InstantJobNotificationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Create pulsing animation for urgency
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SocketProvider>(
      builder: (context, socketProvider, child) {
        final instantJob = socketProvider.currentInstantJobPing;

        if (instantJob == null) {
          return const Scaffold(
            body: Center(
              child: Text('No active instant job'),
            ),
          );
        }

        final timeRemaining = socketProvider.timeRemaining;
        final progress = timeRemaining / 60.0;

        return Scaffold(
          backgroundColor: NorixColors.primary,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Urgent notification icon with animation
                  AnimatedBuilder(
                    animation: _scaleAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _scaleAnimation.value,
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(60),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.notifications_active,
                            size: 60,
                            color: NorixColors.primary,
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 32),

                  // Urgent header
                  Text(
                    'INSTANT JOB ALERT!',
                    style: NorixTypography.heading2.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 16),

                  // Wave information
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Wave ${instantJob.waveNumber} of ${instantJob.totalWaves}',
                      style: NorixTypography.body.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Job details card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Job title
                        Text(
                          instantJob.jobTitle,
                          style: NorixTypography.heading3.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Employer name
                        Text(
                          'by ${instantJob.employerName}',
                          style: NorixTypography.bodySmall.copyWith(
                            color: NorixColors.textSecondary,
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Pay amount
                        Row(
                          children: [
                            const Icon(
                              Icons.currency_rupee,
                              size: 20,
                              color: NorixColors.success,
                            ),
                            Text(
                              instantJob.pay.toStringAsFixed(0),
                              style: NorixTypography.heading3.copyWith(
                                color: NorixColors.success,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // Location
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on,
                              size: 16,
                              color: NorixColors.textSecondary,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                instantJob.location,
                                style: NorixTypography.body,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // Description
                        Text(
                          instantJob.jobDescription,
                          style: NorixTypography.body,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),

                        const SizedBox(height: 24),

                        // Countdown timer
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: NorixColors.warningLight.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: NorixColors.warning,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Accept within',
                                style: NorixTypography.bodySmall.copyWith(
                                  color: NorixColors.warning,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '$timeRemaining',
                                style: NorixTypography.heading1.copyWith(
                                  color: NorixColors.warning,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 48,
                                ),
                              ),
                              Text(
                                'seconds',
                                style: NorixTypography.body.copyWith(
                                  color: NorixColors.warning,
                                ),
                              ),
                              const SizedBox(height: 12),
                              // Progress bar
                              LinearProgressIndicator(
                                value: progress,
                                backgroundColor: NorixColors.border,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  timeRemaining > 10
                                      ? NorixColors.warning
                                      : NorixColors.error,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Action buttons
                  Row(
                    children: [
                      // Reject button
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _rejectJob(context, socketProvider),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white, width: 2),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Skip',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),

                      const SizedBox(width: 16),

                      // Accept button
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _acceptJob(context, socketProvider),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: NorixColors.success,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 4,
                          ),
                          child: const Text(
                            'Accept Job',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Distance info
                  Consumer<LocationProvider>(
                    builder: (context, locationProvider, child) {
                      if (!locationProvider.hasValidLocation) {
                        return const SizedBox.shrink();
                      }

                      final distance = locationProvider.calculateDistance(
                        locationProvider.currentPosition!.latitude,
                        locationProvider.currentPosition!.longitude,
                        instantJob.latitude,
                        instantJob.longitude,
                      );

                      return Text(
                        '${(distance / 1000).toStringAsFixed(1)} km away',
                        style: NorixTypography.bodySmall.copyWith(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _acceptJob(BuildContext context, SocketProvider socketProvider) async {
    // Store context-dependent objects before async gap
    final messenger = ScaffoldMessenger.maybeOf(context);
    final navigator = Navigator.maybeOf(context);
    
    final success = await socketProvider.acceptInstantJob(widget.jobId ?? '');

    if (!mounted || messenger == null || navigator == null) return;
    
    if (success) {
      // Show success message and navigate
      messenger.showSnackBar(
        SnackBar(
          content: const Text('Job accepted! Get ready to start working.'),
          backgroundColor: NorixColors.success,
          duration: const Duration(seconds: 3),
        ),
      );

      // Navigate to job details or active work screen
      navigator.pop(); // Close this screen
    } else {
      // Show error message
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Failed to accept job. Please try again.'),
          backgroundColor: NorixColors.error,
        ),
      );
    }
  }

  Future<void> _rejectJob(BuildContext context, SocketProvider socketProvider) async {
    final navigator = Navigator.maybeOf(context);
    await socketProvider.rejectInstantJob(widget.jobId ?? '');

    if (!mounted || navigator == null) return;
    navigator.pop(); // Close this screen
  }
}
