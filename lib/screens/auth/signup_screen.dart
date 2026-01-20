import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import '../../routes.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  String? _selectedPath; // 'student' or 'employer'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Navigation Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildNavButton(
                      context,
                      icon: Icons.arrow_back_ios_new,
                      label: 'Back',
                      onPressed: () {
                        if (_selectedPath != null) {
                          setState(() => _selectedPath = null);
                        } else {
                          Navigator.pop(context);
                        }
                      },
                    ),
                    _buildNavButton(
                      context,
                      icon: Icons.home_outlined,
                      label: 'Home',
                      onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_selectedPath == null) ...[
                      const SizedBox(height: 32),
                      // Welcome Chip
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.diamond_outlined, size: 18, color: Color(0xFF2A8A8C)),
                            const SizedBox(width: 8),
                            Text(
                              'Welcome to NoriX',
                              style: NorixTypography.bodySmall.copyWith(
                                fontWeight: FontWeight.w600,
                                color: NorixColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Join NoriX Community',
                        style: NorixTypography.heading1.copyWith(
                          fontWeight: FontWeight.w900,
                          fontSize: 32,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Create your account and start connecting with opportunities.',
                        style: NorixTypography.bodyLarge.copyWith(color: NorixColors.textSecondary),
                      ),
                      const SizedBox(height: 32),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          _buildFeatureTag('Secure Sign-up'),
                          _buildFeatureTag('Real-time Verification'),
                        ],
                      ),
                    ],

                    const SizedBox(height: 48),

                    // Main Card
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(24),
                      child: _selectedPath == null 
                        ? _buildPathSelection() 
                        : _buildRegistrationForm(_selectedPath!),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPathSelection() {
    return Column(
      children: [
        const Icon(Icons.diamond_outlined, color: Color(0xFF2A8A8C), size: 32),
        const SizedBox(height: 16),
        Text('Choose Your Path', style: NorixTypography.bodyLarge.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Text('What do you want to do in NoriX?', textAlign: TextAlign.center, style: NorixTypography.heading2.copyWith(fontWeight: FontWeight.w800, fontSize: 24)),
        const SizedBox(height: 32),
        _buildChoiceBox(
          icon: Icons.school_outlined,
          iconBg: const Color(0xFFE0E7FF),
          iconColor: const Color(0xFF4C3DFF),
          title: 'Find Work',
          description: 'Looking for jobs? Connect with employers.',
          tags: ['Part-time', 'Student'],
          onTap: () => setState(() => _selectedPath = 'student'),
        ),
        const SizedBox(height: 16),
        _buildChoiceBox(
          icon: Icons.work_outline,
          iconBg: const Color(0xFFF5F3FF),
          iconColor: const Color(0xFF7C3AED),
          title: 'Hire Talent',
          description: 'Post jobs and recruit individuals.',
          tags: ['Post Jobs', 'Recruit'],
          onTap: () => setState(() => _selectedPath = 'employer'),
        ),
        const SizedBox(height: 32),
        _buildSignInLink(),
      ],
    );
  }

  Widget _buildRegistrationForm(String type) {
    final isStudent = type == 'student';
    return Column(
      children: [
        const Icon(Icons.diamond_outlined, color: Color(0xFF2A8A8C), size: 32),
        const SizedBox(height: 16),
        Text('Create account', style: NorixTypography.heading2.copyWith(fontWeight: FontWeight.w800, fontSize: 24)),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(isStudent ? Icons.school : Icons.business_center, size: 16, color: NorixColors.textSecondary),
            const SizedBox(width: 8),
            Text(isStudent ? 'Find Work' : 'Hire Talent', style: NorixTypography.bodySmall.copyWith(color: NorixColors.textSecondary)),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => setState(() => _selectedPath = null),
              child: Text('Change', style: NorixTypography.bodySmall.copyWith(color: const Color(0xFF4C3DFF), decoration: TextDecoration.underline)),
            ),
          ],
        ),
        const SizedBox(height: 32),
        _buildInputField('Full Name', 'Enter your full name'),
        const SizedBox(height: 20),
        _buildInputField('Email address', 'Enter your email'),
        const SizedBox(height: 20),
        _buildInputField('Phone Number', 'Enter your phone number'),
        const SizedBox(height: 20),
        _buildInputField('Password', 'Create a password', obscureText: true),
        const SizedBox(height: 20),
        _buildInputField('Confirm Password', 'Confirm your password', obscureText: true),
        if (isStudent) ...[
          const SizedBox(height: 20),
          _buildInputField('College/University *', 'Enter your college/university name'),
        ],
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4C3DFF),
            minimumSize: const Size(double.infinity, 54),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('Continue', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text('OR', style: NorixTypography.caption)),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 24),
        _buildSignInLink(),
      ],
    );
  }

  Widget _buildInputField(String label, String hint, {bool obscureText = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: NorixTypography.bodySmall.copyWith(fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
        const SizedBox(height: 8),
        TextField(
          obscureText: obscureText,
          decoration: NorixInputDecorations.primary.copyWith(
            hintText: hint,
            fillColor: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildSignInLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Already have an account? ', style: NorixTypography.bodySmall),
        GestureDetector(
          onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.auth),
          child: Text('Sign in', style: NorixTypography.bodySmall.copyWith(color: const Color(0xFF4C3DFF), fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildNavButton(BuildContext context, {required IconData icon, required String label, required VoidCallback onPressed}) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), border: Border.all(color: const Color(0xFFE2E8F0))),
        child: Row(children: [Icon(icon, size: 14, color: NorixColors.textPrimary), const SizedBox(width: 8), Text(label, style: NorixTypography.bodySmall.copyWith(fontWeight: FontWeight.w600))]),
      ),
    );
  }

  Widget _buildFeatureTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Row(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.check_circle, size: 18, color: Color(0xFF4C3DFF)), const SizedBox(width: 10), Text(text, style: NorixTypography.bodySmall.copyWith(fontWeight: FontWeight.w600))]),
    );
  }

  Widget _buildChoiceBox({required IconData icon, required Color iconBg, required Color iconColor, required String title, required String description, required List<String> tags, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: iconColor, size: 24)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: NorixTypography.bodyLarge.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(description, style: NorixTypography.bodySmall.copyWith(color: NorixColors.textSecondary)),
                  const SizedBox(height: 12),
                  Wrap(spacing: 8, children: tags.map((tag) => Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: iconBg.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(6)), child: Text(tag, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: iconColor)))).toList()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
