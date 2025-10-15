import 'package:mayor_de_tres/core/errors/failures.dart';
import 'package:mayor_de_tres/features/evaluador/data/datasources/evaluador_local_data_source.dart';
import 'package:mayor_de_tres/features/evaluador/domain/entities/numero_mayor.dart';
import 'package:mayor_de_tres/features/evaluador/domain/repositories/evaluador_repository.dart';

class EvaluadorRepositoryImpl implements EvaluadorRepository {
  final EvaluadorLocalDataSource localDataSource;

  EvaluadorRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, NumeroMayor>> obtenerNumeroMayor(int num1, int num2, int num3) async {
    try {
      final numeroMayor = await localDataSource.obtenerNumeroMayor(num1, num2, num3);
      return Right(numeroMayor);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}
