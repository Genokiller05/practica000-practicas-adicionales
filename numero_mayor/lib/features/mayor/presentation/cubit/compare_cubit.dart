import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:numero_mayor/features/mayor/domain/entities/input_triple.dart';
import 'package:numero_mayor/features/mayor/domain/usecases/get_max_of_three.dart';
import 'package:numero_mayor/features/mayor/presentation/cubit/compare_state.dart';

class CompareCubit extends Cubit<CompareState> {
  final GetMaxOfThree _getMaxOfThree;

  CompareCubit({required GetMaxOfThree getMaxOfThree}) 
      : _getMaxOfThree = getMaxOfThree,
        super(CompareState.initial());

  String? _validateField(String value) {
    if (value.isEmpty) {
      return 'El campo no puede estar vacío';
    }
    if (double.tryParse(value) == null) {
      return 'Debe ser un número válido';
    }
    return null;
  }

  void setA(String value) {
    emit(state.copyWith(
      a: value,
      aError: _validateField(value),
      clearMax: true,
    ));
  }

  void setB(String value) {
    emit(state.copyWith(
      b: value,
      bError: _validateField(value),
      clearMax: true,
    ));
  }

  void setC(String value) {
    emit(state.copyWith(
      c: value,
      cError: _validateField(value),
      clearMax: true,
    ));
  }

  void computeMax() {
    if (!state.isFormValid) return;

    final input = InputTriple(
      a: double.parse(state.a),
      b: double.parse(state.b),
      c: double.parse(state.c),
    );
    final max = _getMaxOfThree.call(input);
    emit(state.copyWith(max: max));
  }

  void clear() {
    emit(CompareState.initial());
  }
}
