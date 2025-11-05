/* explain.pl
   Gera a trilha de explicação pro usuário:
   - Diz se o livro estava disponível ou não
   - Diz prazo, atraso, multa
   - Mostra por que escolheu esse status
*/

:- dynamic obs/1.
:- dynamic emprestado/3.

explicar(Result) :-
    obs(acao(Acao)),
    (   Acao == alugar    -> explicar_aluguel(Result)
    ;   Acao == devolver  -> explicar_devolucao(Result)
    ;   format("Acao desconhecida.~n")
    ).

explicar_aluguel(Result) :-
    get_dict(livro, Result, LivroId),
    get_dict(status, Result, Status),
    livro(LivroId, Titulo),

    format("~n[Explicacao do Sistema]~n", []),
    format("- Livro escolhido: ~w (~w)~n", [LivroId, Titulo]),

    ( Status == "emprestado_com_sucesso" ->
        get_dict(usuario, Result, Usuario),
        format("- O livro estava disponivel (nao havia emprestado/3).~n", []),
        format("- Emprestado agora para: ~w.~n", [Usuario]),
        format("- Resultado final: emprestado com sucesso.~n", [])
    ;
      Status == "livro_indisponivel" ->
        get_dict(atualmente_com, Result, U2),
        format("- Esse livro ja estava emprestado para ~w, entao nao pode alugar agora.~n", [U2]),
        format("- Resultado final: aluguel negado.~n", [])
    ;
      format("- Estado desconhecido.~n", [])
    ).

explicar_devolucao(Result) :-
    get_dict(status, Result, Status),
    get_dict(livro, Result, LivroId),
    livro(LivroId, Titulo),

    format("~n[Explicacao do Sistema]~n", []),
    format("- Livro devolvido: ~w (~w)~n", [LivroId, Titulo]),

    ( Status == "devolvido" ->
        get_dict(usuario, Result, Usuario),
        get_dict(dias_total, Result, Dias),
        prazo_padrao(Prazo),
        get_dict(atraso, Result, Atraso),
        get_dict(multa, Result, Multa),

        format("- Usuario: ~w manteve o livro por ~w dias.~n", [Usuario, Dias]),
        format("- Prazo padrao: ~w dias.~n", [Prazo]),
        format("- Atraso calculado: ~w dia(s).~n", [Atraso]),
        format("- Multa final: R$ ~w.~n", [Multa]),
        (Multa =:= 0 ->
            format("- Como nao houve atraso acima do prazo, multa = 0.~n", [])
        ;
            format("- Houve atraso, portanto multa > 0.~n", [])
        ),
        format("- Resultado final: devolucao registrada e multa informada.~n", [])
    ;
      Status == "nao_consta_emprestado_para_esse_usuario" ->
        get_dict(livro, Result, IdL),
        format("- Nao encontrei esse livro emprestado para esse usuario especificamente.~n", []),
        (emprestado(IdL, Outro, _) ->
            format("- Observacao: o livro esta com outra pessoa: ~w.~n", [Outro])
        ;
            format("- Observacao: o livro nem esta marcado como emprestado.~n", [])
        ),
        format("- Resultado final: devolucao rejeitada.~n", [])
    ;
      format("- Estado desconhecido.~n", [])
    ).
