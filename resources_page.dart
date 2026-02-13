import 'package:flutter/material.dart';
import 'language_page.dart';

class ResourcesPage extends StatelessWidget {
  const ResourcesPage({super.key});

  final List<Map<String, String>> languages = const [
    {'name': 'HTML', 'icon': '🌐'},
    {'name': 'CSS', 'icon': '🎨'},
    {'name': 'Java', 'icon': '☕'},
    {'name': 'Python', 'icon': '🐍'},
    {'name': 'Flutter', 'icon': '📱'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Learning Resources',)),
      body: ListView.builder(
        itemCount: languages.length,
        itemBuilder: (context, index) {
          final lang = languages[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Text(
                lang['icon']!,
                style: const TextStyle(fontSize: 28),
              ),
              title: Text(
                lang['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('Tap to start learning'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LanguagePage(language: lang['name']!),
                  ),
                );
              },
            ),

          );



        },
      ),

    );
  }

}

