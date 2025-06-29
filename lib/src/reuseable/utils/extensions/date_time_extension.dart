import "int_extension.dart";

extension DateTimeExtension on DateTime {
  /// Formats as "MonthName Day, Year", e.g. "June 24, 2025"
  String get formatDateForUser {
    var month = this.month;
    var day = this.day;
    var year = this.year;

    return "${month.nameOfMonth} $day, $year";
  }

  /// Formats as "YYYY-MM-DD"
  String get formatDateForServer {
    var month = "${this.month}".padLeft(2, "0");
    var day = "${this.day}".padLeft(2, "0");
    var year = this.year;

    return "$year-$month-$day";
  }

  /// Formats as "MMM d, yyyy : hh:mm:ssAM/PM", e.g. "Jun 24, 2025 : 02:05:08PM"
  String get formatDateTimeForUser {
    // Date part
    final datePart = formatDateForUser;

    // Time part in 12-hour format
    final hour12 = this.hour % 12 == 0 ? 12 : this.hour % 12;
    final hh = hour12.toString().padLeft(2, '0');
    final mm = this.minute.toString().padLeft(2, '0');
    final ss = this.second.toString().padLeft(2, '0');
    final ampm = this.hour >= 12 ? 'PM' : 'AM';

    return '$datePart : $hh:$mm:$ss$ampm';
  }

  /// Formats time as "h:mmAM/PM", e.g. "8:05PM", "6:20AM"
  String get formatTimeForUser {
    final hour12 = hour % 12 == 0 ? 12 : hour % 12;
    final mm = minute.toString().padLeft(2, '0');
    final ampm = hour >= 12 ? 'PM' : 'AM';
    return '$hour12:$mm$ampm';
  }
}
