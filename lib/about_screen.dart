import 'package:flutter/material.dart';
import 'app_drawer.dart';

class AboutScreen extends StatelessWidget {
  final List<Map<String, String>> landmarks = [
    {"name": "Eiffel Tower", "img": "assets/images/eiffel.jpg"},
    {"name": "Great Wall of China", "img": "assets/images/wall.jpg"},
    {"name": "Taj Mahal", "img": "assets/images/taj.jpg"},
    {"name": "Colosseum", "img": "assets/images/colosseum.jpg"},
    {"name": "Burj Khalifa", "img": "assets/images/burj.jpg"},
    {"name": "Statue of Liberty", "img": "assets/images/liberty.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About - Landmarks")),
      drawer: AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: landmarks.length,
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          itemBuilder: (context, index) {
            final landmark = landmarks[index];
            return Card(
              elevation: 4,
              child: Column(
                children: [
                  Expanded(
                    child: Image.asset(landmark["img"]!,
                        width: double.infinity, fit: BoxFit.cover),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      landmark["name"]!,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
