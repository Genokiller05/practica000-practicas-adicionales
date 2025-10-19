import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum BandColor {
  black, brown, red, orange, yellow, green, blue, violet, grey, white, gold, silver
}

extension BandColorExtension on BandColor {
  Color get color {
    switch (this) {
      case BandColor.black:
        return Colors.black;
      case BandColor.brown:
        return Colors.brown;
      case BandColor.red:
        return Colors.red;
      case BandColor.orange:
        return Colors.orange;
      case BandColor.yellow:
        return Colors.yellow;
      case BandColor.green:
        return Colors.green;
      case BandColor.blue:
        return Colors.blue;
      case BandColor.violet:
        return Colors.purple;
      case BandColor.grey:
        return Colors.grey;
      case BandColor.white:
        return Colors.white;
      case BandColor.gold:
        return const Color(0xFFFFD700);
      case BandColor.silver:
        return const Color(0xFFC0C0C0);
    }
  }

  bool get isDigit => index < 10;
  bool get isMultiplier => index < 12;
  bool get isTolerance => index > 0 && index < 11;
}

class Resistor extends Equatable {
  final BandColor? band1;
  final BandColor? band2;
  final BandColor? band3;
  final BandColor? band4;
  final BandColor? band5;

  const Resistor({
    this.band1,
    this.band2,
    this.band3,
    this.band4,
    this.band5,
  });

  const Resistor.initial()
      : band1 = BandColor.black,
        band2 = BandColor.black,
        band3 = BandColor.black,
        band4 = BandColor.gold,
        band5 = null;

  Resistor copyWith({
    BandColor? band1,
    BandColor? band2,
    BandColor? band3,
    BandColor? band4,
    BandColor? band5,
  }) {
    return Resistor(
      band1: band1 ?? this.band1,
      band2: band2 ?? this.band2,
      band3: band3 ?? this.band3,
      band4: band4 ?? this.band4,
      band5: band5 ?? this.band5,
    );
  }

  @override
  List<Object?> get props => [band1, band2, band3, band4, band5];
}
