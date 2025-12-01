import '../models/transacao.dart';

class TransacaoRepository {
  static List<Transacao> listaTransacoes = [];

  static void adicionar(Transacao t) {
    listaTransacoes.add(t);
  }

  static List<Transacao> buscarTodas() {
    return listaTransacoes;
  }
}
