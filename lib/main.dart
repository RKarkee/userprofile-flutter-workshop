import 'package:flutter/material.dart'; // Imports the core Material Design widgets
import 'screens/user_profile_page.dart'; // Imports the user profile page
void main() {
  // The main entry point where Dart starts executing your program.
  runApp(const MyApp()); // Makes MyApp the root of the widget tree.
}

// The root application wrapper. It is stateless (immutable).
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp provides the base structure, navigation, and theme for the app.
    return MaterialApp(
      title: 'User Profile', // App title used by the OS (e.g., recent apps task switcher)
      debugShowCheckedModeBanner: false, // Hides the red 'DEBUG' banner in the top right
      theme: ThemeData(
        // Generates a consistent, unified color scheme based on blue
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true, // Opts into the modern Material 3 design language
      ),
      home: const UserProfilePage(), // Sets the initial screen to our Profile Page
    );
  }
}

// The profile page widget. Also stateless since the profile data isn't changing interactively here.

