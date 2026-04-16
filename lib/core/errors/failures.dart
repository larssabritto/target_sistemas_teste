abstract class Falha implements Exception {
  const Falha(this.mensagem);

  final String mensagem;

  @override
  String toString() => mensagem;
}

class FalhaCache extends Falha {
  const FalhaCache([super.mensagem = 'Falha ao acessar o cache local.']);
}

class FalhaSerializacao extends Falha {
  const FalhaSerializacao([
    super.mensagem = 'Falha ao serializar os dados.',
  ]);
}
