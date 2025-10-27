import 'dart:io';

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

String formatPrice(dynamic price) {
  if (price is String) {
    price = double.parse(price);
  }
  return NumberFormat('#,##0.##', 'en_US').format(price);
}

String formatDate(DateTime date) {
  return DateFormat('dd-MM-y', 'en_US').format(date);
}

void closeApp() {
  if (Platform.isAndroid) {
    SystemNavigator.pop(); // graceful on Android
  } else if (Platform.isIOS) {
    // iOS forbids quitting; only do this if you really understand the risk
    exit(0);
  } else {
    // desktop or other platforms
    exit(0);
  }
}

/// Function for parsing a hex color string to [Color]
Color parseHexColor(String hexColor) {
  hexColor = hexColor.toUpperCase().replaceAll('#', '');
  if (hexColor.length == 6) {
    hexColor = 'FF$hexColor'; // add alpha if not provided
  }
  return Color(int.parse(hexColor, radix: 16));
}
