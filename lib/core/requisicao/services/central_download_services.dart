import 'package:modelo_arquitetura/core/requisicao/mocks/retorno_mock_download.dart';
import 'package:modelo_arquitetura/core/requisicao/utils/rotas_download.dart';

import '../../../app/adapters/internet_adapters.dart';
import '../../exceptions_app/exception_app.dart';
import '../../utils/result.dart';
import '../../utils/resultado_requisicao.dart';
import '../../utils/tipo_rota.dart';
import '../repository/central_requisicao_repository.dart';

class CentralDownloadServices {
  final InternetAdapters internetAdapters;
  final CentralRequisicaoRepository centralRequisicaoRepository;

  CentralDownloadServices({
    required this.internetAdapters,
    required this.centralRequisicaoRepository,
  });

  Future<Result<ResultadoRequisicao, ExceptionApp>> executarDownload(
    RotasDownload rota, {
    required Map<String, dynamic> body,
  }) async {
    if (rota.tipo == TipoRota.mock) {
      return Success(MockDownload.resultadoMock(rota));
    }
    bool statusConexao = await internetAdapters.buscarStatusConexaoInternet();
    if (!statusConexao) {
      return Failure(
        ExceptionApp(
          descricao: "Sem conexão com a internet",
          detalhes: "Sem conexao",
          rastreio: "",
          exibirErroUsuario: false,
        ),
      );
    }

    Result<ResultadoRequisicao, ExceptionApp> resultReq =
        await centralRequisicaoRepository.requisicaoPrincipal(
          urlRota: rota.name,
          tipo: TiposRequisicao.post.tipo,
          body: body,
        );
    return resultReq;
  }
}
