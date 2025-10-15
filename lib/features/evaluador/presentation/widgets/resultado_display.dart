
import 'package:flutter/material.dart';

/// Un widget que muestra el resultado de la evaluación.
class ResultadoDisplay extends StatelessWidget {
  /// El número mayor a mostrar.
  final int? mayor;

  /// Constructor para el widget de visualización de resultados.
  const ResultadoDisplay({super.key, this.mayor});

  @override
  Widget build(BuildContext context) {
    return Text(
      mayor != null ? 'El mayor es: $mayor' : 'Esperando evaluación',
      style: Theme.of(context).textTheme.headlineMedium,
      textAlign: TextAlign.center,
    );
  }
}
