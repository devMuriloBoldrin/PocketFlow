import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/cadastro_controller.dart';

class CadastroView extends StatefulWidget {
  const CadastroView({super.key});

  @override
  State<CadastroView> createState() => _CadastroViewState();
}

class _CadastroViewState extends State<CadastroView> {
  final ctrl = GetIt.I.get<CadastroController>();
  final _formKey = GlobalKey<FormState>();

  bool obscureSenha = true;
  bool obscureConfirmarSenha = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cadastro',
          style: TextStyle(
            decoration: TextDecoration.underline,
            fontWeight: FontWeight.bold,
            fontSize: 24, 
            color: Colors.black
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
            end: Alignment.bottomCenter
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
                  Icons.person_add_rounded,                
                  color: Colors.black,       
                  size: 45,
                ),
              ),

              SizedBox(height: 20),

              Text(
                'Campos com * são obrigatórios',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18, 
                  color: Colors.black
                ),
              ),

              _buildTextField(ctrl.txtNome, 'Nome Completo *', ctrl.validarNome),
              _buildTextField(ctrl.txtEmail, 'E-mail *', ctrl.validarEmail, TextInputType.emailAddress),
              _buildTextField(ctrl.txtTelefone, 'Telefone (com ddd) *', ctrl.validarTelefone, TextInputType.phone),
              _buildPasswordField(ctrl.txtSenha, 'Senha *', obscureSenha, () {
                setState(() {
                  obscureSenha = !obscureSenha;
                });
              }),
              _buildPasswordField(ctrl.txtConfirmarSenha, 'Confirmar Senha *', obscureConfirmarSenha, () {
                setState(() {
                  obscureConfirmarSenha = !obscureConfirmarSenha;
                });
              }),

              SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ctrl.cadastrar(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 180, 25),
                  foregroundColor: Colors.grey.shade900,
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                child: Text('Cadastrar'),
              ),

              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Já possui cadastro?', style: TextStyle(fontSize: 16, color: Colors.black)),  

                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, 'home'),
                    child: Text(
                      'Fazer login',
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.bold, 
                        fontSize: 16, 
                        color: Colors.black
                      ),
                    ),
                  ),
                ],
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
            borderSide: BorderSide(color: Colors.black, width: 3)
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

  Widget _buildPasswordField(TextEditingController controller, String label, bool obscureText, VoidCallback onToggle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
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
            borderSide: BorderSide(color: Colors.black, width: 3)
          ),
          suffixIcon: IconButton(
            icon: Icon(
              obscureText ? Icons.visibility_off : Icons.visibility,
              color: Colors.black,
            ),
            onPressed: onToggle,
          ),
        ),
        style: TextStyle(color: Colors.black),
        validator: (value) {
          String? errorMessage = ctrl.validarSenha(value!);
          if (errorMessage != null) {
            return errorMessage;
          }
          return null;
        },
      ),
    );
  }
}