import 'package:equatable/equatable.dart';

class InputTriple extends Equatable {
  final num a;
  final num b;
  final num c;

  const InputTriple({required this.a, required this.b, required this.c});

  @override
  List<Object?> get props => [a, b, c];
}
