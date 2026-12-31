/// Pure Dart formatting helpers for TrafficFine Tracker.
abstract final class Formatters {
  static String currency(double amount, {String symbol = '₹'}) {
    return '$symbol${amount.toStringAsFixed(2)}';
  }

  static String shortDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  static String normalizePlate(String plate) {
    return plate.trim().replaceAll(RegExp(r'\s+'), ' ').toUpperCase();
  }
}
