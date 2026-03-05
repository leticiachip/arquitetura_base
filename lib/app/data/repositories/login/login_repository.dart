import 'package:modelo_arquitetura/core/exceptions_app/exception_app.dart';
import 'package:modelo_arquitetura/core/utils/result.dart';
import 'package:modelo_arquitetura/core/utils/resultado_requisicao.dart';

abstract class LoginRepository {
  Future<Result<ResultadoRequisicao, ExceptionApp>> buscarIdUsuarioLogado();
}
