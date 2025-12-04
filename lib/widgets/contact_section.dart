import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'section_widgets.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Label(title: 'Kontak'),
          const SizedBox(height: 4),
          Text(
            'Mari terhubung',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 10),
          const Text(
            'Butuh bantuan untuk proyek baru atau sekadar berdiskusi? Kirim pesan dan saya akan merespons secepatnya.',
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // TODO: sesuaikan alamat email Anda.
                },
                icon: const Icon(Icons.mail_outline),
                label: const Text('email@contoh.com'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: AppColors.stroke),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // TODO: tambahkan URL LinkedIn Anda di sini.
                },
                icon: const Icon(Icons.link),
                label: const Text('LinkedIn'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const InfoCard(
            title: 'Preferensi Kolaborasi',
            highlight: 'Catatan',
            rows: [
              'Menyukai kolaborasi lintas disiplin dan sprint eksplorasi.',
              'Pendekatan human-centered dengan dokumentasi rapi.',
            ],
            chips: ['Remote-friendly', 'Bahasa: ID/EN', 'Timeline fleksibel'],
          ),
        ],
      ),
    );
  }
}
