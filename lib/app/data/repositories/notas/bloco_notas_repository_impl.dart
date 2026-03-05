// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:modelo_arquitetura/app/data/repositories/notas/bloco_notas_repository.dart';
import 'package:modelo_arquitetura/core/exceptions_app/exception_app.dart';
import 'package:modelo_arquitetura/core/utils/result.dart';
import 'package:modelo_arquitetura/core/utils/resultado_requisicao.dart';

import '../../../../core/requisicao/services/central_download_services.dart';
import '../../../../core/requisicao/services/central_upload_services.dart';
import '../../../../core/requisicao/utils/rotas_download.dart';

class BlocoNotasRepositoryImpl implements BlocoNotasRepository {
  final CentralDownloadServices centralDownloadServices;
  final CentralUploadServices centralUploadServices;
  BlocoNotasRepositoryImpl({
    required this.centralDownloadServices,
    required this.centralUploadServices,
  });
  @override
  Future<Result<ResultadoRequisicao, ExceptionApp>> buscarMinhasNotas(
    int idUsuario,
  ) async {
    Result<ResultadoRequisicao, ExceptionApp> resultadoRequisicao =
        await centralDownloadServices.executarDownload(
          RotasDownload.downloadNotas,
          body: {"idUsuario": idUsuario},
        );
    return resultadoRequisicao;
  }

  @override
  Future<Result<ResultadoRequisicao, ExceptionApp>> enviarNotas() {
    // TODO: implement enviarNotas
    throw UnimplementedError();
  }

  @override
  Future<Result<ResultadoRequisicao, ExceptionApp>> excluirNotas() {
    // TODO: implement excluirNotas
    throw UnimplementedError();
  }
}
