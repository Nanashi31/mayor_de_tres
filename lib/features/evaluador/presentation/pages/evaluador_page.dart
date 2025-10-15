import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mayor_de_tres/features/evaluador/presentation/cubit/evaluador_cubit.dart';
import 'package:mayor_de_tres/features/evaluador/presentation/cubit/evaluador_state.dart';
import 'package:mayor_de_tres/features/evaluador/presentation/widgets/evaluar_button.dart';
import 'package:mayor_de_tres/features/evaluador/presentation/widgets/numero_input_field.dart';
import 'package:mayor_de_tres/features/evaluador/presentation/widgets/resultado_display.dart';

/// La página principal de la aplicación que permite evaluar tres números.
class EvaluadorPage extends StatelessWidget {
  /// Constructor para la página del evaluador.
  const EvaluadorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EvaluadorCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mayor de Tres'),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: BlocBuilder<EvaluadorCubit, EvaluadorState>(
              builder: (context, state) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    NumeroInputField(
                      label: 'Número 1',
                      onChanged: (value) {
                        context.read<EvaluadorCubit>().setNumero1(int.tryParse(value) ?? 0);
                      },
                    ),
                    const SizedBox(height: 16.0),
                    NumeroInputField(
                      label: 'Número 2',
                      onChanged: (value) {
                        context.read<EvaluadorCubit>().setNumero2(int.tryParse(value) ?? 0);
                      },
                    ),
                    const SizedBox(height: 16.0),
                    NumeroInputField(
                      label: 'Número 3',
                      onChanged: (value) {
                        context.read<EvaluadorCubit>().setNumero3(int.tryParse(value) ?? 0);
                      },
                    ),
                    const SizedBox(height: 32.0),
                    const EvaluarButton(),
                    const SizedBox(height: 32.0),
                    ResultadoDisplay(mayor: state.mayor),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}