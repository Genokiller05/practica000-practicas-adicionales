
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:palindromo/features/palindrome/presentation/cubit/palindrome_cubit.dart';
import 'package:palindromo/features/palindrome/presentation/cubit/palindrome_state.dart';
import 'package:palindromo/features/palindrome/presentation/pages/palindrome_page.dart';

import '../cubit/mock_palindrome_cubit.dart';

void main() {
  late MockPalindromeCubit mockPalindromeCubit;

  setUp(() {
    mockPalindromeCubit = MockPalindromeCubit();
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: BlocProvider<PalindromeCubit>(
        create: (_) => mockPalindromeCubit,
        child: const PalindromePage(),
      ),
    );
  }

  group('PalindromePage Widget Test', () {
    testWidgets('Debe mostrar el resultado cuando se verifica un palíndromo', (widgetTester) async {
      // Given
      const inputText = 'Ana';
      whenListen(
        mockPalindromeCubit,
        Stream.fromIterable([
          PalindromeState.initial(), // Initial state
          const PalindromeState(rawInput: inputText, normalizedText: 'ana', isPalindrome: true, errorMessage: null),
        ]),
        initialState: PalindromeState.initial(),
      );

      // When
      await widgetTester.pumpWidget(createWidgetUnderTest());

      // Ingresar texto
      await widgetTester.enterText(find.byType(TextFormField), inputText);
      await widgetTester.pump();

      // Tap en el botón
      await widgetTester.tap(find.byType(ElevatedButton));
      await widgetTester.pumpAndSettle(); // Espera a que las animaciones terminen

      // Then
      expect(find.text('Es un palíndromo'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
    });

    testWidgets('Debe mostrar el resultado cuando se verifica un no-palíndromo', (widgetTester) async {
      // Given
      const inputText = 'Hola';
      whenListen(
        mockPalindromeCubit,
        Stream.fromIterable([
          PalindromeState.initial(), // Initial state
          const PalindromeState(rawInput: inputText, normalizedText: 'hola', isPalindrome: false, errorMessage: null),
        ]),
        initialState: PalindromeState.initial(),
      );

      // When
      await widgetTester.pumpWidget(createWidgetUnderTest());

      // Ingresar texto
      await widgetTester.enterText(find.byType(TextFormField), inputText);
      await widgetTester.pump();

      // Tap en el botón
      await widgetTester.tap(find.byType(ElevatedButton));
      await widgetTester.pumpAndSettle();

      // Then
      expect(find.text('No es un palíndromo'), findsOneWidget);
      expect(find.byIcon(Icons.cancel), findsOneWidget);
    });
  });
}
