import 'package:intl/intl.dart';

class ISO8601 {
  static String formatDate(String formatter, DateTime date) {
    return DateFormat(formatter).format(date);
  }

  static String toDateString(DateTime date) {
    return "${DateFormat("yyyy-MM-ddTHH:mm:ss.SSSZ").format(date.toUtc())}Z";
  }

  // 2024-06-23T06:54:10.965Z
  static DateTime parseDateString(String dateString) {
    return DateTime.parse(dateString);
  }

  static String formatTimestamp(int timestampVal) {
    var vv = DateTime.fromMillisecondsSinceEpoch(timestampVal).toUtc();
    return vv.toIso8601String();
  }

  static String timestampString() {
    return ISO8601.formatTimestamp(ISO8601.timestamp());
  }

  static int timestamp() {
    return DateTime.now().toUtc().millisecondsSinceEpoch;
  }

  static String stringToLocal(String dateString, {String? formatter}) {
    if (formatter == null) {
      return DateTime.parse(dateString).toLocal().toString();
    }

    return DateFormat(formatter).format(DateTime.parse(dateString).toLocal());
  }
}
