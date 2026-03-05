class ExceptionApp implements Exception {
  final String descricao;
  final String detalhes;
  final String rastreio;
  final bool exibirErroUsuario;
  ExceptionApp({
    required this.descricao,
    required this.detalhes,
    required this.rastreio,
    required this.exibirErroUsuario,
  });
  @override
  String toString() {
    return '{"descricao": $descricao, "detalhes": $detalhes, "exibirErroUsuario": $exibirErroUsuario, "rastreio": $rastreio}';
  }
}
