import 'dart:math';

import 'package:numero_mayor/features/mayor/domain/entities/input_triple.dart';

class GetMaxOfThree {
  num call(InputTriple input) {
    return [input.a, input.b, input.c].reduce(max);
  }
}
