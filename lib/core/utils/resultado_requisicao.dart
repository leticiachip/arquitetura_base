import 'status_response.dart';

class ResultadoRequisicao {
  //enum estado
  EstadoResponse? estadoResponse;
  //lista de dados que não foram sincronizados
  List<Map<String, dynamic>>? listaItensNaoCadastrados;
  //mensagem de falha
  String? mensagemFalha;
  Map<String, dynamic>? body;

  ResultadoRequisicao({
    this.estadoResponse,
    this.listaItensNaoCadastrados,
    this.mensagemFalha,
    this.body,
  });
  @override
  String toString() {
    return "{estadoCadastrado: $estadoResponse, listaItensNaoCadastrados: $listaItensNaoCadastrados, mensagemFalha: $mensagemFalha, body: $body}";
  }
}
