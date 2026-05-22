import 'package:flutter/material.dart';

class ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const ProfileItem({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    // Row arranges its children horizontally
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start, // Aligns items at the top of the row
      children: [
        // Displays the provided icon in blue
        Icon(icon, color: const Color.fromARGB(255, 1, 12, 22), size: 28),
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
