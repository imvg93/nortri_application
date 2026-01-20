import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _collegeController = TextEditingController();
  final TextEditingController _skillsController = TextEditingController();

  String _availability = '';

  void _submitProfile() {
    if (_nameController.text.isEmpty ||
        _collegeController.text.isEmpty ||
        _skillsController.text.isEmpty ||
        _availability.isEmpty) {
      return;
    }

    Navigator.pushReplacementNamed(context, '/jobs');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                const Text(
                  'Complete your profile',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'This helps employers trust and match you faster',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 32),

                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    hintText: 'Your real name',
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: _collegeController,
                  decoration: const InputDecoration(
                    labelText: 'College',
                    hintText: 'College / University name',
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: _skillsController,
                  decoration: const InputDecoration(
                    labelText: 'Skills',
                    hintText: 'Eg: Data entry, Excel, Delivery',
                  ),
                ),

                const SizedBox(height: 28),

                const Text(
                  'Availability',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),

                // Using ListTile with Radio for better UX
                ListTile(
                  title: const Text('Weekdays'),
                  leading: Radio<String>(
                    value: 'weekdays',
                    // ignore: deprecated_member_use
                    groupValue: _availability.isEmpty ? null : _availability,
                    // ignore: deprecated_member_use
                    onChanged: (value) {
                      setState(() {
                        _availability = value!;
                      });
                    },
                  ),
                ),
                ListTile(
                  title: const Text('Weekends'),
                  leading: Radio<String>(
                    value: 'weekends',
                    // ignore: deprecated_member_use
                    groupValue: _availability.isEmpty ? null : _availability,
                    // ignore: deprecated_member_use
                    onChanged: (value) {
                      setState(() {
                        _availability = value!;
                      });
                    },
                  ),
                ),
                ListTile(
                  title: const Text('Both'),
                  leading: Radio<String>(
                    value: 'both',
                    // ignore: deprecated_member_use
                    groupValue: _availability.isEmpty ? null : _availability,
                    // ignore: deprecated_member_use
                    onChanged: (value) {
                      setState(() {
                        _availability = value!;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _submitProfile,
                    child: const Text(
                      'Continue to Jobs',
                      style: TextStyle(fontSize: 16),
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

  @override
  void dispose() {
    _nameController.dispose();
    _collegeController.dispose();
    _skillsController.dispose();
    super.dispose();
  }
}
