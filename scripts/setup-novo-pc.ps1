# Setup de um PC novo para editar o site carolynavieira.com.br
# Instala Git + VS Code + Live Server, configura o Git e clona (ou atualiza) o repositorio.
# Pode rodar quantas vezes quiser: o que ja estiver feito e pulado.

$ErrorActionPreference = 'Stop'
$destBase = Join-Path $HOME 'Documents\Sites'
$dest     = Join-Path $destBase 'Carolynavieira.com.br'

function Passo($t) { Write-Host ""; Write-Host "==> $t" -ForegroundColor Cyan }
function Atualiza-Path {
  $env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')
}

Passo "Verificando winget"
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
  Write-Host "winget nao encontrado. Instale o 'Instalador de Aplicativo' pela Microsoft Store e rode de novo." -ForegroundColor Red
  exit 1
}

Passo "Instalando Git (se faltar)"
Atualiza-Path
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  winget install -e --id Git.Git --accept-package-agreements --accept-source-agreements
  Atualiza-Path
} else { Write-Host "Git ja instalado." }

Passo "Instalando VS Code (se faltar)"
if (-not (Get-Command code -ErrorAction SilentlyContinue)) {
  winget install -e --id Microsoft.VisualStudioCode --accept-package-agreements --accept-source-agreements
  Atualiza-Path
} else { Write-Host "VS Code ja instalado." }

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Write-Host "O Git foi instalado mas ainda nao aparece. Feche esta janela e rode o script de novo." -ForegroundColor Yellow
  exit 1
}

Passo "Configurando seu nome e e-mail no Git"
$nome  = git config --global user.name
$email = git config --global user.email
if (-not $nome)  { $nome  = Read-Host "Seu nome (como aparece nos commits)"; git config --global user.name  "$nome" }
if (-not $email) { $email = Read-Host "Seu e-mail do GitHub";               git config --global user.email "$email" }
git config --global pull.rebase false
git config --global init.defaultBranch main
Write-Host "Git: $nome <$email>"

Passo "Baixando o site do GitHub"
if (Test-Path (Join-Path $dest '.git')) {
  Write-Host "Pasta ja existe: $dest  -> atualizando (git pull)"
  git -C "$dest" pull
} else {
  $url = Read-Host "Cole o endereco do repositorio (ex.: https://github.com/USUARIO/REPO)"
  $url = $url.Trim()
  if ($url -notmatch '\.git$') { $url = "$url.git" }
  New-Item -ItemType Directory -Force -Path $destBase | Out-Null
  Write-Host "Se abrir uma janela do GitHub pedindo login, entre com sua conta e autorize." -ForegroundColor Yellow
  git clone "$url" "$dest"
}

Passo "Instalando a extensao Live Server no VS Code"
$codeCmd = (Get-Command code -ErrorAction SilentlyContinue)
if ($codeCmd) {
  code --install-extension ritwickdey.LiveServer --force | Out-Null
} else {
  Write-Host "Comando 'code' ainda nao disponivel; instale 'Live Server' pela aba Extensoes do VS Code." -ForegroundColor Yellow
}

Passo "Ajustando o VS Code (buscar alteracoes do GitHub automaticamente)"
$settingsDir  = Join-Path $env:APPDATA 'Code\User'
$settingsFile = Join-Path $settingsDir 'settings.json'
New-Item -ItemType Directory -Force -Path $settingsDir | Out-Null
$s = @{}
if (Test-Path $settingsFile) {
  try { $obj = Get-Content $settingsFile -Raw | ConvertFrom-Json
        if ($obj) { $obj.PSObject.Properties | ForEach-Object { $s[$_.Name] = $_.Value } } }
  catch { Write-Host "settings.json tem comentarios; pulei este ajuste. Ative 'Git: Autofetch' manualmente." -ForegroundColor Yellow; $s = $null }
}
if ($s -ne $null) {
  $s['git.autofetch'] = $true
  $s['git.autofetchPeriod'] = 120
  $s['git.showPushSuccessNotification'] = $true
  ($s | ConvertTo-Json -Depth 10) | Set-Content -Path $settingsFile -Encoding UTF8
}

Passo "Pronto!"
Write-Host "Site em: $dest" -ForegroundColor Green
Write-Host "Lembrete: SEMPRE clique em Sincronizar (pull) antes de editar."
if ($codeCmd) { code "$dest" }
