import 'package:equatable/equatable.dart';

class ResistorValue extends Equatable {
  final double nominalValue;
  final double tolerance;
  final double minValue;
  final double maxValue;

  const ResistorValue({
    required this.nominalValue,
    required this.tolerance,
    required this.minValue,
    required this.maxValue,
  });

  @override
  List<Object> get props => [nominalValue, tolerance, minValue, maxValue];
}