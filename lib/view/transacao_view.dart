import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/transacao_controller.dart';

class TransacaoView extends StatefulWidget {
  const TransacaoView({super.key});

  @override
  State<TransacaoView> createState() => _TransacaoViewState();
}

class _TransacaoViewState extends State<TransacaoView> {
  final ctrl = GetIt.I.get<TransacaoController>();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Nova Transação',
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
        child: Form(
          key: _formKey,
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
                  Icons.attach_money_rounded,
                  color: Colors.black,
                  size: 80,
                ),
              ),

              SizedBox(height: 20),

              Text(
                'Campos com * são obrigatórios',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 15),

              _buildTextField(ctrl.txtDescricao, 'Descrição *', ctrl.validarDescricao),
              _buildTextField(ctrl.txtValor, 'Valor (R\$) *', ctrl.validarValor, TextInputType.number),

              _buildDropdownTipo(),
              _buildDropdownCategoria(),

              _buildDatePicker(),

              SizedBox(height: 25),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ctrl.cadastrarTransacao(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 180, 25),
                  foregroundColor: Colors.grey.shade900,
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                child: Text('Salvar Transação'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, String? Function(String) validator, [TextInputType? keyboardType]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey[200],
          labelText: label,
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
        validator: (value) {
          String? errorMessage = validator(value!);
          if (errorMessage != null) {
            return errorMessage;
          }
          return null;
        },
      ),
    );
  }

  Widget _buildDropdownTipo() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownButtonFormField<String>(
        initialValue: ctrl.tipoSelecionado,
        items: ['Receita', 'Despesa']
            .map((tipo) => DropdownMenuItem(value: tipo, child: Text(tipo)))
            .toList(),
        onChanged: (value) {
          ctrl.alterarTipo(value!);
          setState(() {});
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey[200],
          labelText: 'Tipo *',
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

  Widget _buildDropdownCategoria() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownButtonFormField<String>(
        initialValue: ctrl.categoriaSelecionada,
        items: ctrl.categoriasAtuais
            .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
            .toList(),
        onChanged: (value) {
          ctrl.selecionarCategoria(value!);
          setState(() {});
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey[200],
          labelText: 'Categoria *',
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
        validator: (value) {
          return ctrl.validarCategoria(value);
        },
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
            initialDate: DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
          );
          if (data != null) {
            ctrl.selecionarData(data);
            setState(() {});
          }
        },
        child: InputDecorator(
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[200],
            labelText: 'Data *',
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
                ctrl.dataSelecionada != null
                    ? '${ctrl.dataSelecionada!.day}/${ctrl.dataSelecionada!.month}/${ctrl.dataSelecionada!.year}'
                    : 'Selecione uma data',
                style: TextStyle(color: Colors.black),
              ),
              Icon(Icons.calendar_today, color: Colors.black),
            ],
          ),
        ),
      ),
    );
  }
}
