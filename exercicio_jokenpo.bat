@echo off
title Atividade - Jokenpo
color 0b
chcp 65001 >nul 2>&1

:jogador
set /p nome_jogador=Digite o nome do jogador:
set /a empate=0
set /a vitoria=0
set /a derrota=0
cls

:sorteio_computador
cls
set /a resposta_computador= (%random% %%5) + 1

:conversao
if %resposta_computador% EQU 1 (set nome_computador= pedra)
if %resposta_computador% EQU 2 (set nome_computador= papel)
if %resposta_computador% EQU 3 (set nome_computador= tesoura)
if %resposta_computador% EQU 4 (set nome_computador= lagarto)
if %resposta_computador% EQU 5 (set nome_computador= spock)

:menu_principal
echo ★★★★★ Bem vindo %nome_jogador% ★★★★★
echo JOKENPO!
echo [J] Jogar
echo [E] Encerrar o jogo
echo [R] Regras
set /p resposta_menu= Qual sua escolha?

if /i %resposta_menu% EQU j (goto :jogo_principal)
if /i %resposta_menu% EQU e (exit) 
if /i %resposta_menu% EQU r (goto :regras_jogo) else (
    echo INVALIDO
)

:jogo_principal
echo [1] Pedra
echo [2] Papel
echo [3] Tesoura
echo [4] Lagarto
echo [5] Spock
set /p resposta_jogo= O que voce vai jogar?: 
if %resposta_jogo% EQU 1 (goto :escolha_pedra)
if %resposta_jogo% EQU 2 (goto :escolha_papel)
if %resposta_jogo% EQU 3 (goto :escolha_tesoura)
if %resposta_jogo% EQU 4 (goto :escolha_lagarto)
if %resposta_jogo% EQU 5 (goto :escolha_spock) else (
    echo INVALIDO
)

:escolha_pedra
if %resposta_computador% EQU 1 (goto :empate) 
if %resposta_computador% EQU 2 (goto :perdeu)
if %resposta_computador% EQU 3 (goto :ganhou)
if %resposta_computador% EQU 4 (goto :ganhou)
if %resposta_computador% EQU 5 (goto :perdeu) else (
    echo ** HOUVE UM ERRO, TENTE NOVAMENTE **
    pause
)

:escolha_papel
if %resposta_computador% EQU 1 (goto :ganhou) 
if %resposta_computador% EQU 2 (goto :empate)
if %resposta_computador% EQU 3 (goto :perdeu)
if %resposta_computador% EQU 4 (goto :perdeu)
if %resposta_computador% EQU 5 (goto :ganhou) else (
    echo ** HOUVE UM ERRO, TENTE NOVAMENTE **
    pause
)

:escolha_tesoura
if %resposta_computador% EQU 1 (goto :perdeu) 
if %resposta_computador% EQU 2 (goto :ganhou)
if %resposta_computador% EQU 3 (goto :empate)
if %resposta_computador% EQU 4 (goto :ganhou)
if %resposta_computador% EQU 5 (goto :perdeu) else (
    echo ** HOUVE UM ERRO, TENTE NOVAMENTE **
    pause
)

:escolha_lagarto
if %resposta_computador% EQU 1 (goto :perdeu) 
if %resposta_computador% EQU 2 (goto :ganhou)
if %resposta_computador% EQU 3 (goto :perdeu)
if %resposta_computador% EQU 4 (goto :empate)
if %resposta_computador% EQU 5 (goto :ganhou) else (
    echo ** HOUVE UM ERRO, TENTE NOVAMENTE **
    pause
)

:escolha_spock
if %resposta_computador% EQU 1 (goto :ganhou) 
if %resposta_computador% EQU 2 (goto :perdeu)
if %resposta_computador% EQU 3 (goto :ganhou)
if %resposta_computador% EQU 4 (goto :perdeu)
if %resposta_computador% EQU 5 (goto :empate) else (
    echo ** HOUVE UM ERRO, TENTE NOVAMENTE **
    pause
)

:perdeu
echo Que pena, voce perdeu!
echo O computador escolheu %nome_computador%
set /a derrota = %derrota% + 1
pause
cls
goto :placar

:empate
echo Que pena, voce empatou!
echo O computador escolheu %nome_computador%
set /a empate = %empate% + 1
pause 
cls
goto :placar

:ganhou
echo Parabens, voce ganhou! ★★★★★
echo O computador escolheu %nome_computador%
set /a vitoria = %vitoria% + 1
pause
cls
goto :placar

:placar
echo ★★★★★ PLACAR ATUAL ★★★★★
echo Empate = %empate%
echo Vitoria = %vitoria%
echo Derrota = %derrota%
set /p jogar=Deseja jogar novamente? [S/N]
if /i %jogar% EQU s (goto :sorteio_computador) else (exit)

:regras_jogo
cls
echo Pedra: 
echo    Empata com Pedra; Ganha de Tesoura e Lagarto; Perde de Papel e Spock;
echo Papel: 
echo    Empata com Papel; Ganha de Pedra e Spock; Perde de Tesoura e Lagarto;
echo Tesoura: 
echo    Empata com Tesoura; Ganha de Lagarto e Papel; Perde de Pedra e Spock;
echo Lagarto: 
echo    Empata com Lagarto; Ganha de Papel e Spock; Perde de Pedra e Tesoura;
echo Spock: 
echo    Empata com Spock; Ganha de Pedra e Tesouro; Perde de Lagarto e Papel;
pause
cls
goto :menu_principal








