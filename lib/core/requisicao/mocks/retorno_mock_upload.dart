import '../../utils/resultado_requisicao.dart';
import '../utils/rotas_upload.dart';

class MockUpload {
  static ResultadoRequisicao resultadoMock(RotasUpload rotas) {
    switch (rotas) {
      case RotasUpload.uploadTeste:
        return ResultadoRequisicao(body: {"teste": "Ola"});
    }
  }
}
