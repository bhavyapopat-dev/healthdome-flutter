import 'package:intl/intl.dart';

String formatDateWithOrdinal(DateTime date) {
  final day = date.day;
  final suffix = _getDaySuffix(day);
  return DateFormat('MMMM d$suffix, y').format(date);
}

String _getDaySuffix(int day) {
  return '';
  if (day >= 11 && day <= 13) {
    return 'th';
  }
  switch (day % 10) {
    case 1:
      return 'st';
    case 2:
      return 'nd';
    case 3:
      return 'rd';
    default:
      return 'th';
  }
}
