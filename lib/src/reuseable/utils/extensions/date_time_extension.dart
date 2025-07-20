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
    final hour12 = hour % 12 == 0 ? 12 : hour % 12;
    final hh = hour12.toString().padLeft(2, "0");
    final mm = minute.toString().padLeft(2, "0");
    final ss = second.toString().padLeft(2, "0");
    final ampm = hour >= 12 ? "PM" : "AM";

    return "$datePart : $hh:$mm:$ss$ampm";
  }

  /// Formats time as "h:mmAM/PM", e.g. "8:05PM", "6:20AM"
  String get formatTimeForUser {
    final hour12 = hour % 12 == 0 ? 12 : hour % 12;
    final mm = minute.toString().padLeft(2, "0");
    final ampm = hour >= 12 ? "PM" : "AM";
    return "$hour12:$mm$ampm";
  }

  /// Returns time + date in `HH:mm yyyy-MM-dd` format (e.g. "15:56 2025-01-12")
  String get formatTimeAndDateForList {
    final hh = hour.toString().padLeft(2, "0");
    final mm = minute.toString().padLeft(2, "0");
    final year = this.year;
    final month = "${this.month}".padLeft(2, "0");
    final day = "${this.day}".padLeft(2, "0");
    return "$hh:$mm $year-$month-$day";
  }

  /// Returns "2025-07-14: 3:39:26 PM"
  String get transactionFormattedDate {
    final year = this.year;
    final month = "${this.month}".padLeft(2, "0");
    final day = "${this.day}".padLeft(2, "0");

    final hour12 = hour % 12 == 0 ? 12 : hour % 12;
    final mm = minute.toString().padLeft(2, "0");
    final ss = second.toString().padLeft(2, "0");
    final ampm = hour >= 12 ? "PM" : "AM";

    return "$year-$month-$day: $hour12:$mm:$ss $ampm";
  }
}
