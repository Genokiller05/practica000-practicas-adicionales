import 'package:flutter_test/flutter_test.dart';
import 'package:numero_mayor/features/mayor/domain/entities/input_triple.dart';
import 'package:numero_mayor/features/mayor/domain/usecases/get_max_of_three.dart';

void main() {
  late GetMaxOfThree usecase;

  setUp(() {
    usecase = GetMaxOfThree();
  });

  group('GetMaxOfThree Use Case', () {
    test('should return the greatest of three positive numbers', () {
      // Arrange
      const input = InputTriple(a: 5, b: 10, c: 2);

      // Act
      final result = usecase.call(input);

      // Assert
      expect(result, 10);
    });

    test('should return the greatest of three negative numbers', () {
      // Arrange
      const input = InputTriple(a: -5, b: -10, c: -2);

      // Act
      final result = usecase.call(input);

      // Assert
      expect(result, -2);
    });

    test('should return the value when all numbers are equal', () {
      // Arrange
      const input = InputTriple(a: 7, b: 7, c: 7);

      // Act
      final result = usecase.call(input);

      // Assert
      expect(result, 7);
    });

    test('should handle zero correctly', () {
      // Arrange
      const input = InputTriple(a: -1, b: 0, c: -5);

      // Act
      final result = usecase.call(input);

      // Assert
      expect(result, 0);
    });
  });
}
