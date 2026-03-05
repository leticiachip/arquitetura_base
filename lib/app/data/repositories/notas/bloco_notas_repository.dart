import 'package:modelo_arquitetura/core/exceptions_app/exception_app.dart';
import 'package:modelo_arquitetura/core/utils/result.dart';
import 'package:modelo_arquitetura/core/utils/resultado_requisicao.dart';

abstract class BlocoNotasRepository {
  Future<Result<ResultadoRequisicao, ExceptionApp>> buscarMinhasNotas(int idUsuario);
  Future<Result<ResultadoRequisicao, ExceptionApp>> enviarNotas();
  Future<Result<ResultadoRequisicao, ExceptionApp>> excluirNotas();
}
