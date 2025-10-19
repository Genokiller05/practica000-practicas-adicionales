import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palindromo/features/palindrome/presentation/cubit/palindrome_cubit.dart';
import 'package:palindromo/features/palindrome/presentation/cubit/palindrome_state.dart';

class PalindromePage extends StatelessWidget {
  const PalindromePage({super.key});

  @override
  Widget build(BuildContext context) {
    // El BlocProvider ahora se provee en main.dart, por lo que este widget
    // simplemente renderiza la vista que consumirá el cubit.
    return const _PalindromeView();
  }
}

class _PalindromeView extends StatefulWidget {
  const _PalindromeView();

  @override
  State<_PalindromeView> createState() => _PalindromeViewState();
}

class _PalindromeViewState extends State<_PalindromeView> {
  final _formKey = GlobalKey<FormState>();
  final _textController = TextEditingController();
  bool _canSubmit = false;

  @override
  void initState() {
    super.initState();
    _textController.addListener(() {
      // Habilita el botón solo si el campo no está vacío.
      final canSubmit = _textController.text.trim().isNotEmpty;
      if (canSubmit != _canSubmit) {
        setState(() {
          _canSubmit = canSubmit;
        });
      }
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _onVerifyPressed() {
    FocusScope.of(context).unfocus(); // Oculta el teclado.
    // Valida el formulario antes de llamar al Cubit.
    if (_formKey.currentState?.validate() ?? false) {
      context.read<PalindromeCubit>().checkPalindrome(_textController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verificador de Palíndromos'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _textController,
                  decoration: const InputDecoration(
                    labelText: 'Ingresa una palabra o frase',
                    hintText: 'Solo letras y números',
                  ),
                  // Filtra la entrada en tiempo real.
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s]')),
                  ],
                  // Valida automáticamente mientras el usuario escribe.
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'El campo no puede estar vacío.';
                    }
                    return null; // Sin errores.
                  },
                  onFieldSubmitted: (_) => _canSubmit ? _onVerifyPressed() : null,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  // El botón se deshabilita si _canSubmit es false.
                  onPressed: _canSubmit ? _onVerifyPressed : null,
                  child: const Text('Verificar'),
                ),
                const SizedBox(height: 32),
                BlocBuilder<PalindromeCubit, PalindromeState>(
                  builder: (context, state) {
                    if (state.rawInput.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return _ResultDisplay(state: state);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultDisplay extends StatelessWidget {
  final PalindromeState state;

  const _ResultDisplay({required this.state});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final bool isSuccess = state.isPalindrome;
    final IconData icon = isSuccess ? Icons.check_circle : Icons.cancel;
    final Color color = isSuccess ? Colors.green.shade700 : colorScheme.error;
    final String title = isSuccess ? 'Es un palíndromo' : 'No es un palíndromo';

    // Semantics hace que el resultado sea anunciado por lectores de pantalla.
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color, width: 1.5),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 48),
            const SizedBox(height: 12),
            Text(title, style: textTheme.titleLarge?.copyWith(color: color, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (state.normalizedText.isNotEmpty)
              Text(
                'Forma normalizada: ${state.normalizedText}',
                style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurface.withOpacity(0.8)),
              ),
          ],
        ),
      ),
    );
  }
}