import 'package:quiz_programacao/perguntas.dart';
import 'package:test/test.dart';

void main() {
  for (var pergunta in perguntas){
    print(pergunta['enunciado']);
    for (var alt in pergunta['alternativas'].entries) {
      print('${alt.key}) ${alt.value}');
    }
    //digitar resposta e comparar em seguida se errada dizer o motivo, caso contrario parabens!
    print("\n");
  }
}
