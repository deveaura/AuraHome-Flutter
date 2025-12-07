import 'dart:ui';

enum NotificationType {
  dlp(name: 'DLP', color: Color(0xFFFFD745)),
  dgp(name: 'DGP', color: Color(0xFF73FFF8)),
  tep(name: 'TEP', color: Color(0xFFFF7C7C)),
  gtp(name: 'GTP', color: Color(0xFFFF9A54));

  final String name;
  final Color color;

  const NotificationType({required this.name, required this.color});
}
