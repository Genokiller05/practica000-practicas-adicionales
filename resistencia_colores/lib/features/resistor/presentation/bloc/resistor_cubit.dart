import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:resistencia_colores/features/resistor/domain/entities/entities.dart';
import 'package:resistencia_colores/features/resistor/domain/usecases/usecases.dart';

part 'resistor_state.dart';

class ResistorCubit extends Cubit<ResistorState> {
  final ComputeResistorValue _computeResistorValue;
  final FormatResistorValue _formatResistorValue;

  ResistorCubit({
    required ComputeResistorValue computeResistorValue,
    required FormatResistorValue formatResistorValue,
  })  : _computeResistorValue = computeResistorValue,
        _formatResistorValue = formatResistorValue,
        super(const ResistorState());

  void setBandCount(int count) {
    emit(state.copyWith(bandCount: count));
  }

  void selectBand(int band, BandColor? color) {
    if (color == null) return;

    late final Resistor newResistor;

    if (state.bandCount == 4) {
      newResistor = state.resistor.copyWith(
        band1: band == 1 ? color : state.resistor.band1,
        band2: band == 2 ? color : state.resistor.band2,
        band3: band == 3 ? color : state.resistor.band3,
        band4: band == 4 ? color : state.resistor.band4,
      );
    } else {
      newResistor = state.resistor.copyWith(
        band1: band == 1 ? color : state.resistor.band1,
        band2: band == 2 ? color : state.resistor.band2,
        band3: band == 3 ? color : state.resistor.band3,
        band4: band == 4 ? color : state.resistor.band4,
        band5: band == 5 ? color : state.resistor.band5,
      );
    }

    emit(state.copyWith(resistor: newResistor));
  }

  void computeValue() {
    final result = _computeResistorValue.call(state.resistor);
    final formatted = _formatResistorValue.call(result);
    emit(state.copyWith(result: formatted));
  }

  void clear() {
    emit(const ResistorState());
  }
}