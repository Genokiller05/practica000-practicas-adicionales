
import 'package:equatable/equatable.dart';

/// Representa el estado de la pantalla de verificación de palíndromos.
///
/// Es inmutable y utiliza [Equatable] para facilitar la comparación de estados
/// y evitar reconstrucciones innecesarias de la UI.
class PalindromeState extends Equatable {
  /// La entrada de texto original del usuario.
  final String rawInput;

  /// El texto normalizado (sin espacios, signos y en minúsculas).
  final String normalizedText;

  /// El resultado de la verificación.
  final bool isPalindrome;

  /// Mensaje de error para validaciones (ej. campo vacío).
  final String? errorMessage;

  const PalindromeState({
    required this.rawInput,
    required this.normalizedText,
    required this.isPalindrome,
    this.errorMessage,
  });

  /// Estado inicial por defecto para el Cubit.
  factory PalindromeState.initial() {
    return const PalindromeState(
      rawInput: '',
      normalizedText: '',
      isPalindrome: false,
      errorMessage: null,
    );
  }

  /// Crea una copia del estado actual con los valores proporcionados.
  PalindromeState copyWith({
    String? rawInput,
    String? normalizedText,
    bool? isPalindrome,
    String? errorMessage,
    bool clearError = false,
  }) {
    return PalindromeState(
      rawInput: rawInput ?? this.rawInput,
      normalizedText: normalizedText ?? this.normalizedText,
      isPalindrome: isPalindrome ?? this.isPalindrome,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [rawInput, normalizedText, isPalindrome, errorMessage];
}
