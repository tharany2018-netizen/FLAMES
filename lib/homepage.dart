import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String yourName = "";
  String secondName = "";
  String result = "";

  void findMyRelationship() {
    // Step 1: Clean names
    List<String> name1 =
        yourName.toLowerCase().replaceAll(" ", "").split('');
    List<String> name2 =
        secondName.toLowerCase().replaceAll(" ", "").split('');

    // Step 2: Remove common letters
    final local = [...name1];

    for (var char in local) {
      if (name2.contains(char)) {
        name1.remove(char);
        name2.remove(char);
      }
    }

    // Step 3: Count remaining letters
    int totalLength = name1.length + name2.length;

    // Step 4: FLAMES logic
    List<String> flames = ["F", "L", "A", "M", "E", "S"];
    int index = 0;

    while (flames.length > 1) {
      index = (index + totalLength - 1) % flames.length;
      flames.removeAt(index);
    }

    // Step 5: Show result
    setState(() {
      result = getMeaning(flames.first);
    });
  }

  String getMeaning(String letter) {
    switch (letter) {
      case "F":
        return "Friend 🤝";
      case "L":
        return "Love ❤️";
      case "A":
        return "Affection 🥰";
      case "M":
        return "Marriage 💍";
      case "E":
        return "Enemy 😈";
      case "S":
        return "Sibling 👨‍👩‍👧";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FLAMES"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Your Name
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextField(
              onChanged: (value) {
                yourName = value;
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Your Name",
              ),
            ),
          ),

          // Partner Name
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextField(
              onChanged: (value) {
                secondName = value;
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Partner Name",
              ),
            ),
          ),

          // Button
          TextButton(
            onPressed: findMyRelationship,
            child: const Text(
              "Find My Relationship",
              style: TextStyle(fontSize: 18),
            ),
          ),

          const SizedBox(height: 20),

          // Result
          Text(
            result,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
