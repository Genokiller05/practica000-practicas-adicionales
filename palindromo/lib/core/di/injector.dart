
import 'package:get_it/get_it.dart';
import 'package:palindromo/features/palindrome/domain/usecases/is_palindrome.dart';
import 'package:palindromo/features/palindrome/presentation/cubit/palindrome_cubit.dart';

// Instancia global del localizador de servicios.
final getIt = GetIt.instance;

/// Configura y registra las dependencias de la aplicación.
Future<void> setupDependencies() async {
  // ========== Features: Palindrome ==========

  // --- Casos de Uso ---
  // Se registra como LazySingleton porque es una clase sin estado y puede ser
  // reutilizada en toda la app sin necesidad de crear nuevas instancias.
  getIt.registerLazySingleton(() => IsPalindrome());

  // --- Cubits ---
  // Se registra como Factory porque queremos una nueva instancia del Cubit
  // cada vez que se necesita (ej. al abrir la página de palíndromos).
  // Esto asegura que el estado siempre esté limpio y no persista entre pantallas.
  getIt.registerFactory(() => PalindromeCubit(
        // GetIt resuelve automáticamente la dependencia `IsPalindrome` registrada arriba.
        isPalindrome: getIt<IsPalindrome>(),
      ));
}
