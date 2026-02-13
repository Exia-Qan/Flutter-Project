import 'package:flutter/material.dart';
import '../Pages/calendar_page.dart';
import '../Pages/chat_page.dart';
import '../Pages/home_page.dart';
import '../Pages/notification_page.dart';
import '../Resources/resources_page.dart';
import '../Pages/profile_page.dart';
import '../Pages/timetable_page.dart';



class MainLayout extends StatefulWidget {
  const MainLayout({super.key,});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;
  int _currentIndex = 0;
  bool isLoggedIn = false;
  String studentName = "";
  String studentYear = "";
  String rollNumber = "";





  void _showLoginDialog() {
    TextEditingController nameController = TextEditingController();
    TextEditingController yearController = TextEditingController();
    TextEditingController rollController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Student Login"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Student Name"),
              ),
              TextField(
                controller: yearController,
                decoration: const InputDecoration(labelText: "Year"),
              ),
              TextField(
                controller: rollController,
                decoration: const InputDecoration(
                  labelText: "Roll Number (only numbers)",
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  studentName = nameController.text;
                  studentYear = yearController.text;
                  rollNumber = "KPTM${rollController.text}";
                  isLoggedIn = true;
                });
                Navigator.pop(context);
              },
              child: const Text("Login"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HomePage(),
      const ResourcesPage(),
      const ChatPage(),
      const NotificationPage(),
      ProfilePage(
        isLoggedIn: isLoggedIn,
        studentName: studentName,
        studentYear: studentYear,
        rollNumber: rollNumber,
      ),
    ];

    return Scaffold(
      drawer: _buildDrawer(),
      appBar: AppBar(
        title: const Text('Campus One'),
        backgroundColor: Colors.blueAccent,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const CircleAvatar(
              child: Icon(Icons.person),
            ),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Resources'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Drawer _buildDrawer() {
    return Drawer(
      child: Column(

        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blueAccent
            ),
            currentAccountPicture: const CircleAvatar(
              child: Icon(Icons.person, size: 40),
            ),
            accountName: Text(isLoggedIn ? 'Student Name' : 'Guest User'),
            accountEmail: Text(
              isLoggedIn ? 'Computer University' : 'Not logged in',
            ),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text('Dashboard'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.schedule),
            title: const Text("Time Table"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TimeTablePage(),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.calendar_month),
            title: const Text("Academic Calendar"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CalendarPage(),
                ),
              );
            },
          ),



          ListTile(
            leading: const Icon(Icons.assignment),
            title: const Text('Assignments'),
          ),

          if (!isLoggedIn) ...[
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text('Login'),
              onTap: () {
                Navigator.pop(context);
                _showLoginDialog();
              },
            ),
          ] else ...[
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pop(context);
                setState(() => isLoggedIn = false);
              },
            ),
          ],
        ],
      ),
    );
  }
}
