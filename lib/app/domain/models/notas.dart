import 'package:freezed_annotation/freezed_annotation.dart';

part 'notas.freezed.dart';
part 'notas.g.dart';

@freezed
abstract class Notas with _$Notas {
  const factory Notas({
    @JsonKey(name: 'id') required int? id,
    @JsonKey(name: 'checado') required bool checado,
    @JsonKey(name: 'titulo') required String titulo,
    @JsonKey(name: 'descricao') required String descricao,
    @JsonKey(name: 'hora') required String dataHoraRegistro,
    bool? excluido,
  }) = _Notas;

  factory Notas.fromJson(Map<String, Object?> json) => _$NotasFromJson(json);
}
