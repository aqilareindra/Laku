import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../widgets/understanding_layout.dart';
import '../widgets/understanding_sections.dart';

class UnderstandingDiscussionScreen extends StatelessWidget {
  const UnderstandingDiscussionScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final title = Theme.of(context).textTheme.titleMedium;
    return UnderstandingLayout(
      title: 'Diskusi Jawaban',
      topGap: 12,
      primary: 'Lanjut Belajar',
      children: [
        Text(
          'Mengapa dua perangkat di satu jaringan lokal tidak boleh memakai IP yang sama?',
          style: title,
        ),
        const SizedBox(height: 16),
        const OriginalAnswerCard(
          'Jawaban Saya',
          action: UnderstandingAction('Tambahkan Revisi', outlined: true),
        ),
        const SizedBox(height: 16),
        Text('Jawaban Peserta Lain', style: title),
        const SizedBox(height: 12),
        const _Participant(
          initials: 'RP',
          name: 'Raka Pratama',
          time: '12 menit lalu',
          title: 'Dua laptop dengan IP statis yang sama',
          body: 'Koneksi bisa putus. Saya cek IP yang masih kosong, lalu ganti IP salah satu laptop.',
          support: 24,
          comments: 12,
        ),
        const Divider(height: 8),
        const _Participant(
          initials: 'NP',
          name: 'Nadia Putri',
          time: '45 menit lalu',
          title: 'IP statis masuk rentang DHCP',
          body: 'Router bisa memberi IP itu ke perangkat lain. Saya pilih IP statis di luar rentang DHCP.',
          support: 18,
          comments: 9,
        ),
      ],
    );
  }
}

class _Participant extends StatelessWidget {
  const _Participant({
    required this.initials,
    required this.name,
    required this.time,
    required this.title,
    required this.body,
    required this.support,
    required this.comments,
  });
  final String initials, name, time, title, body;
  final int support, comments;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final colors = theme.colorScheme;
    final muted = colors.onSurfaceVariant;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ExcludeSemantics(
              child: CircleAvatar(
                radius: 16,
                backgroundColor: colors.primaryContainer,
                child: Text(
                  initials,
                  textScaler: TextScaler.noScaling,
                  style: text.labelLarge?.copyWith(
                    color: colors.onPrimaryContainer,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: text.titleMedium),
                  Text(time, style: text.bodySmall?.copyWith(color: muted)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(title, style: text.titleMedium),
        const SizedBox(height: 4),
        Text(body, style: text.bodyMedium?.copyWith(color: muted)),
        Wrap(
          spacing: 18,
          children: [
            for (final (icon, label, count) in [
              (Icons.thumb_up_outlined, 'Dukungan', support),
              (Icons.chat_bubble_outline, 'Komentar', comments),
            ])
              Semantics(
                container: true,
                excludeSemantics: true,
                button: true,
                enabled: false,
                label: '$label: $count',
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox.square(
                      dimension: LakuTouchSize.t48,
                      child: Icon(icon, color: colors.primary),
                    ),
                    Text(
                      '$count',
                      style: text.labelLarge?.copyWith(color: muted),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
