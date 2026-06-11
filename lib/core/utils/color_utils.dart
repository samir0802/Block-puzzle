import 'dart:math';
import 'package:flutter/material.dart';

class ColorUtils {
  static const List<Color> blockColors = <Color>[
    Color(0xFFFF5252),
    Color(0xFFFFB300),
    Color(0xFF66BB6A),
    Color(0xFF42A5F5),
    Color(0xFFAB47BC),
    Color(0xFF26C6DA),
  ];

  static Color randomBlockColor([Random? random]) {
    final rng = random ?? Random();
    return blockColors[rng.nextInt(blockColors.length)];
  }
}
