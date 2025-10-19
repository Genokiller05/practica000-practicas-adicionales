import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:resistencia_colores/features/resistor/domain/entities/entities.dart';
import 'package:resistencia_colores/features/resistor/presentation/bloc/resistor_cubit.dart';
import 'package:resistencia_colores/features/resistor/presentation/pages/resistor_page.dart';

// Mock del Cubit para poder simular sus estados y comportamiento.
class MockResistorCubit extends Mock implements ResistorCubit {}

void main() {
  late MockResistorCubit mockResistorCubit;

  setUp(() {
    mockResistorCubit = MockResistorCubit();
  });

  // Función auxiliar LIMPIA. Su única responsabilidad es construir el árbol de widgets.
  // Recibe el cubit como parámetro para que cada prueba tenga control total.
  Future<void> pumpTestWidget(WidgetTester tester, ResistorCubit cubit) async {
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<ResistorCubit>.value(
          value: cubit,
          child: const ResistorPage(),
        ),
      ),
    );
  }

  group('ResistorPage', () {
    testWidgets('renders initial state correctly', (tester) async {
      // GIVEN: Preparamos el estado que el cubit debe tener.
      when(() => mockResistorCubit.state).thenReturn(const ResistorState());
      when(
        () => mockResistorCubit.stream,
      ).thenAnswer((_) => Stream.fromIterable([const ResistorState()]));

      // WHEN: Construimos el widget.
      await pumpTestWidget(tester, mockResistorCubit);
      await tester.pump();

      // THEN: Verificamos la UI inicial.
      expect(find.text('Calculadora de Resistencias'), findsOneWidget);
      expect(find.byKey(const Key('band_dropdown_1')), findsOneWidget);
      expect(find.text('Calcular'), findsOneWidget);
      expect(find.textContaining('Valor:'), findsNothing);
    });

    testWidgets('should call selectBand when a dropdown value changes', (
      tester,
    ) async {
      // GIVEN
      when(() => mockResistorCubit.state).thenReturn(const ResistorState());
      when(
        () => mockResistorCubit.stream,
      ).thenAnswer((_) => Stream.fromIterable([const ResistorState()]));
      when(
        () => mockResistorCubit.selectBand(any(), any()),
      ).thenAnswer((_) async {});

      // WHEN
      await pumpTestWidget(tester, mockResistorCubit);
      await tester.pump();

      await tester.tap(find.byKey(const Key('band_dropdown_1')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(BandColor.brown.name).last);
      await tester.pumpAndSettle();

      // THEN
      verify(() => mockResistorCubit.selectBand(1, BandColor.brown)).called(1);
    });

    testWidgets(
      'should call computeValue and display result when button is pressed',
      (tester) async {
        // GIVEN: Preparamos el estado inicial y el método a llamar.
        when(() => mockResistorCubit.state).thenReturn(const ResistorState());
        when(() => mockResistorCubit.computeValue()).thenAnswer((_) async {});

        // Preparamos el "guion" de estados que el cubit emitirá.
        when(() => mockResistorCubit.stream).thenAnswer(
          (_) => Stream.fromIterable([
            const ResistorState(), // Estado antes del tap
            const ResistorState(result: '1 kΩ ±5%'), // Estado después del tap
          ]),
        );

        // WHEN: Construimos el widget.
        await pumpTestWidget(tester, mockResistorCubit);
        await tester.pump(); // Dibuja el estado inicial.

        // Simulamos el tap en el botón.
        await tester.tap(find.text('Calcular'));
        await tester.pump(); // Procesamos el frame donde el estado cambia.

        // THEN: Verificamos que todo ocurrió como se esperaba.
        verify(() => mockResistorCubit.computeValue()).called(1);
        expect(find.text('Valor: 1 kΩ ±5%'), findsOneWidget);
      },
    );
  });
}
