import 'package:flutter/material.dart';

void main() {
  runApp(const HomeScreen()); // Entry point of the Flutter app
}

// Root widget of the application
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // Removes debug banner
      home: CardConnectPage(), // Sets the home screen
    );
  }
}

// Main page widget showing the card
class CardConnectPage extends StatefulWidget {
  const CardConnectPage({super.key});

  @override
  State<CardConnectPage> createState() => _CardConnectPageState();
}

class _CardConnectPageState extends State<CardConnectPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App bar with centered title
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        title: const Text(
          "Card Connect",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
          ),
        ),
      ),

      // Main content aligned to the center
      body: Align(
        alignment: Alignment.center,
        child: Container(
          width: 500,
          height: 500,
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(20),

          // Yellow container with rounded corners and shadow
          decoration: BoxDecoration(
            color: Colors.yellow,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 20)],
          ),

          // Card containing user profile information
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  // Circular image container for profile picture
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black, width: 1.0),
                      color: Colors.amber,
                      image: const DecorationImage(
                        // TIP: Remove leading slash and ensure image is added in pubspec.yaml
                        image: AssetImage("assets/images/barbie.jpg"),
                        fit: BoxFit.cover, // Cover to avoid distortion
                        alignment: Alignment.topCenter, // Focus on top part
                      ),
                    ),
                  ),

                  const SizedBox(width: 20), // Space between image and text

                  // User info column
                  const Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "John Doe",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "Flutter Developer",
                          style: TextStyle(color: Colors.black, fontSize: 18),
                        ),
                        Text(
                          "An experienced flutter developer",
                          style: TextStyle(color: Colors.black, fontSize: 16),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
