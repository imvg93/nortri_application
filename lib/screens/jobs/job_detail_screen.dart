import 'package:flutter/material.dart';
import '../../models/job.dart';
import 'apply_success_screen.dart';

class JobDetailScreen extends StatelessWidget {
  final Job job;

  const JobDetailScreen({
    super.key,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Job Title
            Text(
              job.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // Company
            Text(
              job.company,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 12),

            // Location + Type
            Text('${job.location} • ${job.type}'),

            const SizedBox(height: 16),

            // Pay
            Text(
              job.pay,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 24),

            // Description title
            const Text(
              'Job Description',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // Description text
            const Text(
              'This is a part-time job suitable for students. '
                  'You are expected to be punctual, responsible, and committed.',
            ),

            const Spacer(),

            // Apply Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                      const ApplySuccessScreen(),
                    ),
                  );
                },
                child: const Text('Apply for this job'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
