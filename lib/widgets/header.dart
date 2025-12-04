import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        _Brand(),
        Spacer(),
        Wrap(
          spacing: 10,
          children: [
            _NavChip(label: 'Beranda', icon: Icons.home),
            _NavChip(label: 'Tentang', icon: Icons.info_outline),
            _NavChip(label: 'Karya', icon: Icons.star_border),
            _NavChip(label: 'Kontak', icon: Icons.mail_outline),
          ],
        ),
      ],
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient:
                const LinearGradient(colors: [AppColors.accent, AppColors.accent2]),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(64),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const SizedBox(
            width: 44,
            height: 44,
            child: Center(
              child: Text(
                'PR',
                style: TextStyle(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Profil Pribadi',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            SizedBox(height: 4),
            Text(
              'Portofolio ringkas',
              style: TextStyle(color: AppColors.textLabel, fontSize: 13),
            ),
          ],
        ),
      ],
    );
  }
}

class _NavChip extends StatelessWidget {
  final String label;
  final IconData icon;
  const _NavChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 16, color: Colors.white70),
      backgroundColor: Colors.white.withAlpha(15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: AppColors.stroke),
      ),
      label: Text(
        label,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
