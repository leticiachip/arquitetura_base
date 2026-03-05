import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modelo_arquitetura/app/ui/login/view_model/login_view_model.dart';
import 'package:modelo_arquitetura/app/ui/notas/view_model/notas_view_model.dart';
import 'package:modelo_arquitetura/core/navegacao_app/navegacao_pages_app.dart';
import 'package:modelo_arquitetura/core/splash/ui/view/splash_page.dart';
import 'package:modelo_arquitetura/core/utils/injecao_dependencias.dart';

import 'app/ui/notas/view/notas_page.dart';

void main() async {
  await setupDependencias();
  runApp(const MyApp());
}

GoRouter _router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: NavegacaoPagesApp.blocoNotas,
      builder: (BuildContext context, GoRouterState state) {
        int idUsuario = state.extra as int;
        NotasViewModel notasViewModel = getIt<NotasViewModel>();
        return NotasPage(idUsuario: idUsuario, notasViewModel: notasViewModel);
      },
    ),
    GoRoute(
      path: NavegacaoPagesApp.splashPage,
      builder: (BuildContext context, GoRouterState state) {
        LoginViewModel loginViewModel = getIt<LoginViewModel>();
        return SplashPage(loginViewModel: loginViewModel);
      },
    ),
  ],
  initialLocation: NavegacaoPagesApp.splashPage,
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: _router, title: 'Flutter Demo');
  }
}
