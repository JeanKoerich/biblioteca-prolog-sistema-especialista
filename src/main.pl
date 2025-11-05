/* main.pl
   Ponto de entrada do sistema especialista de Biblioteca em Prolog.
   Ele:
   - mostra banner com o nome e @ do desenvolvedor
   - exibe menu
   - chama coleta de dados
   - executa meta/1 (inferência)
   - explica o raciocínio
   - aplica efeitos (assert/retract) na base dinâmica
   - repete até o usuário sair
*/

:- ['kb.pl', 'rules.pl', 'ui.pl', 'explain.pl'].

start :-
    banner,
    menu.

banner :-
    format("~n=== Sistema Especialista - Biblioteca ===~n"),
    format("Disciplina: Linguagem de Programacao e Paradigmas~n"),
    format("Prof.: Ademar Perfoll Junior~n"),
    format("Desenvolvido por: Jean Koerich (@JeanKoerich)~n~n").

menu :-
    format("1) Registrar operacao (alugar/devolver livro)~n"),
    format("2) Listar livros alugados~n"),
    format("3) Sair~n>"),
    read(Opt),
    ( Opt = 1 ->
        run_case, menu
    ; Opt = 2 ->
        listar_emprestimos_atual, menu
    ; Opt = 3->
        format("Saindo...~n")
    ; format("Opcao invalida.~n"), menu ).

run_case :-
    coletar_observacoes,
    (
        meta(Result) ->
            explicar(Result),
            format("~nRESULTADO SISTEMA: ~w~n", [Result]),
            aplicar_efeitos(Result)
        ;
            format("~nNao foi possivel concluir a operacao.~n")
    ),
    cleanup.

cleanup :-
    % limpa apenas as observações temporárias do caso
    retractall(obs(_)).

listar_emprestimos_atual :-
    format("~n=== Livros atualmente emprestados ===~n", []),
    (
        emprestado(IdLivro, Usuario, DiaSaida),
        livro(IdLivro, Titulo),
        format("- Livro ~w (~w) -> com ~w desde o dia ~w~n",
               [IdLivro, Titulo, Usuario, DiaSaida]),
        fail
    ;
        true
    ),
    (
        \+ emprestado(_,_,_) ->
            format("Nenhum livro emprestado no momento.~n", [])
    ;
        true
    ),
    format("======================================~n~n", []).
