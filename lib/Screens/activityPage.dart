import 'package:flutter/material.dart';

class Activitypage extends StatefulWidget {
  const Activitypage({super.key});

  @override
  State<Activitypage> createState() => _ActivitypageState();
}

class _ActivitypageState extends State<Activitypage> {
  @override
  Widget build(BuildContext context) {
    int _CrrntIndex = 1;

    return Scaffold(
      backgroundColor: const Color(0xFF1a1820),
      appBar: AppBar(
        title: const Text(
          "Recent Workouts",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF1a1820),
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Card(
                elevation: 4,
                color: const Color(0xFF23212a),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(15),

                  // LEFT DATE
                  leading: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        "12 Jan",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 16),
                      ),
                      Text(
                        "Mon",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 16),
                      ),
                    ],
                  ),

                  // CENTER TITLE
                  title: const Text(
                    "Chest Day",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),

                  // RIGHT INFO
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      Text(
                        "Protein 20g",
                        style: TextStyle(
                            color: Color(0xFFd9d8de),
                            fontWeight: FontWeight.w500,
                            fontSize: 15),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Calories 100",
                        style: TextStyle(
                            color: Color(0xFFd9d8de),
                            fontWeight: FontWeight.w500,
                            fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
