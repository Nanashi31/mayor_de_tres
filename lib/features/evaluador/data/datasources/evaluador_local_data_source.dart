import 'package:mayor_de_tres/features/evaluador/data/models/numero_mayor_model.dart';

abstract class EvaluadorLocalDataSource {
  Future<NumeroMayorModel> obtenerNumeroMayor(int num1, int num2, int num3);
}

class EvaluadorLocalDataSourceImpl implements EvaluadorLocalDataSource {
  @override
  Future<NumeroMayorModel> obtenerNumeroMayor(int num1, int num2, int num3) {
    int mayor = num1;
    if (num2 > mayor) {
      mayor = num2;
    }
    if (num3 > mayor) {
      mayor = num3;
    }
    return Future.value(NumeroMayorModel(numero: mayor));
  }
}
