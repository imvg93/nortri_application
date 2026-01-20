import 'package:flutter/material.dart';
import '../../services/job_service.dart';
import '../../widgets/job_card.dart';
import 'job_detail_screen.dart';

class JobsScreen extends StatelessWidget {
  const JobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final jobs = JobService.getJobs();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jobs'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: jobs.map((job) {
            return JobCard(
              job: job,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        JobDetailScreen(job: job),
                  ),
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
