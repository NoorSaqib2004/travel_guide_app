import 'package:flutter/material.dart';
import 'app_drawer.dart';

class ListScreen extends StatelessWidget {
  final List<Map<String, String>> destinations = [
    {"name": "Paris, France", "desc": "The city of lights and love.", "img": "assets/images/paris.jpg"},
    {"name": "Tokyo, Japan", "desc": "Where tradition meets technology.", "img": "assets/images/tokyo.jpg"},
    {"name": "New York, USA", "desc": "The city that never sleeps.", "img": "assets/images/newyork.jpg"},
    {"name": "Rome, Italy", "desc": "Home to ancient history and art.", "img": "assets/images/rome.jpg"},
    {"name": "Dubai, UAE", "desc": "A modern oasis of luxury.", "img": "assets/images/dubai.jpg"},
    {"name": "Istanbul, Turkey", "desc": "Where East meets West.", "img": "assets/images/istanbul.jpg"},
    {"name": "London, UK", "desc": "A blend of royalty and modern charm.", "img": "assets/images/london.jpg"},
    {"name": "Sydney, Australia", "desc": "Iconic Opera House and beaches.", "img": "assets/images/sydney.jpg"},
    {"name": "Cairo, Egypt", "desc": "The land of pyramids and pharaohs.", "img": "assets/images/cairo.jpg"},
    {"name": "Bali, Indonesia", "desc": "Tropical paradise of beaches and temples.", "img": "assets/images/bali.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Travel Destinations")),
      drawer: AppDrawer(),
      body: ListView.builder(
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final destination = destinations[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.asset(destination["img"]!, width: 70, fit: BoxFit.cover),
              title: Text(destination["name"]!),
              subtitle: Text(destination["desc"]!),
            ),
          );
        },
      ),
    );
  }
}
