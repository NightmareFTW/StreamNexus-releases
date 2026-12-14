#!/bin/bash
# Instalador do StreamNexus para Mac (Apple Silicon) / StreamNexus installer for Mac.
#
#   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/NightmareFTW/StreamNexus-releases/main/install-mac.sh)"
#
# PT: descarrega a versão mais recente, confirma que é exactamente o ficheiro publicado
#     (SHA-256) e copia-a para Aplicações. Pergunta antes de cada passo. Não desliga o
#     Gatekeeper nem outra protecção, não pede palavra-passe, não usa sudo e não toca
#     noutras apps. O aviso do macOS aparece por causa de uma marca que o browser põe
#     nos ficheiros descarregados; o que vem por aqui não leva essa marca, por isso não
#     há nada para alterar nem para repor.
# EN: downloads the newest version, checks it is exactly the published file (SHA-256) and
#     copies it to Applications, asking before each step. It never turns off Gatekeeper or
#     any other protection, asks for no password, never uses sudo and touches no other app.
set -u

REPO='NightmareFTW/StreamNexus-releases'
BUNDLE='com.streamnexus.desktop'
TEMP=''
MOUNTED=''

case "$(defaults read -g AppleLanguages 2>/dev/null | sed -n 2p)" in *pt*) LANGUAGE=pt ;; *) LANGUAGE=en ;; esac
say() { if [ "$LANGUAGE" = pt ]; then printf '%s\n' "$1"; else printf '%s\n' "$2"; fi; }
step() { printf '\n'; say "$1" "$2"; }
stop() { printf '\n'; say "PAROU: $1" "STOPPED: $2"; exit 1; }
# Só um "sim" explícito avança; Enter ou qualquer outra coisa é "não".
ask() {
  local answer=''
  printf '\n%s ' "$(say "$1 [s/N]" "$2 [y/N]")"
  read -r answer || true
  case "$answer" in [sSyY]|[sS][iI][mM]|[yY][eE][sS]) return 0 ;; esac
  printf '\n'; say 'Cancelado. Nada foi instalado.' 'Cancelled. Nothing was installed.'; exit 0
}
cleanup() {
  [ -n "$MOUNTED" ] && hdiutil detach "$MOUNTED" -quiet -force 2>/dev/null
  [ -n "$TEMP" ] && rm -rf "$TEMP"
}
get() { curl --proto '=https' --proto-redir '=https' --fail --location --retry 2 "$@"; }

# Versão mais recente que tenha .dmg: nome, tamanho, SHA-256 e endereço, um por linha.
newest() {
  osascript -l JavaScript - "$1" <<'JS'
ObjC.import('Foundation');
function run(argv) {
  const text = $.NSString.stringWithContentsOfFileEncodingError(argv[0], $.NSUTF8StringEncoding, null).js;
  for (const release of JSON.parse(text)) {
    if (release.draft || release.prerelease) continue;
    const file = release.assets.find((entry) => /^StreamNexus-[\d.]+-arm64\.dmg$/.test(entry.name));
    if (file) return [file.name, file.size, String(file.digest || '').replace(/^sha256:/, ''), file.browser_download_url].join('\n');
  }
  return '';
}
JS
}

