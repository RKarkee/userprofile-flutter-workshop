
import 'package:flutter/material.dart';
import '../models/profile.dart';
import 'profile_item.dart';

// The ProfileCard widget is extracted cleanly into its own file in the 'widgets' folder.
// This improves modularity, maintainability, and clean code principles.
class ProfileCard extends StatelessWidget {
  final Profile profile;

  const ProfileCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      // CRITICAL FOR RESPONSIVENESS + WRAP:
      // Giving a fixed exact width to the container allows the Wrap widget (in our screen file)
      // to calculate exactly how many cards can fit in a single horizontal row.
      width: 350,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 15,
            spreadRadius: 5,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize
            .min, // Forces the column height to exactly match its children
        children: [
          // Top Header Background (the blue portion)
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

          // Profile Image - Translated upwards to overlap the blue header
          Transform.translate(
            offset: const Offset(0, -45),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 55,
                backgroundImage: NetworkImage(profile.profileImageUrl),
                backgroundColor: Colors.grey[300],
              ),
            ),
          ),

          // Because we transformed the avatar up (-45 pixels) and its size is still maintained
          // in the normal layout flow, we shift the lower text block up as well, visually keeping it tight
          Transform.translate(
            offset: const Offset(0, -30),
            child: Column(
              children: [
                // Name & Designation
                Text(
                  profile.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  profile.jobTitle,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),
                const Divider(), // Horizontal divider line
                // Info Rows: padded on the edges so they don't hit the box
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                       // Info Rows
                      ProfileItem(icon: Icons.person, title: 'Gender', value: profile.gender),
                      ProfileItem(icon: Icons.phone, title: 'Phone', value: profile.phone),
                      ProfileItem(icon: Icons.location_on, title: 'Address', value: profile.address),
                      ProfileItem(icon: Icons.email, title: 'Email', value: profile.email),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
