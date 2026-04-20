import 'package:flutter/material.dart';
import '../models/user.dart';

class DoctorDashboard extends StatelessWidget {
  final User user;

  const DoctorDashboard({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctor Dashboard'),
        backgroundColor: const Color(0xFF667eea),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome, ${user.fullName}',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text('Role: ${user.role}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const Text('Doctor Actions',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildActionCard('Review Consultations',
                'Accept or reject consultation requests based on expertise.'),
            const SizedBox(height: 10),
            _buildActionCard('Submit Medical Reports',
                'Record detailed patient visit notes and diagnosis.'),
            const SizedBox(height: 10),
            _buildActionCard('Manage Availability',
                'Set consultation hours and review patient history.'),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(String title, String subtitle) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(subtitle, style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}
