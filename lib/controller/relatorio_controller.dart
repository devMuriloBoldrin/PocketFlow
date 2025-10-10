import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RelatorioController extends ChangeNotifier {
  String filtroSelecionado = 'Mês'; // Dia, Semana, Mês, Ano
  DateTime dataReferencia = DateTime.now();

  List<Map<String, dynamic>> todasTransacoes = [];
  List<Map<String, dynamic>> transacoesFiltradas = [];

  void carregarTransacoes(List<Map<String, dynamic>> transacoes) {
    todasTransacoes = transacoes;
    aplicarFiltro();
  }

  void alterarFiltro(String novoFiltro) {
    filtroSelecionado = novoFiltro;
    aplicarFiltro();
    notifyListeners();
  }

  void alterarDataReferencia(DateTime novaData) {
    dataReferencia = novaData;
    aplicarFiltro();
    notifyListeners();
  }

  void aplicarFiltro() {
    transacoesFiltradas = todasTransacoes.where((transacao) {
      final data = transacao['data'] as DateTime;

      switch (filtroSelecionado) {
        case 'Dia':
          return data.day == dataReferencia.day &&
                 data.month == dataReferencia.month &&
                 data.year == dataReferencia.year;
        case 'Semana':
          final inicioSemana = dataReferencia.subtract(Duration(days: dataReferencia.weekday - 1));
          final fimSemana = inicioSemana.add(Duration(days: 6));
          return data.isAfter(inicioSemana.subtract(Duration(seconds: 1))) &&
                 data.isBefore(fimSemana.add(Duration(days: 1)));
        case 'Mês':
          return data.month == dataReferencia.month &&
                 data.year == dataReferencia.year;
        case 'Ano':
          return data.year == dataReferencia.year;
        default:
          return true;
      }
    }).toList();
  }

  String gerarTextoRelatorio() {
    final formatador = DateFormat('dd/MM/yyyy');
    final buffer = StringBuffer();

    buffer.writeln('Relatório de Transações - Filtro: $filtroSelecionado');
    buffer.writeln('Data de referência: ${formatador.format(dataReferencia)}');
    buffer.writeln('----------------------------------------');

    for (var transacao in transacoesFiltradas) {
      final tipo = transacao['tipo'];
      final descricao = transacao['descricao'];
      final valor = transacao['valor'];
      final data = formatador.format(transacao['data']);
      final categoria = transacao['categoria'];

      buffer.writeln('$data | $tipo | $categoria | $descricao | R\$ ${valor.toStringAsFixed(2)}');
    }

    buffer.writeln('----------------------------------------');
    buffer.writeln('Total de transações: ${transacoesFiltradas.length}');

    return buffer.toString();
  }

  // Aqui posteriormente tentar integrar com biblioteca de geração de PDF 
  Future<void> exportarRelatorioComoPDF() async {
    final texto = gerarTextoRelatorio();

    // Exemplo: gerar PDF com pacote 'pdf' 
    // final pdf = pw.Document();
    // pdf.addPage(pw.Page(build: (context) => pw.Text(texto)));
    // await Printing.layoutPdf(onLayout: (format) => pdf.save());

    // Por enquanto, apenas simulação
    debugPrint(texto);
  }
}
