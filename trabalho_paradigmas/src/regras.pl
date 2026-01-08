% ==============================================================================
% CONFIGURAÇÃO DE INICIALIZAÇÃO (Para rodar automático no OnlineGDB)
% ==============================================================================
:- initialization(main, main).

% ==============================================================================
% 1. BASE DE CONHECIMENTO (FATOS)
% cliente(Nome, Idade, Renda, Score, ValorSolicitado).
% ==============================================================================
cliente(joao_silva, 25, 5000.0, 750, 15000.0).
cliente(pedro_menor, 17, 2000.0, 800, 1000.0).
cliente(carlos_excesso, 35, 3000.0, 650, 50000.0).

% ==============================================================================
% 2. REGRAS AUXILIARES
% ==============================================================================
maior_idade(Idade) :- Idade >= 18.

% Define Limite e Juros baseado no Score
% Score Alto (> 700): Limite 5x Renda, Juros 10%
condicoes_score(Score, Renda, Limite, TaxaJuros) :-
    Score >= 700, 
    Limite is Renda * 5, 
    TaxaJuros is 0.10.

% Score Médio (500-699): Limite 2x Renda, Juros 15%
condicoes_score(Score, Renda, Limite, TaxaJuros) :-
    Score >= 500, Score < 700, 
    Limite is Renda * 2, 
    TaxaJuros is 0.15.

% Score Baixo (< 500): Sem crédito
condicoes_score(Score, _, 0, 0) :-
    Score < 500.

% ==============================================================================
% 3. LÓGICA DE DECISÃO (CORE DO NEGÓCIO)
% ==============================================================================

% Caso 1: Reprovado por Idade
analise_credito(Nome, 'REPROVADO', 'Cliente menor de idade', 0, 0) :-
    cliente(Nome, Idade, _, _, _), 
    \+ maior_idade(Idade).

% Caso 2: Reprovado por Score Baixo
analise_credito(Nome, 'REPROVADO', 'Score insuficiente', 0, 0) :-
    cliente(Nome, Idade, _, Score, _), 
    maior_idade(Idade), 
    Score < 500.

% Caso 3: Reprovado por Valor Solicitado acima do Limite Calculado
analise_credito(Nome, 'REPROVADO', 'Valor excede limite', LimiteCalc, Juros) :-
    cliente(Nome, Idade, Renda, Score, Solicitado),
    maior_idade(Idade),
    condicoes_score(Score, Renda, LimiteCalc, Juros),
    LimiteCalc > 0, 
    Solicitado > LimiteCalc.

% Caso 4: APROVADO
analise_credito(Nome, 'APROVADO', 'Credito concedido', LimiteCalc, Juros) :-
    cliente(Nome, Idade, Renda, Score, Solicitado),
    maior_idade(Idade),
    condicoes_score(Score, Renda, LimiteCalc, Juros),
    Solicitado =< LimiteCalc.

% ==============================================================================
% 4. ROTINA DE EXECUÇÃO (MAIN)
% ==============================================================================
main :-
    write('--- RELATORIO PROLOG (LOGICO) ---'), nl,
    
    % O "forall" executa a ação para CADA cliente existente na base
    forall(
        cliente(Nome, _, _, _, _),
        (
            % Encontra a regra de analise que se aplica a este cliente
            analise_credito(Nome, Status, Msg, Limite, Juros),
            
            % Imprime formatado (sw = string, 2f = float com 2 casas)
            format('Cliente: ~w | Status: ~w (~w) | Limite: ~2f | Juros: ~2f~n', 
                   [Nome, Status, Msg, Limite, Juros])
        )
    ),
    halt. % Encerra o programa