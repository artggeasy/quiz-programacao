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
  int acertos = 0;
  print(saudacoes(nome));
  for (var pergunta in perguntas){
    print("\n");
    print(pergunta['enunciado']);
    for (var alt in pergunta['alternativas'].entries) {
      print('${alt.key}) ${alt.value}');
    }
    print("\nDigite sua resposta $nome (A,B,C,D): ");
    String resp = (stdin.readLineSync() ?? '').trim().toUpperCase();
    if(!pergunta['alternativas'].containsKey(resp)){print('Opção inválida! Tente de novo.');} 
      while(!pergunta['alternativas'].containsKey(resp)){
        resp = (stdin.readLineSync() ?? '').trim().toUpperCase();
        if (!pergunta['alternativas'].containsKey(resp)) {
          print('Opção inválida! Tente de novo.');
        }
      }
    if(compara_resp(nome, resp, pergunta['correta'], pergunta['explicacao'])){
      acertos++;
    }
  }
  print("$nome, voce acertou ${acertos}/4 questões e pontuou:${acertos*25} pontos");
}
