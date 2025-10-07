import 'package:intl/intl.dart';

class AppDateFormat {
  dateMonthYear(String? date) {
    String? d = date!.replaceAll("+05:30", "");
    DateTime? dt2 = DateTime.parse(d);
    String? formatDate = DateFormat("dd MMM yyyy").format(dt2);
    return formatDate;
  }
}
