# Dotfiles · Ricardo Tovar

Mi flujo principal de código: **Cursor** como editor y **Rex** (Superlogical) como
terminal, sobre **Zsh + Oh My Zsh + Powerlevel10k**. **Atuin** gestiona el historial.
Un repositorio para los ajustes; cada herramienta conserva sus propios datos,
paquetes y sesiones. El trabajo pesado de agentes corre en T3; Grok Bot orquesta.

Probado en **macOS con Apple Silicon**. El instalador reconoce las rutas XDG de
Linux, pero ese entorno todavía no está verificado.

## El stack

```mermaid
flowchart LR
  Rex[Rex · terminal persistente] --> Zsh[Zsh + Oh My Zsh · shell]
  Cursor[Cursor · editor y terminal integrada] --> Zsh
  Zsh --> P10k[Powerlevel10k · prompt]
  Zsh --> Highlight[Autosuggestions y syntax highlighting]
  Zsh --> Atuin[Atuin · historial]
  Cursor --> T3[T3 · trabajo pesado de agentes]
```

| Componente | Configuración | Qué aporta |
|---|---|---|
| Cursor | [cursor/settings.json](cursor/settings.json), [cursor/extensions.txt](cursor/extensions.txt) | Editor, tema Cursor Dark, JetBrains Mono y terminal integrada |
| Rex | App de Superlogical, fuera del repo | Terminal persistente (sesiones, paneles, acceso remoto) |
| Zsh / Oh My Zsh | [zsh/](zsh/) | Entorno, plugins `git`, `zsh-autosuggestions` y `zsh-syntax-highlighting` |
| Powerlevel10k | [zsh/.p10k.zsh](zsh/.p10k.zsh) | Prompt personal e inicio rápido |
| Atuin | [atuin/config.toml](atuin/config.toml) | Búsqueda del historial de comandos |
| Lazygit | [lazygit/config.yml](lazygit/config.yml) | Interfaz Git auxiliar |

El inventario del 28 de noviembre de 2026 está en [docs/cursor.md](docs/cursor.md).
Los ajustes de Ghostty y Herdr se conservan en el repo, pero ya no son el flujo diario.

## Herdr sin plugins

El 2026-10-15 se retiraron todos los plugins de Herdr: Heeler, Bar, Auto Title
y Mirror, junto con configuraciones, copias locales y procesos auxiliares.
El instalador no enlaza ajustes de plugins. Herdr conserva sus sesiones y paneles.

## Empezar

Necesitas **Git, Zsh y Python 3.11+**. Instala Oh My Zsh, Powerlevel10k y el
resaltado siguiendo la [guía de instalación](docs/setup.md).

```sh
git clone https://github.com/rtovardev/dotfiles.git ~/workspace/developer/personal/dotfiles
cd ~/workspace/developer/personal/dotfiles

# Revisar qué archivos se enlazarán.
python3 scripts/install.py

# Crear respaldos y aplicar los enlaces.
python3 scripts/install.py --apply

# Comprobar sintaxis y enlaces.
python3 scripts/check.py --installed
```

Puedes clonar en otra carpeta: el instalador resuelve las rutas desde el propio
repo. Mantén esa carpeta disponible mientras sus archivos estén enlazados.

Después, abre una nueva shell con `exec zsh`. En Cursor, recarga la ventana con
**Developer: Reload Window**. Copia `zsh/local.zsh.example` a `~/.config/zsh/local.zsh`
si aún no tienes `EDITOR=cursor --wait`.

## Cómo funciona

- El instalador muestra un plan antes de aplicar. Repetir una instalación correcta
  no modifica los enlaces ni genera otro respaldo.
- Los archivos anteriores se guardan en `~/.local/state/dotfiles/backups/`.
- Oh My Zsh gestiona las completions. Atuin y WTP se inicializan antes de cargar
  el resaltado una sola vez al final.
- El entorno conserva las toolchains instaladas y elimina duplicados de `PATH`.
  El editor por defecto de `.zshrc` sigue siendo Vim/Neovim; en esta Mac se
  sobreescribe a `cursor --wait` desde `~/.config/zsh/local.zsh`.
- `SSH_AUTH_SOCK` se hereda del entorno, respetando el agente SSH del sistema.

Los paquetes del [Brewfile](Brewfile) se instalan **por separado**:

```sh
brew bundle --file=Brewfile
```

Ese comando puede instalar o actualizar herramientas. El instalador de enlaces
no ejecuta Homebrew ni instala frameworks o plugins.

## Personalizar

Edita los archivos del repo y revisa el diff antes de guardar los cambios. Para
configurar el prompt, usa `p10k configure`; la guía explica cómo conservar el
enlace si el asistente reemplaza `~/.p10k.zsh`.

Los ajustes de una sola máquina pueden vivir fuera de Git:

| Archivo local | Se carga en |
|---|---|
| `~/.config/zsh/env.local.zsh` | Todas las shells Zsh |
| `~/.config/zsh/local.zsh` | Shells interactivas, antes del resaltado |

Los [atajos de agentes](docs/shell.md#atajos-de-agentes) reflejan mis preferencias;
revísalos si vas a reutilizar esta configuración.

## Documentación

- [Instalación y dependencias](docs/setup.md)
- [Zsh, integraciones y atajos](docs/shell.md)
- [Herdr, Pi y plugins](docs/herdr.md)
- [Mantenimiento, comprobaciones y restauración](docs/maintenance.md)
- [Consolidación de los repos anteriores](docs/migration.md)

Las cuentas, credenciales, historiales, bases de datos, sesiones, cachés y backups
privados se conservan fuera de este repositorio. Los frameworks y plugins también
se instalan aparte.
