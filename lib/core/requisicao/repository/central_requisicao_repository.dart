import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:modelo_arquitetura/core/const/endpoint.dart';
import 'package:modelo_arquitetura/core/utils/resultado_requisicao.dart';

import '../../exceptions_app/exception_app.dart' show ExceptionApp;
import '../../utils/coverter_base64.dart';
import '../../utils/result.dart';
import '../../utils/status_response.dart';

enum TiposRequisicao {
  post,
  put;

  Function get tipo {
    switch (this) {
      case TiposRequisicao.post:
        return http.post;

      case TiposRequisicao.put:
        return http.put;
    }
  }
}

class CentralRequisicaoRepository {
  Future<Result<ResultadoRequisicao, ExceptionApp>> requisicaoPrincipal({
    required String urlRota,
    Map<String, dynamic>? body,
    required Function tipo,
  }) async {
    try {
      http.Response response = await tipo(
        Uri.parse(url.valor + urlRota),
      ).timeout(const Duration(seconds: 30));
      Result<ResultadoRequisicao, ExceptionApp> resultadoAPI =
          tratamentoRespostaAPI(response);
      if (resultadoAPI.isError) {
        return Failure(resultadoAPI.exceptionOrNull()!);
      }
      return Success(resultadoAPI.getOrNull()!);
    } catch (error, stackTrace) {
      Exception exception = error is TypeError
          ? Exception()
          : error as Exception;
      ExceptionApp resultadoException = _centralTratamentoException(
        exception,
        stackTrace,
        body,
      );

      return Failure(resultadoException);
    }
  }

  Result<ResultadoRequisicao, ExceptionApp> tratamentoRespostaAPI(
    http.Response responseData,
  ) {
    Map<String, dynamic> response = json.decode(
      utf8.decode(responseData.bodyBytes),
    );
    if (responseData.statusCode == 200) {
      return Success(
        ResultadoRequisicao(
          estadoResponse: EstadoResponse.sucessoBuscarDados,
          listaItensNaoCadastrados: [],
          mensagemFalha: response["message"],
          body: response,
        ),
      );
    }
    if (responseData.statusCode == 400) {
      return Failure(
        ExceptionApp(
          descricao: "Falha API",
          detalhes: response["data"],
          exibirErroUsuario: true,
          rastreio: "",
        ),
      );
    }
    return Failure(
      ExceptionApp(
        descricao: "Falha não rastreada",
        detalhes: "Consultar erro",
        exibirErroUsuario: false,
        rastreio: "",
      ),
    );
  }

  ExceptionApp _centralTratamentoException(
    Exception exception,
    StackTrace stackTrace,
    Map<String, dynamic>? body,
  ) {
    if (exception is SocketException) {
      return ExceptionApp(
        descricao: "Sem conexão com a internet",
        detalhes: convertBase64(
          "exception $exception | stackTrace $stackTrace",
        ),
        exibirErroUsuario: false,
        rastreio: "7",
      );
    }
    if (exception is TimeoutException) {
      return ExceptionApp(
        descricao: "Timeout",
        detalhes: convertBase64(
          "exception $exception | stackTrace $stackTrace",
        ),
        rastreio: "8",
        exibirErroUsuario: false,
      );
    }
    if (exception is FormatException) {
      return ExceptionApp(
        descricao: "Formato de alguns parametros estão incorretos",
        detalhes: convertBase64(
          "exception $exception | stackTrace $stackTrace",
        ),
        exibirErroUsuario: false,
        rastreio: "9",
      );
    }

    if (exception is http.ClientException) {
      return ExceptionApp(
        descricao: "Falha na resposta ou solicitação",
        detalhes: convertBase64(
          "exception $exception | stackTrace $stackTrace",
        ),
        exibirErroUsuario: false,
        rastreio: "10",
      );
    }
    return ExceptionApp(
      descricao: "Exception ainda não rastreada",
      detalhes: convertBase64("exception $exception | stackTrace $stackTrace"),
      rastreio: '11',
      exibirErroUsuario: false,
    );
  }
}
