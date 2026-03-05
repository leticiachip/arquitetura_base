import 'package:modelo_arquitetura/app/adapters/internet_adapters.dart';
import 'package:modelo_arquitetura/core/requisicao/repository/central_requisicao_repository.dart';
import 'package:modelo_arquitetura/core/requisicao/services/central_download_services.dart';
import 'package:modelo_arquitetura/core/requisicao/services/central_upload_services.dart';
import 'package:modelo_arquitetura/core/utils/injecao_dependencias.dart';

class CentralRequisicaoGetit {
  CentralRequisicaoGetit._instance();

  static final instance =  CentralRequisicaoGetit._instance();

  registrarCentralRequisicaoGetIt(){
    getIt.registerLazySingleton<CentralRequisicaoRepository>(() => CentralRequisicaoRepository());

    getIt.registerLazySingleton<CentralUploadServices>(() => CentralUploadServices(internetAdapters:  getIt<InternetAdapters>(), centralRequisicaoRepository: getIt<CentralRequisicaoRepository>()));

    getIt.registerLazySingleton<InternetAdapters>(() => InternetAdapters());

    getIt.registerLazySingleton<CentralDownloadServices>(() => CentralDownloadServices(centralRequisicaoRepository: getIt<CentralRequisicaoRepository>(),internetAdapters: getIt<InternetAdapters>()));
  }
}