import 'package:modelo_arquitetura/core/requisicao/utils/rotas_download.dart';
import 'package:modelo_arquitetura/core/utils/resultado_requisicao.dart';

class MockDownload {
  static ResultadoRequisicao resultadoMock(RotasDownload rotas) {
    switch (rotas) {
      case RotasDownload.downloadNotas:
        return ResultadoRequisicao(
          body: {
            "message": "bloco de notas encontrados",
            "data": [
              {
                "id": 1,
                "checado": false,
                "titulo": "Meu titulo",
                "descricao": "Estudar Flutter por 1 hora",
                "hora": "2026-03-04T08:00:00",
              },
              {
                "id": 2,
                "checado": true,
                "titulo": "Meu titulo",
                "descricao": "Revisar pull request do projeto",
                "hora": "2026-03-04T09:30:00",
              },
              {
                "id": 3,
                "checado": false,
                "titulo": "Meu titulo",
                "descricao": "Fazer backup do banco de dados",
                "hora": "2026-03-04T10:15:00",
              },
              {
                "id": 4,
                "checado": false,
                "titulo": "Meu titulo",
                "descricao": "Responder e-mails pendentes",
                "hora": "2026-03-04T11:00:00",
              },
              {
                "id": 5,
                "checado": true,
                "titulo": "Meu titulo",
                "descricao": "Atualizar documentação da API",
                "hora": "2026-03-03T16:45:00",
              },
              {
                "id": 6,
                "checado": false,
                "titulo": "Meu titulo",
                "descricao": "Implementar tela de login",
                "hora": "2026-03-04T13:00:00",
              },
              {
                "id": 7,
                "checado": false,
                "titulo": "Meu titulo",
                "descricao": "Corrigir bug na listagem de usuários",
                "hora": "2026-03-04T14:20:00",
              },
              {
                "id": 8,
                "checado": true,
                "titulo": "Meu titulo",
                "descricao": "Reunião com equipe de design",
                "hora": "2026-03-04T15:00:00",
              },
              {
                "id": 9,
                "checado": false,
                "titulo": "Meu titulo",
                "descricao": "Planejar sprint da próxima semana",
                "hora": "2026-03-04T16:30:00",
              },
              {
                "id": 10,
                "checado": false,
                "titulo": "Meu titulo",
                "descricao": "Testar integração com API externa",
                "hora": "2026-03-04T17:15:00",
              },
              {
                "id": 11,
                "checado": true,
                "titulo": "Meu titulo",
                "descricao": "Organizar tarefas no Jira",
                "hora": "2026-03-03T10:00:00",
              },
              {
                "id": 12,
                "checado": false,
                "titulo": "Meu titulo",
                "descricao": "Criar testes unitários",
                "hora": "2026-03-04T18:00:00",
              },
              {
                "id": 13,
                "checado": false,
                "titulo": "Meu titulo",
                "descricao": "Refatorar código do módulo de autenticação",
                "hora": "2026-03-04T19:00:00",
              },
              {
                "id": 14,
                "checado": true,
                "titulo": "Meu titulo",
                "descricao": "Deploy da versão 1.2.0",
                "hora": "2026-03-03T20:30:00",
              },
              {
                "id": 15,
                "checado": false,
                "titulo": "Meu titulo",
                "descricao": "Estudar arquitetura Clean Architecture",
                "hora": "2026-03-04T21:00:00",
              },
            ],
          },
        );
      case RotasDownload.downloaIdUsuario:
        return ResultadoRequisicao(
          body: {
            "message": "ID encontrado",
            "data": {"id": 1},
          },
        );
    }
  }
}
