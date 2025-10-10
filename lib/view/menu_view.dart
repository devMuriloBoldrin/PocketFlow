import 'package:flutter/material.dart';
import '../controller/menu_controller.dart' as menu;

class MenuView extends StatefulWidget {
  const MenuView({super.key});

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  final menu.MenuController controller = menu.MenuController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Menu',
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
        padding: const EdgeInsets.all(30.0),
        child: Center(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.6, // Ajuste conforme necessário
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 45,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
                _buildGridItem(context, 'Transação', Icons.add, 'transacao'),
                _buildGridItem(context, 'Resumo', Icons.pie_chart, 'resumo'),
                _buildGridItem(context, 'Relatório', Icons.receipt_long, 'relatorio'),
                _buildGridItem(context, 'Orçamento', Icons.request_quote, 'orcamento'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Função para construir os itens do grid
  Widget _buildGridItem(BuildContext context, String titulo, IconData icone, String rota) {
    return GestureDetector(
      onTap: () => controller.navegarPara(context, rota),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 232, 232, 232), Color.fromARGB(255, 33, 112, 2)], 
            begin: Alignment.center,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.black,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icone, size: 50, color: Colors.black),
            SizedBox(height: 10),
            Text(
              titulo,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.black,
              ),
            ),
          ],
        ),
      )
    );
  }
}