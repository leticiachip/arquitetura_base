import 'package:modelo_arquitetura/app/data/repositories/login/login_repository.dart';
import 'package:modelo_arquitetura/core/exceptions_app/exception_app.dart';
import 'package:modelo_arquitetura/core/requisicao/services/central_download_services.dart';
import 'package:modelo_arquitetura/core/requisicao/utils/rotas_download.dart';
import 'package:modelo_arquitetura/core/utils/result.dart';
import 'package:modelo_arquitetura/core/utils/resultado_requisicao.dart';

class LoginRepositoryImpl implements LoginRepository {
  final CentralDownloadServices centralDownloadServices;
  LoginRepositoryImpl({required this.centralDownloadServices});
  @override
  Future<Result<ResultadoRequisicao, ExceptionApp>>
  buscarIdUsuarioLogado() async {
    return await centralDownloadServices.executarDownload(
      RotasDownload.downloaIdUsuario,
      body: {},
    );
  }
}
