part of 'resistor_cubit.dart';

class ResistorState extends Equatable {
  final int bandCount;
  final Resistor resistor;
  final String? result;

  const ResistorState({
    this.bandCount = 4,
    this.resistor = const Resistor.initial(),
    this.result,
  });

  ResistorState copyWith({
    int? bandCount,
    Resistor? resistor,
    String? result,
  }) {
    return ResistorState(
      bandCount: bandCount ?? this.bandCount,
      resistor: resistor ?? this.resistor,
      result: result ?? this.result,
    );
  }

  @override
  List<Object?> get props => [bandCount, resistor, result];
}