import 'package:flutter/material.dart';
import 'doctor_detail_screen.dart';

class TopDoctorsScreen extends StatefulWidget {
  const TopDoctorsScreen({super.key});

  @override
  State<TopDoctorsScreen> createState() => _TopDoctorsScreenState();
}

class _TopDoctorsScreenState extends State<TopDoctorsScreen> {
  final List<Map<String, dynamic>> doctors = const [
    {
      'name': 'Dr.Claire Jenkins',
      'rating': 4.9,
      'specialization': 'General practitioners',
      'price': 80,
      'appointmentTimes': ['12:00 PM', '12:30 PM', '4:20 PM'],
      'imageUrl': 'assets/images/doctor1.jpeg',
    },
    {
      'name': 'Dr. Susanne Moore',
      'rating': 5.0,
      'specialization': 'General practitioners',
      'price': 95,
      'appointmentTimes': ['2:00 PM', '2:30 PM', '3:00 PM'],
      'imageUrl': 'assets/images/doctor2.jpeg',
    },
    {
      'name': 'Dr. Aarav Patel',
      'rating': 5.0,
      'specialization': 'General practitioners',
      'price': 100,
      'appointmentTimes': ['10:00 AM', '11:20 AM', '1:00 PM'],
      'imageUrl': 'assets/images/doctor3.jpeg',
    },
    {
      'name': 'Dr. James Wilson',
      'rating': 4.8,
      'specialization': 'General practitioners',
      'price': 85,
      'appointmentTimes': ['9:00 AM', '10:30 AM', '12:00 PM'],
      'imageUrl': 'assets/images/doctor4.jpeg',
    },
  ];

  final Map<int, String> selectedTimes = {};

  @override
  void initState() {
    super.initState();

    for (int i = 0; i < doctors.length; i++) {
      selectedTimes[i] = doctors[i]['appointmentTimes'][0];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          child: AppBar(
            title: const Text(
              'General practitioners',
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: const Color(0xFF4A6CF7),
            iconTheme: const IconThemeData(color: Colors.white),
            centerTitle: true,
            elevation: 0,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F9FF),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.search, color: Colors.grey),
                        SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Search',
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F9FF),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: const Icon(Icons.filter_list, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Expanded(
              child: ListView.builder(
                itemCount: doctors.length,
                itemBuilder: (context, index) {
                  final doctor = doctors[index];
                  final selectedTime = selectedTimes[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DoctorDetailScreen(
                            name: doctor['name'],
                            rating: doctor['rating'],
                            specialization: doctor['specialization'],
                            price: doctor['price'],
                            appointmentTimes: doctor['appointmentTimes'],
                            imageUrl: doctor['imageUrl'],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0xFFE0E6F7),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                    width: 2,
                                  ),
                                ),
                                child: CircleAvatar(
                                  radius: 30,
                                  backgroundImage: AssetImage(
                                    doctor['imageUrl'],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            doctor['name'],
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 18,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          doctor['rating'].toString(),
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      doctor['specialization'],
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                children: [
                                  Text(
                                    '${doctor['price']} USD',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF00B67A),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Available appointments for today',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: doctor['appointmentTimes']
                                  .map<Widget>(
                                    (time) => GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedTimes[index] = time;
                                        });
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          right: 12,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 10,
                                        ),
                                        decoration: BoxDecoration(
                                          color: time == selectedTime
                                              ? const Color(0xFF00B67A)
                                              : Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          border: Border.all(
                                            color: time == selectedTime
                                                ? const Color(0xFF00B67A)
                                                : Colors.grey.shade300,
                                          ),
                                        ),
                                        child: Text(
                                          time,
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: time == selectedTime
                                                ? Colors.white
                                                : Colors.grey[800],
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
