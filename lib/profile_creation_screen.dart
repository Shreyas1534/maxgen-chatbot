// profile_creation_screen.dart
import 'package:flutter/material.dart';
import 'chat_screen.dart'; // Import the ChatScreen

class ProfileCreationScreen extends StatelessWidget {
  const ProfileCreationScreen({super.key});

  // Reusable card widget for the top section
  Widget _buildTopCard({
    required IconData icon,
    required String text,
    required Color iconColor,
  }) {
    return Expanded(
      child: Container(
        height: 120,
        margin: const EdgeInsets.symmetric(horizontal: 4.0),
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: const Color(0xFFFFE6E8), // Light Pink background
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: iconColor),
            const SizedBox(height: 8),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable card widget for the main action buttons
  Widget _buildActionButton({
    required BuildContext context,
    required String text,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
    Color backgroundColor = const Color(0xFFFFE6E8),
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 150,
        margin: const EdgeInsets.only(top: 16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: iconColor, width: 2),
                ),
                child: Icon(icon, size: 36, color: iconColor),
              ),
              const SizedBox(height: 12),
              Text(
                text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFF62A3C); // Your main app color

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // Hide the default AppBar
        toolbarHeight: 0,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Title
            const Text(
              "Let's create your profile",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 30),

            // Top Info Cards
            Row(
              children: [
                _buildTopCard(
                  icon: Icons.work_outline,
                  text: "Find relevant jobs for your profile",
                  iconColor: primaryColor,
                ),
                _buildTopCard(
                  icon: Icons.featured_play_list,
                  text: "Get noticed by HRs or recruiters",
                  iconColor: primaryColor,
                ),
                _buildTopCard(
                  icon: Icons.check_circle_outline,
                  text: "Get hired quickly & grab an offer",
                  iconColor: primaryColor,
                ),
              ],
            ),
            const SizedBox(height: 40),

            
            _buildActionButton(
              context: context,
              text: "Create Profile Manually",
              icon: Icons.file_copy_outlined,
              iconColor: primaryColor,
              onTap: () {
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Manual creation not yet implemented!"),
                  ),
                );
              },
              backgroundColor: const Color(0xFFFFE6E8),
            ),
            const SizedBox(height: 20),

            
            Row(
              children: [
                const Expanded(child: Divider(color: Colors.grey)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    "OR",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Expanded(child: Divider(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 20),

            
            _buildActionButton(
              context: context,
              text: "Create Resume\nUsing AI",
              icon: Icons.auto_awesome, 
              iconColor: primaryColor,
              onTap: () {
                
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ChatScreen()),
                );
              },
              backgroundColor: const Color(0xFFFFE6E8),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
