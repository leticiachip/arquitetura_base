import 'package:modelo_arquitetura/app/domain/models/notas.dart';
import 'package:modelo_arquitetura/core/exceptions_app/exception_app.dart';
import 'package:modelo_arquitetura/core/utils/result.dart';

abstract class BlocoNotasServices {
  Future<Result<List<Notas>, ExceptionApp>> buscarListaNotas(int idUsuario,);
}