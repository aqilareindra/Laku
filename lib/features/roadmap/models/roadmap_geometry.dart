import 'package:flutter/material.dart';

/// Presentation state of a roadmap competency node, verified from FigCraft
/// instances of `Laku/Roadmap/*` (frames 3855 and 3858).
enum RoadmapNodeStatus {
  completed('Selesai'),
  inProgress('Sedang dipelajari'),
  available('Tersedia'),
  locked('Terkunci');

  const RoadmapNodeStatus(this.label);

  /// Indonesian status label shown under the node title.
  final String label;

  bool get isLocked => this == RoadmapNodeStatus.locked;
}

/// Visual size of a node; compact nodes stack a centered activity badge.
enum RoadmapNodeSize { regular, compact }

/// Presentation data for one roadmap node. Coordinates are in map space,
/// independent from the widget that renders the node.
class RoadmapNodeData {
  const RoadmapNodeData({
    required this.id,
    required this.title,
    required this.status,
    required this.bounds,
    required this.icon,
    this.size = RoadmapNodeSize.regular,
  });

  final String id;
  final String title;
  final RoadmapNodeStatus status;
  final Rect bounds;
  final IconData icon;
  final RoadmapNodeSize size;
}

/// One connector path in map space. Connectors sit behind the nodes.
class RoadmapConnector {
  const RoadmapConnector.solidLine({required this.start, required this.end})
    : kind = RoadmapConnectorKind.solidLine,
      box = Rect.zero;

  const RoadmapConnector.split({required this.box})
    : kind = RoadmapConnectorKind.split,
      start = Offset.zero,
      end = Offset.zero;

  const RoadmapConnector.merge({required this.box})
    : kind = RoadmapConnectorKind.merge,
      start = Offset.zero,
      end = Offset.zero;

  const RoadmapConnector.dashedLine({required this.start, required this.end})
    : kind = RoadmapConnectorKind.dashedLine,
      box = Rect.zero;

  final RoadmapConnectorKind kind;
  final Offset start;
  final Offset end;
  final Rect box;
}

enum RoadmapConnectorKind { solidLine, split, merge, dashedLine }

/// Map-space layout based on FigCraft frame 3855, with the project before
/// the examination. The reference viewport is 390 x 552, starting at y=188.
abstract final class RoadmapGeometry {
  static const double referenceWidth = 390;
  static const double referenceViewportHeight = 552;
  static const double contentHeight = 1144;
  static const double connectorCenterX = 195;

  static const nodes = <RoadmapNodeData>[
    RoadmapNodeData(
      id: 'dasar-jaringan',
      title: 'Dasar jaringan',
      status: RoadmapNodeStatus.completed,
      bounds: Rect.fromLTWH(67, 12, 256, 72),
      icon: Icons.menu_book_outlined,
    ),
    RoadmapNodeData(
      id: 'perangkat-jaringan',
      title: 'Perangkat jaringan',
      status: RoadmapNodeStatus.completed,
      bounds: Rect.fromLTWH(67, 100, 256, 72),
      icon: Icons.router_outlined,
    ),
    RoadmapNodeData(
      id: 'alamat-ip',
      title: 'Alamat IP',
      status: RoadmapNodeStatus.inProgress,
      bounds: Rect.fromLTWH(51, 188, 288, 80),
      icon: Icons.hub_outlined,
    ),
    RoadmapNodeData(
      id: 'subnetting',
      title: 'Subnetting',
      status: RoadmapNodeStatus.available,
      size: RoadmapNodeSize.compact,
      bounds: Rect.fromLTWH(16, 304, 171, 120),
      icon: Icons.layers_outlined,
    ),
    RoadmapNodeData(
      id: 'protokol-jaringan',
      title: 'Protokol jaringan',
      status: RoadmapNodeStatus.available,
      size: RoadmapNodeSize.compact,
      bounds: Rect.fromLTWH(203, 304, 171, 120),
      icon: Icons.link,
    ),
    RoadmapNodeData(
      id: 'routing',
      title: 'Routing',
      status: RoadmapNodeStatus.locked,
      bounds: Rect.fromLTWH(67, 460, 256, 72),
      icon: Icons.account_tree_outlined,
    ),
    RoadmapNodeData(
      id: 'switching',
      title: 'Switching',
      status: RoadmapNodeStatus.locked,
      bounds: Rect.fromLTWH(67, 556, 256, 72),
      icon: Icons.router_outlined,
    ),
    RoadmapNodeData(
      id: 'pemecahan-masalah',
      title: 'Pemecahan masalah',
      status: RoadmapNodeStatus.locked,
      bounds: Rect.fromLTWH(43, 652, 304, 72),
      icon: Icons.build_outlined,
    ),
    RoadmapNodeData(
      id: 'proyek-akhir-lan',
      title: 'Proyek akhir: LAN',
      status: RoadmapNodeStatus.locked,
      bounds: Rect.fromLTWH(51, 780, 288, 96),
      icon: Icons.code,
    ),
    RoadmapNodeData(
      id: 'ujian-akhir',
      title: 'Ujian akhir',
      status: RoadmapNodeStatus.locked,
      bounds: Rect.fromLTWH(67, 932, 256, 72),
      icon: Icons.assignment_outlined,
    ),
    RoadmapNodeData(
      id: 'sertifikat-jaringan',
      title: 'Sertifikat Jaringan',
      status: RoadmapNodeStatus.locked,
      bounds: Rect.fromLTWH(51, 1052, 288, 96),
      icon: Icons.workspace_premium_outlined,
    ),
  ];

  static const connectors = <RoadmapConnector>[
    RoadmapConnector.solidLine(
      start: Offset(connectorCenterX, 84),
      end: Offset(connectorCenterX, 100),
    ),
    RoadmapConnector.solidLine(
      start: Offset(connectorCenterX, 172),
      end: Offset(connectorCenterX, 188),
    ),
    RoadmapConnector.split(box: Rect.fromLTWH(101.5, 268, 187, 36)),
    RoadmapConnector.merge(box: Rect.fromLTWH(101.5, 424, 187, 36)),
    RoadmapConnector.dashedLine(
      start: Offset(connectorCenterX, 532),
      end: Offset(connectorCenterX, 556),
    ),
    RoadmapConnector.dashedLine(
      start: Offset(connectorCenterX, 628),
      end: Offset(connectorCenterX, 652),
    ),
    RoadmapConnector.dashedLine(
      start: Offset(connectorCenterX, 724),
      end: Offset(connectorCenterX, 780),
    ),
    RoadmapConnector.dashedLine(
      start: Offset(connectorCenterX, 876),
      end: Offset(connectorCenterX, 932),
    ),
    RoadmapConnector.dashedLine(
      start: Offset(connectorCenterX, 1004),
      end: Offset(connectorCenterX, 1052),
    ),
  ];
}
