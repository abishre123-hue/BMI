import 'dart:math';
import 'package:flutter/material.dart';
import 'dart:ui';

class BmiCalculator {
  BmiCalculator({required this.height, required this.weight});
  final int height;
  final int weight;
  double bmi = 0;
  double Calculatedbmi() {
    bmi = weight / pow(height / 100, 2);
    return bmi;
  }

  String getrating() {
    if (bmi >= 25) {
      return 'Overweight';
    } else if (bmi <= 18) {
      return 'Underweight';
    } else {
      return 'Normal';
    }
  }

  String getsuggestion() {
    if (bmi >= 25) {
      return 'You have a higher than normal body weight. Try to exercise more.';
    } else if (bmi <= 18) {
      return 'You have a lower than normal body weight. You can eat a bit more.';
    } else {
      return 'You have a normal body weight.Good job!';
    }
  }

  Color ratingcolor() {
    if (bmi >= 25 || bmi <= 18) {
      return Colors.red;
    } else {
      return Colors.green;
    }
  }
}
