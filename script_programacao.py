import pyautogui as py
import time as t

#Abrir as ferramentas que todo programador C# precisa para sobreviver

def abrir_links(link):
    py.write(link)
    py.press('enter')
    t.sleep(1.0)

def abrir_executaveis(exe):
    py.press('winleft')
    t.sleep(0.5)
    py.write(exe)
    t.sleep(1.0)
    py.press('enter')

abrir_executaveis('chrome')
t.sleep(2.0)
abrir_links('https://learn.microsoft.com/pt-br/dotnet/csharp/tour-of-csharp/')
py.hotkey('ctrl','t')
abrir_links('https://open.spotify.com/')
t.sleep(1.0)
abrir_executaveis('bloco de notas')
t.sleep(1.0)
abrir_executaveis('visual studio code')




