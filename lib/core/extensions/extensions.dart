import 'package:flutter/material.dart';

/// Extension methods for BuildContext
extension BuildContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  
  TextTheme get textTheme => Theme.of(this).textTheme;
  
  double get screenWidth => MediaQuery.of(this).size.width;
  
  double get screenHeight => MediaQuery.of(this).size.height;
  
  Size get screenSize => MediaQuery.of(this).size;
  
  EdgeInsets get padding => MediaQuery.of(this).padding;
  
  EdgeInsets get viewInsets => MediaQuery.of(this).viewInsets;
  
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
  
  bool get isLightMode => Theme.of(this).brightness == Brightness.light;
  
  bool get isMobile => screenWidth < 600;
  
  bool get isTablet => screenWidth >= 600 && screenWidth < 1200;
  
  bool get isDesktop => screenWidth >= 1200;
  
  void showSnackBar(String message, {SnackBehavior behavior = SnackBehavior.floating}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: behavior,
      ),
    );
  }
  
  void showErrorSnackBar(String message, {SnackBehavior behavior = SnackBehavior.floating}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: behavior,
      ),
    );
  }
  
  Future<T?> showBottomSheet<T>(Widget widget) {
    return showModalBottomSheet<T>(
      context: this,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => widget,
    );
  }
  
  Future<T?> showDialog<T>({
    required WidgetBuilder builder,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: this,
      barrierDismissible: barrierDismissible,
      builder: builder,
    );
  }
}

/// String extensions
extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
  
  String toTitleCase() {
    return split(' ').map((word) => word.capitalize()).join(' ');
  }
  
  bool isValidEmail() {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }
  
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}$suffix';
  }
  
  String removeWhitespace() {
    return replaceAll(RegExp(r'\s+'), '');
  }
}

/// DateTime extensions
extension DateTimeExtension on DateTime {
  String get dayName {
    const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return days[weekday - 1];
  }
  
  String get shortDayName {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[weekday - 1];
  }
  
  String get monthName {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }
  
  String get shortMonthName {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }
  
  String get formattedDate {
    return '$dayName, $shortMonthName $day';
  }
  
  String get formattedDateTime {
    return '$formattedDate at ${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }
  
  String timeAgo() {
    final now = DateTime.now();
    final difference = now.difference(this);
    
    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} years ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} months ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }
  
  bool isToday() {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
  
  bool isYesterday() {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }
}

/// Num extensions for Elo and ratings
extension NumExtension on num {
  String get formattedElo {
    return toStringAsFixed(0);
  }
  
  String get formattedRating {
    return toStringAsFixed(0);
  }
  
  String get formattedPercentage {
    return '${toStringAsFixed(1)}%';
  }
  
  int get rounded {
    return round();
  }
}

/// List extensions
extension ListExtension<T> on List<T> {
  List<T> takeLast(int count) {
    if (count >= length) return this;
    return sublist(length - count);
  }
  
  T? get firstOrNull => isEmpty ? null : first;
  
  T? get lastOrNull => isEmpty ? null : last;
}

/// Double extensions for animations
extension DoubleExtension on double {
  double lerpTo(double other, double t) {
    return this + (other - this) * t;
  }
}
