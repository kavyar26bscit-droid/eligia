import 'package:flutter/material.dart';

/// Brand and semantic color tokens for Eligia.
class EligiaColors {
  EligiaColors._();

  // Brand Royal Indigo
  static const Color primaryLight = Color(0xFF3B49DF);
  static const Color primaryDark = Color(0xFF8E9AFF);
  static const Color primaryContainerLight = Color(0xFFE6E9FF);
  static const Color primaryContainerDark = Color(0xFF232C66);

  // Secondary Emerald (Eligible / Match Success)
  static const Color emeraldLight = Color(0xFF0EA572);
  static const Color emeraldDark = Color(0xFF34D399);
  static const Color emeraldContainerLight = Color(0xFFD9F7EC);
  static const Color emeraldContainerDark = Color(0xFF12382B);

  // Tertiary Amber (Closing Soon / Review Needed)
  static const Color amberLight = Color(0xFFD97706);
  static const Color amberDark = Color(0xFFFBBF24);
  static const Color amberContainerLight = Color(0xFFFEF3C7);
  static const Color amberContainerDark = Color(0xFF422F0B);

  // Neutral surfaces
  static const Color backgroundLight = Color(0xFFF6F7FB);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceAltLight = Color(0xFFEEF0F7);
  static const Color borderLight = Color(0xFFE3E6F0);

  static const Color backgroundDark = Color(0xFF0D111A);
  static const Color surfaceDark = Color(0xFF151B28);
  static const Color surfaceAltDark = Color(0xFF1D2536);
  static const Color borderDark = Color(0xFF252F45);

  // Hero card gradients
  static const List<Color> heroGradientLight = [
    Color(0xFF3B49DF),
    Color(0xFF5438DC),
    Color(0xFF0EA572),
  ];

  static const List<Color> heroGradientDark = [
    Color(0xFF2D399E),
    Color(0xFF3D279E),
    Color(0xFF0D6E52),
  ];
}
