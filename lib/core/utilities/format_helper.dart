import 'package:intl/intl.dart';

class FormatHelper {
  // Format price with currency symbol
  static String formatPrice(double price) {
    if (price >= 1) {
      return '\$${NumberFormat('#,##0.00').format(price)}';
    } else if (price >= 0.01) {
      return '\$${NumberFormat('#,##0.0000').format(price)}';
    } else {
      return '\$${NumberFormat('#,##0.00000000').format(price)}';
    }
  }

  // Format market cap
  static String formatMarketCap(double? marketCap) {
    if (marketCap == null) return 'N/A';
    
    if (marketCap >= 1e12) {
      return '\$${(marketCap / 1e12).toStringAsFixed(2)}T';
    } else if (marketCap >= 1e9) {
      return '\$${(marketCap / 1e9).toStringAsFixed(2)}B';
    } else if (marketCap >= 1e6) {
      return '\$${(marketCap / 1e6).toStringAsFixed(2)}M';
    } else if (marketCap >= 1e3) {
      return '\$${(marketCap / 1e3).toStringAsFixed(2)}K';
    } else {
      return '\$${marketCap.toStringAsFixed(2)}';
    }
  }

  // Format percentage change
  static String formatPercentage(double? percentage) {
    if (percentage == null) return 'N/A';
    
    final sign = percentage >= 0 ? '+' : '';
    return '$sign${percentage.toStringAsFixed(2)}%';
  }

  // Format large numbers
  static String formatNumber(double? number) {
    if (number == null) return 'N/A';
    
    if (number >= 1e9) {
      return '${(number / 1e9).toStringAsFixed(2)}B';
    } else if (number >= 1e6) {
      return '${(number / 1e6).toStringAsFixed(2)}M';
    } else if (number >= 1e3) {
      return '${(number / 1e3).toStringAsFixed(2)}K';
    } else {
      return number.toStringAsFixed(2);
    }
  }

  // Format date
  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  // Format time
  static String formatTime(DateTime date) {
    return DateFormat('hh:mm a').format(date);
  }

  // Remove HTML tags from description
  static String removeHtmlTags(String htmlText) {
    final RegExp exp = RegExp(r'<[^>]*>', multiLine: true, caseSensitive: true);
    return htmlText.replaceAll(exp, '');
  }
}