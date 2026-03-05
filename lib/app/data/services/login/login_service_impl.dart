import 'package:modelo_arquitetura/app/data/repositories/login/login_repository.dart';
import 'package:modelo_arquitetura/app/data/services/login/login_service.dart';
import 'package:modelo_arquitetura/core/exceptions_app/exception_app.dart';
import 'package:modelo_arquitetura/core/utils/result.dart';

import '../../../../core/utils/resultado_requisicao.dart';

class LoginServiceImpl implements LoginService {
  final LoginRepository loginRepository;

  LoginServiceImpl({required this.loginRepository});

  @override
  Future<Result<int, ExceptionApp>> buscarIdUsuario() async {
    Result<ResultadoRequisicao, ExceptionApp> result = await loginRepository
        .buscarIdUsuarioLogado();
    if (result.isError) {
      return Failure(result.exceptionOrNull()!);
    }
    int idUsuario = result.getOrNull()!.body!['data']['id'];
    return Success(idUsuario);
  }
}
