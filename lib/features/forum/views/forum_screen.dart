import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/topic_filters.dart';

class ForumHeader extends StatelessWidget {
  const ForumHeader({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: LakuSpacing.s8),
      child: Row(
        children: [
          Expanded(child: Text('Forum', style: theme.textTheme.headlineMedium)),
          IconButton(
            onPressed: null,
            disabledColor: theme.colorScheme.primary,
            alignment: Alignment.centerRight,
            icon: const Icon(Icons.search, semanticLabel: 'Cari diskusi'),
          ),
        ],
      ),
    );
  }
}

class ForumAddButton extends StatelessWidget {
  const ForumAddButton({super.key});
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return FloatingActionButton(
      onPressed: null,
      backgroundColor: colors.primaryContainer,
      foregroundColor: colors.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LakuRadius.r16),
      ),
      child: const Icon(Icons.add, semanticLabel: 'Tambah diskusi'),
    );
  }
}

class ForumScreen extends StatelessWidget {
  const ForumScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final separator = Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Divider(
        height: 1,
        color: Theme.of(context).colorScheme.outlineVariant,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: LakuSpacing.s4),
        const TopicFilters([
          ('Semua', 94),
          ('Troubleshooting', 152),
          ('Jaringan', 96),
          ('Keamanan Siber', 154),
          ('IoT', 80),
          ('Robotika', 108),
        ]),
        const SizedBox(height: LakuSpacing.s12),
        const _Thread(
          initials: 'RP',
          author: 'Raka Pratama',
          time: '12 menit lalu',
          title: 'Cara mudah memahami subnetting?',
          body: 'Aku masih bingung menentukan jumlah host dari prefix /26. Ada cara cepat menghitungnya?',
          support: '24',
          comments: '12',
        ),
        separator,
        const _Thread(
          initials: 'NP',
          author: 'Nadia Putri',
          time: '45 menit lalu',
          title: 'Kenapa laptop tidak mendapat alamat IP?',
          body: 'Wi-Fi sudah tersambung, tapi alamat IP laptopku diawali 169.254. Apa yang perlu dicek dulu?',
          support: '18',
          comments: '9',
        ),
        separator,
        const _Thread(
          initials: 'DA',
          author: 'Dinda Ayu',
          time: '2 jam lalu',
          title: 'Rekomendasi simulator jaringan untuk pemula',
          body: 'Untuk latihan jaringan lokal, lebih mudah pakai Packet Tracer atau GNS3?',
          support: '16',
          comments: '7',
          reserveFab: true,
        ),
      ],
    );
  }
}

class _Thread extends StatelessWidget {
  const _Thread({
    required this.initials,
    required this.author,
    required this.time,
    required this.title,
    required this.body,
    required this.support,
    required this.comments,
    this.reserveFab = false,
  });
  final String initials, author, time, title, body, support, comments;
  final bool reserveFab;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme;
    Widget count(IconData icon, String label, String value) => Semantics(
      button: true,
      enabled: false,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: LakuTouchSize.t48,
          minWidth: LakuTouchSize.t48,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: colors.primary,
              size: LakuIconSize.i20,
              semanticLabel: label,
            ),
            const SizedBox(width: LakuSpacing.s8),
            Text(
              value,
              style: text.labelLarge!.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: colors.primaryContainer,
                child: ExcludeSemantics(
                  child: FittedBox(
                    child: Text(
                      initials,
                      style: text.titleSmall!.copyWith(
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: LakuSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(author, style: text.titleMedium),
                  Text(
                    'Jaringan  ·  $time',
                    style: text.bodySmall!.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: null,
              disabledColor: colors.primary,
              icon: const Icon(
                Icons.bookmark_border,
                semanticLabel: 'Simpan diskusi',
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(title, style: text.titleMedium),
        const SizedBox(height: LakuSpacing.s4),
        Padding(
          padding: EdgeInsets.only(right: reserveFab ? 72 : 8),
          child: Text(
            body,
            style: text.bodyMedium!.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
        Wrap(
          spacing: 28,
          children: [
            count(Icons.thumb_up_outlined, 'Dukung diskusi', support),
            count(Icons.chat_bubble_outline, 'Komentar', comments),
          ],
        ),
      ],
    );
  }
}
