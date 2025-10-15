import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mayor_de_tres/features/evaluador/domain/usecases/obtener_numero_mayor.dart';
import 'evaluador_event.dart';
import 'evaluador_state.dart';

class EvaluadorBloc extends Bloc<EvaluadorEvent, EvaluadorState> {
  final ObtenerNumeroMayor obtenerNumeroMayor;

  EvaluadorBloc({required this.obtenerNumeroMayor}) : super(Empty()) {
    on<ObtenerMayorEvent>((event, emit) async {
      emit(Loading());
      final failureOrNumeroMayor = await obtenerNumeroMayor(
        Params(num1: event.num1, num2: event.num2, num3: event.num3),
      );
      failureOrNumeroMayor.fold(
        (failure) => emit(Error(message: 'Error al obtener el número mayor')),
        (numeroMayor) => emit(Loaded(numeroMayor: numeroMayor)),
      );
    });
  }
}
