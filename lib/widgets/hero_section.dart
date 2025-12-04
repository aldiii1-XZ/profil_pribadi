import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'section_widgets.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 720;
          return Flex(
            direction: isWide ? Axis.horizontal : Axis.vertical,
            crossAxisAlignment:
                isWide ? CrossAxisAlignment.start : CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: isWide ? 2 : 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: AppColors.stroke),
                        color: Colors.white.withAlpha(15),
                      ),
                      child: const Text(
                        'Tersedia untuk kolaborasi',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text.rich(
                      TextSpan(
                        children: [
                          const TextSpan(
                            text: 'Halo, saya ',
                            style: TextStyle(fontSize: 30),
                          ),
                          TextSpan(
                            text: 'Nama Anda',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Saya profesional digital yang berfokus pada pengembangan pengalaman bermakna. '
                      'Saya memadukan pemikiran strategis dan keterampilan teknis untuk membangun solusi yang rapi, ramah pengguna, dan berdampak.',
                      style: TextStyle(fontSize: 15, height: 1.6),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      children: [
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            // TODO: sesuaikan aksi email.
                          },
                          icon: const Icon(Icons.mail_outline),
                          label: const Text('Hubungi Saya'),
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: AppColors.stroke),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            // TODO: sesuaikan aksi navigasi portofolio.
                          },
                          icon: const Icon(Icons.visibility_outlined),
                          label: const Text('Lihat Portofolio'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (isWide) const SizedBox(width: 18) else const SizedBox(height: 18),
              Expanded(
                flex: isWide ? 1 : 0,
                child: const InfoCard(
                  title: 'Ringkasan Cepat',
                  highlight: 'Highlight',
                  rows: [
                    'Peran: Desainer Produk & Pengembang Frontend',
                    'Domisili: Jakarta, Indonesia',
                    'Keahlian: UI/UX, sistem desain, prototyping, performa web',
                  ],
                  chips: ['Figma', 'React', 'TypeScript', 'CSS arsitektur'],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
