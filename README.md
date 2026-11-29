# Birfree Beta

**English** · [Português](README.pt-BR.md)

> [!CAUTION]
> **Do not download or install Birfree from this repository.** It is here to
> show the project, not for general use. Birfree only works on an **exact
> system version**: KWin/Plasma **6.7.5** and Qt **6.11.2** (KDE and Qt as of
> 2026-10-01, full list in [`VERSOES.txt`](VERSOES.txt)). Current Arch is
> already on newer versions (Plasma 6.8, Qt 6.12), and there Birfree **does not
> start, can break session login and leave the system without a desktop**.
>
> To use it you would have to **lock your system** to those versions: hold KDE
> and Qt in pacman (`IgnorePkg`/`/etc/pacman.d/birfree-congelar.conf`) and never
> let `pacman -Syu` update them, giving up their updates, security fixes
> included. If the lock fails or is removed, Birfree breaks on the next update.
> If you install it anyway, it is **at your own risk** and unsupported.

> [!WARNING]
> **This is a beta.** Birfree is still in development and may have bugs,
> including at session login. **Install at your own risk**: back up what
> matters first and make sure you can go back to Plasma (see
> [Uninstall](#uninstall)).

Birfree is the Neovanguard desktop, **designed for
[Neovanguard OS](https://nvgsec.com)** (coming soon). It is its own desktop,
**independent from KDE Plasma**, with its own packages. This beta runs on Arch
Linux x86_64 (Wayland) with ready-made packages: nothing is compiled on your
computer. Being written in Rust (see
[Built with Rust](#built-with-rust)).

**Current version: Birfree 0.6 Beta**, still incomplete. 1.0 ships when there are no
known bugs left.

![Birfree 0.6.7.4 with Birfree Terminal (Neovanguard OS fastfetch) and Dolphin](imagens/birfree-0674-limpo.jpg)

## What makes it different

### The theme follows your wallpaper

Change the wallpaper and the accent color changes with it, picked from the
image: the bar, the dock, the window glass, folder icons, widgets and even
the Neovanguard OS logo in the terminal fastfetch. No settings to open.

![Switching wallpapers: the accent color, the terminal and the Neovanguard OS fastfetch change with each one](imagens/cores-0674.gif)

![Six wallpapers, six themes](imagens/temas-neovanguard.jpg)

### Birfrost glass

Bar, dock, menus and windows in their own glass, with a window frame, Qt
style and GTK theme made for Birfree. You can also use just the glass on KDE
Plasma (`./instalar-birfree vidro`).

### Your dock, your way

| Floating | Integrated (a single bar) |
|---|---|
| ![Floating dock](imagens/dock-flutuante.jpg) | ![Integrated dock](imagens/dock-integrada.jpg) |
| **On the side** | **Customize the dock** |
| ![Dock on the side](imagens/dock-lateral.jpg) | ![Customize the dock panel](imagens/personalizar-dock.jpg) |

Magnifier (soft or large), dot or bar indicators, auto-hide, folder stacks
and the trash, all by dragging:

![Soft magnifier on the dock](imagens/dock-lupa-suave.png)

### The dock shows what your apps are doing

A speaker on the icon of the app that is playing (one click mutes the whole
app, browsers included), a progress bar for downloads and copies the app
reports (Chrome, Telegram, Steam and others), and a ring when the app has a
window on another workspace:

![Dock with sound, progress and a window on another workspace](imagens/dock-0674-limpo.png)

### Old-TV animations

Minimize, restore, maximize, dialogs and workspace switching play like an old
tube TV, each with its own variation. Menus, panels and notifications too.
With Reduce motion, everything becomes a short fade. The window math runs in
Rust, inside the compositor.

![Minimizing and restoring a window as an old tube TV](imagens/tv-de-tubo-0674-limpo.gif)

### Apps that open instantly

- **Favorite apps open instantly**: the apps you open most stay pre-opened in
  the background, hidden, frozen (no CPU) and with their memory compressed in
  zram. Clicking the dock only shows the window.
- **Close without closing**, only for apps pinned to the dock: closing one
  keeps it frozen in the background and it reopens at once from the dock.

### Its own pieces

- **Compositor and interface kept apart**: `birfree-compositor` (Wayland) and
  `birfree-shell`. If the interface crashes, your apps stay open.
- **Its own password wallet, bsecretd**, in place of the KDE Wallet, with the
  same vault: saved passwords stay.

### And more

| App menu | Control center |
|---|---|
| ![Menu](imagens/menu-0674-limpo.jpg) | ![Control center](imagens/central-0674-limpo.jpg) |
| **System monitor** | **Overview (Meta+W)** |
| ![System monitor](imagens/monitor.jpg) | ![Window overview](imagens/visao-geral.jpg) |

Wallpaper picker with Meta+Shift+click on the desktop:

![Wallpaper picker](imagens/papel-de-parede.jpg)

## Install

> [!IMPORTANT]
> Read the [notice at the top](#birfree-beta) first: only install on a system
> locked to KDE 6.7.5 / Qt 6.11.2.

Download the latest Release, verify it and install:

```sh
curl -fLO https://github.com/NEOpisa/birfree-beta/releases/latest/download/Birfree-Beta-x86_64.tar.gz
curl -fLO https://github.com/NEOpisa/birfree-beta/releases/latest/download/SHA256SUMS
sha256sum --check SHA256SUMS
tar -xf Birfree-Beta-x86_64.tar.gz
cd Birfree-Beta-x86_64
./instalar-birfree
```

Then log out and log in to **Birfree**. **Birup** (menu › Birup) comes
along: the next versions arrive through it.

### Just Birup

Birup installs and updates Birfree and the Neovanguard apps, and updates
itself. To install only Birup, without downloading Birfree, and choose from
its window:

```sh
curl -fsSL https://github.com/NEOpisa/birfree-beta/releases/latest/download/instalar-birup | bash
```

It only installs what carries the Birfree signature.

### Just one part (also on regular KDE Plasma)

The same installer ships standalone pieces, without the whole desktop:

```sh
./instalar-birfree vidro      # Birfrost glass on Plasma: frame, style, colors, cursor and GTK
./instalar-birfree dock       # the Birfree dock inside Plasma
./instalar-birfree monitor    # the system monitor (Plasma widget)
./instalar-birfree icones     # Birfree Icons
./instalar-birfree terminal   # Birfree Terminal
./instalar-birfree dock monitor   # several at once
./instalar-birfree lista      # what is installed and what the archive contains
```

`./instalar-birfree remover vidro` (or `dock`, `monitor`...) removes only that
part; the glass goes back to the look Plasma had before.

## Update

From **0.6 Beta (0.6.7.0)** on, through **Birup**: it tells you when a new
version is out (at login and every 6 hours) and updates with one click.

On an older version, which does not have Birup yet, the usual command (it
brings Birup along):

```sh
curl -fLO https://raw.githubusercontent.com/NEOpisa/birfree-beta/main/atualizar-birfree
chmod +x atualizar-birfree
./atualizar-birfree
```

It also works if you have one of the old tests (1.0 test 6.x).

## What is in the archive

The packages `birfree` (the desktop), `birfree-compositor` (Birfree's
compositor), `birfree-vidro`, `birfree-dock`, `birfree-sysmon`, `birfree-icons`
and `birfree-terminal`, Birup, the installers,
`VERSOES.txt` (versions and the KDE/Qt stack used to build), `SHA256SUMS` and
the sources in `fontes/Birfree-fontes.tar.gz` (GPL-3.0-or-later).

The installer checks integrity and the KWin/Qt version; if your system is on
a different one, it updates the system once first. After that, `pacman -Syu`
does not update KDE or Qt (`/etc/pacman.d/birfree-congelar.conf`).

## Requirements

- Arch Linux x86_64 (or a pacman-based derivative), with sudo.
- **Exactly KDE/Plasma 6.7.5 and Qt 6.11.2**, locked in pacman (see the
  notice at the top). Birfree does not work on newer versions.
- A graphics card with working Wayland (Birfree is Wayland only; X11 apps run
  through XWayland).
- SDDM as the login screen (the installer applies the Birfree theme to it).

## Independent from KDE Plasma

Birfree is its own desktop with its own packages (`birfree`, `birfree-vidro`,
`birfree-dock`, `birfree-sysmon`, `birfree-icons`, `birfree-terminal`). It does
not need Plasma, and having Plasma installed does not get in its way: on the
login screen, pick **Birfree** or **Plasma** from the session list.

- **Leaving KDE one piece at a time.** Today Birfree still uses some KDE
  pieces under the hood (KWin, System Settings, Dolphin...). Each one is
  replaced by Birfree's own when its turn comes. Starting with 0.6.7, Birfree
  ships its own build of the compositor, installed apart from the one Plasma
  uses.
- The Birfree look (decoration, icons, cursor, GTK theme, colors) applies only
  in the Birfree session. When you log in to Plasma it comes back with the look
  it had; whatever you change inside Plasma stays.
- Still shared by both for now: the login screen theme (SDDM), dark mode in
  browsers (Firefox with Dark Reader, dark Chrome/Chromium/Brave) and the
  KDE/Qt lock on `pacman -Syu` (Plasma stays on the same KDE version Birfree
  uses).
- `./instalar-birfree --migrar` is different: it leaves the machine with
  **only** Birfree and removes Plasma (`--desfazer` brings it back).

## System monitor

On the bar and on the dock at the same time, each with its own measures, order
and style (numbers, bars or rings): CPU, temperature, memory, swap, GPU (AMD,
Intel and NVIDIA), GPU temperature and memory, network, disk, space and
battery. Clicking opens a panel with graphs and the heaviest programs. Choose
in **Settings › Birfree › System monitor** or from the terminal:

```sh
birfree-sysmon dock sim                      # also on the dock
birfree-sysmon mostrar barra cpu,gpu,ram     # what shows on the bar
birfree-sysmon estilo dock aneis             # numeros | barrinhas | aneis
```

The same widget works on Plasma: **Add widgets › System monitor (Birfree)**,
on the desktop or in a panel.

## Customize the dock and the bar

Right-click the dock › **Customize the dock**: the icons wiggle; drag to
reorder, pull out to remove, drop apps from the menu or Dolphin to pin them
and folders to make stacks (the trash too). Magnifier, auto-hide, indicators,
spacing and pieces in the same panel.

Right-click the bar › **Customize the bar**: pieces on the left, center and
right, clock (24 h, seconds, date), style (floating or attached, corners,
solid or transparent glass) and which tray icons show. Both also in
**Settings › Birfree › Bar and dock**.

## Uninstall

Log in to Plasma and run, in the folder of the downloaded archive:

```sh
./instalar-birfree --remover
```

It removes the Birfree packages (all parts), restores the Plasma look, undoes
the KDE/Qt lock on `pacman -Syu` and the previous login screen. Your settings
in `~/.config/birfree*` stay (delete them by hand if you want).

## Built with Rust

Birfree is being written in **Rust**, and the goal is for all of it to be
Rust. Already in Rust today: the shell core (windows, dock, menu, tray,
power, notifications, accent color, via [cxx-qt](https://github.com/KDAB/cxx-qt)),
Birfree Terminal (on `alacritty_terminal`), the session login programs, the
Settings backend, the system monitor, the icon recoloring and the Discord
bridge. The interface is still Qt/QML on top of KWin, and the remaining C++
moves to Rust a little more with each patch.

## How Birfree is made

We use artificial intelligence to audit the code, write the documentation and
provide code insights.

The wallpapers in the screenshots ship with Birfree (Pepper&Carrot, the James
Webb telescope and photos of Brazil); the credits for each one are in
`/usr/share/birfree/wallpapers/CREDITOS.md` after installing.
