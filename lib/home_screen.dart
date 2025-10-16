import 'package:flutter/material.dart';
import 'app_drawer.dart';

class HomeScreen extends StatelessWidget {
  final TextEditingController _destinationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Travel Guide")),
      drawer: AppDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                'assets/images/home.jpg',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.lightBlue[50],
                child: const Text(
                  "Welcome to Travel Guide App! Discover amazing destinations, plan your next trip, and explore the world with us.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 16),
              RichText(
                text: const TextSpan(
                  style: TextStyle(fontSize: 22, color: Colors.black),
                  children: [
                    TextSpan(text: "Explore the "),
                    TextSpan(
                        text: "World ",
                        style: TextStyle(
                            color: Colors.blue, fontWeight: FontWeight.bold)),
                    TextSpan(text: "with "),
                    TextSpan(
                        text: "Us!",
                        style: TextStyle(
                            color: Colors.green, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: TextField(
                  controller: _destinationController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Enter Destination Name",
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content:
                    Text("Searching for ${_destinationController.text}..."),
                  ));
                },
                child: const Text("Search"),
              ),
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text("Explore more destinations soon!"),
                  ));
                },
                child: const Text("More Info"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


