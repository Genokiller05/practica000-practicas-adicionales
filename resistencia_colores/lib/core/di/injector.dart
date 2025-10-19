import 'package:get_it/get_it.dart';
import 'package:resistencia_colores/features/resistor/domain/usecases/compute_resistor_value.dart';
import 'package:resistencia_colores/features/resistor/domain/usecases/format_resistor_value.dart';
import 'package:resistencia_colores/features/resistor/presentation/bloc/resistor_cubit.dart';

final sl = GetIt.instance;

void init() {
  // Use cases
  sl.registerLazySingleton(() => ComputeResistorValue());
  sl.registerLazySingleton(() => FormatResistorValue());

  // Cubit
  sl.registerFactory(
    () => ResistorCubit(
      computeResistorValue: sl(),
      formatResistorValue: sl(),
    ),
  );
}
