import 'package:flutter/material.dart';

void main() {
  runApp(const PlantCareApp());
}

class PlantCareApp extends StatelessWidget {
  const PlantCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plant Care',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey[100],
        primarySwatch: Colors.green,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Hello, Helena!",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Complete your today’s tasks & keep your plants alive",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 20),

              // Water section
              const Text(
                "Water",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),

              PlantTaskCard(
                title: "Lily plant",
                amount: "250ml",
                imageUrl:
                    "https://cdn-icons-png.flaticon.com/512/766/766267.png",
              ),
              PlantTaskCard(
                title: "Monstera Deliciosa",
                amount: "500ml",
                imageUrl:
                    "https://cdn-icons-png.flaticon.com/512/766/766266.png",
                done: true,
              ),
              PlantTaskCard(
                title: "Zee Zee plant",
                amount: "500ml",
                imageUrl:
                    "https://cdn-icons-png.flaticon.com/512/619/619034.png",
              ),

              const SizedBox(height: 20),

              // Spray section
              const Text(
                "Spray the leaves",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),

              PlantTaskCard(
                title: "Zee Zee plant",
                amount: "500ml",
                imageUrl:
                    "https://cdn-icons-png.flaticon.com/512/619/619034.png",
              ),
              PlantTaskCard(
                title: "Zee Zee plant",
                amount: "500ml",
                imageUrl:
                    "https://cdn-icons-png.flaticon.com/512/619/619034.png",
              ),
            ],
          ),
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.link_outlined),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle, size: 40, color: Colors.green),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "",
          ),
        ],
      ),
    );
  }
}

class PlantTaskCard extends StatelessWidget {
  final String title;
  final String amount;
  final String imageUrl;
  final bool done;

  const PlantTaskCard({
    super.key,
    required this.title,
    required this.amount,
    required this.imageUrl,
    this.done = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.all(12),
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.green, width: 2),
              borderRadius: BorderRadius.circular(6),
              color: done ? Colors.green : Colors.white,
            ),
            child: done
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : null,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500)),
                Text(amount,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    )),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Image.network(
              imageUrl,
              width: 50,
              height: 50,
            ),
          )
        ],
      ),
    );
  }
}
