# StreamNexus

[English](README.md) · **Português**

A StreamNexus é um centro multimédia pessoal para Windows e Mac (Apple Silicon). Filmes, séries, TV em directo, música e livros numa só app, com ligações de vídeo de addons do Stremio, pesquisa de torrents através do Prowlarr e reprodução a partir da tua biblioteca do Real-Debrid.

Este repositório tem só os instaladores (Windows e Mac). O código-fonte é privado.

## Descarregar

### Windows

1. Abre a **[última versão](https://github.com/NightmareFTW/StreamNexus-releases/releases/latest)**.
2. Em **Assets**, carrega em `StreamNexus-Setup-<versão>.exe` para o descarregar.
3. Abre-o e segue o instalador.

O instalador ainda não tem assinatura digital, por isso o Windows SmartScreen pode mostrar um aviso: carrega em **Mais informações → Executar mesmo assim**.

### Mac (Apple Silicon: M1 ou mais recente)

1. Abre a **[página das versões](https://github.com/NightmareFTW/StreamNexus-releases/releases)** e escolhe a versão mais recente que tenha `StreamNexus-<versão>-arm64.dmg` em **Assets** (nem todas as versões têm Mac). Descarrega-o.
2. Abre o `.dmg` e arrasta a **StreamNexus** para **Aplicações**.
3. Abre a StreamNexus a partir de Aplicações. A app não tem assinatura da Apple, por isso da primeira vez o macOS bloqueia-a: carrega em **Concluído**, vai a **Definições do Sistema → Privacidade e segurança**, desce até ao fim e carrega no botão para abrir mesmo assim, ao lado da mensagem sobre a StreamNexus; depois confirma. Só é preciso uma vez.

Se o macOS disser que a app "está danificada e não pode ser aberta", abre o **Terminal**, corre `xattr -cr /Applications/StreamNexus.app` e abre-a outra vez. Os Mac com processador Intel não são suportados.

É a primeira vez que usas a StreamNexus? Segue o **[guia de instalação e primeiros passos](docs/user-guide-pt.md)**. Muita coisa funciona logo, sem contas. O antigo guia da família está [arquivado](docs/archive/family-guide-pt.md).

## Actualizações

A app procura versões novas neste repositório quando arranca. Vai a **Definições → Actualizações → Actualizar agora**: a app descarrega o instalador, confirma-o com o resumo SHA-256 que o GitHub publica para o ficheiro, instala-o e reabre sozinha. No Mac, a app descarrega e confirma o `.dmg` novo e abre-o: arrasta outra vez a StreamNexus para Aplicações, para substituir a antiga.

---

## Imagens

### Início
![Início](screenshots/01-home.png)
Saudação pessoal, calendário de estreias agrupado por dia, sugestões e um widget de música que acompanha o que toca na aba Música.

### Filmes
![Filmes](screenshots/02-films.png)
Catálogo completo de filmes do TMDB, com destaques, géneros e scroll infinito.

### Séries
![Séries](screenshots/03-series.png)
Séries com navegação por temporadas e episódios, retoma e contagem decrescente para o episódio seguinte.

### TV em directo e guia de TV
![TV em directo](screenshots/04-tv.png)
Canais em directo por país, com guia de programação para cerca de 70 países: o que está a dar agora, uma grelha (de ontem até uma semana à frente em Portugal, dois a três dias nos outros) e lembretes. Os programas da RTP já emitidos podem ser revistos na RTP Play.

### Música
![Música](screenshots/05-music.png)
Uma aba de música ao estilo do Spotify, com pesquisa, álbuns, as tuas playlists e músicas de que gostas, importação de playlists do Spotify, excertos e reprodução completa com o Spotify Premium.

### Livros
![Livros](screenshots/06-books.png)
Descoberta de livros na Open Library e uma estante de leitura com estatísticas, histórico, objectivos e conquistas.

### Fontes de livros gratuitas
![Fontes de livros](screenshots/11-book-sources.png)
Fontes gratuitas e legais para cada livro (Internet Archive, Open Library, Project Gutenberg, Standard Ebooks, Wikisource, HathiTrust, LibriVox e os teus catálogos OPDS), com "Ler agora" num clique.

### Leitor de livros
![Leitor de livros](screenshots/12-book-reader.png)
Leitor de EPUB e PDF dentro da app: duas páginas lado a lado, temas, tamanho de letra, índice e leitura em voz alta.

### Audiolivros
![Audiolivros](screenshots/15-audiobooks.png)
Audiolivros gratuitos da LibriVox, com "Continuar a ouvir", e os teus livros da **Audible**, que tocam num leitor da própria app com capa, capítulos, velocidade, marcadores e o tempo que falta (no Windows, também os livros em Dolby Atmos).

### Addons
![Addons](screenshots/07-addons.png)
Qualquer addon compatível com o Stremio. O **Torrentio** e o **PlavioHD** já vêm instalados, por isso as ligações de vídeo funcionam desde o primeiro arranque; junta outros (TvVoo e mais) com um endereço `manifest.json`. Os catálogos vão para a página que escolheres, um a um ou todos de uma vez, e os catálogos de livros OPDS também ficam aqui.

### Workshop
![Workshop](screenshots/13-workshop.png)
Cada perfil escolhe o seu aspecto: onde fica o menu, como se mostram os catálogos, como abre um título, esquemas de cores (escuro, claro, alto contraste) e estilos prontos inspirados na organização de serviços conhecidos. Passa o rato por uma opção para a pré-visualizar.

![Workshop, esquema claro](screenshots/14-workshop-light.png)

### Pesquisa
![Pesquisa](screenshots/08-search.png)
Uma só pesquisa para filmes e séries.

### Ficha do título
![Ficha do título](screenshots/09-detail-modal.png)
Classificações, trailer, onde ver em Portugal, a tua lista e ligações de vídeo dos teus addons. **Ver agora** abre o filme ou o episódio directamente no serviço que já pagas (Netflix, HBO Max, Disney+…), com um ecrã de carregamento com a capa e a sinopse enquanto o vídeo se prepara.

### Definições
![Definições](screenshots/10-settings.png)
Actualizações, língua dos títulos, convites, serviços de streaming, ligações, conta e créditos.

---

## Funcionalidades

- **Filmes e séries** do TMDB, com géneros, scroll infinito, calendário de estreias e aviso quando sai um episódio novo.
- **Perfis** com avatar e perfil infantil; cada pessoa tem o seu histórico, a sua lista e as suas preferências, com sincronização opcional com o **Trakt** nos dois sentidos (vistos, a meio e watchlist).
- **Língua da app**: português (Portugal), inglês, espanhol, francês ou alemão, para a app toda. Também **tamanho da interface**, **modo sofá** (setas do teclado ou comando) e a linha da **saga** na página de um filme.
- **Leitor integrado**: toca o ficheiro directamente quando pode, converte-o com o FFmpeg quando não pode, retoma onde paraste, escolha da faixa de áudio e da qualidade (original / 1080p / 720p), episódio seguinte com contagem decrescente e **Abrir no VLC**.
- **Workshop**: dá a cada perfil a sua disposição, cores e letra, com estilos prontos e pré-visualização.
- **Legendas** do OpenSubtitles, SubDL e LegendasDivx.pt, primeiro em português de Portugal. A **sincronização automática** ouve o áudio e acerta legendas desfasadas; os controlos manuais continuam lá. **Tradução para português de Portugal** opcional, com a tua chave gratuita do Gemini.
- **Serviços de streaming que já pagas** (Netflix, HBO Max, Disney+, Prime Video, Apple TV+, SkyShowtime…) dentro da app: **Ver agora** vai directo ao filme ou episódio escolhido e põe-no a dar. Enquanto carrega aparece a capa, a sinopse e o nome do episódio. A app aprende o perfil que escolhes em cada serviço e, da vez seguinte, entra nele sozinha.
- **Audible**: liga a conta uma vez e os teus audiolivros aparecem em **Livros → Audiolivros**, com um leitor completo (capítulos, velocidade, marcadores, tempo que falta, capa) que retoma onde ficaste, também no telemóvel. No Windows tocam também os livros em Dolby Atmos (precisa do Microsoft Edge, que já vem com o Windows).
- **Addons do Stremio**: Torrentio e PlavioHD já instalados; cola um endereço `manifest.json` para teres mais. As ligações de vídeo aparecem na ficha do título, episódio a episódio nas séries, separadas por addon e ordenadas por seeders. Os catálogos dos addons também entram na **pesquisa**, nas abas de **Música** e **Livros**, e os canais de TV dos addons aparecem no **guia de TV** do país certo.
- **Menos dependente do Real-Debrid**: se o Real-Debrid falhar, o leitor tenta uma ligação directa de um addon. Também podes tirar o visto **Real-Debrid** em "Streams dos addons" para ver torrents com o leitor P2P integrado (o teu endereço IP fica então visível para as outras pessoas).
- **Prowlarr + Real-Debrid**: pesquisa nos teus indexadores (resultados por seeders, com filtro por indexador) e toca ficheiros que já estão prontos na tua conta do Real-Debrid.
- **TV em directo** por país, com **guia de TV** para cerca de 70 países (a dar agora, grelha, lembretes) e RTP Play para rever os canais da RTP.
- **Música** como no Spotify: pesquisa, álbuns, as tuas playlists e músicas de que gostas, importação de playlists do Spotify, excertos e reprodução completa com Premium.
- **Livros e audiolivros**: fontes gratuitas e legais, os teus catálogos OPDS (Calibre-Web, Kavita, Komga…), um **leitor de EPUB/PDF** dentro da app com leitura em voz alta e audiolivros gratuitos da LibriVox.
- **Conta opcional** para teres os perfis da casa em qualquer computador, e um **código de convite** para partilhar a tua configuração (cifrado, com um PIN enviado à parte).
- **Falar com o administrador**: com uma conta StreamNexus, envia uma mensagem em Definições → Contacto e vê lá as respostas. Só tu e o administrador as vêem.
- **Actualizações dentro da app**, confirmadas com SHA-256.
- **Épocas festivas** (Natal, Passagem de Ano, Carnaval, Páscoa, Santos Populares, Halloween…): enfeite no logótipo, animação no topo da janela e decoração nos ecrãs "Bem-vindo", do convite e "Quem está a ver?", como as luzes de Natal. Desliga-se em Definições → Geral.
- **Aba de adultos, desligada por omissão.** Só a ligues se fores maior de idade no teu país.

## O que precisas

Nada para começar: a TV, os excertos de música, os livros gratuitos, as legendas e os addons já instalados funcionam sem contas. Junta só os serviços que pensas usar, em **Definições**:

| Serviço | Para que serve |
|---|---|
| **Real-Debrid** (pago, pessoal) | Ver filmes e séries a partir de torrents |
| **TMDB** (opcional) | Dados do catálogo e imagens. A app já traz uma chave; junta a tua só se quiseres |
| **Prowlarr** | Pesquisar nos teus indexadores |
| **OpenSubtitles** (opcional) | Mais resultados de legendas |
| **SubDL**, **LegendasDivx.pt** (opcional) | Mais legendas em português |
| **Gemini** (opcional, chave gratuita) | Traduzir legendas para português de Portugal |
| **Spotify Premium** (opcional) | Música completa dentro da app |
| **Netflix, HBO Max, Disney+…** (opcional) | Ver dentro da app o que já pagas |
| **Audible** (opcional) | Ouvir na app os audiolivros que compraste |

## Se algo falhar

**Livros fica em "A carregar…" ou diz "Não foi possível ligar à Open Library".** Alguns fornecedores de internet bloqueiam o `openlibrary.org`, de onde vêm os livros. Muda o DNS do computador para o da Cloudflare. Windows: **Definições → Rede e Internet →** a tua ligação (Wi-Fi ou Ethernet) **→ Atribuição de servidor DNS → Editar → Manual**. Liga **IPv4** (`1.1.1.1` e `1.0.0.1`) e **IPv6** (`2606:4700:4700::1111` e `2606:4700:4700::1001`); em "DNS sobre HTTPS" escolhe **Activado (modelo automático)** e deixa "Reverter para texto não encriptado" desligado. Guarda e reinicia a app. Se usas Wi-Fi e cabo, repete em cada ligação. Também podes mudar o DNS no router, para a casa toda.

**Um serviço de streaming fica no ecrã de carregamento.** Ao fim de alguns segundos a página do serviço aparece; continua aí. Com uma ligação à internet lenta, o vídeo pode demorar a arrancar.

Mais respostas no [guia](docs/user-guide-pt.md#se-algo-falhar).

## Privacidade e aviso legal

As chaves de API e as palavras-passe ficam guardadas cifradas no teu computador.

A StreamNexus não aloja nem distribui conteúdos. Mostra metadados de APIs públicas, incorpora leitores de terceiros e liga-se aos serviços que configuras. És responsável pelo que vês e por cumprir a lei e os termos de cada serviço.

A StreamNexus é um projecto independente, sem ligação ao TMDB, Real-Debrid, Prowlarr, OpenSubtitles, SubDL, LegendasDivx.pt, Google, Netflix, Disney+, HBO Max, Prime Video, SkyShowtime, Audible, Amazon, Microsoft, Spotify, Apple, Internet Archive, Open Library, Project Gutenberg, Standard Ebooks, Wikisource, HathiTrust, LibriVox, Audius, iptv-org, M3UPT, RTP, castlabs ou qualquer site referido acima.
