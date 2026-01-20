import '../models/job.dart';

class JobService {
  static List<Job> getJobs() {
    return [
      Job(
        title: 'Data Entry Assistant',
        company: 'Local IT Services',
        location: 'Remote',
        pay: '₹10,000 / month',
        type: 'Online',
      ),
      Job(
        title: 'Store Helper',
        company: 'Reliance Smart',
        location: 'Bangalore',
        pay: '₹500 / day',
        type: 'On-site',
      ),
      Job(
        title: 'Delivery Partner',
        company: 'Food Express',
        location: 'Hyderabad',
        pay: '₹18,000 / month',
        type: 'On-site',
      ),
      Job(
        title: 'Excel Intern',
        company: 'Startup Studio',
        location: 'Remote',
        pay: '₹8,000 / month',
        type: 'Online',
      ),
      Job(
        title: 'Warehouse Assistant',
        company: 'LogiCorp',
        location: 'Chennai',
        pay: '₹600 / day',
        type: 'On-site',
      ),
    ];
  }
}
