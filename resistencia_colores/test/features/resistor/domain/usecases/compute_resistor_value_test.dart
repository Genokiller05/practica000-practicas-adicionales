import 'package:flutter_test/flutter_test.dart';
import 'package:resistencia_colores/features/resistor/domain/entities/entities.dart';
import 'package:resistencia_colores/features/resistor/domain/usecases/compute_resistor_value.dart';

void main() {
  group('ComputeResistorValue Use Case', () {
    late ComputeResistorValue computeResistorValue;

    setUp(() {
      computeResistorValue = ComputeResistorValue();
    });

    group('4-Band Resistor', () {
      test(
        'should return correct value for a standard 4-band resistor (Brown, Black, Red, Gold)',
        () {
          // given
          final resistor = Resistor(
            band1: BandColor.brown,
            band2: BandColor.black,
            band3: BandColor.red,
            band4: BandColor.gold,
          );

          // when
          final result = computeResistorValue(resistor);

          // then
          expect(result.nominalValue, 1000);
          expect(result.tolerance, 0.05);
          expect(result.minValue, 950);
          expect(result.maxValue, 1050);
        },
      );

      test(
        'should handle edge case with Silver multiplier (Green, Blue, Silver, Red)',
        () {
          // given
          final resistor = Resistor(
            band1: BandColor.green,
            band2: BandColor.blue,
            band3: BandColor.silver,
            band4: BandColor.red,
          );

          // when
          final result = computeResistorValue(resistor);

          // then
          expect(result.nominalValue, 0.56);
          expect(result.tolerance, 0.02);
          expect(result.minValue, closeTo(0.5488, 0.0001));
          expect(result.maxValue, closeTo(0.5712, 0.0001));
        },
      );
    });

    group('5-Band Resistor', () {
      test(
        'should return correct value for a standard 5-band resistor (Red, Orange, Violet, Black, Brown)',
        () {
          // given
          final resistor = Resistor(
            band1: BandColor.red,
            band2: BandColor.orange,
            band3: BandColor.violet,
            band4: BandColor.black,
            band5: BandColor.brown,
          );

          // when
          final result = computeResistorValue(resistor);

          // then
          expect(result.nominalValue, 237);
          expect(result.tolerance, 0.01);
          expect(result.minValue, closeTo(234.63, 0.01));
          expect(result.maxValue, closeTo(239.37, 0.01));
        },
      );

      test(
        'should handle edge case with Gold multiplier (Yellow, Violet, Black, Gold, Blue)',
        () {
          // given
          final resistor = Resistor(
            band1: BandColor.yellow,
            band2: BandColor.violet,
            band3: BandColor.black,
            band4: BandColor.gold,
            band5: BandColor.blue,
          );

          // when
          final result = computeResistorValue(resistor);

          // then
          expect(result.nominalValue, 47.0);
          expect(result.tolerance, 0.0025);
          expect(result.minValue, closeTo(46.8825, 0.0001));
          expect(result.maxValue, closeTo(47.1175, 0.0001));
        },
      );
    });
  });
}
