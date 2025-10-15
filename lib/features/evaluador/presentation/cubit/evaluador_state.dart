
import 'package:equatable/equatable.dart';

/// Representa el estado del evaluador.
class EvaluadorState extends Equatable {
  /// El primer número para la evaluación.
  final int numero1;

  /// El segundo número para la evaluación.
  final int numero2;

  /// El tercer número para la evaluación.
  final int numero3;

  /// El resultado de la evaluación (el número mayor).
  final int? mayor;

  /// Constructor del estado del evaluador.
  const EvaluadorState({
    required this.numero1,
    required this.numero2,
    required this.numero3,
    this.mayor,
  });

  /// Crea una copia del estado actual con los valores proporcionados.
  EvaluadorState copyWith({
    int? numero1,
    int? numero2,
    int? numero3,
    int? mayor,
  }) {
    return EvaluadorState(
      numero1: numero1 ?? this.numero1,
      numero2: numero2 ?? this.numero2,
      numero3: numero3 ?? this.numero3,
      mayor: mayor ?? this.mayor,
    );
  }

  @override
  List<Object?> get props => [numero1, numero2, numero3, mayor];
}
