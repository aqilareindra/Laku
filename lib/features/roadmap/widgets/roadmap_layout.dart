import 'package:flutter/material.dart';

import '../models/roadmap_geometry.dart';

/// Result of laying out the roadmap at a concrete width and text scale.
class RoadmapLayout {
  const RoadmapLayout({
    required this.width,
    required this.height,
    required this.nodes,
    required this.connectors,
  });

  final double width;
  final double height;
  final List<PositionedNode> nodes;
  final List<RoadmapConnector> connectors;
}

class PositionedNode {
  const PositionedNode(this.data, this.bounds);

  final RoadmapNodeData data;
  final Rect bounds;
}

/// Computes map-space positions from reference geometry.
///
/// Horizontal reference values scale with the available width so every node
/// stays inside the viewport. Heights never shrink below the reference but grow
/// when content needs more room at larger text scales; following nodes shift by
/// the same amount so connectors keep touching node edges. At 390 dp and scale
/// 1.0 the initial viewport keeps the frame 3855 coordinates.
abstract final class RoadmapLayoutCalculator {
  static final _titleStyle = _style(16, 24, 600);
  static final _compactTitleStyle = _style(14, 20, 600);
  static final _statusStyle = _style(12, 16, 600);
  static final _compactStatusStyle = _style(14, 20, 600);

  static const double compactHorizontalPadding = 10;
  static const double compactChipMinHeight = 32;

  static RoadmapLayout compute({
    required double availableWidth,
    required TextScaler textScaler,
  }) {
    final sx = availableWidth / RoadmapGeometry.referenceWidth;
    final centerX = availableWidth / 2;

    final heights = {
      for (final node in RoadmapGeometry.nodes)
        node.id: _heightFor(node, sx, availableWidth, textScaler),
    };
    // A paired compact row uses the taller of the two cards.
    final compactRow = heights['subnetting']! > heights['protokol-jaringan']!
        ? heights['subnetting']!
        : heights['protokol-jaringan']!;
    heights['subnetting'] = compactRow;
    heights['protokol-jaringan'] = compactRow;

    final rects = <String, Rect>{};
    var shift = 0.0;
    for (final node in RoadmapGeometry.nodes) {
      final ref = node.bounds;
      final compact = node.size == RoadmapNodeSize.compact;
      final width = compact
          ? (availableWidth - 32 - 16) / 2
          : (ref.width * sx).clamp(0.0, availableWidth);
      final left = compact
          ? (node.id == 'subnetting' ? 16.0 : availableWidth - 16 - width)
          : (ref.left * sx).clamp(0.0, availableWidth - width);
      final height = heights[node.id]!;
      if (compact && node.id == 'protokol-jaringan') {
        final firstTop = rects['subnetting']!.top;
        rects[node.id] = Rect.fromLTWH(left, firstTop, width, height);
        shift += compactRow - ref.height;
      } else {
        rects[node.id] = Rect.fromLTWH(left, ref.top + shift, width, height);
        if (!compact) shift += height - ref.height;
      }
    }

    final ordered = [
      for (final node in RoadmapGeometry.nodes)
        PositionedNode(node, rects[node.id]!),
    ];

    Rect rect(String id) => rects[id]!;
    final first = rect('dasar-jaringan');
    final second = rect('perangkat-jaringan');
    final inProgress = rect('alamat-ip');
    final subnetting = rect('subnetting');
    final protokol = rect('protokol-jaringan');
    final routing = rect('routing');
    final switching = rect('switching');
    final problem = rect('pemecahan-masalah');
    final project = rect('proyek-akhir-lan');
    final exam = rect('ujian-akhir');
    final certificate = rect('sertifikat-jaringan');

    // Project approval is a prerequisite for the exam (UF-06).
    final finalSequence = [
      (problem, project),
      (project, exam),
      (exam, certificate),
    ];
    final connectors = <RoadmapConnector>[
      RoadmapConnector.solidLine(
        start: Offset(centerX, first.bottom),
        end: Offset(centerX, second.top),
      ),
      RoadmapConnector.solidLine(
        start: Offset(centerX, second.bottom),
        end: Offset(centerX, inProgress.top),
      ),
      RoadmapConnector.split(
        box: Rect.fromLTRB(
          subnetting.center.dx,
          inProgress.bottom,
          protokol.center.dx,
          subnetting.top,
        ),
      ),
      RoadmapConnector.merge(
        box: Rect.fromLTRB(
          subnetting.center.dx,
          subnetting.bottom,
          protokol.center.dx,
          routing.top,
        ),
      ),
      for (final (from, to) in [(routing, switching), (switching, problem)])
        RoadmapConnector.dashedLine(
          start: Offset(centerX, from.bottom),
          end: Offset(centerX, to.top),
        ),
      for (final (from, to) in finalSequence)
        RoadmapConnector.dashedLine(
          start: Offset(centerX, from.bottom),
          end: Offset(centerX, to.top),
        ),
    ];

    return RoadmapLayout(
      width: availableWidth,
      height: certificate.bottom + 24,
      nodes: ordered,
      connectors: connectors,
    );
  }

  static double _heightFor(
    RoadmapNodeData node,
    double sx,
    double availableWidth,
    TextScaler scaler,
  ) {
    final compact = node.size == RoadmapNodeSize.compact;
    final width = compact
        ? (availableWidth - 32 - 16) / 2
        : (node.bounds.width * sx).clamp(0.0, availableWidth);
    if (compact) {
      final contentWidth = width - compactHorizontalPadding * 2;
      final title = _textHeight(
        node.title,
        _compactTitleStyle,
        scaler,
        contentWidth,
        2,
      );
      final chipTextWidth = contentWidth - 12 - 20 - 4; // padding, icon, gap
      final status = _textHeight(
        node.status.label,
        _compactStatusStyle,
        scaler,
        chipTextWidth,
        1,
      );
      final titleHeight = title < 20 ? 20.0 : title;
      final chipHeight = status + 12 < compactChipMinHeight
          ? compactChipMinHeight
          : status + 12;
      final needed = 10 + 40 + 4 + titleHeight + 4 + chipHeight + 10;
      return needed > node.bounds.height ? needed : node.bounds.height;
    }
    final textWidth = (width - 83).clamp(0.0, double.infinity);
    final title = _textHeight(node.title, _titleStyle, scaler, textWidth, 3);
    final status = _textHeight(
      node.status.label,
      _statusStyle,
      scaler,
      textWidth - 26,
      1,
    );
    final top = node.status == RoadmapNodeStatus.inProgress ? 14.0 : 10.0;
    final titleHeight = title < 24 ? 24.0 : title;
    final statusRow = status < 18 ? 18.0 : status;
    final needed = top + titleHeight + 8 + statusRow + 12;
    return needed > node.bounds.height ? needed : node.bounds.height;
  }

  static TextStyle _style(double size, double lineHeight, int weight) {
    return TextStyle(
      fontFamily: 'Figtree',
      fontSize: size,
      height: lineHeight / size,
      fontWeight: FontWeight(weight),
    );
  }

  static double _textHeight(
    String text,
    TextStyle style,
    TextScaler scaler,
    double width,
    int maxLines,
  ) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
      maxLines: maxLines,
    )..layout(maxWidth: width < 1 ? 1 : width);
    return painter.height;
  }
}
