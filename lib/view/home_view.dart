import 'package:flutter/material.dart';
import '../controller/home_controller.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final HomeController controller = HomeController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 70, 230, 50), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter
          ),
        ),
        padding: EdgeInsets.all(20),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 50),

                  Image.asset(
                    'assets/logo.png',
                    width: 250,
                    height: 250,
                    fit: BoxFit.contain,
                  ),

                  SizedBox(height: 50),

                  TextFormField(
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[200],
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
                    validator: (value) => controller.validarEmail(value!)
                  ),

                  SizedBox(height: 20),

                  TextFormField(
                    controller: controller.senhaController,
                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[200],
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.lock_rounded, color: Colors.black, size: 25),
                          SizedBox(width: 10),
                          Text('Senha', style: TextStyle(fontSize: 18, color: Colors.black))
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
                    validator: (value) => controller.validarSenha(value!)
                  ),

                  SizedBox(height: 30),

                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        controller.login(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 0, 180, 25),
                      foregroundColor: Colors.grey.shade900,
                      padding: EdgeInsets.symmetric(horizontal:40, vertical: 20),
                      textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                    ),
                    child: Text('Entrar'),
                  ),

                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Não possui uma conta?', style: TextStyle(fontSize: 16, color: Colors.black)),  

                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, 'cadastro'),
                        child: Text(
                          'Cadastrar-se',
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
                      
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Esqueceu a senha?', style: TextStyle(fontSize: 16, color: Colors.black)), 

                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, 'esqueceu'),
                        child: Text(
                          'Clique aqui',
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

                  SizedBox(height: 100),

                  TextButton(
                    onPressed: () => controller.abrirSobre(context),
                    child: Text(
                      'Sobre',
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.bold, 
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}