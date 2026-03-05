import 'package:modelo_arquitetura/core/exceptions_app/exception_app.dart';
import 'package:modelo_arquitetura/core/utils/result.dart';

abstract class LoginService {
  Future<Result<int, ExceptionApp>> buscarIdUsuario();
}
