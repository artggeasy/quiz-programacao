import 'package:quiz_programacao/perguntas.dart';
import 'dart:io';


void main() {
  print("#################################");
  print("#           BEM VINDO           #");
  print("#          A O QUIZ DA          #");
  print("#          PROGAMAÇÃO           #");
  print("#################################");
  print("\nComo você se chama: ");
  String? nome = (stdin.readLineSync() ?? '').trim().toUpperCase();
  print(saudacoes(nome));
  for (var pergunta in perguntas){
    print("\n");
    print(pergunta['enunciado']);
    for (var alt in pergunta['alternativas'].entries) {
      print('${alt.key}) ${alt.value}');
    }
    print("\nDigite sua resposta $nome (A,B,C,D): ");
    String resp = (stdin.readLineSync() ?? '').trim().toUpperCase();
    print(compara_resp(resp, pergunta['correta'], pergunta['explicacao']));
  }
}
