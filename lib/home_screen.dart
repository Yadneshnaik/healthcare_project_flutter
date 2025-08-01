import 'package:flutter/material.dart';
import 'your_consultations_screen.dart';
import 'top_doctors_screen.dart';
import 'package:flutter/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _specialists = [
    {'icon': Icons.medical_services, 'label': 'GP', 'color': Colors.blue},
    {'icon': Icons.favorite, 'label': 'Cardiologist', 'color': Colors.red},
    {'icon': Icons.psychology, 'label': 'Neurologist', 'color': Colors.purple},
    {'icon': Icons.child_care, 'label': 'Pediatrician', 'color': Colors.orange},
    {'icon': Icons.local_hospital, 'label': 'Surgeon', 'color': Colors.green},
  ];

  final List<Map<String, dynamic>> _doctors = [
    {
      'name': 'Dr. Claire Jenkins',
      'rating': '4.9',
      'specialization': 'General practitioners',
      'price': 80,
      'appointmentTimes': ['12:00 PM', '12:30 PM', '4:20 PM'],
      'imageUrl': 'assets/images/doctor1.jpeg',
    },
    {
      'name': 'Dr. Susanne Moore',
      'rating': '5.0',
      'specialization': 'General practitioners',
      'price': 90,
      'appointmentTimes': ['10:00 AM', '11:00 AM', '2:00 PM'],
      'imageUrl': 'assets/images/doctor2.jpeg',
    },
  ];


  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop();
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F9FF),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.book_online), label: 'Book'),
            BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
            BottomNavigationBarItem(
              icon: Icon(Icons.credit_card),
              label: 'My Card',
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: _buildBody(),
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return ListView(
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildConsultationsSection(context),
            const SizedBox(height: 24),
            _buildSpecialistsSection(_specialists),
            const SizedBox(height: 24),
            _buildTopDoctorsSection(context, _doctors),
          ],
        );
      case 1:
        return Center(child: Text('Book Screen - To be implemented'));
      case 2:
        return Center(child: Text('Chats Screen - To be implemented'));
      case 3:
        return Center(child: Text('My Card Screen - To be implemented'));
      default:
        return Container();
    }
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Hello, John',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'How do you feel today?',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ],
        ),
        const CircleAvatar(
          radius: 24,
          backgroundImage: AssetImage('assets/images/user.jpg'),
        ),
      ],
    );
  }

  Widget _buildConsultationsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Your Consultations',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const YourConsultationsScreen(),
                  ),
                );
              },
              child: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6C8EF5), Color(0xFF8EA9F5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Color(0xFFB0C4FF),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage('assets/images/doctor1.jpeg'),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Dr. Claire Jenkins',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'General practitioners',
                      style: TextStyle(fontSize: 14, color: Colors.white70),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text(
                    '2:00 PM',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '11.05.25',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSpecialistsSection(List<Map<String, dynamic>> specialists) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Specialists',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () {},
              child: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: specialists.length,
            itemBuilder: (context, index) {
              final specialist = specialists[index];
              return _SpecialistIcon(
                icon: specialist['icon'],
                label: specialist['label'],
                color: specialist['color'],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTopDoctorsSection(
    BuildContext context,
    List<Map<String, dynamic>> doctors,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Top doctors for you',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TopDoctorsScreen()),
                );
              },
              child: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          child: Column(
            children: doctors.map((doctor) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _DoctorCard(
                  name: doctor['name'],
                  rating: doctor['rating'],
                  specialization: doctor['specialization'],
                  price: doctor['price'],
                  appointmentTimes: doctor['appointmentTimes'],
                  imageUrl: doctor['imageUrl'],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _SpecialistIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _SpecialistIcon({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: color.withOpacity(0.15),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _DoctorCard extends StatelessWidget {
  final String name;
  final String rating;
  final String specialization;
  final int price;
  final List<String> appointmentTimes;
  final String imageUrl;

  const _DoctorCard({
    super.key,
    required this.name,
    required this.rating,
    required this.specialization,
    required this.price,
    required this.appointmentTimes,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              CircleAvatar(radius: 30, backgroundImage: AssetImage(imageUrl)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 18,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              rating,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      specialization,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '\$${price} USD',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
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
              children: [
                ...appointmentTimes.map(
                  (time) => Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F9FF),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(time, style: const TextStyle(fontSize: 14)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
