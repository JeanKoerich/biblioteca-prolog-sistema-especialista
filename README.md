# Sistema Especialista de Biblioteca (Prolog)

Disciplina: **Linguagem de Programacao e Paradigmas**  
Professor: **Ademar Perfoll Junior**  
Desenvolvido por: **Jean Koerich (@JeanKoerich)**  
Curso: **Sistemas de Informacao**

## Objetivo
Este projeto e um sistema especialista simples em Prolog (SWI-Prolog) que simula o controle de emprestimos e devolucoes de uma mini-biblioteca com 5 livros fixos.

Ele permite:
- Registrar um **emprestimo (alugar)** de um livro para uma pessoa;
- Registrar a **devolucao** do livro;
- Calcular **multa** no momento da devolucao, caso tenha passado do prazo.

O sistema mantem fatos dinamicos em memoria durante a execucao (quem esta com qual livro), explica a decisao tomada e imprime o resultado final.

## Regras de Negocio

- Existem 5 livros cadastrados (IDs 1 a 5).
- So e possivel alugar um livro que esta disponivel (nao emprestado).
- Quando um livro e alugado, ele fica marcado como `emprestado/3`.
- Prazo padrao de devolucao: **7 dias**.
- Multa: **R$ 1,50 por dia de atraso**.
- Se devolver dentro do prazo ou antes ? multa = 0.
- Na devolucao, o usuario informa ha quantos dias ficou com o livro.
- Se tentar devolver um livro que nao esta emprestado pra aquela pessoa, o sistema avisa e nao finaliza.

## Estrutura de Pastas

```text
biblioteca_prolog/
  src/
    main.pl        % menu principal / fluxo
    kb.pl          % fatos fixos + fatos dinamicos
    rules.pl       % regras (meta/1 e calculo de multa)
    ui.pl          % interface (perguntas e assert das respostas)
    explain.pl     % explicacao do raciocinio / trilha das regras
  README.md
"# biblioteca-prolog-sistema-especialista" 
