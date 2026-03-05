import '../../utils/tipo_rota.dart';

enum RotasUpload {
  uploadTeste(name: "/minharota", tipo: TipoRota.mock);

  final String name;
  final TipoRota tipo;
  const RotasUpload({required this.name, required this.tipo});
}
