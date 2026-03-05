import '../flavors/flavors.dart';

enum Rota {
  dev('https://api-saas.chiptronicsciencetelematic.com.br/dev'),
  producao("https://api-saas.chiptronicsciencetelematic.com.br/v1"),
  test("http://192.168.33.27:3032");

  final String valor;
  const Rota(this.valor);
}

Rota url = Flavor.isProduction() ? Rota.producao : Rota.dev;
