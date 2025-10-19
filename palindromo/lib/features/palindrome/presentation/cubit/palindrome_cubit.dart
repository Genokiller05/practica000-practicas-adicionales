
import 'package:bloc/bloc.dart';
import 'package:palindromo/features/palindrome/domain/entities/input_word.dart';
import 'package:palindromo/features/palindrome/domain/usecases/is_palindrome.dart';
import 'package:palindromo/features/palindrome/presentation/cubit/palindrome_state.dart';

/// Gestiona el estado de la lógica de palíndromos.
class PalindromeCubit extends Cubit<PalindromeState> {
  final IsPalindrome _isPalindrome;

  PalindromeCubit({required IsPalindrome isPalindrome})
      : _isPalindrome = isPalindrome,
        super(PalindromeState.initial());

  /// Verifica si el [rawInput] es un palíndromo y emite el nuevo estado.
  void checkPalindrome(String rawInput) {
    // Validación de entrada.
    if (rawInput.trim().isEmpty) {
      emit(state.copyWith(
        rawInput: rawInput,
        errorMessage: 'La entrada no puede estar vacía.',
        isPalindrome: false,
        normalizedText: '',
      ));
      return;
    }

    // Llama al caso de uso para la lógica de negocio.
    final result = _isPalindrome(rawInput);

    // Normaliza el texto para mostrarlo en la UI.
    final normalized = rawInput
        .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '')
        .toLowerCase();

    // Emite el estado final con el resultado.
    emit(state.copyWith(
      rawInput: rawInput,
      normalizedText: normalized,
      isPalindrome: result,
      clearError: true, // Limpia cualquier error previo.
    ));
  }

  /// Restablece el estado a su valor inicial.
  void clear() {
    emit(PalindromeState.initial());
  }
}
