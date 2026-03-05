import 'package:flutter/foundation.dart';
import 'package:modelo_arquitetura/app/data/services/login/login_service.dart';
import 'package:modelo_arquitetura/core/exceptions_app/exception_app.dart';
import 'package:modelo_arquitetura/core/utils/command.dart';
import 'package:modelo_arquitetura/core/utils/result.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginService loginService;
  late Command0 buscarIdUsuario;
  LoginViewModel({required this.loginService}) {
    buscarIdUsuario = Command0(_buscarIdUsuario);
  }

  Future<Result<int, ExceptionApp>> _buscarIdUsuario() async {
    Result<int, ExceptionApp> idRecebido = await loginService.buscarIdUsuario();
    if (idRecebido.isError) {
      return Failure(idRecebido.exceptionOrNull()!);
    }
    return Success(idRecebido.getOrNull()!);
  }
}
