// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notas.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Notas _$NotasFromJson(Map<String, dynamic> json) => _Notas(
  id: (json['id'] as num?)?.toInt(),
  checado: json['checado'] as bool,
  titulo: json['titulo'] as String,
  descricao: json['descricao'] as String,
  dataHoraRegistro: json['hora'] as String,
  excluido: json['excluido'] as bool?,
);

Map<String, dynamic> _$NotasToJson(_Notas instance) => <String, dynamic>{
  'id': instance.id,
  'checado': instance.checado,
  'titulo': instance.titulo,
  'descricao': instance.descricao,
  'hora': instance.dataHoraRegistro,
  'excluido': instance.excluido,
};
