import 'package:equatable/equatable.dart';

/// Entidad que representa la selección de colores de las bandas de una resistencia.
class BandSelection extends Equatable {
  final String band1;
  final String band2;
  final String? band3; // Opcional para resistencias de 5 o 6 bandas.
  final String multiplier;
  final String tolerance;

  const BandSelection({
    required this.band1,
    required this.band2,
    this.band3,
    required this.multiplier,
    required this.tolerance,
  });

  @override
  List<Object?> get props => [band1, band2, band3, multiplier, tolerance];

  /// Devuelve `true` si la selección corresponde a una resistencia de 5 bandas.
  bool get isFiveBands => band3 != null;
}
