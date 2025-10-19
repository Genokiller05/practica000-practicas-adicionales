
import 'package:flutter_test/flutter_test.dart';
import 'package:palindromo/features/palindrome/domain/usecases/is_palindrome.dart';

void main() {
  late IsPalindrome usecase;

  setUp(() {
    usecase = IsPalindrome();
  });

  group('Pruebas de IsPalindrome', () {
    test('Debe devolver true para una palabra simple palíndroma', () {
      // Given
      const input = 'ana';
      
      // When
      final result = usecase(input);
      
      // Then
      expect(result, isTrue);
    });

    test('Debe devolver true para una frase con espacios', () {
      // Given
      const input = 'anita lava la tina';
      
      // When
      final result = usecase(input);
      
      // Then
      expect(result, isTrue);
    });

    test('Debe devolver true ignorando mayúsculas y acentos', () {
      // Given
      const input = 'Luz azul';
      
      // When
      final result = usecase(input);
      
      // Then
      expect(result, isTrue);
    });

    test('Debe devolver true ignorando caracteres no alfanuméricos', () {
      // Given
      const input = 'A man, a plan, a canal: Panama';
      
      // When
      final result = usecase(input);
      
      // Then
      expect(result, isTrue);
    });

    test('Debe devolver false para un no-palíndromo', () {
      // Given
      const input = 'hola mundo';
      
      // When
      final result = usecase(input);
      
      // Then
      expect(result, isFalse);
    });
  });
}
