/* rules.pl
   Regras de negócio e inferência principal (meta/1)
   Este arquivo define como o sistema decide o resultado da ação:
   - alugar livro
   - devolver livro e calcular multa
*/

:- dynamic obs/1.
:- dynamic emprestado/3.

% meta/1 é a "resposta final" do sistema especialista.
% Ela tenta construir uma estrutura com status/multa/etc.
% meta(Resultado).
%
% Resultado pode ter formatos diferentes:
%   aluguel_ok(...)
%   aluguel_negado(...)
%   devolucao_ok(...)
%   devolucao_erro(...)
%
% Isso facilita depois explicar/1.

meta(Resultado) :-
    obs(acao(alugar)),
    regra_alugar(Resultado), !.

meta(Resultado) :-
    obs(acao(devolver)),
    regra_devolver(Resultado), !.

/* ==========================
   Regra para ALUGAR
   ========================== */

regra_alugar(aluguel_ok{
    livro:       IdLivro,
    titulo:      Titulo,
    usuario:     Usuario,
    status:      "emprestado_com_sucesso"
}) :-
    obs(livro(IdLivro)),
    obs(usuario(Usuario)),
    livro(IdLivro, Titulo),
    livro_disponivel(IdLivro).  % só dá certo se não está emprestado

regra_alugar(aluguel_negado{
    livro:       IdLivro,
    titulo:      Titulo,
    status:      "livro_indisponivel",
    atualmente_com: UsuarioExistente
}) :-
    obs(livro(IdLivro)),
    livro(IdLivro, Titulo),
    emprestado(IdLivro, UsuarioExistente, _).  % já está emprestado

/* ==========================
   Regra para DEVOLVER
   ========================== */

regra_devolver(devolucao_ok{
    livro:        IdLivro,
    titulo:       Titulo,
    usuario:      Usuario,
    dias_total:   Dias,
    atraso:       Atraso,
    multa:       MultaCalculada,
    status:      "devolvido"
}) :-
    obs(livro(IdLivro)),
    obs(usuario(Usuario)),
    obs(dias_total(Dias)),
    livro(IdLivro, Titulo),
    emprestado(IdLivro, Usuario, _),             % só pode devolver se esse usuário tem o livro
    prazo_padrao(Prazo),
    multa_dia(MultaDia),
    calcular_atraso_e_multa(Dias, Prazo, MultaDia, Atraso, MultaCalculada).

% caso tentar devolver um livro que não está emprestado, ou emprestado pra outra pessoa
regra_devolver(devolucao_erro{
    livro:      IdLivro,
    status:     "nao_consta_emprestado_para_esse_usuario"
}) :-
    obs(livro(IdLivro)),
    obs(usuario(Usuario)),
    (
       % livro não está emprestado
       livro_disponivel(IdLivro)
    ;
       % está emprestado mas para outra pessoa
       emprestado(IdLivro, OutroUsuario, _),
       Usuario \= OutroUsuario
    ).

/* ==========================
   Cálculo de atraso e multa
   ========================== */

calcular_atraso_e_multa(DiasTotal, Prazo, MultaDia, Atraso, MultaFinal) :-
    % Atraso é dias_total - prazo, mas nunca negativo
    Tmp is DiasTotal - Prazo,
    (Tmp > 0 -> Atraso = Tmp ; Atraso = 0),
    Multa is Atraso * MultaDia,
    % arredonda com duas casas
    MultaFinal is round(Multa * 100) / 100.
