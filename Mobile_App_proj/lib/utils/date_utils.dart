import 'package:intl/intl.dart';

String formatRelative(DateTime date) {
  final now = DateTime.now();
  final diff = now.difference(date);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inHours < 1) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  if (diff.inDays < 7) return '${diff.inDays}d ago';
  return DateFormat('MMM d, yyyy').format(date);
}

String formatDate(DateTime date) => DateFormat('EEE, MMM d').format(date);

String formatDateTime(DateTime date) =>
    DateFormat('MMM d, yyyy • HH:mm').format(date);
