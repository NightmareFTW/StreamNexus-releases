# Instalar o StreamNexus no Mac

**Português** · [English](mac-install-en.md)

Para Mac com processador Apple (M1 ou mais recente). Há duas formas. Instalam a mesma app, e em nenhuma se desliga qualquer protecção do Mac.

| | Forma A: Terminal | Forma B: manual |
|---|---|---|
| O que fazes | Colas uma linha e respondes a duas perguntas | Arrastas a app e autorizas a primeira abertura |
| Aviso do Mac ao abrir | Não aparece | Aparece uma vez |

## Porque é que o Mac avisa?

A Apple só analisa as apps de quem paga uma assinatura anual de programador, e o StreamNexus não a tem. O aviso quer dizer **"a Apple não verificou esta app"**. Não quer dizer que tenha sido encontrado um vírus.

Ninguém te pode pedir confiança cega. Por isso, instala só a partir desta página oficial. A forma A confirma sozinha que o ficheiro é exactamente o que foi publicado aqui.

## Forma A: pelo Terminal

1. Carrega em **⌘ + Espaço**, escreve `Terminal` e carrega em Enter.
2. Copia esta linha, cola-a no Terminal e carrega em Enter:

   ```
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/NightmareFTW/StreamNexus-releases/main/install-mac.sh)"
   ```

3. O instalador explica o que vai fazer e pergunta antes de descarregar e antes de instalar. Responde `s` e Enter para aceitar. Qualquer outra resposta cancela.

Se o Mac mostrar um aviso sobre colar texto no Terminal, é normal: aparece a quem raramente usa o Terminal, seja qual for o comando.

**O que o instalador faz:** descarrega a versão mais recente do GitHub, confirma-a pela impressão digital (SHA-256), copia-a para Aplicações, apaga os ficheiros temporários e abre a app.

**O que não faz:** não desliga protecções, não pede a tua palavra-passe, não usa permissões de administrador e não mexe nas tuas outras apps nem nos teus ficheiros. Podes [ler o instalador](../install-mac.sh) antes de o correr.

> Nunca coles no Terminal comandos de sites ou pessoas em quem não confias, mesmo que se pareçam com este.

## Forma B: manual

**1.** Na [página das versões](https://github.com/NightmareFTW/StreamNexus-releases/releases), descarrega o `StreamNexus-<versão>-arm64.dmg` mais recente. Abre-o e arrasta o StreamNexus para a pasta Aplicações (Applications).

![Arrastar o StreamNexus para Aplicações](../screenshots/mac-1-dmg.png)

**2.** Abre o StreamNexus em Aplicações. Aparece este aviso: carrega em **OK**. Não carregues no botão azul, que manda a app para o Lixo.

![Aviso: ficheiro StreamNexus não aberto](../screenshots/mac-2-aviso.png)

**3.** Abre **Definições do Sistema → Privacidade e segurança** e desce até **Segurança**. Ao lado de "StreamNexus foi bloqueado", carrega em **Abrir**.

![Privacidade e segurança, com o botão Abrir](../screenshots/mac-3-definicoes.png)

**4.** Na pergunta, carrega outra vez em **Abrir** (o botão do meio). O Mac pode pedir a tua palavra-passe ou o Touch ID: esse pedido é do próprio macOS.

![Confirmação, com o botão Abrir no meio](../screenshots/mac-4-confirmar.png)

Só é preciso uma vez, e só fica autorizado o StreamNexus. As outras apps continuam a ser verificadas como antes.

## Se algo falhar

- **Carreguei em "Mover para o Lixo":** não se perdeu nada. Arrasta outra vez o StreamNexus para Aplicações.
- **Não aparece o botão "Abrir" nas Definições:** tenta abrir o StreamNexus primeiro. O botão só aparece depois do aviso e desaparece passado algum tempo.
- **"Está danificada e não pode ser aberta":** apaga essa cópia e usa a forma A, que confirma se o ficheiro veio inteiro.
- **Mac com processador Intel:** não é suportado.
