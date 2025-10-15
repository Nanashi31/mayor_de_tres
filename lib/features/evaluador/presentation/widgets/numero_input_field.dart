
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Un widget de campo de texto para la entrada de números.
class NumeroInputField extends StatelessWidget {
  /// El texto de la etiqueta para el campo de entrada.
  final String label;

  /// La función de devolución de llamada que se invoca cuando el valor cambia.
  final ValueChanged<String> onChanged;

  /// Constructor para el campo de entrada de número.
  const NumeroInputField({
    super.key,
    required this.label,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        labelText: label,
      ),
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodyLarge,
    );
  }
}
