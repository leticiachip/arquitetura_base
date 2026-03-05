import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modelo_arquitetura/app/ui/login/view_model/login_view_model.dart';
import 'package:modelo_arquitetura/core/navegacao_app/navegacao_pages_app.dart';

class SplashPage extends StatefulWidget {
  final LoginViewModel loginViewModel;
  const SplashPage({super.key, required this.loginViewModel});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  LoginViewModel get loginViewModel => widget.loginViewModel;
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timestamp) async {
      await loginViewModel.buscarIdUsuario.execute();
      if (loginViewModel.buscarIdUsuario.completed) {
        var resultado = loginViewModel.buscarIdUsuario.result;
        int id = resultado!.getOrNull()!;
        if (!mounted) return;
        context.go(NavegacaoPagesApp.blocoNotas, extra: id);
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListenableBuilder(
        listenable: loginViewModel.buscarIdUsuario,
        builder: (context, child) {
          if (loginViewModel.buscarIdUsuario.error) {
            return Center(
              child: Column(
                children: [
                  Text("Não foi possivel continuar"),
                  ElevatedButton(
                    onPressed: () {
                      loginViewModel.buscarIdUsuario.execute();
                    },
                    child: Text("Tentar novamente"),
                  ),
                ],
              ),
            );
          }
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text("SplashPage"), CircularProgressIndicator()],
            ),
          );
        },
      ),
    );
  }
}
