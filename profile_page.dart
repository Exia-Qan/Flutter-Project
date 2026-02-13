import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final bool isLoggedIn;
  final String studentName;
  final String studentYear;
  final String rollNumber;

  const ProfilePage({
    super.key,
    required this.isLoggedIn,
    required this.studentName,
    required this.studentYear,
    required this.rollNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: isLoggedIn ? _buildPremiumProfile() : _buildNotLoggedIn(),
    );
  }

  Widget _buildPremiumProfile() {
    return Stack(
      children: [
        // 🔵 Top Gradient Background
        Container(
          height: 250,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.lightBlue,Color(0xFF42A5F5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

        // 🔹 Main Content
        SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 150),

              // 🔥 Profile Avatar
              const CircleAvatar(
                radius: 65,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 80, color: Colors.blue),
              ),

              const SizedBox(height: 20),

              // Student Name
              Text(
                studentName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                studentYear,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),

              const SizedBox(height: 30),

              // 🔳 Info Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _infoTile(Icons.badge, "Roll Number", rollNumber),
                      const Divider(),
                      _infoTile(Icons.school, "University", "Computer University"),
                      const Divider(),
                      _infoTile(Icons.calendar_today, "Academic Year", studentYear),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ],
    );
  }

  Widget _infoTile(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.blue.withOpacity(0.1),
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildNotLoggedIn() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.lock_outline, size: 90, color: Colors.grey),
          SizedBox(height: 20),
          Text(
            "Please login to view your profile",
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
