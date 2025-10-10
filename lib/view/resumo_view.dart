import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/resumo_controller.dart';

class ResumoView extends StatefulWidget {
  const ResumoView({super.key});

  @override
  State<ResumoView> createState() => _ResumoViewState();
}

class _ResumoViewState extends State<ResumoView> {
  final ctrl = GetIt.I.get<ResumoController>();

  @override
  void initState() {
    super.initState();
    // Exemplo de dados simulados
    ctrl.carregarTransacoes([
      {
        'descricao': 'Salário',
        'valor': 3000.0,
        'data': DateTime.now(),
        'tipo': 'Receita',
        'categoria': 'Salário'
      },
      {
        'descricao': 'Mercado',
        'valor': 250.0,
        'data': DateTime.now(),
        'tipo': 'Despesa',
        'categoria': 'Alimentação'
      },
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Resumo Financeiro',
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
                Icons.bar_chart_rounded,
                color: Colors.black,
                size: 80,
              ),
            ),

            SizedBox(height: 20),

            Text(
              'Resumo por período',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black,
              ),
            ),

            _buildDropdownFiltro(),
            _buildDatePicker(),

            SizedBox(height: 20),

            _buildResumoCard('Receitas', ctrl.totalReceitas, Colors.green),
            _buildResumoCard('Despesas', ctrl.totalDespesas, Colors.red),
            _buildResumoCard('Saldo', ctrl.saldo, Colors.blueGrey),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownFiltro() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownButtonFormField<String>(
        initialValue: ctrl.filtroSelecionado,
        items: ['Dia', 'Semana', 'Mês', 'Ano']
            .map((filtro) => DropdownMenuItem(value: filtro, child: Text(filtro)))
            .toList(),
        onChanged: (value) {
          ctrl.alterarFiltro(value!);
          setState(() {});
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey[200],
          labelText: 'Filtrar por',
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

  Widget _buildDatePicker() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: InkWell(
        onTap: () async {
          final data = await showDatePicker(
            context: context,
            initialDate: ctrl.dataReferencia,
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
          );
          if (data != null) {
            ctrl.alterarDataReferencia(data);
            setState(() {});
          }
        },
        child: InputDecorator(
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[200],
            labelText: 'Data de referência',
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${ctrl.dataReferencia.day}/${ctrl.dataReferencia.month}/${ctrl.dataReferencia.year}',
                style: TextStyle(color: Colors.black),
              ),
              Icon(Icons.calendar_today, color: Colors.black),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResumoCard(String titulo, double valor, Color cor) {
    return Card(
      color: cor.withValues(),
      margin: EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(Icons.circle, color: cor),
        title: Text(
          titulo,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black),
        ),
        trailing: Text(
          'R\$ ${valor.toStringAsFixed(2)}',
          style: TextStyle(fontSize: 18, color: Colors.black),
        ),
      ),
    );
  }
}