# Inventario Mac · 28 nov 2026

Estado comprobado en el MacBook Air el 28 de noviembre de 2026, 3:40 PM, hora de Panamá.

## Editor y terminal

- Editor: Cursor. Tema Cursor Dark, fuente JetBrains Mono, terminal integrada con JetBrainsMonoNL Nerd Font Mono.
- EDITOR/VISUAL: `cursor --wait` en `~/.config/zsh/local.zsh` (no se versiona; ver `zsh/local.zsh.example`).
- Terminal principal: Rex (`/Applications/Rex.app`). La terminal integrada de Cursor usa zsh de login.
- Shell: zsh + Oh My Zsh + Powerlevel10k + zsh-autosuggestions + zsh-syntax-highlighting.
- Historial: Atuin (Homebrew).

## Extensiones de Cursor

```
aaron-bond.better-comments@3.2.0
adpyke.codesnap@1.3.4
anysphere.cursorpyright@1.0.13
anysphere.remote-containers@1.0.42
anysphere.remote-ssh@1.1.19
charliermarsh.ruff@2026.98.0
enkia.tokyo-night@1.1.2
esbenp.prettier-vscode@12.4.0
github.vscode-github-actions@0.32.3
johnpapa.vscode-peacock@4.5.1
mechatroner.rainbow-csv@3.24.1
ms-azuretools.vscode-containers@2.4.5
ms-python.debugpy@2025.6.0
ms-python.python@2025.6.1
ms-python.vscode-python-envs@1.44.0
ms-toolsai.jupyter@2025.9.1
ms-toolsai.jupyter-keymap@1.1.2
ms-toolsai.jupyter-renderers@1.3.0
njpwerner.autodocstring@0.6.1
pkief.material-icon-theme@5.40.0
tomoki1207.pdf@1.2.2
```

La configuración del editor está en [cursor/settings.json](../cursor/settings.json).

## CLIs relevantes

En PATH: brew, cursor, atuin, gh, jq, rg, git, node, python3, npm, pnpm, bun, rustc, go, docker, zsh, nano, vim, t3.
Fuente: cask `font-jetbrains-mono-nerd-font` y familias JetBrains Mono / JetBrainsMonoNL Nerd Font Mono instaladas.

El Brewfile del repo declara un subconjunto (Atuin, Lazygit, gh, etc.); no es un inventario completo de Homebrew.
