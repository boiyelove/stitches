
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsHubScreen extends StatelessWidget {
  const SettingsHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings', style: GoogleFonts.inter(color: Colors.white)),
        backgroundColor: const Color(0xFF111418),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        children: [
          Card(
            color: const Color(0xFF22262B),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.person, color: Colors.white70),
              title: Text('Personal Settings', style: GoogleFonts.inter(color: Colors.white)),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white70),
              onTap: () {
                Navigator.pushNamed(context, '/user-settings');
              },
            ),
          ),
          Card(
            color: const Color(0xFF22262B),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.notifications, color: Colors.white70),
              title: Text('Notification Settings', style: GoogleFonts.inter(color: Colors.white)),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white70),
              onTap: () {
                Navigator.pushNamed(context, '/notifications');
              },
            ),
          ),
          Card(
            color: const Color(0xFF22262B),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.security, color: Colors.white70),
              title: Text('Security', style: GoogleFonts.inter(color: Colors.white)),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white70),
              onTap: () {
                // TODO: Navigate to security settings screen
              },
            ),
          ),
          Card(
            color: const Color(0xFF22262B),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.info, color: Colors.white70),
              title: Text('About', style: GoogleFonts.inter(color: Colors.white)),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white70),
              onTap: () {
                Navigator.pushNamed(context, '/about');
              },
            ),
          ),
        ],
      ),
    );
  }
}
