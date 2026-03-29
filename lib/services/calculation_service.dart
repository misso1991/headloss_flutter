import 'dart:math';

class CalculationService {
  static const double g = 9.81;
  static const double nu = 1e-6;

  static double velocity(double Q, double D) {
    return (4 * Q) / (pi * pow(D, 2));
  }

  static double reynolds(double V, double D) {
    return (V * D) / nu;
  }

  static double frictionFactor(double Re, double D, double e) {
    return 0.25 /
        pow((log((e / (3.7 * D)) + (5.74 / pow(Re, 0.9))) / log(10)), 2);
  }

  static double darcy({
    required double L,
    required double D,
    required double V,
    required double f,
  }) {
    return f * (L / D) * (pow(V, 2) / (2 * g));
  }

  static double hazen({
    required double L,
    required double Q,
    required double D,
    required double C,
  }) {
    return 10.67 *
        (L * pow(Q, 1.852)) /
        (pow(C, 1.852) * pow(D, 4.87));
  }
}