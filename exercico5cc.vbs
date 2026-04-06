Option Explicit

' ============================================================
'  JOGO DE DITADO - VBScript + SAPI
' ============================================================

Dim oVoz
Set oVoz = CreateObject("SAPI.SpVoice")

' --- Lista de 20 palavras ---
Dim palavras(19)
palavras(0)  = "abacaxi"
palavras(1)  = "borboleta"
palavras(2)  = "computador"
palavras(3)  = "dinossauro"
palavras(4)  = "elefante"
palavras(5)  = "fotografia"
palavras(6)  = "girassol"
palavras(7)  = "horizonte"
palavras(8)  = "inteligencia"
palavras(9)  = "janela"
palavras(10) = "kilometro"
palavras(11) = "laranjeira"
palavras(12) = "montanha"
palavras(13) = "nuvem"
palavras(14) = "oceano"
palavras(15) = "palmeira"
palavras(16) = "quadrado"
palavras(17) = "relampago"
palavras(18) = "saudade"
palavras(19) = "tartaruga"

Dim jogarNovamente
jogarNovamente = True

Do While jogarNovamente
    Call IniciarJogo()
    Dim resp
    resp = InputBox("Deseja jogar novamente?" & vbCrLf & "Digite: sim ou nao", "Fim de Jogo")
    If LCase(Trim(resp)) = "sim" Then
        jogarNovamente = True
    Else
        jogarNovamente = False
    End If
Loop

MsgBox "Obrigado por jogar! Ate a proxima.", vbInformation, "Ate logo!"
Set oVoz = Nothing

' ============================================================
Sub IniciarJogo()
' ============================================================
    ' Escolher ordem
    Dim ordemEscolha
    ordemEscolha = InputBox("Escolha a ordem de execucao das palavras:" & vbCrLf & _
                            "[1] Ascendente (primeira -> ultima)" & vbCrLf & _
                            "[2] Descendente (ultima -> primeira)", "Ordem das Palavras")

    Dim inicio, fim, passo
    If ordemEscolha = "2" Then
        inicio = 19 : fim = 0 : passo = -1
    Else
        inicio = 0  : fim = 19 : passo = 1
    End If

    ' Variaveis de controle do jogo
    Dim acertos, erros
    acertos = 0
    erros   = 0

    Dim puloDiponivel   ' pode pular 1 palavra no jogo inteiro
    puloDiponivel = True

    Dim jogoEncerrado
    jogoEncerrado = False

    ' Loop das palavras
    Dim i
    i = inicio
    Do While Not jogoEncerrado

        Dim palavra
        palavra = palavras(i)

        ' Falar a palavra (primeira vez)
        oVoz.Speak palavra

        ' Controle de "ouvir novamente" - 1x por rodada
        Dim ouvirUsado
        ouvirUsado = False

        ' Loop de resposta para esta palavra
        Dim respondeu
        respondeu = False

        Do While Not respondeu

            Dim opcao
            opcao = InputBox("Palavra " & (acertos + 1) & " de 20" & vbCrLf & vbCrLf & _
                             "[1] Ouvir a palavra novamente" & vbCrLf & _
                             "[2] Pular esta palavra" & _
                             IIf(puloDiponivel, " (disponivel)", " (ja usado)") & vbCrLf & _
                             "[3] Digitar a resposta" & vbCrLf & vbCrLf & _
                             "Acertos: " & acertos & "  |  Erros: " & erros, _
                             "Jogo de Ditado")

            Select Case opcao

                Case "1"  ' Ouvir novamente
                    If ouvirUsado Then
                        MsgBox "Voce ja ouviu esta palavra novamente nesta rodada!", _
                               vbExclamation, "Aviso"
                    Else
                        oVoz.Speak palavra
                        ouvirUsado = True
                    End If

                Case "2"  ' Pular
                    If puloDiponivel Then
                        puloDiponivel = False
                        MsgBox "Palavra pulada! Voce nao tem mais pulos disponiveis.", _
                               vbInformation, "Palavra Pulada"
                        respondeu = True
                        ' palavra pulada nao conta como acerto nem erro
                    Else
                        MsgBox "Voce ja usou seu unico pulo neste jogo!", _
                               vbExclamation, "Sem pulos"
                    End If

                Case "3"  ' Digitar resposta
                    Dim digitado
                    digitado = InputBox("Digite a palavra que voce ouviu:", "Sua Resposta")
                    digitado = Trim(digitado)

                    If LCase(digitado) = LCase(palavra) Then
                        acertos = acertos + 1
                        MsgBox "CORRETO! A palavra era: " & palavra, vbInformation, "Acerto!"
                        respondeu = True
                    Else
                        erros = erros + 1
                        MsgBox "ERROU! A palavra era: " & palavra & vbCrLf & _
                               "Voce digitou: " & digitado & vbCrLf & vbCrLf & _
                               "Game Over!", vbCritical, "Erro!"
                        respondeu      = True
                        jogoEncerrado  = True
                    End If

                Case Else
                    ' InputBox cancelado ou entrada invalida - encerra
                    jogoEncerrado = True
                    respondeu     = True

            End Select

        Loop ' respondeu

        ' Verificar vitoria
        If acertos = 20 Then
            jogoEncerrado = True
        End If

        ' Avancar para proxima palavra (se nao encerrou)
        If Not jogoEncerrado Then
            i = i + passo
            If passo = 1 And i > fim Then
                jogoEncerrado = True
            ElseIf passo = -1 And i < fim Then
                jogoEncerrado = True
            End If
        End If

    Loop ' jogoEncerrado

    ' --- Placar final ---
    Dim resultado
    If acertos = 20 Then
        resultado = "PARABENS! Voce acertou todas as palavras!" & vbCrLf
    Else
        resultado = "Voce foi eliminado." & vbCrLf
    End If

    MsgBox resultado & vbCrLf & _
           "=== PLACAR FINAL ===" & vbCrLf & _
           "Acertos : " & acertos & vbCrLf & _
           "Erros   : " & erros, _
           vbInformation, "Resultado"

End Sub