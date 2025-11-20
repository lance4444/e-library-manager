import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  String _currentTheme = 'golden';

  String get currentTheme => _currentTheme;

  Color get primaryColor {
    switch (_currentTheme) {
      case 'blue':
        return const Color(0xFF4A9EFF);
      case 'purple':
        return const Color(0xFFB794F6);
      case 'green':
        return const Color(0xFF68D391);
      case 'red':
        return const Color(0xFFFC8181);
      case 'pink':
        return const Color(0xFFF687B3);
      case 'cyan':
        return const Color(0xFF4FD1C5);
      case 'orange':
        return const Color(0xFFFBD38D);
      case 'indigo':
        return const Color(0xFF7C3AED);
      default:
        return const Color(0xFFD4A574);
    }
  }

  Color get secondaryColor {
    switch (_currentTheme) {
      case 'blue':
        return const Color(0xFF1E88E5);
      case 'purple':
        return const Color(0xFF9F7AEA);
      case 'green':
        return const Color(0xFF48BB78);
      case 'red':
        return const Color(0xFFF56565);
      case 'pink':
        return const Color(0xFFED64A6);
      case 'cyan':
        return const Color(0xFF38B2AC);
      case 'orange':
        return const Color(0xFFF6AD55);
      case 'indigo':
        return const Color(0xFF6366F1);
      default:
        return const Color(0xFFE89A3C);
    }
  }

  Color get backgroundColor {
    switch (_currentTheme) {
      case 'blue':
        return const Color(0xFF0A0E1A);
      case 'purple':
        return const Color(0xFF0F0A1A);
      case 'green':
        return const Color(0xFF0A1A0F);
      case 'red':
        return const Color(0xFF1A0A0A);
      case 'pink':
        return const Color(0xFF1A0A14);
      case 'cyan':
        return const Color(0xFF0A1A1A);
      case 'orange':
        return const Color(0xFF1A1209);
      case 'indigo':
        return const Color(0xFF0A0A1A);
      default:
        return const Color(0xFF0D0D0D);
    }
  }

  Color get cardColor {
    switch (_currentTheme) {
      case 'blue':
        return const Color(0xFF1A1F2E);
      case 'purple':
        return const Color(0xFF1F1A2E);
      case 'green':
        return const Color(0xFF1A2E1F);
      case 'red':
        return const Color(0xFF2E1A1A);
      case 'pink':
        return const Color(0xFF2E1A24);
      case 'cyan':
        return const Color(0xFF1A2E2E);
      case 'orange':
        return const Color(0xFF2E2419);
      case 'indigo':
        return const Color(0xFF1A1A2E);
      default:
        return const Color(0xFF1C1C1C);
    }
  }

  void setTheme(String theme) {
    _currentTheme = theme;
    notifyListeners();
  }
}
