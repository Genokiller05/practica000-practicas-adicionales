import 'package:resistencia_colores/features/resistor/domain/entities/band_selection.dart';
import 'package:resistencia_colores/features/resistor/domain/entities/resistor_value.dart';

/// Contrato que define las operaciones para el cálculo de resistencias.
///
/// La capa de datos (`data`) será responsable de implementar este contrato.
abstract class ResistorRepository {
  /// Calcula el valor de una resistencia a partir de la selección de bandas.
  ///
  /// Devuelve un [ResistorValue] si el cálculo es exitoso.
  /// Puede lanzar una excepción o devolver un [Failure] en caso de error.
  Future<ResistorValue> calculateResistorValue(BandSelection selection);

  // TODO: Añadir otros métodos si se necesita (ej. historial, perfiles, etc.)
  // Future<void> saveCalculation(ResistorValue value);
  // Future<List<ResistorValue>> getCalculationHistory();
}
