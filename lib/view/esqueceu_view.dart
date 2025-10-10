import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/esqueceu_controller.dart';

class EsqueceuView extends StatefulWidget {
  const EsqueceuView({super.key});

  @override
  State<EsqueceuView> createState() => _EsqueceuViewState();
}

class _EsqueceuViewState extends State<EsqueceuView> {
  final ctrl = GetIt.I.get<EsqueceuController>();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Recuperar Senha',
          style: TextStyle(
            decoration: TextDecoration.underline,
            fontWeight: FontWeight.bold,
            fontSize: 24, 
            color: Colors.black
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 70, 230, 50),
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 70, 230, 50), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter
          ),
        ),
        padding: EdgeInsets.all(30),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(12), 
                decoration: BoxDecoration(
                  color: Colors.grey[200], 
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                    color: Colors.black,
                    width: 2,
                  ), 
                ),
                child: Icon(
                  Icons.email_rounded,                
                  color: Colors.black,       
                  size: 100,
                ),
              ),

              SizedBox(height: 50),

              Text(
                'Esqueceu sua senha?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22, 
                  color: Colors.black
                ),
              ),

              SizedBox(height: 20),

              Text(
                'Nos informe o E-mail cadastrado para recuperar sua senha.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20, 
                  color: Colors.black
                ),
              ),

              SizedBox(height: 20),

              _buildTextField(ctrl.txtEmail, 'E-mail', ctrl.validarEmail, TextInputType.emailAddress), 

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ctrl.enviarRecuperacao(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 180, 25),
                  foregroundColor: Colors.grey.shade900,
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                child: Text('Recuperar Senha'),
              ),

              SizedBox(height: 20),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  'Voltar para login',
                  style: TextStyle(
                    fontWeight: FontWeight.bold, 
                    fontSize: 16, 
                    color: Colors.black
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, String? Function(String) validator, [TextInputType? keyboardType, bool obscureText = false]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey[100],
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.email_rounded, color: Colors.black, size: 25),
              SizedBox(width: 10),
              Text('E-mail', style: TextStyle(fontSize: 18, color: Colors.black),)
            ],
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black, width: 3)
          ),
        ),
        style: TextStyle(color: Colors.black),
        validator: (value) {
          String? errorMessage = validator(value!);
          return errorMessage; // Retorna erro, caso tenha
        },
      ),
    );
  }


}