import 'package:get_it/get_it.dart' show GetIt;
import 'package:modelo_arquitetura/app/data/services/login/login_get_it.dart';
import 'package:modelo_arquitetura/app/data/services/notas/bloco_notas_getit.dart';
import 'package:modelo_arquitetura/core/requisicao/services/central_requisicao_getit.dart';

final getIt = GetIt.instance;

Future<void> setupDependencias() async {
  CentralRequisicaoGetit.instance.registrarCentralRequisicaoGetIt();
  BlocoNotasGetit.instance.registrarNotasGetIt();
  LoginGetit.instance.registrarLogin();
}
