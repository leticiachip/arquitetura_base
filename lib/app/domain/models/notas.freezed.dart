// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notas.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Notas {

@JsonKey(name: 'id') int? get id;@JsonKey(name: 'checado') bool get checado;@JsonKey(name: 'titulo') String get titulo;@JsonKey(name: 'descricao') String get descricao;@JsonKey(name: 'hora') String get dataHoraRegistro; bool? get excluido;
/// Create a copy of Notas
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotasCopyWith<Notas> get copyWith => _$NotasCopyWithImpl<Notas>(this as Notas, _$identity);

  /// Serializes this Notas to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Notas&&(identical(other.id, id) || other.id == id)&&(identical(other.checado, checado) || other.checado == checado)&&(identical(other.titulo, titulo) || other.titulo == titulo)&&(identical(other.descricao, descricao) || other.descricao == descricao)&&(identical(other.dataHoraRegistro, dataHoraRegistro) || other.dataHoraRegistro == dataHoraRegistro)&&(identical(other.excluido, excluido) || other.excluido == excluido));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,checado,titulo,descricao,dataHoraRegistro,excluido);

@override
String toString() {
  return 'Notas(id: $id, checado: $checado, titulo: $titulo, descricao: $descricao, dataHoraRegistro: $dataHoraRegistro, excluido: $excluido)';
}


}

/// @nodoc
abstract mixin class $NotasCopyWith<$Res>  {
  factory $NotasCopyWith(Notas value, $Res Function(Notas) _then) = _$NotasCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') int? id,@JsonKey(name: 'checado') bool checado,@JsonKey(name: 'titulo') String titulo,@JsonKey(name: 'descricao') String descricao,@JsonKey(name: 'hora') String dataHoraRegistro, bool? excluido
});




}
/// @nodoc
class _$NotasCopyWithImpl<$Res>
    implements $NotasCopyWith<$Res> {
  _$NotasCopyWithImpl(this._self, this._then);

  final Notas _self;
  final $Res Function(Notas) _then;

/// Create a copy of Notas
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? checado = null,Object? titulo = null,Object? descricao = null,Object? dataHoraRegistro = null,Object? excluido = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,checado: null == checado ? _self.checado : checado // ignore: cast_nullable_to_non_nullable
as bool,titulo: null == titulo ? _self.titulo : titulo // ignore: cast_nullable_to_non_nullable
as String,descricao: null == descricao ? _self.descricao : descricao // ignore: cast_nullable_to_non_nullable
as String,dataHoraRegistro: null == dataHoraRegistro ? _self.dataHoraRegistro : dataHoraRegistro // ignore: cast_nullable_to_non_nullable
as String,excluido: freezed == excluido ? _self.excluido : excluido // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [Notas].
extension NotasPatterns on Notas {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Notas value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Notas() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Notas value)  $default,){
final _that = this;
switch (_that) {
case _Notas():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Notas value)?  $default,){
final _that = this;
switch (_that) {
case _Notas() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'checado')  bool checado, @JsonKey(name: 'titulo')  String titulo, @JsonKey(name: 'descricao')  String descricao, @JsonKey(name: 'hora')  String dataHoraRegistro,  bool? excluido)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Notas() when $default != null:
return $default(_that.id,_that.checado,_that.titulo,_that.descricao,_that.dataHoraRegistro,_that.excluido);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'checado')  bool checado, @JsonKey(name: 'titulo')  String titulo, @JsonKey(name: 'descricao')  String descricao, @JsonKey(name: 'hora')  String dataHoraRegistro,  bool? excluido)  $default,) {final _that = this;
switch (_that) {
case _Notas():
return $default(_that.id,_that.checado,_that.titulo,_that.descricao,_that.dataHoraRegistro,_that.excluido);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  int? id, @JsonKey(name: 'checado')  bool checado, @JsonKey(name: 'titulo')  String titulo, @JsonKey(name: 'descricao')  String descricao, @JsonKey(name: 'hora')  String dataHoraRegistro,  bool? excluido)?  $default,) {final _that = this;
switch (_that) {
case _Notas() when $default != null:
return $default(_that.id,_that.checado,_that.titulo,_that.descricao,_that.dataHoraRegistro,_that.excluido);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Notas implements Notas {
  const _Notas({@JsonKey(name: 'id') required this.id, @JsonKey(name: 'checado') required this.checado, @JsonKey(name: 'titulo') required this.titulo, @JsonKey(name: 'descricao') required this.descricao, @JsonKey(name: 'hora') required this.dataHoraRegistro, this.excluido});
  factory _Notas.fromJson(Map<String, dynamic> json) => _$NotasFromJson(json);

@override@JsonKey(name: 'id') final  int? id;
@override@JsonKey(name: 'checado') final  bool checado;
@override@JsonKey(name: 'titulo') final  String titulo;
@override@JsonKey(name: 'descricao') final  String descricao;
@override@JsonKey(name: 'hora') final  String dataHoraRegistro;
@override final  bool? excluido;

/// Create a copy of Notas
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotasCopyWith<_Notas> get copyWith => __$NotasCopyWithImpl<_Notas>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotasToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Notas&&(identical(other.id, id) || other.id == id)&&(identical(other.checado, checado) || other.checado == checado)&&(identical(other.titulo, titulo) || other.titulo == titulo)&&(identical(other.descricao, descricao) || other.descricao == descricao)&&(identical(other.dataHoraRegistro, dataHoraRegistro) || other.dataHoraRegistro == dataHoraRegistro)&&(identical(other.excluido, excluido) || other.excluido == excluido));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,checado,titulo,descricao,dataHoraRegistro,excluido);

@override
String toString() {
  return 'Notas(id: $id, checado: $checado, titulo: $titulo, descricao: $descricao, dataHoraRegistro: $dataHoraRegistro, excluido: $excluido)';
}


}

/// @nodoc
abstract mixin class _$NotasCopyWith<$Res> implements $NotasCopyWith<$Res> {
  factory _$NotasCopyWith(_Notas value, $Res Function(_Notas) _then) = __$NotasCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') int? id,@JsonKey(name: 'checado') bool checado,@JsonKey(name: 'titulo') String titulo,@JsonKey(name: 'descricao') String descricao,@JsonKey(name: 'hora') String dataHoraRegistro, bool? excluido
});




}
/// @nodoc
class __$NotasCopyWithImpl<$Res>
    implements _$NotasCopyWith<$Res> {
  __$NotasCopyWithImpl(this._self, this._then);

  final _Notas _self;
  final $Res Function(_Notas) _then;

/// Create a copy of Notas
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? checado = null,Object? titulo = null,Object? descricao = null,Object? dataHoraRegistro = null,Object? excluido = freezed,}) {
  return _then(_Notas(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,checado: null == checado ? _self.checado : checado // ignore: cast_nullable_to_non_nullable
as bool,titulo: null == titulo ? _self.titulo : titulo // ignore: cast_nullable_to_non_nullable
as String,descricao: null == descricao ? _self.descricao : descricao // ignore: cast_nullable_to_non_nullable
as String,dataHoraRegistro: null == dataHoraRegistro ? _self.dataHoraRegistro : dataHoraRegistro // ignore: cast_nullable_to_non_nullable
as String,excluido: freezed == excluido ? _self.excluido : excluido // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
