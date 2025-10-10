import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/orcamento_controller.dart';

class OrcamentoView extends StatefulWidget {
  const OrcamentoView({super.key});

  @override
  State<OrcamentoView> createState() => _OrcamentoViewState();
}

class _OrcamentoViewState extends State<OrcamentoView> {
  final ctrl = GetIt.I.get<OrcamentoController>();
  final txtValor = TextEditingController();
  String? categoriaSelecionada;

  @override
  void initState() {
    super.initState();
    // Exemplo de transações simuladas
    ctrl.carregarTransacoes([
      {
        'descricao': 'Restaurante',
        'valor': 120.0,
        'data': DateTime.now(),
        'tipo': 'Despesa',
        'categoria': 'Alimentação'
      },
      {
        'descricao': 'Cinema',
        'valor': 60.0,
        'data': DateTime.now(),
        'tipo': 'Despesa',
        'categoria': 'Lazer'
      },
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final categorias = ['Alimentação', 'Transporte', 'Lazer', 'Saúde', 'Educação'];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Orçamento Mensal',
          style: TextStyle(
            decoration: TextDecoration.underline,
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.black,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 70, 230, 50),
        iconTheme: IconThemeData(color: Colors.black),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 70, 230, 50), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                    color: Colors.black,
                    width: 2,
                ),
              ),
              child: Icon(
                Icons.account_balance_wallet_rounded,
                color: Colors.black,
                size: 80,
              ),
            ),

            SizedBox(height: 20),

            Text(
              'Defina o limite por categoria',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black,
              ),
            ),

            _buildDropdownCategoria(categorias),
            _buildValorField(),

            ElevatedButton(
              onPressed: () {
                if (categoriaSelecionada != null && txtValor.text.isNotEmpty) {
                  final valor = double.tryParse(txtValor.text.replaceAll(',', '.'));
                  if (valor != null && valor > 0) {
                    ctrl.definirOrcamento(categoriaSelecionada!, valor);
                    txtValor.clear();
                    setState(() {});
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 0, 180, 25),
                foregroundColor: Colors.grey.shade900,
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              child: Text('Salvar Orçamento'),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: ctrl.orcamentosPorCategoria.keys.map((categoria) {
                  final limite = ctrl.getLimite(categoria);
                  final gasto = ctrl.getGasto(categoria);
                  final saldo = ctrl.getSaldo(categoria);
                  final estourado = ctrl.estourouOrcamento(categoria);

                  return Card(
                    color: estourado ? Colors.red.shade100 : Colors.green.shade100,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: Icon(
                        estourado ? Icons.warning_amber_rounded : Icons.check_circle_outline,
                        color: estourado ? Colors.red : Colors.green,
                      ),
                      title: Text(
                        categoria,
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black),
                      ),
                      subtitle: Text(
                        'Limite: R\$ ${limite.toStringAsFixed(2)}\nGasto: R\$ ${gasto.toStringAsFixed(2)}\nSaldo: R\$ ${saldo.toStringAsFixed(2)}',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownCategoria(List<String> categorias) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownButtonFormField<String>(
        initialValue: categoriaSelecionada,
        items: categorias
            .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
            .toList(),
        onChanged: (value) {
          categoriaSelecionada = value;
          setState(() {});
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey[200],
          labelText: 'Categoria',
          labelStyle: TextStyle(color: Colors.black),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black, width: 3),
          ),
        ),
      ),
    );
  }

  Widget _buildValorField() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: txtValor,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey[200],
          labelText: 'Valor do orçamento (R\$)',
          labelStyle: TextStyle(color: Colors.black),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black, width: 3),
          ),
        ),
        style: TextStyle(color: Colors.black),
      ),
    );
  }
}