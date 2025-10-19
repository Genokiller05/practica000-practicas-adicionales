import 'package:intl/intl.dart';
import 'package:resistencia_colores/features/resistor/domain/entities/entities.dart';

class FormatResistorValue {
  String call(ResistorValue resistor) {
    final formattedValue = _formatValue(resistor.nominalValue);
    final formattedTolerance = _formatTolerance(resistor.tolerance);
    return '$formattedValue Ω ±$formattedTolerance';
  }

  String _formatValue(double value) {
    if (value >= 1000000) {
      return '${NumberFormat.compact().format(value)}Ω';
    } else if (value >= 1000) {
      return '${NumberFormat.compact().format(value)}kΩ';
    } else {
      return NumberFormat.decimalPattern().format(value);
    }
  }

  String _formatTolerance(double tolerance) {
    return '${(tolerance * 100).toStringAsFixed(2)}%';
  }
}
