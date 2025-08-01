import 'package:flutter/material.dart';

class YourConsultationsScreen extends StatelessWidget {
  const YourConsultationsScreen({super.key});

  final List<Map<String, String>> consultations = const [
    {
      'doctor': 'Dr. Claire Jenkins',
      'date': '12 Dec 2023',
      'time': '2:00 PM',
      'specialization': 'General practitioners',
      'imageUrl': 'assets/images/doctor1.jpeg',
      'status': 'Complete',
    },
    {
      'doctor': 'Dr. Susanne Moore',
      'date': '15 Dec 2023',
      'time': '9:00 AM',
      'specialization': 'Cardiologist',
      'imageUrl': 'assets/images/doctor2.jpeg',
      'status': 'Upcoming',
    },
    {
      'doctor': 'Dr. John Smith',
      'date': '20 Dec 2023',
      'time': '9:30 AM',
      'specialization': 'Neurologist',
      'imageUrl': 'assets/images/doctor3.jpeg',
      'status': 'Pending',
    },
    {
      'doctor': 'Dr. Emily Clark',
      'date': '22 Dec 2023',
      'time': '1:00 PM',
      'specialization': 'Surgeon',
      'imageUrl': 'assets/images/doctor4.jpeg',
      'status': 'Failed',
    },
  ];

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'complete':
        return Colors.green;
      case 'upcoming':
        return Colors.blue;
      case 'pending':
        return Colors.orange;
      case 'failed':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Your Consultations',
          style: TextStyle(color: Colors.white),
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: consultations.length,
        itemBuilder: (context, index) {
          final consultation = consultations[index];
          final status = consultation['status'] ?? '';
          final statusColor = _getStatusColor(status);
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Color(0xFFE0E6F7),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(consultation['imageUrl'] ?? ''),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        consultation['doctor'] ?? '',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        consultation['specialization'] ?? '',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${consultation['date']} at ${consultation['time']}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
