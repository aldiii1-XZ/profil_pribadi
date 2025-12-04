import 'package:flutter/material.dart';

import 'section_widgets.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Label(title: 'Tentang'),
          const SizedBox(height: 4),
          Text(
            'Saya membangun produk digital end-to-end',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          const Text(
            'Saya senang merancang dan membangun antarmuka yang terasa manusiawi dan efisien. '
            'Dengan latar belakang lintas disiplin, saya mampu memetakan kebutuhan pengguna, memvisualisasikannya menjadi desain yang jelas, '
            'lalu mengimplementasikan frontend yang terukur.',
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              MiniCard(
                label: 'Fokus',
                title: 'Pengalaman Terpadu',
                body:
                    'Menghubungkan riset, strategi, dan eksekusi visual agar produk terasa mulus dan konsisten.',
              ),
              MiniCard(
                label: 'Kekuatan',
                title: 'Detail & Dampak',
                body:
                    'Arsitektur design system, aksesibilitas, performa, serta dokumentasi yang rapi.',
              ),
              MiniCard(
                label: 'Nilai',
                title: 'Kolaborasi Jernih',
                body:
                    'Komunikasi lugas dengan tim lintas fungsi agar visi produk terjaga sampai rilis.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
