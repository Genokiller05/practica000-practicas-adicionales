import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resistencia_colores/features/resistor/domain/entities/entities.dart';
import 'package:resistencia_colores/features/resistor/presentation/bloc/resistor_cubit.dart';

class ResistorPage extends StatelessWidget {
  const ResistorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Resistencias'),
      ),
      body: BlocBuilder<ResistorCubit, ResistorState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Selector para 4 o 5 bandas
                SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 4, label: Text('4 Bandas')),
                    ButtonSegment(value: 5, label: Text('5 Bandas')),
                  ],
                  selected: {state.bandCount},
                  onSelectionChanged: (selection) {
                    context.read<ResistorCubit>().setBandCount(selection.first);
                  },
                ),
                const SizedBox(height: 24),

                // Menús desplegables para las bandas
                _BandDropdown(
                  key: const Key('band_dropdown_1'),
                  labelText: '1ra Banda',
                  selectedValue: state.resistor.band1,
                  items: BandColor.values.where((c) => c.isDigit).toList(),
                  onChanged: (color) {
                    context.read<ResistorCubit>().selectBand(1, color);
                  },
                ),
                const SizedBox(height: 16),
                _BandDropdown(
                  key: const Key('band_dropdown_2'),
                  labelText: '2da Banda',
                  selectedValue: state.resistor.band2,
                  items: BandColor.values.where((c) => c.isDigit).toList(),
                  onChanged: (color) {
                    context.read<ResistorCubit>().selectBand(2, color);
                  },
                ),
                const SizedBox(height: 16),
                if (state.bandCount == 5)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: _BandDropdown(
                      key: const Key('band_dropdown_3'),
                      labelText: '3ra Banda',
                      selectedValue: state.resistor.band3,
                      items: BandColor.values.where((c) => c.isDigit).toList(),
                      onChanged: (color) {
                        context.read<ResistorCubit>().selectBand(3, color);
                      },
                    ),
                  ),
                _BandDropdown(
                  key: const Key('band_dropdown_multiplier'),
                  labelText: 'Multiplicador',
                  selectedValue: state.bandCount == 4
                      ? state.resistor.band3
                      : state.resistor.band4,
                  items: BandColor.values.where((c) => c.isMultiplier).toList(),
                  onChanged: (color) {
                    final bandIndex = state.bandCount == 4 ? 3 : 4;
                    context.read<ResistorCubit>().selectBand(bandIndex, color);
                  },
                ),
                const SizedBox(height: 16),
                _BandDropdown(
                  key: const Key('band_dropdown_tolerance'),
                  labelText: 'Tolerancia',
                  selectedValue: state.bandCount == 4
                      ? state.resistor.band4
                      : state.resistor.band5,
                  items: BandColor.values.where((c) => c.isTolerance).toList(),
                  onChanged: (color) {
                    final bandIndex = state.bandCount == 4 ? 4 : 5;
                    context.read<ResistorCubit>().selectBand(bandIndex, color);
                  },
                ),
                const SizedBox(height: 32),

                // Botones para calcular y limpiar
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<ResistorCubit>().computeValue();
                        },
                        child: const Text('Calcular'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<ResistorCubit>().clear();
                        },
                        child: const Text('Limpiar'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Resultado
                if (state.result != null)
                  Center(
                    child: Text(
                      'Valor: ${state.result}',
                      style: Theme.of(context).textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// Widget reutilizable para los menús desplegables
class _BandDropdown extends StatelessWidget {
  const _BandDropdown({
    super.key,
    required this.labelText,
    required this.selectedValue,
    required this.items,
    required this.onChanged,
  });

  final String labelText;
  final BandColor? selectedValue;
  final List<BandColor> items;
  final void Function(BandColor?) onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<BandColor>(
      value: selectedValue,
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
        prefixIcon: selectedValue != null
            ? Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: selectedValue!.color,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey),
                  ),
                ),
              )
            : null,
      ),
      items: items.map((BandColor color) {
        return DropdownMenuItem<BandColor>(
          value: color,
          child: Text(color.name),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
