import 'package:modelo_arquitetura/app/data/repositories/notas/bloco_notas_repository.dart';
import 'package:modelo_arquitetura/app/data/services/notas/bloco_notas_services.dart';
import 'package:modelo_arquitetura/app/domain/models/notas.dart';
import 'package:modelo_arquitetura/core/exceptions_app/exception_app.dart';
import 'package:modelo_arquitetura/core/utils/result.dart';
import 'package:modelo_arquitetura/core/utils/resultado_requisicao.dart';

class BlocoNotasServiceImpl implements BlocoNotasServices {
  BlocoNotasRepository blocoNotasRepository;
  BlocoNotasServiceImpl({required this.blocoNotasRepository});
  @override
  Future<Result<List<Notas>, ExceptionApp>> buscarListaNotas(
    int idUsuario,
  ) async {
    Result<ResultadoRequisicao, ExceptionApp> resultadoRequisicao =
        await blocoNotasRepository.buscarMinhasNotas(idUsuario);
    if (resultadoRequisicao.isError) {
      return Failure(resultadoRequisicao.exceptionOrNull()!);
    }

    var resultado = resultadoRequisicao.getOrNull()!.body;
    if (resultado == null) {
      return Failure(
        ExceptionApp(
          descricao: "body esta nulo",
          detalhes: "$resultado",
          rastreio: "",
          exibirErroUsuario: false,
        ),
      );
    }
    List<dynamic> dados = resultado['data'];
    List<Notas> notasRecebidas = [];

    notasRecebidas.addAll(
      dados.map(
        (value) => Notas(
          checado: value['checado'],
          dataHoraRegistro: value['hora'],
          descricao: value['descricao'],
          id: value['id'],
          excluido: false,
          titulo: value['titulo'],
        ),
      ),
    );
    return Success(notasRecebidas);
  }
}
