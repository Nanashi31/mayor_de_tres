
import 'dart:math';
import 'package:bloc/bloc.dart';
import 'package:mayor_de_tres/features/evaluador/presentation/cubit/evaluador_state.dart';

/// Un [Cubit] que gestiona el estado de la página del evaluador.
class EvaluadorCubit extends Cubit<EvaluadorState> {
  /// Constructor que inicializa el estado del evaluador.
  EvaluadorCubit() : super(const EvaluadorState(numero1: 0, numero2: 0, numero3: 0));

  /// Actualiza el primer número.
  void setNumero1(int value) {
    emit(state.copyWith(numero1: value));
  }

  /// Actualiza el segundo número.
  void setNumero2(int value) {
    emit(state.copyWith(numero2: value));
  }

  /// Actualiza el tercer número.
  void setNumero3(int value) {
    emit(state.copyWith(numero3: value));
  }

  /// Evalúa los tres números y emite el estado con el número mayor.
  void evaluar() {
    final int elNumeroMayor = max(state.numero1, max(state.numero2, state.numero3));
    emit(state.copyWith(mayor: elNumeroMayor));
  }
}
