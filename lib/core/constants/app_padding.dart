import 'package:flutter/material.dart';

class AppPadding {
  // Default padding untuk seluruh screen
  static const EdgeInsets screen = EdgeInsets.symmetric(
    horizontal: 20.0,
    vertical: 16.0,
  );

  // Variasi padding lain jika dibutuhkan
  static const EdgeInsets horizontal = EdgeInsets.symmetric(horizontal: 20.0);
  static const EdgeInsets vertical = EdgeInsets.symmetric(vertical: 20.0);

  static const EdgeInsets small = EdgeInsets.all(8.0);
  static const EdgeInsets medium = EdgeInsets.all(16.0);
  static const EdgeInsets large = EdgeInsets.all(24.0);
  static const EdgeInsets input = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 16,
  );
  static const EdgeInsets inputSearch = EdgeInsets.symmetric(
    horizontal: 18,
    vertical: 16,
  );
}
