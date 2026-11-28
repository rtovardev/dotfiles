# Herdr sin plugins

El 2026-10-15 Ricardo pidió retirar todos los plugins de este Mac.
Se desinstalaron Heeler, Bar, Auto Title y Mirror y se retiraron los residuos
locales de plugins anteriores, sus procesos y el servicio Mobile Relay.

Herdr conserva su configuración base, tema, sesiones y paneles.
No hay atajos de Bar ni reinicio de Auto Title; la sidebar usa los valores nativos.
Ghostty deja de interceptar Cmd+K para Bar. Recargar Ghostty con Cmd+Shift+,
aplica el cambio en ventanas abiertas.

El instalador de dotfiles solo enlaza `herdr/config.toml`; no instala plugins.
Para verificar: `herdr plugin list` y `herdr config check`.
La retirada afecta este Mac; no modifica instalaciones remotas.
