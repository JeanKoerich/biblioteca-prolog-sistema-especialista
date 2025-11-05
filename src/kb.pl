/* kb.pl
   Base de conhecimento da Biblioteca
   Autor: Jean Koerich (@JeanKoerich)
   Disciplina: Linguagem de Programação e Paradigmas
   Prof.: Ademar Perfoll Junior

   Aqui definimos:
   - quais livros existem no acervo
   - regras fixas de prazo e multa
   - fatos dinâmicos sobre empréstimos em andamento
*/

:- dynamic emprestado/3.
/*
   emprestado(LivroId, Usuario, DiaQueSaiu).
   Exemplo: emprestado(1, "Joao", 0).
   Interpretação: o livro 1 está com "Joao" desde o dia 0 (dia que alugou).
   Obs: a gente não está usando data real, só "quantos dias ficou com o livro"
   informado depois na devolução.
*/

:- dynamic obs/1.
/*
   obs/1 guarda as respostas temporárias do usuário na interação atual.
   Exemplo:
     obs(acao(alugar)).
     obs(livro(3)).
     obs(usuario("Maria")).
     obs(dias_total(10)).
   Isso é limpado depois de cada consulta.
*/

% Catálogo fixo da biblioteca
livro(1, "Engenharia de Software").
livro(2, "Arquitetura de Computadores").
livro(3, "Redes de Computadores").
livro(4, "Inteligencia Artificial").
livro(5, "Banco de Dados Relacional").

% Prazo padrão para todos os livros (em dias)
prazo_padrao(7).

% Multa em reais por dia de atraso
multa_dia(1.50).

/* Regras auxiliares de disponibilidade */

livro_disponivel(IdLivro) :-
    livro(IdLivro, _),
    \+ emprestado(IdLivro, _, _).

livro_indisponivel(IdLivro) :-
    emprestado(IdLivro, _, _).
