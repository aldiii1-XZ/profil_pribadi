import 'package:flutter/material.dart';

import 'section_widgets.dart';

class TimelineSection extends StatelessWidget {
  const TimelineSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Label(title: 'Pengalaman'),
          SizedBox(height: 4),
          Text(
            'Riwayat singkat',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 12),
          TimelineItem(
            title: 'Lead Product Designer · Perusahaan A',
            time: '2022 - Sekarang',
            description:
                'Memimpin tim kecil, menjaga kualitas desain, dan mempercepat siklus rilis fitur melalui dokumentasi sistem desain.',
          ),
          TimelineItem(
            title: 'Frontend Engineer · Perusahaan B',
            time: '2020 - 2022',
            description:
                'Membangun komponen UI reusable, meningkatkan kinerja halaman hingga skor Lighthouse 95+.',
          ),
          TimelineItem(
            title: 'UI/UX Designer · Studio Kreatif',
            time: '2018 - 2020',
            description:
                'Menangani end-to-end project klien dari riset singkat, wireframe, prototipe interaktif, hingga developer handoff.',
          ),
        ],
      ),
    );
  }
}
