'Desenvolva um programa que entre com um número inteiro qualquer, e imprima números antecessor e sucessor.

dim numero, numero_anterior, numero_sucessor

numero = cint(inputbox("Digite o numero que deseja: "))

numero_anterior = numero - 1
numero_sucessor = numero + 1

msgbox("Numero antecessor: " &numero_anterior&"" + vbnewline &_
        "Numero sucessor: " &numero_sucessor&""), vbinformation + vbokonly, "CALCULO"