
import 'package:bloc_test/bloc_test.dart';
import 'package:palindromo/features/palindrome/presentation/cubit/palindrome_cubit.dart';
import 'package:palindromo/features/palindrome/presentation/cubit/palindrome_state.dart';

class MockPalindromeCubit extends MockCubit<PalindromeState> implements PalindromeCubit {}
