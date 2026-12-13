# Como editar o site (de qualquer PC)

A fonte oficial do site e este repositorio no GitHub. Cada PC tem uma copia;
o que vai ao ar e o que chega no GitHub (push na branch `main`).

## Preparar um PC novo (uma vez so)

1. Baixe do GitHub os dois arquivos da pasta `scripts/`:
   `INSTALAR - clique duas vezes.bat` e `setup-novo-pc.ps1`.
   Coloque os dois na mesma pasta (ex.: `Documentos\Sites`).
2. De dois cliques em `INSTALAR - clique duas vezes.bat`.
   - Se o Windows avisar "O Windows protegeu o computador": Mais informacoes > Executar assim mesmo.
3. Responda: nome, e-mail do GitHub e endereco deste repositorio.
4. Entre no GitHub quando a janela de login abrir.

Resultado: Git + VS Code + Live Server instalados, auto-fetch ligado e o site em
`Documentos\Sites\Carolynavieira.com.br`, aberto no VS Code.
O script pode ser rodado de novo sem problema (ele pula o que ja esta pronto).

## Rotina de edicao (sempre nesta ordem)

1. **Sincronizar antes de mexer**: no VS Code, aba Source Control > `...` > Pull
   (ou o botao de Sincronizar na barra azul de baixo).
2. Editar. O site principal se edita em `principal/`; depois rode
   `.\scripts\sync-principal.ps1` para espelhar na raiz.
3. Conferir no navegador: Live Server a partir da raiz da pasta (`http://localhost:5500/`).
4. Revisar o que mudou em Source Control (diff).
5. Commit com uma mensagem curta + Push. A publicacao na Hostinger acontece sozinha
   (acompanhe na aba Actions do GitHub).

## Cuidados

- **Nunca editar em dois PCs sem dar Pull antes.** E a causa numero 1 de conflito.
- Ao terminar num PC, faca commit + push. Alteracao sem push fica presa naquele PC.
- Nao copiar a pasta por pendrive, OneDrive ou Google Drive: use sempre o Git.
- `.github/workflows/deploy.yml` e `.htaccess` so se editam a mao, com cuidado.
- As senhas do FTP ficam nos Secrets do GitHub, nao no PC.
