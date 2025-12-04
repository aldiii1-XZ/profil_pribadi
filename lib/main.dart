import 'package:flutter/material.dart';

import 'screens/profile_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Pribadi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const ProfilePage(),
    );
  }
}
