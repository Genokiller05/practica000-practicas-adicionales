import 'package:get_it/get_it.dart';
import 'package:numero_mayor/features/mayor/domain/usecases/get_max_of_three.dart';
import 'package:numero_mayor/features/mayor/presentation/cubit/compare_cubit.dart';

// Instancia del Service Locator
final sl = GetIt.instance;

void init() {
  // --- Features: Mayor ---

  // Casos de Uso
  // Se registra como Lazy Singleton porque no tiene estado y su creación es de bajo costo.
  // Solo se creará una instancia la primera vez que se necesite y se reutilizará.
  sl.registerLazySingleton(() => GetMaxOfThree());

  // Cubits
  // Se registra como Factory porque el estado del Cubit está ligado a una pantalla específica.
  // Queremos una nueva instancia (y por lo tanto un estado nuevo y limpio) cada vez que se
  // acceda a la pantalla ComparePage.
  sl.registerFactory(() => CompareCubit(getMaxOfThree: sl()));
}
