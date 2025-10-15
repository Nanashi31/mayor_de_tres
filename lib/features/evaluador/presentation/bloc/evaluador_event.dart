abstract class EvaluadorEvent {}

class ObtenerMayorEvent extends EvaluadorEvent {
  final int num1;
  final int num2;
  final int num3;

  ObtenerMayorEvent(this.num1, this.num2, this.num3);
}
