# 🎨 Tema "tutorial" para oh-my-bash

Prompt minimalista para Bash, feito para **gravar tutoriais**: limpo, legível e com um degradê **azul → fúcsia** no nome de usuário, inspirado no logo do Diolinux

```
╭─ usuario@maquina in ~/projetos/site on  main
╰─❯ █
```

## ✨ O que ele mostra

| Elemento | Cor | Detalhe |
|---|---|---|
| `usuário@host` | degradê azul → fúcsia | em negrito |
| Diretório atual | branco-lavanda | caminho completo, com `~` para a home |
| Branch do git | ciano claro | só aparece dentro de repositórios |
| Seta `❯` | fúcsia | **fica vermelha** quando o último comando falha |
| Moldura `╭─ ╰─` | azul-acinzentado | separa visualmente cada comando |

O comando é digitado sempre na linha de baixo, então começa na mesma coluna mesmo em pastas com nome longo.

## 📋 Requisitos

- **Bash** 4 ou superior
- **git** e **curl**: o script usa os dois para instalar o oh-my-bash, se ele ainda não estiver instalado
- **Terminal com truecolor**: GNOME Terminal, Konsole, Kitty, Alacritty, Tilix, WezTerm, Windows Terminal…
- **Uma Nerd Font**, para o ícone `` da branch e a seta `❯`. Recomendo a [JetBrains Mono Nerd Font](https://www.nerdfonts.com/font-downloads).

Para conferir se o terminal tem truecolor:

```bash
echo $COLORTERM   # deve mostrar "truecolor" ou "24bit"
```

## 🚀 Instalação rápida

```bash
git clone https://github.com/dionatansimioni/oh-my-bash-custom-diolinux.git
cd oh-mu-bash-custom-diolinux
./install.sh
source ~/.bashrc
```

O script:

1. instala o **oh-my-bash**, se ele ainda não estiver instalado;
2. copia o tema para `~/.oh-my-bash/custom/themes/tutorial/`;
3. faz **backup** do seu `~/.bashrc` (`~/.bashrc.bak-tema-DATA`);
4. define `OSH_THEME="tutorial"`.

Você pode rodar o script de novo sempre que quiser, por exemplo para atualizar o tema depois de um `git pull`.

## 🛠️ Instalação manual

Se preferir fazer passo a passo:

**1. Instale o oh-my-bash** (se ainda não tiver):

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)"
```

**2. Copie o tema:**

```bash
mkdir -p ~/.oh-my-bash/custom/themes/tutorial
cp themes/tutorial/tutorial.theme.sh ~/.oh-my-bash/custom/themes/tutorial/
```

**3. Ative o tema** editando o `~/.bashrc`:

```bash
OSH_THEME="tutorial"
```

**4. Recarregue o terminal:**

```bash
source ~/.bashrc
```

## 🎛️ Personalização

As opções ficam no topo do arquivo `~/.oh-my-bash/custom/themes/tutorial/tutorial.theme.sh`:

```bash
TUT_COR_INICIO="#4FA3FF"   # cor inicial do degradê (azul)
TUT_COR_FIM="#F25CD8"      # cor final do degradê (fúcsia)
TUT_GRADIENTE_DIR=0        # 1 = degradê também no diretório
```

As outras cores (diretório, git, erro e moldura) ficam logo abaixo, nas linhas `_tut_hex "#......"`. Depois de editar, rode `source ~/.bashrc`.

> 💡 **Para gravação:** fundo bem escuro (`#11111B` ou `#0F1020`), fonte entre 16 e 20 pt e `clear && history -c` antes de começar.

## 🧯 Problemas comuns

| Sintoma | Solução |
|---|---|
| Quadradinhos no lugar de `` ou `❯` | Instale uma Nerd Font e selecione-a no terminal |
| Cores erradas ou "lavadas" | O terminal não suporta truecolor. Troque de terminal ou confira o `$COLORTERM` |
| O tema não mudou | Confira se o `~/.bashrc` tem `OSH_THEME="tutorial"` e abra um novo terminal |
| Prompt quebrado em servidor via SSH | O `$COLORTERM` não é repassado pelo SSH. O tema costuma funcionar mesmo assim, se o terminal local suportar truecolor |

## ↩️ Desinstalar

Volte para um tema padrão editando o `~/.bashrc`:

```bash
OSH_THEME="font"
```

Ou restaure o backup feito pelo script:

```bash
ls ~/.bashrc.bak-tema-*                  # veja os backups
cp ~/.bashrc.bak-tema-DATA ~/.bashrc     # troque DATA pela data do backup
```

Para remover o arquivo do tema:

```bash
rm -r ~/.oh-my-bash/custom/themes/tutorial
```

## 📁 Estrutura do repositório

```
bash-tema-tutorial/
├── README.md
├── install.sh
└── themes/
    └── tutorial/
        └── tutorial.theme.sh
```
