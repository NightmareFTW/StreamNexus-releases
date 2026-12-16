# StreamNexus — guia de instalação e primeiros passos

A StreamNexus junta filmes, séries, TV, música e livros numa só app para Windows e Mac (Apple Silicon). Muita coisa funciona logo, sem contas nem configurações. As contas de outros serviços servem só para acrescentar mais conteúdo.

## 1. Instalar

1. Abre a [última versão](https://github.com/NightmareFTW/StreamNexus-releases/releases/latest). Em baixo, em **Assets**, carrega em `StreamNexus-Setup-….exe` para o descarregar e abre-o.
2. Pode aparecer o aviso **"O Windows protegeu o seu PC"**, porque o instalador ainda não tem assinatura digital. Carrega em **Mais informações** e depois em **Executar mesmo assim**.
3. Segue o instalador e abre a StreamNexus.

**No Mac:** segue o [guia de instalação no Mac, com imagens](mac-install-pt.md).

## 2. Primeiro arranque

- **Conta (opcional):** escolhe **Entrar** ou **Criar conta** se quiseres os perfis da casa (histórico, lista e preferências) e os serviços que ligaste (Real-Debrid, chaves, addons…) em mais do que um computador: noutro PC, entras e fica tudo igual. As ligações vão cifradas com a tua palavra-passe. Em **Definições → Conta** podes também guardar, se quiseres, o email e a palavra-passe dos serviços de streaming, para entrares neles com um clique. Se só queres ver alguma coisa, escolhe **Entrar como convidado**: entras logo, sem conta nem código de convite, mas nada fica guardado (o histórico e a lista apagam-se ao sair). Podes criar conta mais tarde em **Definições → Conta**. Se já usavas perfis neste computador sem conta, aparece também **Usar os perfis guardados neste PC**.
- **Falar com o administrador:** com a conta iniciada, em **Definições → Contacto** podes enviar uma mensagem a quem gere a StreamNexus e ver as respostas.
- **Código de convite (opcional):** se alguém te deu um código que começa por `SN1.` e um PIN, cola-os no ecrã **"Vamos ligar a StreamNexus"**. As ligações dessa pessoa ficam configuradas de uma vez. Se não tens código, carrega em **Configurar mais tarde**.
- **Perfis:** no ecrã **"Quem está a ver?"** cria o teu perfil, com nome e avatar. Cada pessoa tem o seu histórico, a sua lista e as suas preferências. Também há perfis para crianças.

## 3. O que funciona logo, sem contas

| Onde | O que tens |
|---|---|
| **Início** | Calendário de estreias, sugestões e o widget de música |
| **Filmes e Séries** | Catálogo completo, trailers e onde ver em Portugal |
| **TV** | Canais em directo por país, com guia de programação em cerca de 70 países ("A dar agora", grelha e lembretes); nos canais da RTP, "Rever na RTP Play" |
| **Música** | Pesquisa, álbuns, as tuas playlists e "Músicas de que gostas". Sem conta, só tocam as faixas gratuitas, quando existem; as outras precisam do Spotify Premium |
| **Livros** | Descoberta de livros, a tua estante de leitura e livros gratuitos e legais (Internet Archive, Open Library, Project Gutenberg, Standard Ebooks, Wikisource, HathiTrust, LibriVox). O botão **Ler agora** abre o livro na app, com **ler em voz alta**. Em **Livros → Audiolivros**, audiolivros gratuitos da LibriVox, que retomam onde ficaste |
| **Legendas** | Legendas em português de Portugal primeiro, sem conta. A app ouve o áudio e acerta sozinha as legendas desfasadas; se precisares, o painel tem **Ajustar a sincronização à mão** |
| **Addons** | O **Torrentio** e o **PlavioHD** já vêm instalados: as ligações de vídeo aparecem na ficha de cada filme ou série. O PlavioHD dá ligações directas, sem conta; o Torrentio dá torrents, que tocam com o Real-Debrid ou no leitor P2P. Se não os quiseres, remove-os na página **Addons** |
| **Definições → Geral** | A **língua da app** (português, inglês, espanhol, francês ou alemão), o **tamanho da interface**, o **modo sofá** (para andar pela app com as setas do teclado ou do comando) e a opção de desligar as decorações das épocas festivas (Natal, Passagem de Ano, Carnaval, Páscoa, Santos Populares, Halloween…) |
| **Workshop** (página **Addons**) | O aspecto da app, por perfil: onde fica o menu, como se mostram os catálogos, cores claras, escuras ou de alto contraste, e estilos prontos. Passa o rato por uma opção para a veres antes de escolher |

## 4. Para ter mais (opcional)

Junta só o que te interessa, em **Definições**:

- **Serviços de streaming que já pagas** (Netflix, HBO Max, Disney+, Prime Video…): em **Definições → Streaming**, escolhe o serviço, carrega em **Abrir / iniciar sessão**, entra com a tua conta e fecha a janela; a sessão fica guardada. Depois, o **Ver agora** da ficha de cada título abre o filme ou o episódio directamente nesse serviço e põe-no a dar, com um ecrã de carregamento com a capa e a sinopse. Se o serviço perguntar "Quem está a ver?", escolhe o teu perfil uma vez: a app lembra-se e, da vez seguinte, escolhe-o sozinha. Põe os serviços por ordem: **Ver agora** usa o primeiro da lista que tenha o título.
- **Audible:** em **Definições → Streaming**, escolhe **Audible**, carrega em **Abrir / iniciar sessão** e entra com a conta da Amazon onde compraste os livros (atenção ao país: Amazon.co.uk, Amazon.com, Amazon.es…). Os teus livros aparecem em **Livros → Audiolivros**, na fila **Na tua Audible**. Carrega num livro: o leitor aparece em baixo e começa onde ficaste, com capítulos, velocidade (0,5× a 3,5×), recuar e avançar 30 segundos, marcadores e o tempo que falta. A posição e os marcadores ficam na tua conta Audible, por isso continuas no telemóvel onde paraste. No Windows, o leitor usa o **Microsoft Edge** sem abrir janela nenhuma (já vem com o Windows), e assim tocam também os livros em **Dolby Atmos**; no Mac, os livros em Dolby Atmos só tocam na app da Audible. **Terminar sessão** apaga a sessão da Audible deste computador.
- **Real-Debrid** (pago e pessoal): para ver filmes e séries a partir de torrents. Não partilhes a tua conta. É opcional: liga-a em **Definições → Servidor próprio**.
- **Mais addons** (página **Addons**): cola o endereço `manifest.json` de um addon compatível com o Stremio. Nos addons com muitos catálogos (por exemplo, o TvVoo), **Todos os catálogos** põe-nos todos na mesma secção de uma vez. As ligações aparecem na ficha de cada título (nas séries, episódio a episódio). Se o Real-Debrid falhar, a app tenta sozinha um link directo de um addon. Em **Streams dos addons** podes tirar o visto **Real-Debrid** para ver torrents sem ele: nesse caso a app descarrega o vídeo de outras pessoas e partilha-o enquanto vês, e o teu endereço IP fica visível para elas.
- **Catálogos de livros (OPDS)** (página **Addons**): liga o teu servidor de livros (Calibre-Web, Kavita, Komga…). Os livros dele aparecem nas fontes de cada livro.
- **Spotify Premium:** para ouvires as músicas completas dentro da app, com as tuas playlists, artistas e álbuns. O Spotify limita o número de pessoas, por isso tens de pedir acesso primeiro: entra na tua conta StreamNexus, abre a aba **Música**, carrega em **Pedir acesso**, escreve o teu nome e o e-mail da conta Spotify e envia. Quando o administrador responder, carrega em **Ligar Spotify**.
- **OpenSubtitles:** a conta só dá acesso a mais algumas legendas.
- **SubDL** e **LegendasDivx.pt:** mais legendas em português. O SubDL pede uma chave gratuita (subdl.com); o LegendasDivx pede o token do teu perfil de membro. Cola-os em **Definições → Integrações**.
- **Trakt:** o que vês fica também no histórico do Trakt, e o que já tinhas no Trakt (vistos, a meio e watchlist) aparece na app. Em **Definições → Ligações**, carrega em **Ligar a conta Trakt**, escreve no site do Trakt o código que aparece e aceita. Cada perfil liga a sua conta.
- **Tradução automática (Gemini):** com uma chave gratuita do Google AI Studio, o painel das legendas traduz para português de Portugal uma legenda em PT-BR ou inglês. Um filme demora 1 a 3 minutos e fica guardado para a próxima vez.

## 5. Actualizações

A app procura versões novas quando arranca. Em **Definições → Actualizações** carrega em **Actualizar agora**: a app descarrega a versão nova, confirma que o ficheiro é o original e reabre já actualizada. No Mac, abre o `.dmg` novo: arrasta a StreamNexus para Aplicações para substituir a antiga.

## Se algo falhar

- **Nada carrega ou aparece "fetch failed":** confirma que tens internet. Se usas fontes noutro computador (por exemplo através do Tailscale), confirma que essa ligação está activa.
- **O convite diz "PIN errado":** confirma o PIN e copia o código **inteiro**, sem espaços a mais.
- **Livros fica em "A carregar…" ou diz "Não foi possível ligar à Open Library":** alguns fornecedores de internet bloqueiam o `openlibrary.org`, de onde vêm os livros (o resto da app funciona). Muda o DNS do computador para o da Cloudflare. Windows: **Definições → Rede e Internet →** a tua ligação (Wi-Fi ou Ethernet) **→ Atribuição de servidor DNS → Editar → Manual**. Liga **IPv4** (`1.1.1.1` e `1.0.0.1`) e **IPv6** (`2606:4700:4700::1111` e `2606:4700:4700::1001`); em "DNS sobre HTTPS" escolhe **Activado (modelo automático)** e deixa "Reverter para texto não encriptado" desligado. Guarda e reinicia a app. Se usas Wi-Fi e cabo, repete em cada ligação. Também podes mudar o DNS no router, para a casa toda.
- **Um serviço de streaming fica no ecrã de carregamento ou abre na página do serviço:** ao fim de alguns segundos a página aparece para continuares lá (por exemplo, para iniciar sessão ou escolher o episódio). Com uma ligação à internet lenta, o vídeo pode demorar a arrancar.
- **O leitor da Audible diz "O leitor não tem sessão na conta Audible onde compraste este livro":** estava a tocar só a amostra. Carrega em **Iniciar sessão na Audible**, entra com a conta onde compraste o livro, fecha a janela e carrega em **Tentar de novo**.
- **"A tua conta Audible está a tocar noutro dispositivo":** a Audible só deixa ouvir num sítio de cada vez. Carrega em **Ouvir aqui**.
- **"A tua conta Spotify ainda não tem acesso":** carrega em **Pedir acesso** na aba **Música**. Depois de o administrador responder, carrega em **Verificar outra vez**.
- **Um canal de TV não abre:** as emissões públicas às vezes param. A app esconde sozinha os canais que estão em baixo; experimenta outro canal.
- **"Rever na RTP Play" mostra um aviso de cookies:** aceita uma vez e a escolha fica guardada.
