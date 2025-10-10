import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

import 'controller/theme_controller.dart';
import 'controller/home_controller.dart';
import 'controller/cadastro_controller.dart';
import 'controller/esqueceu_controller.dart';
import 'controller/transacao_controller.dart';
import 'controller/resumo_controller.dart';
import 'controller/relatorio_controller.dart';
import 'controller/orcamento_controller.dart';
import 'controller/sobre_controller.dart';

import 'view/home_view.dart';
import 'view/menu_view.dart';
import 'view/cadastro_view.dart';
import 'view/esqueceu_view.dart';
import 'view/transacao_view.dart';
import 'view/resumo_view.dart';
import 'view/relatorio_view.dart';
import 'view/orcamento_view.dart';
import 'view/sobre_view.dart';

final g = GetIt.instance;

void setupLocator() {
  //Registrando os controladores no GetIt
  g.registerSingleton<ThemeController>(ThemeController());
  g.registerSingleton<MenuController>(MenuController());
  g.registerSingleton<HomeController>(HomeController());
  g.registerSingleton<CadastroController>(CadastroController());
  g.registerSingleton<EsqueceuController>(EsqueceuController());
  g.registerSingleton<TransacaoController>(TransacaoController());
  g.registerSingleton<ResumoController>(ResumoController());
  g.registerSingleton<RelatorioController>(RelatorioController());
  g.registerSingleton<OrcamentoController>(OrcamentoController());
  g.registerSingleton<SobreController>(SobreController());
}


void main() {
  setupLocator();

  runApp(
    ChangeNotifierProvider(
      create: (_) => g<ThemeController>(), // usando GetIt + Provider
      child: DevicePreview(
        enabled: true,
        builder: (context) => const MainApp(),
      ),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Navegação',
      theme: ThemeData( // Fazendo no main aplica para todas as telas, para não ter de refazer em todas as telas (configurado para vir texto/borda do campo em vermelho quando não preenchido)
        inputDecorationTheme: InputDecorationTheme(
          errorStyle: TextStyle(
            color: const Color.fromARGB(255, 245, 50, 50),
            fontSize: 14
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: const Color.fromARGB(255, 245, 50, 50)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: const Color.fromARGB(255, 245, 50, 50)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: const Color.fromARGB(255, 245, 50, 50)),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: const Color.fromARGB(255, 245, 50, 50), width: 3)
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: const Color.fromARGB(255, 245, 50, 50), width: 2)
          )
        )
      ),

      initialRoute: 'home',
      routes: {
        'home': (context) => const HomeView(),
        'cadastro': (context) => const CadastroView(),
        'esqueceu': (context) => const EsqueceuView(),
        'menu': (context) => const MenuView(),
        'transacao': (context) => const TransacaoView(),
        'resumo': (context) => const ResumoView(),
        'relatorio': (context) => const RelatorioView(),
        'orcamento': (context) => const OrcamentoView(),
        'sobre': (context) => SobreView()
      },
    );
  }
}
