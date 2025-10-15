import 'package:mayor_de_tres/features/evaluador/domain/entities/numero_mayor.dart';

class NumeroMayorModel extends NumeroMayor {
  NumeroMayorModel({required int numero}) : super(numero: numero);

  factory NumeroMayorModel.fromJson(Map<String, dynamic> json) {
    return NumeroMayorModel(numero: json['numero']);
  }

  Map<String, dynamic> toJson() {
    return {'numero': numero};
  }
}
