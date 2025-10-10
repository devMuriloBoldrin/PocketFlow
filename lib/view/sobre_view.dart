import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../controller/sobre_controller.dart';

class SobreView extends StatelessWidget {
  SobreView({super.key});

  final ctrl = GetIt.I.get<SobreController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Sobre o PocketFlow', 
          style: TextStyle(
            decoration: TextDecoration.underline,
            fontWeight: FontWeight.bold,
            fontSize: 24, 
            color: Colors.black
          )
        ),
        backgroundColor: const Color.fromARGB(255, 70, 230, 50),
        iconTheme: IconThemeData(color: Colors.black)
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 70, 230, 50), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter
          ),
        ),
        padding: EdgeInsets.all(45),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10),

            Text(
              'Objetivos',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24, 
                color: Colors.black
              ),
            ),

            SizedBox(height: 25),

            Text(
              ctrl.objetivo,
              style: TextStyle(
                fontSize: 18, 
                color: Colors.black
              ),
            ),

            SizedBox(height: 25),

            Text(
              'Desenvolvido por',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22, 
                color: Colors.black
              ),
            ),

            SizedBox(height: 15),

            Text(
              "Murilo Corsi Boldrin",
              style: TextStyle(
                fontSize: 18, 
                color: Colors.black
              ),
            ),
          ],
        ),
      ),
    );
  }
}