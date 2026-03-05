import 'package:flutter/material.dart';
import 'package:modelo_arquitetura/app/data/services/notas/bloco_notas_services.dart';
import 'package:modelo_arquitetura/app/domain/models/notas.dart';
import 'package:modelo_arquitetura/core/exceptions_app/exception_app.dart';
import 'package:modelo_arquitetura/core/utils/command.dart';
import 'package:modelo_arquitetura/core/utils/result.dart';

class NotasViewModel extends ChangeNotifier {
  final BlocoNotasServices blocoNotasServices;
  late Command1<void, int> buscarNotas;
  NotasViewModel({required this.blocoNotasServices}) {
    buscarNotas = Command1<void, int>(_buscarNotas);
  }

  ExceptionApp? _exceptionApp;
  ExceptionApp get exceptionApp => _exceptionApp!;
  List<Notas>? _notas;
  List<Notas> get notas => _notas!;

  Future<Result<List<Notas>, ExceptionApp>> _buscarNotas(int idUsuario) async {
    Result<List<Notas>, ExceptionApp> notasRecebidas = await blocoNotasServices
        .buscarListaNotas(idUsuario);
    if (notasRecebidas.isError) {
      _exceptionApp = notasRecebidas.exceptionOrNull()!;
      notifyListeners();
      return Failure(_exceptionApp!);
    }
    _notas = notasRecebidas.getOrNull();
    notifyListeners();
    return Success(_notas!);
  }

  removerItem(Notas nota) {
    int indexNota = _notas!.indexWhere((element) => element == nota);
    if (indexNota == -1) return;

    Notas notasAntigas = _notas![indexNota];

    Notas novaNota = notasAntigas.copyWith(excluido: true);

    _notas![indexNota] = novaNota;
    notifyListeners();
  }
}
