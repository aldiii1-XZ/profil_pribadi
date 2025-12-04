import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/about_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/header.dart';
import '../widgets/hero_section.dart';
import '../widgets/portfolio_section.dart';
import '../widgets/timeline_section.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff0b132b),
              AppColors.background,
              Color(0xff0a192f),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Header(),
                SizedBox(height: 22),
                HeroSection(),
                SizedBox(height: 18),
                AboutSection(),
                SizedBox(height: 18),
                PortfolioSection(),
                SizedBox(height: 18),
                TimelineSection(),
                SizedBox(height: 18),
                ContactSection(),
                SizedBox(height: 24),
                Center(
                  child: Text(
                    '© 2024 Profil Pribadi. Disusun dengan cinta pada detail.',
                    style: TextStyle(color: Color(0xff8d9ab5), fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
