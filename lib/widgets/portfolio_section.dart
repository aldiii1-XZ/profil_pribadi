import 'package:flutter/material.dart';

import 'section_widgets.dart';

class PortfolioSection extends StatelessWidget {
  const PortfolioSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Label(title: 'Portofolio'),
          const SizedBox(height: 4),
          Text(
            'Proyek Terpilih',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              MiniCard(
                label: 'Desain & Frontend',
                title: 'Dashboard Insight',
                body:
                    'Merancang ulang dashboard analitik agar data lebih jelas dan alur lebih ringan; waktu tugas utama turun 30%.',
                chips: ['React', 'D3', 'Design System'],
              ),
              MiniCard(
                label: 'UX Research',
                title: 'Aplikasi Mobile Edukasi',
                body:
                    'Menyusun perjalanan pengguna baru, prototipe, dan uji dengan 20+ responden untuk mengurangi churn onboarding.',
                chips: ['Figma', 'Testing', 'Motion'],
              ),
              MiniCard(
                label: 'Eksperimen',
                title: 'Micro-site Kampanye',
                body:
                    'Membangun laman kampanye dengan animasi halus dan copy ringkas, mencapai rasio konversi 1.8x.',
                chips: ['Svelte', 'Motion', 'A/B Test'],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
