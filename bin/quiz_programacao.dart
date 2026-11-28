import 'package:quiz_programacao/quiz_programacao.dart' as quiz_programacao;
import 'dart:io';


void main() {
  print("#################################");
  print("#           BEM VINDO           #");
  print("#          A O QUIZ DA          #");
  print("#          PROGAMAÇÃO           #");
  print("#################################");
  print("\nComo você se chama: ");
  String? nome = stdin.readLineSync();
  print("\nOlá $nome seja bem vindo(a)!");
}
