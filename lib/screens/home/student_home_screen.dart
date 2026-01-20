import 'package:flutter/material.dart';
import '../../utils/theme.dart';

class StudentHomeScreen extends StatefulWidget {
  const StudentHomeScreen({super.key});

  @override
  State<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentHomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.65, curve: Curves.easeOut)),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.65, curve: Curves.easeOut)),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: NorixColors.border),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.diamond_outlined, size: 16, color: Color(0xFF2A8A8C)),
          ),
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none_outlined, color: NorixColors.textPrimary),
                onPressed: () {},
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFF2A8A8C),
              child: const Text('G', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Profile Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=girish'), // Placeholder
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'girish veeranki',
                        style: NorixTypography.bodyLarge.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),

                // Hero Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Earn.\n',
                              style: NorixTypography.heading1.copyWith(fontSize: 40, fontWeight: FontWeight.w900),
                            ),
                            TextSpan(
                              text: 'Work.\n',
                              style: NorixTypography.heading1.copyWith(
                                fontSize: 40,
                                fontWeight: FontWeight.w900,
                                color: const Color(0xFF2A8A8C),
                              ),
                            ),
                            TextSpan(
                              text: 'Verified.',
                              style: NorixTypography.heading1.copyWith(fontSize: 40, fontWeight: FontWeight.w900),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Transform your skills into income with verified opportunities. Clear earnings, clear work, clear status —all in one place.',
                        style: NorixTypography.bodyLarge.copyWith(color: NorixColors.textSecondary, height: 1.5),
                      ),
                      const SizedBox(height: 32),
                      _buildHeroButton(
                        'Explore Jobs',
                        Icons.arrow_forward,
                        const Color(0xFF0F172A),
                        Colors.white,
                      ),
                      const SizedBox(height: 12),
                      _buildHeroButton(
                        'Instant Jobs',
                        Icons.bolt_outlined,
                        Colors.white,
                        const Color(0xFF2A8A8C),
                        borderColor: const Color(0xFFE2E8F0),
                      ),
                      const SizedBox(height: 12),
                      _buildHeroButton(
                        'Watch Intro',
                        Icons.play_circle_outline,
                        Colors.white,
                        NorixColors.textPrimary,
                        borderColor: const Color(0xFFE2E8F0),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 60),

                // Trust Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Trust before\nopportunity.',
                        style: NorixTypography.heading1.copyWith(fontSize: 32, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Complete your verification once, unlock verified opportunities forever. Employers trust verified students—that\'s why you get priority access.',
                        style: NorixTypography.bodyLarge.copyWith(color: NorixColors.textSecondary, height: 1.5),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFDCFCE7)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.verified_user_outlined, size: 18, color: Color(0xFF16A34A)),
                            const SizedBox(width: 8),
                            Text(
                              'Verified & Ready',
                              style: NorixTypography.bodySmall.copyWith(
                                color: const Color(0xFF16A34A),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 60),

                // Stats Row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    children: [
                      _buildStatItem('100%', 'Verified Only'),
                      const SizedBox(width: 40),
                      _buildStatItem('24hrs', 'Fast Approval'),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Verification Status Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFFF1F5F9)),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: const BoxDecoration(
                          color: Color(0xFF2A8A8C),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.shield_outlined, color: Colors.white, size: 40),
                      ),
                      const SizedBox(height: 32),
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 2.2,
                        children: [
                          _buildVerificationTile('ID Verified', true, 1.0),
                          _buildVerificationTile('Documents', false, 0.8),
                          _buildVerificationTile('College', false, 0.6),
                          _buildVerificationTile('Bank', false, 0.4),
                        ],
                      ),
                      const SizedBox(height: 32),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.check_circle_outline, size: 16, color: Color(0xFF16A34A)),
                            const SizedBox(width: 6),
                            Text(
                              'Verified',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: const Color(0xFF16A34A)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 80),

                // HOW STUDENTS EARN
                Center(
                  child: Text(
                    'HOW STUDENTS EARN',
                    style: NorixTypography.heading2.copyWith(
                      color: const Color(0xFF2A8A8C),
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(height: 48),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildEarningIcon(Icons.shield_outlined, 'Verify'),
                          _buildEarningIcon(Icons.send_outlined, 'Apply'),
                        ],
                      ),
                      const SizedBox(height: 40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildEarningIcon(Icons.work_outline, 'Work'),
                          _buildEarningIcon(Icons.account_balance_wallet_outlined, 'Get Paid'),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 80),

                // Detailed Steps
                _buildStepSection(
                  'Verification.',
                  'Complete your profile verification once. Upload your ID, college documents, and bank details. Get verified in 24 hours and unlock access to all verified job opportunities.',
                  Icons.shield_outlined,
                ),
                _buildStepSection(
                  'Application.',
                  'Browse verified jobs that match your skills and availability. Apply with one click. Employers see your verified profile instantly, giving you priority over unverified applicants.',
                  Icons.send_outlined,
                ),
                _buildStepSection(
                  'Work.',
                  'Once approved, start working. Submit deliverables for online jobs, clock in for on-site tasks, or manage your corporate shifts. Track your progress and communicate with employers in real-time.',
                  Icons.work_outline,
                ),
                _buildStepSection(
                  'Get Paid.',
                  'Receive payments directly to your verified bank account. Track your earnings in real-time—see available balance, pending payments, and payout history. Get paid on time, every time.',
                  Icons.account_balance_wallet_outlined,
                ),

                const SizedBox(height: 60),

                // Money Features
                _buildMoneyFeature('Money Clarity', 'Instant payments or it\'s free. No delays, no hidden fees, no surprises.', Icons.account_balance_wallet_outlined),
                _buildMoneyFeature('Weekly Payouts', 'Get paid every week or after each completed task. No waiting, no delays. Your earnings hit your account automatically.', Icons.calendar_today_outlined),
                _buildMoneyFeature('Direct Bank Transfer', 'Money goes straight to your verified bank account. No intermediaries, no delays. Same-day transfers available.', Icons.credit_card_outlined),
                _buildMoneyFeature('Zero Hidden Fees', 'What you see is what you get. Platform fee: 5%—clearly stated.', Icons.attach_money_outlined),

                const SizedBox(height: 60),

                // Payment Breakdown Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFFF1F5F9)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Payment Breakdown',
                        style: NorixTypography.heading3.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 40),
                      _buildBreakdownRow('Job Payment', '₹10,000'),
                      const SizedBox(height: 24),
                      _buildBreakdownRow('% Platform Fee (5%)', '- ₹500', isMuted: true),
                      const SizedBox(height: 24),
                      const Divider(),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('You Receive', style: NorixTypography.heading3.copyWith(fontWeight: FontWeight.w800)),
                          Text('₹9,500', style: NorixTypography.heading3.copyWith(fontWeight: FontWeight.w800, color: const Color(0xFF2A8A8C))),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Bottom Action
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2A8A8C),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Verify Bank Account', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroButton(String label, IconData icon, Color bg, Color textColor, {Color? borderColor}) {
    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: borderColor != null ? Border.all(color: borderColor) : null,
      ),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(width: 8),
            Icon(icon, color: textColor, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String val, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(val, style: NorixTypography.heading1.copyWith(fontSize: 32, fontWeight: FontWeight.w900)),
        Text(label, style: NorixTypography.bodySmall.copyWith(color: NorixColors.textSecondary)),
      ],
    );
  }

  Widget _buildVerificationTile(String label, bool verified, double progress) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(
                verified ? Icons.check_circle_outline : Icons.description_outlined,
                size: 16,
                color: const Color(0xFF2A8A8C),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: const Color(0xFFF1F5F9),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF2A8A8C)),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEarningIcon(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 40, color: const Color(0xFF2A8A8C)),
        const SizedBox(height: 12),
        Text(
          label,
          style: NorixTypography.bodyLarge.copyWith(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2A8A8C),
          ),
        ),
      ],
    );
  }

  Widget _buildStepSection(String title, String desc, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFF2A8A8C),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 32),
          Text(
            title,
            textAlign: TextAlign.center,
            style: NorixTypography.heading2.copyWith(
              color: const Color(0xFF2A8A8C),
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: NorixTypography.bodyLarge.copyWith(
              color: NorixColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoneyFeature(String title, String desc, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFDCFCE7)),
            ),
            child: Icon(icon, color: const Color(0xFF2A8A8C), size: 24),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: NorixTypography.heading3.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: NorixTypography.bodyLarge.copyWith(
              color: NorixColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownRow(String label, String val, {bool isMuted = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: NorixTypography.bodyLarge.copyWith(
            color: isMuted ? NorixColors.textSecondary : NorixColors.textPrimary,
          ),
        ),
        Text(
          val,
          style: NorixTypography.bodyLarge.copyWith(
            fontWeight: FontWeight.bold,
            color: isMuted ? NorixColors.textSecondary : NorixColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
