import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:resistencia_colores/features/resistor/domain/usecases/usecases.dart';
import 'package:resistencia_colores/features/resistor/presentation/bloc/resistor_cubit.dart';
import 'package:resistencia_colores/main.dart';

void main() {
  final sl = GetIt.instance;

  setUp(() {
    sl.registerFactory(
      () => ResistorCubit(
        computeResistorValue: sl(),
        formatResistorValue: sl(),
      ),
    );
    sl.registerLazySingleton(() => ComputeResistorValue());
    sl.registerLazySingleton(() => FormatResistorValue());
  });

  tearDown(() {
    sl.reset();
  });
  // Grupo de pruebas para el Widget principal de la aplicación (MyApp)
  group('MyApp Widget Test', () {

    // Test para verificar que la app construye la página inicial correctamente.
    testWidgets('should build MyApp and display ResistorPage correctly', (WidgetTester tester) async {
      // given - Preparamos el entorno.
      // En este caso, no se necesita preparación especial porque MyApp
      // se encarga de inicializar el injector y el BlocProvider.

      // when - Construimos el widget principal de la app.
      await tester.pumpWidget(const MyApp());
      // Esperamos a que todos los frames se procesen.
      await tester.pumpAndSettle();

      // then - Verificamos que los elementos clave de la UI están presentes.

      // Verifica que el título del AppBar se muestra.
      expect(find.text('Calculadora de Resistencias'), findsOneWidget);

      // Verifica que el botón para calcular existe.
      expect(find.byType(ElevatedButton), findsOneWidget);
      expect(find.text('Calcular'), findsOneWidget);

      // Verifica que el texto del resultado no se muestra al inicio.
      expect(find.textContaining('Valor:'), findsNothing);
    });
  });
}