main() {
  [ "$(uname -s)" = Darwin ] || stop 'este instalador é só para Mac.' 'this installer is for Mac only.'
  [ "$(sysctl -n hw.optional.arm64 2>/dev/null)" = 1 ] || stop 'o StreamNexus para Mac precisa de um processador Apple (M1 ou mais recente).' 'StreamNexus for Mac needs an Apple chip (M1 or newer).'
  TEMP="$(mktemp -d)" || stop 'não consegui criar uma pasta temporária.' 'could not create a temporary folder.'
  trap cleanup EXIT

  say '=== Instalar o StreamNexus ===' '=== Install StreamNexus ==='
  step 'O que vai acontecer (pergunto antes dos passos 1 e 3):
  1. Descarregar o StreamNexus da página oficial, no GitHub.
  2. Confirmar que o ficheiro é exactamente o que foi publicado.
  3. Copiá-lo para a pasta Aplicações.' 'What will happen (I ask before steps 1 and 3):
  1. Download StreamNexus from its official page on GitHub.
  2. Check that the file is exactly the one that was published.
  3. Copy it to the Applications folder.'
  step 'O que NÃO faz: não desliga nenhuma protecção do Mac, não pede a tua
palavra-passe e não mexe nas tuas outras apps nem nos teus ficheiros.' 'What it does NOT do: it turns off no Mac protection, never asks for your
password, and does not touch your other apps or your files.'
  step 'Porque existe: o StreamNexus não tem a assinatura paga da Apple, por isso a
Apple não o analisou e o Mac bloqueia-o quando vem do browser. Esse aviso quer
dizer "não verificado pela Apple", não quer dizer que tenha vírus.' 'Why it exists: StreamNexus does not have the paid Apple signature, so Apple has
not scanned it and the Mac blocks it when it comes from a browser. That warning
means "not verified by Apple"; it does not mean a virus was found.'

  get --silent --show-error --output "$TEMP/releases.json" "https://api.github.com/repos/$REPO/releases?per_page=30" || stop 'não consegui falar com o GitHub. Vê a ligação à internet e tenta outra vez.' 'could not reach GitHub. Check your internet connection and try again.'
  local name size digest url
  { read -r name; read -r size; read -r digest; read -r url; } <<< "$(newest "$TEMP/releases.json")"
  [ -n "$name" ] || stop 'não encontrei nenhuma versão para Mac.' 'found no Mac version.'
  [[ "$url" == "https://github.com/$REPO/releases/download/"* && "$digest" =~ ^[0-9a-f]{64}$ && "$size" =~ ^[0-9]+$ ]] || stop 'a versão publicada não traz os dados para a verificar.' 'the published version lacks the data needed to check it.'

  step "PASSO 1 de 3: descarregar $name ($((size / 1000000)) MB)
de github.com/$REPO
para uma pasta temporária, apagada no fim." "STEP 1 of 3: download $name ($((size / 1000000)) MB)
from github.com/$REPO
to a temporary folder, deleted at the end."
  ask 'Posso descarregar?' 'May I download it?'
  get --progress-bar --output "$TEMP/app.dmg" "$url" || stop 'a transferência falhou. Tenta outra vez.' 'the download failed. Try again.'

  step 'PASSO 2 de 3: confirmar o ficheiro (não altera nada).' 'STEP 2 of 3: check the file (changes nothing).'
  [ "$(shasum -a 256 "$TEMP/app.dmg" | cut -d' ' -f1)" = "$digest" ] || stop 'o ficheiro NÃO é igual ao publicado. Foi apagado e nada foi instalado.' 'the file is NOT the published one. It was deleted and nothing was installed.'
  mkdir "$TEMP/disk"
  hdiutil attach "$TEMP/app.dmg" -nobrowse -readonly -quiet -mountpoint "$TEMP/disk" || stop 'não consegui abrir o ficheiro.' 'could not open the file.'
  MOUNTED="$TEMP/disk"
  local source="$TEMP/disk/StreamNexus.app"
  [ "$(defaults read "$source/Contents/Info" CFBundleIdentifier 2>/dev/null)" = "$BUNDLE" ] && codesign --verify --deep --strict "$source" 2>/dev/null || stop 'a app vem incompleta ou alterada. Nada foi instalado.' 'the app is incomplete or altered. Nothing was installed.'
  say '  Confirmado: é exactamente o ficheiro publicado e está inteiro.' '  Confirmed: it is exactly the published file and it is complete.'

  # Sem direitos de administrador, vai para a pasta Aplicações da própria pessoa.
  local folder=/Applications
  [ -w "$folder" ] || { folder="$HOME/Applications"; mkdir -p "$folder"; }
  local target="$folder/StreamNexus.app"
  step "PASSO 3 de 3: copiar o StreamNexus para $folder." "STEP 3 of 3: copy StreamNexus to $folder."
  [ -e "$target" ] && say '  Já lá está um StreamNexus: é substituído. Os teus perfis e definições ficam.' '  StreamNexus is already there: it will be replaced. Your profiles and settings stay.'
  ask 'Posso instalar?' 'May I install it?'
  while pgrep -x StreamNexus >/dev/null; do ask 'O StreamNexus está aberto. Fecha-o e responde "s" para continuar.' 'StreamNexus is open. Quit it and answer "y" to continue.'; done
  # A antiga só sai quando a nova já está toda copiada.
  rm -rf "$target.new"
  ditto "$source" "$target.new" || { rm -rf "$target.new"; stop 'não consegui copiar. Vê se há espaço livre.' 'could not copy it. Check the free space.'; }
  [ ! -e "$target" ] || mv "$target" "$TEMP/old.app" || { rm -rf "$target.new"; stop 'não consegui substituir a versão antiga.' 'could not replace the old version.'; }
  mv "$target.new" "$target" || { [ -e "$TEMP/old.app" ] && mv "$TEMP/old.app" "$target"; stop 'não consegui instalar.' 'could not install it.'; }

  step 'PRONTO: o StreamNexus está instalado.' 'DONE: StreamNexus is installed.'
  if spctl --status 2>/dev/null | grep -q enabled; then
    say 'As protecções do teu Mac continuam ligadas, como estavam: não foi preciso mudar nada.' 'Your Mac protections are still on, as before: nothing had to be changed.'
  else
    say 'Atenção: a verificação de apps do teu Mac (Gatekeeper) já estava desligada antes deste
instalador. Aconselho a ligá-la em Definições do Sistema, Privacidade e segurança.' 'Note: the app checks on your Mac (Gatekeeper) were already off before this installer.
I recommend turning them on in System Settings, Privacy & Security.'
  fi
  say 'Por segurança, nunca coles no Terminal comandos de sites ou pessoas em quem não confias.' 'To stay safe, never paste Terminal commands from sites or people you do not trust.'
  open "$target"
}

main
