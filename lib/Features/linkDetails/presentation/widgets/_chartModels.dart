import 'package:flutter/material.dart';

class BarPoint {
  final String label;
  final double value;
  final Color color;

  BarPoint(this.label, this.value, {required this.color});
}

class PiePoint {
  final String label;
  final double value;
  final double displayValue;
  final Color color;

  PiePoint(
    this.label,
    this.value, {
    double? displayValue,
    required this.color,
  }) : displayValue = displayValue ?? value;
}

