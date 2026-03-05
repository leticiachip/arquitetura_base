import 'package:flutter/material.dart';
import 'package:modelo_arquitetura/app/domain/models/notas.dart';
import 'package:modelo_arquitetura/app/ui/notas/view_model/notas_view_model.dart';
import 'package:modelo_arquitetura/core/utils/formatar_hora.dart';

class NotasPage extends StatefulWidget {
  final int idUsuario;
  final NotasViewModel notasViewModel;
  const NotasPage({
    super.key,
    required this.notasViewModel,
    required this.idUsuario,
  });

  @override
  State<NotasPage> createState() => _NotasPageState();
}

class _NotasPageState extends State<NotasPage> {
  NotasViewModel get notasViewModel => widget.notasViewModel;
  int get idUsuario => widget.idUsuario;
  @override
  void initState() {
    notasViewModel.buscarNotas.execute(idUsuario);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Minhas notas")),
      body: ListenableBuilder(
        listenable: Listenable.merge([
          notasViewModel.buscarNotas,
          notasViewModel,
        ]),
        builder: (context, child) {
          if (notasViewModel.buscarNotas.running) {
            return Center(child: CircularProgressIndicator());
          }
          if (notasViewModel.buscarNotas.error) {
            return Column(
              children: [
                Text("Erro ao buscar notas"),
                ElevatedButton(
                  onPressed: () {
                    notasViewModel.buscarNotas.execute(idUsuario);
                  },
                  child: Text("Tentar novamente"),
                ),
              ],
            );
          }
          return ListView.builder(
            itemCount: notasViewModel.notas.length,
            itemBuilder: (context, index) {
              Notas nota = notasViewModel.notas[index];
              return nota.excluido == false
                  ? Dismissible(
                      direction: DismissDirection.startToEnd,
                      key: Key("${nota.id}"),
                      onDismissed: (direction) {
                        notasViewModel.removerItem(nota);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Item removido")),
                        );
                      },
                      child: Container(
                        margin: EdgeInsets.all(6),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          leading: nota.checado
                              ? Icon(Icons.check_circle, color: Colors.green)
                              : Icon(Icons.cancel, color: Colors.red),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(nota.titulo),
                              Text(
                                formatarHora(nota.dataHoraRegistro),
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),

                          subtitle: Text(nota.descricao),
                        ),
                      ),
                    )
                  : SizedBox();
            },
          );
        },
      ),
    );
  }
}
