import 'package:app_uesb_academico/models/aluno.dart';

void main() {
  final anoAtual = DateTime.now().year;

  print('1. Criação do objeto');
  final maria = Aluno(
    nome: 'Maria',
    id: 1234,
    anoLetivo: anoAtual,
    nota1: 8.0,
    nota2: 6.0,
  );
  print('   Nome: ${maria.nome} | Matrícula: ${maria.id} | Ano letivo: ${maria.ano}');
  print('   Nota 1: ${maria.nota1} | Nota 2: ${maria.nota2}');

  print('\n2. Consulta à média');
  print('   Média: ${maria.media.toStringAsFixed(1)}');

  print('\n3. Conversão do objeto para Map');
  final mapa = maria.toMap();
  print('   $mapa');

  print('\n4. Reconstrução do objeto a partir do Map');
  final copia = Aluno.fromMap(mapa);
  print('   Nome: ${copia.nome} | Matrícula: ${copia.id} | Ano letivo: ${copia.ano} | Média: ${copia.media.toStringAsFixed(1)}');
  print('   Mesmo conteúdo do original: ${copia.toMap().toString() == mapa.toString()}');

  print('\n5. Matrícula inválida (0)');
  try {
    Aluno(nome: 'Teste', id: 0, anoLetivo: anoAtual);
    print('   Objeto criado (não esperado)');
  } on ArgumentError catch (erro) {
    print('   Rejeitada: ${erro.message}');
  }

  print('\n6. Ano letivo fora do intervalo (2019 e ${anoAtual + 2})');
  for (final anoInvalido in [2019, anoAtual + 2]) {
    try {
      Aluno(nome: 'Teste', id: 1235, anoLetivo: anoInvalido);
      print('   $anoInvalido: objeto criado (não esperado)');
    } on ArgumentError catch (erro) {
      print('   $anoInvalido: rejeitado: ${erro.message}');
    }
  }
}
