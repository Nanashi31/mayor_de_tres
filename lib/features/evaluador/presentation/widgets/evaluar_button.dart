
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mayor_de_tres/features/evaluador/presentation/cubit/evaluador_cubit.dart';

/// Un botón que desencadena la evaluación de los números.
class EvaluarButton extends StatelessWidget {
  /// Constructor para el botón de evaluación.
  const EvaluarButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // Llama al método de evaluación en el cubit.
        context.read<EvaluadorCubit>().evaluar();
      },
      child: const Text('Evaluar'),
    );
  }
}
