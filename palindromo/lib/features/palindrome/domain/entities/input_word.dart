
import 'package:equatable/equatable.dart';

/// Entidad que representa la palabra o frase a verificar.
class InputWord extends Equatable {
  final String value;

  const InputWord({required this.value});

  @override
  List<Object?> get props => [value];
}
