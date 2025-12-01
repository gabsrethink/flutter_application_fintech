import 'package:flutter/material.dart';
import '../../repositories/transacao_repository.dart';
import '../../models/transacao.dart';

class ExtratoPage extends StatelessWidget {
  const ExtratoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Transacao> lista = TransacaoRepository.buscarTodas();

    return Scaffold(
      appBar: AppBar(title: const Text("Extrato Financeiro")),
      body: lista.isEmpty
          ? const Center(child: Text("Nenhuma transação cadastrada."))
          : ListView.builder(
              itemCount: lista.length,
              itemBuilder: (context, index) {
                final item = lista[index];
                final isCredito = item.tipo == 'Crédito';

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isCredito
                          ? Colors.green[100]
                          : Colors.red[100],
                      child: Icon(
                        isCredito ? Icons.arrow_upward : Icons.arrow_downward,
                        color: isCredito ? Colors.green : Colors.red,
                      ),
                    ),

                    title: Text(
                      item.descricao,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(item.tipo),

                    trailing: Text(
                      "R\$ ${item.valor.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isCredito ? Colors.green : Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
