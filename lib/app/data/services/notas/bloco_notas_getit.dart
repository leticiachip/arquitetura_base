import 'package:modelo_arquitetura/app/data/repositories/notas/bloco_notas_repository.dart';
import 'package:modelo_arquitetura/app/data/repositories/notas/bloco_notas_repository_impl.dart';
import 'package:modelo_arquitetura/app/data/services/notas/bloco_notas_service_impl.dart';
import 'package:modelo_arquitetura/app/data/services/notas/bloco_notas_services.dart';
import 'package:modelo_arquitetura/core/requisicao/services/central_download_services.dart';
import 'package:modelo_arquitetura/core/requisicao/services/central_upload_services.dart';
import 'package:modelo_arquitetura/core/utils/injecao_dependencias.dart';

import '../../../ui/notas/view_model/notas_view_model.dart';

class BlocoNotasGetit {
  BlocoNotasGetit._instance();

  static final instance = BlocoNotasGetit._instance();

  registrarNotasGetIt() {
    getIt.registerLazySingleton<BlocoNotasServices>(
      () => BlocoNotasServiceImpl(
        blocoNotasRepository: getIt<BlocoNotasRepository>(),
      ),
    );
    getIt.registerLazySingleton<BlocoNotasRepository>(
      () => BlocoNotasRepositoryImpl(
        centralDownloadServices: getIt<CentralDownloadServices>(),
        centralUploadServices: getIt<CentralUploadServices>(),
      ),
    );

    getIt.registerLazySingleton<NotasViewModel>(
      () => NotasViewModel(blocoNotasServices: getIt<BlocoNotasServices>()),
    );
  }
}
