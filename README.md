# Quiz da Programação

Projeto: Quiz da Programação

Integrante: Arthur da Silva Araújo (fiz sozinho, então não tem dupla)

Trilha: Programação para Dispositivos moveis

## Sobre o quiz

Esse projeto é um jogo de perguntas e respostas que roda no terminal, feito em Dart. O tema que escolhi foi programação, com perguntas sobre Dart e Git. Escolhi esse tema porque é o assunto que eu estou estudando agora, então ficou mais fácil pensar nas perguntas e conferir se as respostas estavam certas.

Quando o jogo começa, ele mostra uma tela de boas-vindas e pergunta meu nome. Depois ele passa por cada pergunta, mostra as quatro alternativas (A, B, C e D) e espera a resposta. Se eu acerto, ele me parabeniza. Se eu erro, ele mostra uma explicação do porquê estava errado. No final ele mostra quantas perguntas eu acertei e quantos pontos fiz, sendo 25 pontos por acerto.

Um exemplo de pergunta que está no jogo:

Qual símbolo inicia um comentário de uma linha em Dart?

A) #

B) --

C) //

D) /*

A resposta certa é a C. Na explicação o jogo diz que o // comenta uma linha, que o # é de Python, que o -- é de SQL e que o /* abre um comentário de várias linhas.

## Como o projeto está organizado

Criei o projeto com o comando dart create e mantive a estrutura que o Dart gera. O código principal fica em bin/quiz_programacao.dart, com o main, o for e a leitura das respostas. Na pasta lib ficou o arquivo perguntas.dart, que guarda a lista de perguntas e as funções que verificam a resposta e mostram a saudação. Na pasta test deixei um teste simples que confere a quantidade de perguntas da lista.

## Minha trajetória, etapa por etapa

Fui montando o quiz aos poucos e fazendo um commit a cada etapa, em vez de deixar tudo para o final. Foram mais ou menos seis etapas.

Na primeira etapa criei o projeto com dart create, rodei o dart run para ver o Hello World funcionando, criei o repositório no GitHub e fiz o primeiro commit mandando tudo com git push. Foi a hora de aprender direito o fluxo do Git, com git init, git add, git commit e git push.

Na segunda etapa fiz a tela de boas-vindas e a leitura do nome do jogador. Aqui eu tive que aprender o stdin.readLineSync(), que o professor não ensinou. Ele serve para ler o que a pessoa digita no teclado e fica esperando até apertar Enter. Para usar, precisei importar o dart:io. Também aprendi que ele devolve String? (um texto que pode ser nulo) e que dá para resolver isso com o operador ??, trocando o nulo por um texto vazio.

Na terceira etapa montei a lista de perguntas. Primeiro eu pensei em usar uma lista de listas, mas depois vi que dava para usar Map, que é tipo um dicionário com chave e valor. Com o Map eu consigo acessar as coisas pelo nome, como pergunta['enunciado'] e pergunta['correta'], em vez de decorar a posição de cada item. Cada pergunta é um Map com o enunciado, as alternativas (que são outro Map, com a letra como chave), a letra correta e a explicação. Todas essas perguntas ficam dentro de uma lista, e isso atende o que o trabalho pedia, que era não programar cada pergunta separadamente.

Na quarta etapa fiz o for que percorre a lista e mostra uma pergunta por vez. Para mostrar as alternativas eu aprendi o .entries, que transforma o Map em uma sequência de pares, e cada par tem o .key (a letra) e o .value (o texto da alternativa). Sem o .entries o for não consegue percorrer um Map.

Na quinta etapa fiz a validação da resposta. Usei o toUpperCase() para aceitar letra maiúscula ou minúscula, o trim() para tirar espaços e um while que repete a leitura enquanto a resposta não for uma das letras das alternativas. Para checar isso usei o containsKey(), que pergunta ao Map se aquela chave existe. Assim, se eu digito uma letra inválida ou só aperto Enter, o jogo avisa e pede de novo em vez de contar como erro.

Na sexta etapa organizei as funções e a pontuação. A função compara_resp mostra a mensagem de acerto ou de erro e devolve true ou false. Quem soma os pontos é o main, com a variável acertos, porque um número passado para uma função vai como cópia e não dá para somar lá dentro. No final o jogo mostra os acertos e os pontos.

## Problemas que apareceram no caminho

Salvei o arquivo das perguntas com o nome errado dentro da lib e só percebi depois do commit. Resolvi renomeando com git mv e fazendo um novo commit, sem precisar desfazer nada. Também deu erro quando tentei usar toUpperCase() direto no resultado do readLineSync, por causa do String? que pode ser nulo, e corrigi com o ?? antes. Outro erro foi usar o import com "as perguntas", que fazia o nome perguntas virar o apelido da biblioteca e não a lista, então tirei o as.

## Como usei IA

Usei IA (o Claude) como professor e como apoio durante o projeto, mas escrevi e montei o código eu mesmo, testando e ajustando. A IA me ajudou a entender conceitos que eu não tinha visto em aula: o stdin.readLineSync(), o String? e o operador ??, o toUpperCase() e o trim(), o Map dentro de uma lista e como acessar os valores, o .entries, o containsKey() e por que a função devolve bool para eu conseguir contar os acertos. Ela também me guiou no passo a passo dos commits e do Git.

As perguntas e as explicações foram sugeridas pela IA, e eu escolhi quais usar, numerei e adaptei no meu arquivo. O que eu adaptei: o formato do Map, as mensagens do jogo, a tela de boas-vindas, a saudação e a conta dos pontos.

Para verificar o resultado eu rodei o jogo várias vezes com o dart run e testei digitando letra minúscula, letra inválida, só Enter e resposta com espaços, e rodei o dart test para conferir a lista de perguntas. Também li as respostas certas de cada pergunta para ter certeza de que o gabarito estava correto.
