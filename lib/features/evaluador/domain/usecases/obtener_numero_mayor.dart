import 'package:mayor_de_tres/core/errors/failures.dart';
import 'package:mayor_de_tres/core/usecases/usecase.dart';
import 'package:mayor_de_tres/features/evaluador/domain/entities/numero_mayor.dart';
import 'package:mayor_de_tres/features/evaluador/domain/repositories/evaluador_repository.dart';

class ObtenerNumeroMayor implements UseCase<NumeroMayor, Params> {
  final EvaluadorRepository repository;

  ObtenerNumeroMayor(this.repository);

  @override
  Future<Either<Failure, NumeroMayor>> call(Params params) async {
    return await repository.obtenerNumeroMayor(params.num1, params.num2, params.num3);
  }
}

class Params {
  final int num1;
  final int num2;
  final int num3;

  Params({required this.num1, required this.num2, required this.num3});
}
