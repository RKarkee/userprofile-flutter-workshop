import 'package:flutter/material.dart'; // Imports the core Material Design widgets
import 'dart:convert'; // Provides JSON encoding and decoding capabilities
import 'data/profiles_data.dart'; // Imports the JSON string containing profile data
import 'models/profile.dart'; // Imports the Profile model class for structured data handling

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
class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});
  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {  
  late List<Profile> profiles; // A list to hold the parsed profile data
  @override
  void initState() {
    super.initState();
    // Parse the JSON string into a list of Profile objects
    final List<dynamic> jsonData = json.decode(profilesJson);
    profiles = jsonData.map((data) => Profile.fromJson(data)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Teams Profiles'), // Title shown in the app bar
        centerTitle: true, // Centers the title horizontally
      ),
      backgroundColor: Colors.grey[100], // Light grey background for the entire page
      body: ListView.builder(
        padding: const EdgeInsets.all(16), // Adds padding around the list
        itemCount: profiles.length, // Number of items equals the number of profiles
        itemBuilder: (context, index) {
          return Padding(padding: const EdgeInsets.only(bottom: 16), child: ProfileCard(profile: profiles[index]));
        },
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final Profile profile;

  const ProfileCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 380),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            spreadRadius: 5,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top Header
          Container(
            height: 70,
            decoration: const BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
          ),

          // Profile Image
          Transform.translate(
            offset: const Offset(0, -45),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 6),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 10),
                ],
              ),
              child: CircleAvatar(
                radius: 55,
                backgroundImage: NetworkImage(profile.profileImageUrl),
                backgroundColor: Colors.grey[300],
              ),
            ),
          ),

          const SizedBox(height: 8),

          // Name & Designation
          Text(
            profile.name,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(
            profile.jobTitle,
            style: const TextStyle(fontSize: 16, color: Colors.blue, fontWeight: FontWeight.w500),
          ),

          const SizedBox(height: 20),
// Divider line
const Divider(),


          // Info Rows
          _buildProfileItem(Icons.phone, 'Phone', profile.phone),
          _buildProfileItem(Icons.location_on, 'Address', profile.address),
          _buildProfileItem(Icons.email, 'Email', profile.email),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

// A custom helper method to build reusable icon-title-value rows
  Widget _buildProfileItem(IconData icon, String title, String value) {
    // Row arranges its children horizontally
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start, // Aligns items at the top of the row
      children: [
        // Displays the provided icon in blue
        Icon(icon, color: Colors.blue[600], size: 28),
        const SizedBox(width: 16), // Horizontal spacing between icon and text
        // Expanded forces the text content to easily fill the remaining horizontal space without overflowing
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Left-aligns the text block
            children: [
              // The small grey sub-header (e.g., 'Address')
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 4), // Tiny vertical space between title and value
              // The actual value (e.g., '123 Flutter Way...')
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
