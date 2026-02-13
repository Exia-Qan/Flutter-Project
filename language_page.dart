import 'package:flutter/material.dart';
import 'lesson_page.dart';
import 'data/resources_data.dart';

class LanguagePage extends StatelessWidget {
  final String language;
  const LanguagePage({super.key, required this.language});

  @override
  Widget build(BuildContext context) {
    final lessons = resourcesData[language]!;

    return Scaffold(
      appBar: AppBar(title: Text(language)),
      body: ListView.builder(
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(lessons[index]['title']!),
            trailing: const Icon(Icons.menu_book),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LessonPage(
                    title: lessons[index]['title']!,
                    content: lessons[index]['content']!,
                    code: lessons[index]['code']!,
                  ),
                ),
              );
            },
          );

        },
      ),

    );
  }
}
