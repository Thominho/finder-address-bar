<div align="center">

# Finder Address Bar

**The editable address bar of Windows Explorer, in every macOS Finder window.**<br>
Type or paste a path, press Enter, and the window goes there.

[![Latest release](https://img.shields.io/github/v/release/Thominho/finder-address-bar?label=release&color=0a84ff)](https://github.com/Thominho/finder-address-bar/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/Thominho/finder-address-bar/total?color=34c759)](https://github.com/Thominho/finder-address-bar/releases)
[![macOS 13 or later](https://img.shields.io/badge/macOS-13%2B-555?logo=apple&logoColor=white)](#requirements)
[![MIT license](https://img.shields.io/github/license/Thominho/finder-address-bar?color=555)](LICENSE)

**English** · [Čeština](README.cs.md)

</div>

<br>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/subfolders-dark.gif">
    <img src="docs/subfolders-light.gif" alt="The address bar in a Finder window: the › after a folder lists its subfolders, and picking one goes there">
  </picture>
</p>

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/Thominho/finder-address-bar/main/install.sh | bash
```

Paste into Terminal and press Enter. The app lands in Applications, starts, and from then on updates itself. Prefer to download it or build it yourself? See [other ways to install](#other-ways-to-install).

## Why

Finder shows you where you are, but it does not let you simply type where you want to go. The built-in *Go to Folder* (⇧⌘G) is a dialog you have to open every time, and the path bar at the bottom of the window is read-only. If you come from Windows, or you copy paths from a terminal, a chat or documentation all day, you miss the address bar.

## What it does

### Type where you want to go

Press <kbd>⌘</kbd> <kbd>L</kbd> or click empty space in the bar, then type or paste a path. Suggestions show up as you type; <kbd>Tab</kbd> or a click completes, <kbd>Enter</kbd> goes there.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/typing-dark.gif">
    <img src="docs/typing-light.gif" alt="⌘L, typing in, picking Invoices 2026 from the suggestions">
  </picture>
</p>

- Understands `~`, `..`, `file://`, quoted paths and `My\ Folder` from the shell.
- No diacritics needed: `ucetnictvi` finds `Účetnictví`.
- Files open in their app, apps start, `\\server\share` opens as `smb://`, web addresses open in the browser.

### Click through the path

The path shows as folder names; click one to go there. The **›** after a folder lists its subfolders, like in Windows Explorer, and the **…** at the start lists the folders that do not fit. <kbd>⌘</kbd>-click or a middle click opens a folder in a new window.

### Work with folders

Drop files on a folder name to move them there, like on Finder's own path bar. Hold <kbd>⌥</kbd> to copy instead.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/drop-dark.gif">
    <img src="docs/drop-light.gif" alt="Dragging old-banner.png onto Projects in the address bar moves it there">
  </picture>
</p>

- Right-click a folder name to open it in a new window, the terminal or VS Code, or to copy its path.
- Type `cmd` or `terminal` to open the terminal in the current folder, `code` for VS Code.

### Stays out of the way

- One bar per window, following it as you move or resize it.
- No code injection, SIP stays on. The only permission is *Automation → Finder*; no Accessibility, no Screen Recording.
- English and Czech, updates itself from this repository's releases.

## Keys and clicks

| Do this | To |
| --- | --- |
| <kbd>⌘</kbd> <kbd>L</kbd> or <kbd>⌃</kbd> <kbd>L</kbd> | type in the bar of the front Finder window (while Finder is active) |
| Click a folder name | go to that folder |
| Click **›** after a folder | choose one of its subfolders |
| Right-click a folder name | open it in a new window, the terminal or VS Code, copy its path |
| <kbd>⌘</kbd>-click a folder name | open it in a new window |
| Drop files on a folder name | move them there; with <kbd>⌥</kbd> copy, with <kbd>⌘</kbd> move even to another disk |
| Click empty space in the bar | type a path; the whole path is selected |
| Type `cmd`, `terminal` or `code` | open the folder in the terminal or VS Code |
| <kbd>Enter</kbd> | go to the folder, open the file or the web address |
| <kbd>Tab</kbd> | complete a folder name |
| <kbd>↓</kbd> <kbd>↑</kbd> | move through the suggestions |
| <kbd>Esc</kbd> | close the suggestions; press again to stop typing |

The menu bar icon has the placement (below the toolbar, or at the bottom over Finder's path bar), fine position adjustment, launch at login, updates and quit.

## Requirements

macOS 13 or later, Apple silicon or Intel. Developed and tested on macOS 26 (Tahoe) only; on other versions the bar may sit a few points off, see [Tuning](#tuning).

## Other ways to install

The [one command](#install) above is the easiest way: nothing to build, no Xcode, nothing to move around.

<details>
<summary><b>Download the app instead</b></summary>
<br>

1. Download **[FinderPathBar.zip](https://github.com/Thominho/finder-address-bar/releases/latest/download/FinderPathBar.zip)** and double-click it to unpack.
2. Drag `FinderPathBar` into the Applications folder and open it.
3. macOS asks once whether to open an app downloaded from the internet. Click **Open**. The app is signed with a Developer ID and notarized by Apple.

</details>

<details>
<summary><b>Build from source</b></summary>
<br>

Needs Xcode or the Command Line Tools (`xcode-select --install`).

```bash
git clone https://github.com/Thominho/finder-address-bar.git
cd finder-address-bar
./build.sh
open FinderPathBar.app
```

</details>

### First launch

1. The app offers two settings, both ticked. Keep them and click **Continue**:
   - **Reserve a row in Finder**: Finder then keeps an empty row under the toolbar (its tab bar) and the address bar sits exactly on it, so it covers nothing. New Finder windows get the row automatically; in windows that are already open choose **View → Show Tab Bar** once.
   - **Start at login**: otherwise the bar disappears after a restart until you open the app again.
2. macOS asks whether FinderPathBar may **control Finder**. Allow it, otherwise the app cannot read or change the folder a window shows.
3. A folder icon appears in the menu bar. Everything else is in its menu.

> [!NOTE]
> Without the reserved row the bar still works, but it lies over the column headers in list view, or over the top of the first item in the other views.

## More

<details>
<summary><b>How it works</b></summary>
<br>

Finder cannot be extended with a real toolbar row, so this is a small background app that draws the bar itself:

1. It asks Finder over AppleScript which windows are open and which folder each one shows.
2. It reads the window positions from the window server.
3. It places a borderless panel over each Finder window and keeps it above that window, so the panel looks like part of the window.
4. When you press Enter it tells Finder to point that window at the new folder. Files and web addresses go to the app that opens them.

</details>

<details>
<summary><b>Updates</b></summary>
<br>

When it starts and then every six hours, the app looks at the latest release of this repository. If GitHub cannot be reached, for example right after login before the network is up, it tries again after a few minutes. If there is a newer version it downloads it, checks that it is the same app in the announced version, intact and signed by the same developer, replaces itself and restarts. If you are typing in the bar at that moment, it waits.

- **Update Automatically** in the menu bar icon turns this off.
- **Check for Updates…** checks right away and tells you the result.
- Versions 1.0 and 1.1 cannot update themselves yet. Run the install command once more to get the current version; from then on updates are automatic.
- The app can only replace itself where it is allowed to write, which is normally the case in Applications.
- Releases are built by GitHub Actions straight from the tagged source ([release.yml](.github/workflows/release.yml)); what changed is in the [changelog](CHANGELOG.md).

</details>

<details id="tuning">
<summary><b>Tuning</b></summary>
<br>

**Move Up 1 pt** and **Move Down 1 pt** in the menu shift the bar if it does not line up.

The layout numbers can be changed with `defaults`, for example:

```bash
defaults write local.finderpathbar toolbarHeight -float 52
```

| Key | Default | Meaning |
| --- | --- | --- |
| `toolbarHeight` | 52 | Height of the Finder toolbar |
| `titlebarHeight` | 28 | Height of the title bar when the toolbar is hidden |
| `barHeight` | 28 | Height of the address bar |
| `sidebarGap` | 8 | Gap between the sidebar and the file area |
| `pathBarHeight` | 30 | Height of Finder's path bar (bottom placement) |
| `statusBarHeight` | 28 | Height of Finder's status bar (bottom placement) |
| `windowCornerRadius` | 26 | Corner radius of the window (bottom placement) |
| `terminal` | `com.apple.Terminal` | Bundle ID of the terminal for `cmd` and *Open in Terminal*, e.g. `com.googlecode.iterm2` |

If something misbehaves, `defaults write local.finderpathbar debug -bool true` makes the app log what it does (see Console.app).

</details>

<details>
<summary><b>Troubleshooting</b></summary>
<br>

- **The bar is gone after a restart.** The app is not running. Open FinderPathBar from Applications and turn on **Launch at Login** in its menu bar icon.
- **The bar is there but shows no path.** FinderPathBar is not allowed to control Finder. Allow it in **System Settings → Privacy & Security → Automation**.

</details>

<details>
<summary><b>Limitations</b></summary>
<br>

- It is an overlay, so it trails a fraction of a second behind while you drag or resize a window.
- With more than one tab in a window, Finder's tab strip takes the reserved row. In that window the bar moves to the bottom, over Finder's path bar.
- The **+** button for a new tab is hidden under the bar. ⌘T still works.
- *Open in New Window* cannot open a tab instead: Finder offers no way to do that without the Accessibility permission.
- Tested on macOS 26 with the default Finder toolbar. Other versions and toolbar styles may need the tuning above.

</details>

<details>
<summary><b>Uninstall</b></summary>
<br>

Turn off **Launch at Login** in the menu bar icon, quit, and delete the app. In Finder choose **View → Hide Tab Bar** if you do not want the empty row. To remove the settings:

```bash
defaults delete local.finderpathbar
```

</details>

## You might also find this useful

**[Universal Self-Control](https://github.com/Thominho/universal-self-control)** – one keyboard and mouse for two Macs, but the cursor keeps escaping to the other one? This menu bar app keeps them on the Mac you choose. It can also turn off the MacBook's built-in keyboard and trackpad.

---

<div align="center">

⭐ **If this saves you some clicking, please give the repo a star.** It is the only way we find out that it is useful to someone.

[MIT license](LICENSE)

</div>
