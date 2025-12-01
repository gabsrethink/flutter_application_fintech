import 'package:flutter/material.dart';
import '../../models/transacao.dart';
import '../../repositories/transacao_repository.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final _formKey = GlobalKey<FormState>();
  final _descController = TextEditingController();
  final _valorController = TextEditingController();
  String _tipoSelecionado = 'Crédito';

  void _salvar() {
    if (_formKey.currentState!.validate()) {
      final novaTransacao = Transacao(
        tipo: _tipoSelecionado,
        descricao: _descController.text,
        valor: double.parse(_valorController.text.replaceAll(',', '.')),
      );

      TransacaoRepository.adicionar(novaTransacao);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transação salva com sucesso!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nova Transação")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Radio<String>(
                    value: 'Crédito',
                    groupValue: _tipoSelecionado,
                    onChanged: (value) =>
                        setState(() => _tipoSelecionado = value!),
                  ),
                  const Text('Crédito', style: TextStyle(color: Colors.green)),
                  const SizedBox(width: 20),
                  Radio<String>(
                    value: 'Débito',
                    groupValue: _tipoSelecionado,
                    onChanged: (value) =>
                        setState(() => _tipoSelecionado = value!),
                  ),
                  const Text('Débito', style: TextStyle(color: Colors.red)),
                ],
              ),

              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(labelText: 'Descrição Curta'),
                validator: (value) {
                  if (value == null || value.isEmpty)
                    return 'Informe uma descrição';
                  return null;
                },
              ),

              TextFormField(
                controller: _valorController,
                decoration: const InputDecoration(labelText: 'Valor (R\$)'),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Informe o valor';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _salvar,
                  child: const Text("SALVAR NA MEMÓRIA"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
