final List<Map<String, dynamic>> perguntas = [
  {
    'enunciado': '1. Qual comando cria um novo projeto Dart?',
    'alternativas': {'A': 'dart new','B': 'dart create','C': 'dart init','D': 'dart start',},
    'correta': 'B',
    'explicacao':'O comando certo é "dart create nome_do_projeto". Os outros não existem no Dart.',
  },
  {
    'enunciado': '2. Qual símbolo inicia um comentário de uma linha em Dart?',
    'alternativas': {'A': '#','B': '--','C': '//','D': '/*',},
    'correta': 'C',
    'explicacao':'Em Dart, // comenta uma linha. O # é de Python, o -- é de SQL, e o /* abre um comentário de várias linhas.',
  },
  {
    'enunciado': '3. Qual comando do Git envia seus commits para o GitHub?',
    'alternativas': {'A': 'git save','B': 'git send','C': 'git upload','D': 'git push',},
    'correta': 'D',
    'explicacao':'O git push envia os commits do seu computador para o repositório remoto. Os outros comandos não existem no Git.',
  },
  {
    'enunciado': '4. Qual estrutura é usada para repetir um bloco de código?',
    'alternativas': {'A': 'for','B': 'if','C': 'switch','D': 'return',},
    'correta': 'A',
    'explicacao':'O for repete um bloco várias vezes. O if e o switch escolhem caminhos, e o return devolve um valor de uma função.',
  },
];

bool compara_resp(String nome, String resp, String letra, String explicacao){
  if(resp == letra){
    print("Parabéns $nome você acertou!");
    return true;
  }else{
    print("Errou $nome, $explicacao");
    return false;
  }
}

String saudacoes(String nome){
  return "\nOla $nome, seja bem vindo(a), esse é o Quiz da Programação!\nBoa sorte.....S2";
}