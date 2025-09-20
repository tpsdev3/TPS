import 'package:intl/intl.dart';

class Helpers {
  static String formatAmount(dynamic amount) {
    final value = NumberFormat('#,##0.00', 'en_US');
    if (amount is! num) {
      final format = double.tryParse(amount);
      if (format == null) return '0.00';
      return value.format(format);
    }

    return value.format(amount);
  }

  static String formatDateTime(String isoDate) {
    final dateTime = DateTime.parse(isoDate).toLocal();
    final formatter = DateFormat('dd MMM yyyy, hh:mm a');
    return formatter.format(dateTime);
  }
}
