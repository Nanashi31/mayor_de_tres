import 'package:mayor_de_tres/features/evaluador/domain/entities/numero_mayor.dart';

abstract class EvaluadorState {}

class Empty extends EvaluadorState {}

class Loading extends EvaluadorState {}

class Loaded extends EvaluadorState {
  final NumeroMayor numeroMayor;

  Loaded({required this.numeroMayor});
}

class Error extends EvaluadorState {
  final String message;

  Error({required this.message});
}
