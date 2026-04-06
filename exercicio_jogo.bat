@echo off
title Atividade - Descubra o numero
color 0b
chcp 65001 >nul 2>&1

:jogador_inicial
set /p nome_jogador=Digite o nome do jogador:
set /a pontuacao=0
cls

:menu_principal
cls
echo ★★★★★ BEM VINDO %nome_jogador% ★★★★★
echo ╔════════════════════════════════════════╗
echo ║                  MENU                  ║
echo ║              [J] Jogar                 ║
echo ║              [P] Pontuacao             ║
echo ║              [T] Trocar jogador        ║
echo ║              [S] Sair do jogo          ║
echo ╚════════════════════════════════════════╝
set /p resposta_menu= O que gostaria de fazer?: 
if /i %resposta_menu% EQU j (goto :reset_jogo)
if /i %resposta_menu% EQU p (goto :pontuacao)
if /i %resposta_menu% EQU t (goto :jogador_inicial)
if /i %resposta_menu% EQU s (exit) else (
    echo ------ RESPOSTA INVALIDA --------
    pause
    goto :menu_principal
)

:reset_jogo
set /a tentativa=5
set /a numero_sorteado= (%random% %%50) + 1
pause
cls
goto :palpite

::visualizacao do menu 
:palpite
cls
echo.
echo.
echo    ===================================
echo    =                                 =
echo    =  ADIVINHE O NUMERO DE 1 ATE 50  =
echo    =                                 =
echo    ===================================
echo.
echo.
echo JOGADOR: %nome_jogador%
if %tentativa% LSS 1 (goto :fim_jogo) 
echo TENTATIVAS: %tentativa%
echo.
echo.
set /p chute=Qual o numero secreto?: 

if %chute% LSS 1 (goto :numero_invalido)
if %chute% GTR 50 (goto :numero_invalido)
if "%chute%" LSS "%numero_sorteado%" (goto :menor)
if "%chute%" GTR "%numero_sorteado%" (goto :maior)
if "%chute%" EQU "%numero_sorteado%" (goto :igual) else (
    echo.
    echo -----------------
    echo ENTRADA INVALIDA!
    echo -----------------
    goto :palpite
)

:fim_jogo
cls
echo VOCE PERDEU! GAME OVER
echo O NUMERO SECRETO ERA %numero_sorteado%
set /p continuar_jogo=Gostaria de jogar novamente? [S/N]
if /i %continuar_jogo% EQU s (goto :reset_jogo) else (exit)

:maior
echo O numero sorteado e menor que %chute%
set /a tentativa = %tentativa% - 1
pause
goto :palpite

:menor
echo O numero sorteado e maior que %chute%
set /a tentativa = %tentativa% - 1
pause
goto :palpite

:igual
set /a pontuacao= %tentativa%
echo        ╔══════════════════════════════════════════════════╗
echo        ║                                                  ║
echo        ║   ★★★  PARABENS, %nome_jogador%!  ★★★         ║ 
echo        ║                                                  ║
echo        ║   Numero secreto: [ %numero_sorteado% ]          ║
echo        ║   Pontos ganhos : [ %pontuacao% ]                ║
echo        ║                                                  ║
echo        ╚══════════════════════════════════════════════════╝
echo %date%  %time%       %nome_jogador%          %numero_sorteado%    %pontuacao% >> lista_pontuacao.txt
set /p jogar_novamente=Deseja jogar novamente? [S/N]:
if /i %jogar_novamente% EQU s (goto :reset_jogo) else (goto :pontuacao)
pause

:numero_invalido
echo %chute% nao e valido, escolha um numero entre 1 e 50!
pause
goto :palpite

:pontuacao
cls
echo            ★★★ PONTUACAO DOS JOGADORES ★★★
echo ═══════════════════════════════════════════════════════════
echo DATA           HORA       JOGADOR               NRO  PONTOS
echo ═══════════════════════════════════════════════════════════
if exist lista_pontuacao.txt (
    type lista_pontuacao.txt
) else (
    echo Nenhum partida registrada ☻
)
echo.
pause
goto :menu_principal