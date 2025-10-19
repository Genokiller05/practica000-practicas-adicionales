import 'dart:math';

import 'package:resistencia_colores/features/resistor/domain/entities/entities.dart';

class ComputeResistorValue {
  ResistorValue call(Resistor resistor) {
    final bandCount = resistor.band5 == null ? 4 : 5;

    if (bandCount == 4) {
      return _compute4BandResistor(resistor);
    } else {
      return _compute5BandResistor(resistor);
    }
  }

  ResistorValue _compute4BandResistor(Resistor resistor) {
    final digit1 = resistor.band1!.index;
    final digit2 = resistor.band2!.index;
    final multiplier = _getMultiplier(resistor.band3!);
    final tolerance = _getTolerance(resistor.band4!);

    final nominalValue = (digit1 * 10 + digit2) * multiplier;
    final minValue = nominalValue * (1 - tolerance);
    final maxValue = nominalValue * (1 + tolerance);

    return ResistorValue(
      nominalValue: nominalValue,
      tolerance: tolerance,
      minValue: minValue,
      maxValue: maxValue,
    );
  }

  ResistorValue _compute5BandResistor(Resistor resistor) {
    final digit1 = resistor.band1!.index;
    final digit2 = resistor.band2!.index;
    final digit3 = resistor.band3!.index;
    final multiplier = _getMultiplier(resistor.band4!);
    final tolerance = _getTolerance(resistor.band5!);

    final nominalValue = (digit1 * 100 + digit2 * 10 + digit3) * multiplier;
    final minValue = nominalValue * (1 - tolerance);
    final maxValue = nominalValue * (1 + tolerance);

    return ResistorValue(
      nominalValue: nominalValue,
      tolerance: tolerance,
      minValue: minValue,
      maxValue: maxValue,
    );
  }

  double _getMultiplier(BandColor color) {
    if (color == BandColor.gold) return 0.1;
    if (color == BandColor.silver) return 0.01;
    return pow(10, color.index).toDouble();
  }

  double _getTolerance(BandColor color) {
    switch (color) {
      case BandColor.brown: return 0.01;
      case BandColor.red: return 0.02;
      case BandColor.green: return 0.005;
      case BandColor.blue: return 0.0025;
      case BandColor.violet: return 0.001;
      case BandColor.grey: return 0.0005;
      case BandColor.gold: return 0.05;
      case BandColor.silver: return 0.1;
      default: return 0.2;
    }
  }
}