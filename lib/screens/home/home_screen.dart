import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import '../../routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 40,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Center(
            child: Image.asset(
              'assets/norixlogo.png',
              width: 24,
              height: 24,
            ),
          ),
        ),
        titleSpacing: 8,
        title: Text(
          'Norix',
          style: NorixTypography.heading3.copyWith(fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.auth),
            child: Text(
              'Login',
              style: NorixTypography.body.copyWith(
                color: NorixColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.signup),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4C3DFF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Sign up',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hero Section
            Container(
              color: const Color(0xFFF0F5FF),
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Verified students.\nControlled hiring.',
                    style: NorixTypography.heading1.copyWith(
                      color: const Color(0xFF2D318C),
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Verified profiles, approval-first workflows, and secure payments – built for real work.',
                    style: NorixTypography.bodyLarge.copyWith(
                      color: NorixColors.textSecondary,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoutes.signup);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4C3DFF),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('Get Started'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: const BorderSide(color: Color(0xFFE2E8F0)),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'How it works',
                            style: TextStyle(color: Color(0xFF4C3DFF)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Risk Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
              child: Column(
                children: [
                  Text(
                    'Hiring students is risky.\nWe remove that risk.',
                    textAlign: TextAlign.center,
                    style: NorixTypography.heading1.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 48),
                  
                  // Problems Card
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Problems',
                          style: NorixTypography.heading3.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildListItem('Fake or unverified candidates', Icons.close, const Color(0xFF64748B)),
                        _buildListItem('No accountability after work starts', Icons.close, const Color(0xFF64748B)),
                        _buildListItem('Payment disputes and delays', Icons.close, const Color(0xFF64748B)),
                        _buildListItem('No clear approval control', Icons.close, const Color(0xFF64748B)),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () => Navigator.pushNamed(context, AppRoutes.studentDashboard),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2A8A8C),
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('Student page', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Norix Fix Card
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F3FF),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Norix Fix',
                          style: NorixTypography.heading3.copyWith(
                            color: const Color(0xFF4C3DFF),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildListItem('Verified student identities', Icons.check, const Color(0xFF4C3DFF)),
                        _buildListItem('Approval-before-payment workflow', Icons.check, const Color(0xFF4C3DFF)),
                        _buildListItem('Escrow-based payments', Icons.check, const Color(0xFF4C3DFF)),
                        _buildListItem('Role-based access control', Icons.check, const Color(0xFF4C3DFF)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 80),

                  // Who is this for Section
                  Text(
                    'Who is this for?',
                    textAlign: TextAlign.center,
                    style: NorixTypography.heading1.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 48),

                  // Students Card
                  _buildAudienceCard(
                    'Students',
                    [
                      'Access verified work',
                      'Real experience, real pay',
                      'Transparent workflow',
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Employers Card
                  _buildAudienceCard(
                    'Employers',
                    [
                      'Hire without risk',
                      'Approve before paying',
                      'Full control, no chaos',
                    ],
                  ),
                ],
              ),
            ),

            // How it works Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'How it works',
                    style: NorixTypography.heading1.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildStepCard('Step 1', 'Post or assign work'),
                  _buildStepCard('Step 2', 'Verified student completes task'),
                  _buildStepCard('Step 3', 'Approve → Payment released'),
                ],
              ),
            ),

            // Trust & Control Section
            Container(
              color: const Color(0xFFF8FAFC),
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 80.0),
              child: Column(
                children: [
                  Text(
                    'Trust & Control',
                    textAlign: TextAlign.center,
                    style: NorixTypography.heading1.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 48),
                  _buildFeatureCard(
                    Icons.check,
                    'KYC-verified users',
                    'Identity and enrollment verified before access',
                  ),
                  _buildFeatureCard(
                    Icons.check,
                    'Approval-first system',
                    'Work starts only after employer approval',
                  ),
                  _buildFeatureCard(
                    Icons.attach_money,
                    'Escrow-secured payments',
                    'Funds held until work approved',
                  ),
                  _buildFeatureCard(
                    Icons.check,
                    'Activity visibility',
                    'Full transparency, not surveillance',
                  ),
                ],
              ),
            ),

            // Why Norix Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 80.0),
              child: Column(
                children: [
                  Text(
                    'Why Norix is Different',
                    textAlign: TextAlign.center,
                    style: NorixTypography.heading1.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 48),
                  _buildDifferenceCard('Built for approval, not assumption'),
                  _buildDifferenceCard('Payments released only after confirmation'),
                  _buildDifferenceCard('Designed for controlled hiring, not chaos'),
                ],
              ),
            ),

            // Final CTA Section
            Container(
              color: const Color(0xFF4C3DFF),
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 80.0),
              child: Column(
                children: [
                  Text(
                    'Start with verified work.',
                    textAlign: TextAlign.center,
                    style: NorixTypography.heading2.copyWith(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Build trust from day one.',
                    textAlign: TextAlign.center,
                    style: NorixTypography.heading2.copyWith(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.signup);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF4C3DFF),
                      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Get Started'),
                  ),
                  const SizedBox(height: 24),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'See how it works',
                      style: TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListItem(String text, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: color,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: NorixTypography.bodyLarge.copyWith(
                color: const Color(0xFF1E293B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAudienceCard(String title, List<String> items) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: NorixTypography.heading3.copyWith(
              color: const Color(0xFF4C3DFF),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          ...items.map((item) => _buildListItem(item, Icons.check, const Color(0xFF4C3DFF))),
        ],
      ),
    );
  }

  Widget _buildStepCard(String step, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            step,
            style: NorixTypography.bodySmall.copyWith(
              color: const Color(0xFF4C3DFF),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: NorixTypography.bodyLarge.copyWith(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(IconData icon, String title, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF4C3DFF), size: 24),
          const SizedBox(height: 16),
          Text(
            title,
            style: NorixTypography.heading3.copyWith(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: NorixTypography.bodyLarge.copyWith(
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDifferenceCard(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 4,
              decoration: const BoxDecoration(
                color: Color(0xFF4C3DFF),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                child: Text(
                  text,
                  style: NorixTypography.bodyLarge.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
