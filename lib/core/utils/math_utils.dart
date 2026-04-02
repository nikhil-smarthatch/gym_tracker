import 'dart:math';

class MathUtils {
  MathUtils._();

  static double roundToDecimals(double value, int decimals) {
    final multiplier = pow(10, decimals).toDouble();
    return (value * multiplier).round() / multiplier;
  }

  static double calculateVolume(int sets, int reps, double weight) {
    return sets * reps * weight;
  }

  static double calculateOneRepMax(double weight, int reps) {
    if (reps <= 0) return 0;
    if (reps == 1) return weight;
    return weight * (1 + reps / 30);
  }

  static double calculateAverage(List<double> values) {
    if (values.isEmpty) return 0;
    return values.reduce((a, b) => a + b) / values.length;
  }

  static double calculateTrend(List<double> values) {
    if (values.length < 2) return 0;
    final firstHalf = values.sublist(0, values.length ~/ 2);
    final secondHalf = values.sublist(values.length ~/ 2);
    final firstAvg = calculateAverage(firstHalf);
    final secondAvg = calculateAverage(secondHalf);
    if (firstAvg == 0) return 0;
    return ((secondAvg - firstAvg) / firstAvg) * 100;
  }

  static String formatWeight(double weight) {
    return weight.toStringAsFixed(weight.truncateToDouble() == weight ? 0 : 1);
  }
}
