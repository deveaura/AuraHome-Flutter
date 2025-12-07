import 'package:timeago/timeago.dart' as timeago;

/// Formats a [DateTime] into a human-readable relative time string.
/// Examples: "just now", "2 minutes ago", "3 hours ago", "5 days ago"
///
/// Uses the `timeago` package for internationalization support.
String formatTimeAgo(DateTime timestamp) {
  return timeago.format(timestamp);
}
