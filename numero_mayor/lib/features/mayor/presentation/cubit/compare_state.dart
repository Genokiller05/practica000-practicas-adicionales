import 'package:equatable/equatable.dart';

class CompareState extends Equatable {
  final String a;
  final String b;
  final String c;
  final num? max;

  final String? aError;
  final String? bError;
  final String? cError;

  const CompareState({
    required this.a,
    required this.b,
    required this.c,
    this.max,
    this.aError,
    this.bError,
    this.cError,
  });

  factory CompareState.initial() {
    return const CompareState(a: '', b: '', c: '');
  }

  bool get isFormValid => aError == null && bError == null && cError == null && a.isNotEmpty && b.isNotEmpty && c.isNotEmpty;

  CompareState copyWith({
    String? a,
    String? b,
    String? c,
    num? max,
    String? aError,
    String? bError,
    String? cError,
    bool clearMax = false,
  }) {
    return CompareState(
      a: a ?? this.a,
      b: b ?? this.b,
      c: c ?? this.c,
      max: clearMax ? null : max ?? this.max,
      aError: aError,
      bError: bError,
      cError: cError,
    );
  }

  @override
  List<Object?> get props => [a, b, c, max, aError, bError, cError];
}
