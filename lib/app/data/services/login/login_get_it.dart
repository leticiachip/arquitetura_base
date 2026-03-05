import 'package:modelo_arquitetura/app/data/repositories/login/login_repository.dart';
import 'package:modelo_arquitetura/app/data/repositories/login/login_repository_impl.dart';
import 'package:modelo_arquitetura/app/data/services/login/login_service.dart';
import 'package:modelo_arquitetura/app/data/services/login/login_service_impl.dart';
import 'package:modelo_arquitetura/app/ui/login/view_model/login_view_model.dart';
import 'package:modelo_arquitetura/core/requisicao/services/central_download_services.dart';
import 'package:modelo_arquitetura/core/utils/injecao_dependencias.dart';

class LoginGetit {
  LoginGetit._instance();

  static final instance = LoginGetit._instance();

  registrarLogin() {
    getIt.registerLazySingleton<LoginViewModel>(
      () => LoginViewModel(loginService: getIt<LoginService>()),
    );

    getIt.registerLazySingleton<LoginService>(
      () => LoginServiceImpl(loginRepository: getIt<LoginRepository>()),
    );

    getIt.registerLazySingleton<LoginRepository>(
      () => LoginRepositoryImpl(

        centralDownloadServices: getIt<CentralDownloadServices>(),
      ),
    );
  }
}
