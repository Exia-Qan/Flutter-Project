import 'package:flutter/material.dart';

class TimeTablePage extends StatelessWidget {
  const TimeTablePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Class Time Table"),
          centerTitle: true,
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: "First Year"),
              Tab(text: "Second Year"),
              Tab(text: "Third Year"),
              Tab(text: "Fourth Year"),
              Tab(text: "Final Year"),
            ],
          ),

        ),
        body: const TabBarView(
          children: [
            YearView(yearNumber: 1),
            YearView(yearNumber: 2),
            YearView(yearNumber: 3),
            YearView(yearNumber: 4),
            YearView(yearNumber: 5),
          ],
        ),
      ),
    );
  }
}

class YearView extends StatelessWidget {
  final int yearNumber;

  const YearView({super.key, required this.yearNumber});
  String getYearName() {
    switch (yearNumber) {
      case 1:
        return "First Year";
      case 2:
        return "Second Year";
      case 3:
        return "Third Year";
      case 4:
        return "Fourth Year";
      case 5:
        return "Final Year";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {


    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(

        children: [
          const SizedBox(height: 20),

          const Text(
            "Select Your Class",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              children: [
                _classCard(context, "A"),
                _classCard(context, "B"),
                _classCard(context, "C"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _classCard(BuildContext context, String classLetter) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TimeTableImagePage(
              imagePath:
              "assets/images/y${yearNumber}_${classLetter.toLowerCase()}.png",
              title: "${getYearName()} - Class $classLetter",
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xFF4A90E2), Color(0xFF007AFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 6),
            )
          ],
        ),
        child: Center(
          child: Text(
            "Class $classLetter",
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class TimeTableImagePage extends StatelessWidget {
  final String imagePath;
  final String title;

  const TimeTableImagePage({
    super.key,
    required this.imagePath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
      ),
      body: InteractiveViewer(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
