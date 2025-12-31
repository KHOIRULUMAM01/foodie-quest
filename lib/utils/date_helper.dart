import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;

class DateHelper {
  static String formatRelative(DateTime date) {
    return timeago.format(date);
  }

  static String formatFull(DateTime date) {
    // PERBAIKAN: Gunakan 'MM' (huruf besar) untuk Bulan. 'mm' itu menit.
    return DateFormat('yyyy-MM-dd').format(date);
  }
}
