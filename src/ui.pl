/* ui.pl
   Interação com o usuário.
*/

:- dynamic obs/1.
:- dynamic emprestado/3.

coletar_observacoes :-
    limpar_obs,
    perguntar_acao,
    perguntar_livro,
    perguntar_usuario,
    (acao_devolver -> perguntar_dias_total ; true).

perguntar_acao :-
    format("Voce quer (alugar/devolver)? "),
    read(Acao),
    assertz(obs(acao(Acao))).

perguntar_livro :-
    format("~nLivros disponiveis no catalogo:~n", []),
    listar_livros,
    format("Informe o ID do livro que deseja (1..5): "),
    read(IdLivro),
    assertz(obs(livro(IdLivro))).

listar_livros :-
    livro(Id, Titulo),
    format("  ~w) ~w~n", [Id, Titulo]),
    fail.
listar_livros.

perguntar_usuario :-
    format("Informe o nome do usuario (entre aspas, ex: \"Jean\"): "),
    read(User),
    assertz(obs(usuario(User))).

perguntar_dias_total :-
    format("Quantos dias o usuario ficou com o livro ate devolver? "),
    read(Dias),
    assertz(obs(dias_total(Dias))).

acao_devolver :-
    obs(acao(A)),
    A == devolver.

limpar_obs :-
    retractall(obs(_)).

/* aplicar_efeitos/1 permanece igual */
aplicar_efeitos(Result) :-
    ( % caso aluguel_ok
      get_dict(status, Result, "emprestado_com_sucesso") ->
        get_dict(livro, Result, LivroId),
        get_dict(usuario, Result, Usuario),
        assertz(emprestado(LivroId, Usuario, 0))
    ; true
    ),
    ( % caso devolucao_ok
      get_dict(status, Result, "devolvido") ->
        get_dict(livro, Result, LivroId2),
        get_dict(usuario, Result, Usuario2),
        retract(emprestado(LivroId2, Usuario2, _))
    ; true
    ).
