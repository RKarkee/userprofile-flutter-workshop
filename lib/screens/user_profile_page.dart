import 'package:flutter/material.dart'; // Core Flutter framework
import 'dart:convert'; // Provides JSON parsing

import '../data/profiles_data.dart'; // Our JSON data string
import '../models/profile.dart'; // Our data model
import '../widgets/profile_card.dart'; // The refactored ProfileCard widget

// Extracted Stateful screen widget.
// Deals purely with the screen layout, state, and data loading.
class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  late List<Profile> profiles;

  @override
  void initState() {
    super.initState();
    // Parse the JSON string into a list of Profile objects upon initialization
    final List<dynamic> jsonData = json.decode(profilesJson);
    profiles = jsonData.map((data) => Profile.fromJson(data)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Teams Profiles'), centerTitle: true),
      backgroundColor:
          Colors.grey[200], // Slightly darker grey to contrast the white cards
      // RESPONSIVENESS MAGIC STARTS HERE:
      // In your original code, `ListView.builder` forced the layout to be exactly 1 item per row.
      // Replacing it with a SingleChildScrollView + Wrap achieves dynamic multi-column grids!
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
          // We wrap our Wrap in a Center widget. This ensures that on very large screens
          // (like Web or Desktop), when the cards align horizontally, the entire cluster
          // sits neatly in the middle of the screen rather than hugging the top left.
          child: Center(
            // Wrap behaves like a generic Row, but when horizontal space runs out,
            // the next items gracefully "wrap" onto the next visual line below it.
            child: Wrap(
              alignment: WrapAlignment
                  .center, // Centers cards horizontally if there is leftover space in the row
              runAlignment: WrapAlignment
                  .center, // Centers the entire chunk of rows vertically (if applicable)
              spacing:
                  24.0, // The horizontal gap between cards sitting next to each other
              runSpacing:
                  24.0, // The vertical gap between a card and the card below it
              children: profiles.map((profile) {
                // Return our newly refactored autonomous card component here
                return ProfileCard(profile: profile);
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
