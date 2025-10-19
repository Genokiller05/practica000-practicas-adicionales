import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:numero_mayor/core/di/injector.dart';
import 'package:numero_mayor/features/mayor/presentation/cubit/compare_cubit.dart';
import 'package:numero_mayor/features/mayor/presentation/cubit/compare_state.dart';

class ComparePage extends StatelessWidget {
  const ComparePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CompareCubit>(),
      child: const _CompareView(),
    );
  }
}

class _CompareView extends StatefulWidget {
  const _CompareView();

  @override
  State<_CompareView> createState() => _CompareViewState();
}

class _CompareViewState extends State<_CompareView> {
  late final TextEditingController _aController;
  late final TextEditingController _bController;
  late final TextEditingController _cController;

  @override
  void initState() {
    super.initState();
    _aController = TextEditingController();
    _bController = TextEditingController();
    _cController = TextEditingController();
  }

  @override
  void dispose() {
    _aController.dispose();
    _bController.dispose();
    _cController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calcular Mayor de 3 Números'),
      ),
      body: BlocListener<CompareCubit, CompareState>(
        listener: (context, state) {
          if (state.a.isEmpty && state.b.isEmpty && state.c.isEmpty) {
            _aController.clear();
            _bController.clear();
            _cController.clear();
          }
        },
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BlocSelector<CompareCubit, CompareState, String?>(
                    selector: (state) => state.aError,
                    builder: (context, error) {
                      return _NumberInputField(
                        controller: _aController,
                        label: 'Primer número (A)',
                        onChanged: (value) => context.read<CompareCubit>().setA(value),
                        errorText: error,
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  BlocSelector<CompareCubit, CompareState, String?>(
                    selector: (state) => state.bError,
                    builder: (context, error) {
                      return _NumberInputField(
                        controller: _bController,
                        label: 'Segundo número (B)',
                        onChanged: (value) => context.read<CompareCubit>().setB(value),
                        errorText: error,
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  BlocSelector<CompareCubit, CompareState, String?>(
                    selector: (state) => state.cError,
                    builder: (context, error) {
                      return _NumberInputField(
                        controller: _cController,
                        label: 'Tercer número (C)',
                        onChanged: (value) => context.read<CompareCubit>().setC(value),
                        errorText: error,
                      );
                    },
                  ),
                  const SizedBox(height: 32),
                  BlocBuilder<CompareCubit, CompareState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        onPressed: state.isFormValid
                            ? () => context.read<CompareCubit>().computeMax()
                            : null,
                        child: const Text('Calcular Mayor'),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<CompareCubit>().clear(),
                    child: const Text('Limpiar'),
                  ),
                  const SizedBox(height: 40),
                  const _ResultDisplay(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NumberInputField extends StatelessWidget {
  final String label;
  final ValueChanged<String> onChanged;
  final String? errorText;
  final TextEditingController? controller;

  const _NumberInputField({
    required this.label,
    required this.onChanged,
    this.errorText,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        errorText: errorText,
      ),
    );
  }
}

class _ResultDisplay extends StatelessWidget {
  const _ResultDisplay();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CompareCubit, CompareState>(
      builder: (context, state) {
        if (state.max == null) {
          return const Text(
            'Ingrese los números y presione calcular',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          );
        }
        return Column(
          children: [
            const Text(
              'El número mayor es:',
              style: TextStyle(fontSize: 22, color: Colors.black54),
            ),
            const SizedBox(height: 8),
            Text(
              '${state.max}',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ],
        );
      },
    );
  }
}
