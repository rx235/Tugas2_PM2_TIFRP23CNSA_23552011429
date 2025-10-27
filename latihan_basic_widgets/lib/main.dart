import 'package:flutter/material.dart';
import 'screens/profile_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(ProfileCardApp());
}

class ProfileCardApp extends StatefulWidget {
  @override
  State<ProfileCardApp> createState() => _ProfileCardAppState();
}

class _ProfileCardAppState extends State<ProfileCardApp> {
  ThemeMode themeMode = ThemeMode.system; // default: mengikuti sistem

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Profile Card App'),
          actions: [
            PopupMenuButton<String>(
              onSelected: (value) {
                setState(() {
                  if (value == 'Light') themeMode = ThemeMode.light;
                  else if (value == 'Dark') themeMode = ThemeMode.dark;
                  else themeMode = ThemeMode.system;
                });
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: 'Light', child: Text('Tema Terang')),
                PopupMenuItem(value: 'Dark', child: Text('Tema Gelap')),
                PopupMenuItem(value: 'System', child: Text('Ikuti Sistem')),
              ],
              icon: Icon(Icons.palette),
            ),
          ],
        ),
        body: const ProfilePage(),
      ),
    );
  }
}
