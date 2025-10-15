import 'package:mayor_de_tres/core/errors/failures.dart';
import 'package:mayor_de_tres/features/evaluador/domain/entities/numero_mayor.dart';

abstract class EvaluadorRepository {
  Future<Either<Failure, NumeroMayor>> obtenerNumeroMayor(int num1, int num2, int num3);
}
