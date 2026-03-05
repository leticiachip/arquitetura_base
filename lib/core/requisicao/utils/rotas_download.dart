import '../../utils/tipo_rota.dart';

enum RotasDownload {
  downloadNotas(name: "/minharota", tipo: TipoRota.mock),

  downloaIdUsuario(name: '/download/id/usuario', tipo: TipoRota.mock);

  final String name;
  final TipoRota tipo;
  const RotasDownload({required this.name, required this.tipo});
}
