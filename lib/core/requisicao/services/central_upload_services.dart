import 'package:modelo_arquitetura/core/exceptions_app/exception_app.dart';
import 'package:modelo_arquitetura/core/requisicao/mocks/retorno_mock_upload.dart';
import 'package:modelo_arquitetura/core/requisicao/utils/rotas_upload.dart';
import 'package:modelo_arquitetura/core/utils/result.dart';
import 'package:modelo_arquitetura/core/utils/resultado_requisicao.dart';
import 'package:modelo_arquitetura/core/utils/tipo_rota.dart';

import '../../../app/adapters/internet_adapters.dart';
import '../repository/central_requisicao_repository.dart';

class CentralUploadServices {
  final InternetAdapters internetAdapters;
  final CentralRequisicaoRepository centralRequisicaoRepository;

  CentralUploadServices({
    required this.internetAdapters,
    required this.centralRequisicaoRepository,
  });

  Future<Result<ResultadoRequisicao, ExceptionApp>> executarUpload(
    RotasUpload rota, {
    required Map<String, dynamic> body,
  }) async {
    if (rota.tipo == TipoRota.mock) {
      return Success(MockUpload.resultadoMock(rota));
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
