<div align="center">

# Adresní řádek pro Finder

**Editovatelný adresní řádek z Průzkumníka Windows v každém okně Finderu na macOS.**<br>
Napíšete nebo vložíte cestu, stisknete Enter a okno na ni přejde.

[![Poslední vydání](https://img.shields.io/github/v/release/Thominho/finder-address-bar?label=vyd%C3%A1n%C3%AD&color=0a84ff)](https://github.com/Thominho/finder-address-bar/releases/latest)
[![Stažení](https://img.shields.io/github/downloads/Thominho/finder-address-bar/total?label=sta%C5%BEen%C3%AD&color=34c759)](https://github.com/Thominho/finder-address-bar/releases)
[![macOS 13 nebo novější](https://img.shields.io/badge/macOS-13%2B-555?logo=apple&logoColor=white)](#požadavky)
[![Licence MIT](https://img.shields.io/github/license/Thominho/finder-address-bar?label=licence&color=555)](LICENSE)

[English](README.md) · **Čeština**

</div>

<br>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/subfolders-dark.gif">
    <img src="docs/subfolders-light.gif" alt="Adresní řádek v okně Finderu: › za složkou nabídne její podsložky a výběrem do nich přejdete">
  </picture>
</p>

## Instalace

```bash
curl -fsSL https://raw.githubusercontent.com/Thominho/finder-address-bar/main/install.sh | bash
```

Vložte do Terminálu a stiskněte Enter. Aplikace se uloží do složky Aplikace, spustí se a dál se aktualizuje sama. Chcete ji raději stáhnout nebo sestavit sami? Viz [další způsoby instalace](#další-způsoby-instalace).

## K čemu to je

Finder ukáže, kde jste, ale nedovolí jednoduše napsat, kam chcete. Vestavěné *Přejít do složky* (⇧⌘G) je dialog, který musíte pokaždé otevřít, a řádek cesty dole v okně se nedá upravovat. Kdo přešel z Windows nebo celý den kopíruje cesty z terminálu, chatu a dokumentace, tomu adresní řádek chybí.

## Co umí

### Napište, kam chcete

Stiskněte <kbd>⌘</kbd> <kbd>L</kbd> nebo klikněte do prázdného místa v řádku a napište nebo vložte cestu. Při psaní se nabízejí návrhy; <kbd>Tab</kbd> nebo kliknutí doplní, <kbd>Enter</kbd> přejde.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/typing-dark.gif">
    <img src="docs/typing-light.gif" alt="⌘L, napsat in, vybrat Invoices 2026 z návrhů">
  </picture>
</p>

- Rozumí `~`, `..`, `file://`, cestám v uvozovkách i `Moje\ složka` ze shellu.
- Diakritika není potřeba: `ucetnictvi` najde `Účetnictví`.
- Soubory se otevřou ve své aplikaci, aplikace se spustí, `\\server\sdileni` se otevře jako `smb://`, webové adresy v prohlížeči.

### Proklikejte se cestou

Cesta se ukazuje jako názvy složek; kliknutím do složky přejdete. **›** za složkou nabídne její podsložky, jako v Průzkumníku Windows, a **…** na začátku nabídne složky, které se nevešly. <kbd>⌘</kbd>-klik nebo kliknutí prostředním tlačítkem otevře složku v novém okně.

### Práce se složkami

Soubory přetažené na název složky se do ní přesunou, stejně jako na řádku cesty Finderu. S <kbd>⌥</kbd> se místo toho zkopírují.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/drop-dark.gif">
    <img src="docs/drop-light.gif" alt="Přetažení old-banner.png na Projects v adresním řádku ho tam přesune">
  </picture>
</p>

- Pravým tlačítkem na název složky ji otevřete v novém okně, v terminálu nebo ve VS Code, případně zkopírujete její cestu.
- Napište `cmd` nebo `terminal` a v aktuální složce se otevře terminál, `code` otevře VS Code.

### Nepřekáží

- Každé okno má vlastní řádek, který se s oknem přesouvá a mění velikost.
- Žádná injektáž kódu, SIP zůstává zapnutá. Jediné oprávnění je *Automatizace → Finder*; žádné Zpřístupnění ani Nahrávání obrazovky.
- Česky i anglicky, aktualizuje se sama z vydání tohoto repozitáře.

## Ovládání

| Co udělat | K čemu |
| --- | --- |
| <kbd>⌘</kbd> <kbd>L</kbd> nebo <kbd>⌃</kbd> <kbd>L</kbd> | psát do řádku předního okna Finderu (když je aktivní Finder) |
| Kliknout na název složky | přejít do té složky |
| Kliknout na **›** za složkou | vybrat některou z jejích podsložek |
| Pravým tlačítkem na název složky | otevřít ji v novém okně, v terminálu nebo ve VS Code, zkopírovat cestu |
| <kbd>⌘</kbd>-klik na název složky | otevřít ji v novém okně |
| Přetáhnout soubory na název složky | přesunout je tam; s <kbd>⌥</kbd> zkopírovat, s <kbd>⌘</kbd> přesunout i na jiný disk |
| Kliknout do prázdného místa v řádku | napsat cestu; celá cesta se označí |
| Napsat `cmd`, `terminal` nebo `code` | otevřít složku v terminálu nebo ve VS Code |
| <kbd>Enter</kbd> | přejít do složky, otevřít soubor nebo webovou adresu |
| <kbd>Tab</kbd> | doplnit název složky |
| <kbd>↓</kbd> <kbd>↑</kbd> | procházet návrhy |
| <kbd>Esc</kbd> | zavřít návrhy; podruhé ukončit psaní |

Ikona v řádku nabídek nabízí umístění (pod panelem nástrojů, nebo dole místo řádku cesty Finderu), jemný posun, spouštění po přihlášení, aktualizace a ukončení.

## Požadavky

macOS 13 nebo novější, Apple silicon i Intel. Vyvíjeno a zkoušeno jen na macOS 26 (Tahoe); na jiných verzích může řádek sedět o pár bodů vedle, viz [Doladění](#doladění).

## Další způsoby instalace

[Jeden příkaz](#instalace) nahoře je nejjednodušší: nic se nesestavuje, Xcode není potřeba a nic se nikam nepřetahuje.

<details>
<summary><b>Raději stáhnout aplikaci</b></summary>
<br>

1. Stáhněte **[FinderPathBar.zip](https://github.com/Thominho/finder-address-bar/releases/latest/download/FinderPathBar.zip)** a dvojklikem ho rozbalte.
2. Přetáhněte `FinderPathBar` do složky Aplikace a otevřete ho.
3. macOS se jednou zeptá, jestli otevřít aplikaci staženou z internetu. Klikněte na **Otevřít**. Aplikace je podepsaná certifikátem Developer ID a notarizovaná u Applu.

</details>

<details>
<summary><b>Sestavení ze zdrojového kódu</b></summary>
<br>

Potřebujete Xcode nebo Command Line Tools (`xcode-select --install`).

```bash
git clone https://github.com/Thominho/finder-address-bar.git
cd finder-address-bar
./build.sh
open FinderPathBar.app
```

</details>

### První spuštění

1. Aplikace nabídne dvě volby, obě zaškrtnuté. Nechte je tak a klikněte na **Pokračovat**:
   - **Vyhradit ve Finderu řádek**: Finder pak pod panelem nástrojů drží prázdný řádek (řádek panelů) a adresní řádek leží přesně na něm, takže nic nezakrývá. Nová okna Finderu ho dostanou automaticky; v oknech, která už jsou otevřená, jednou zvolte **Zobrazení → Zobrazit řádek panelů**.
   - **Spouštět po přihlášení**: jinak řádek po restartu zmizí, dokud aplikaci znovu neotevřete.
2. macOS se zeptá, jestli smí FinderPathBar **ovládat Finder**. Povolte to, jinak aplikace nezjistí ani nezmění složku, kterou okno zobrazuje.
3. V řádku nabídek se objeví ikona složky. Všechno ostatní je v její nabídce.

> [!NOTE]
> Bez vyhrazeného řádku adresní řádek funguje taky, jen v zobrazení seznamu leží přes záhlaví sloupců a v ostatních zobrazeních přes horní část první položky.

## Další informace

<details>
<summary><b>Jak to funguje</b></summary>
<br>

Finder nejde rozšířit o skutečný řádek v panelu nástrojů, takže jde o malou aplikaci na pozadí, která si řádek kreslí sama:

1. Přes AppleScript se Finderu ptá, která okna jsou otevřená a jakou složku zobrazují.
2. Polohu oken čte z window serveru.
3. Přes každé okno Finderu položí panel bez rámečku a drží ho nad tím oknem, takže vypadá jako součást okna.
4. Po stisku Enteru řekne Finderu, aby dané okno přepnul na novou složku. Soubory a webové adresy předá aplikaci, která je otevře.

</details>

<details>
<summary><b>Aktualizace</b></summary>
<br>

Při spuštění a pak každých šest hodin se aplikace podívá na nejnovější vydání tohoto repozitáře. Když se ke GitHubu nedostane, třeba hned po přihlášení, než se připojí síť, zkusí to znovu za pár minut. Když najde novější verzi, stáhne ji, ověří, že jde o stejnou aplikaci v ohlášené verzi, neporušenou a podepsanou stejným vývojářem, nahradí se a znovu spustí. Pokud zrovna píšete do řádku, počká.

- Volba **Automaticky aktualizovat** v nabídce u ikony v řádku nabídek to vypne.
- **Zkontrolovat aktualizace…** zkontroluje hned a řekne výsledek.
- Verze 1.0 a 1.1 se samy aktualizovat neumí. Spusťte instalační příkaz ještě jednou a dostanete aktuální verzi; od ní už aktualizace probíhají samy.
- Aplikace se umí nahradit jen tam, kam smí zapisovat, což ve složce Aplikace normálně platí.
- Vydání sestavuje GitHub Actions přímo z označeného zdrojového kódu ([release.yml](.github/workflows/release.yml)); co se změnilo, je v [seznamu změn](CHANGELOG.md).

</details>

<details id="doladění">
<summary><b>Doladění</b></summary>
<br>

Volby **Posunout o bod výš** a **Posunout o bod níž** v nabídce řádek posunou, pokud nesedí.

Rozměry se dají změnit příkazem `defaults`, například:

```bash
defaults write local.finderpathbar toolbarHeight -float 52
```

| Klíč | Výchozí | Význam |
| --- | --- | --- |
| `toolbarHeight` | 52 | Výška panelu nástrojů Finderu |
| `titlebarHeight` | 28 | Výška záhlaví okna, když je panel nástrojů skrytý |
| `barHeight` | 28 | Výška adresního řádku |
| `sidebarGap` | 8 | Mezera mezi bočním panelem a oblastí se soubory |
| `pathBarHeight` | 30 | Výška řádku cesty Finderu (umístění dole) |
| `statusBarHeight` | 28 | Výška stavového řádku Finderu (umístění dole) |
| `windowCornerRadius` | 26 | Zaoblení rohu okna (umístění dole) |
| `terminal` | `com.apple.Terminal` | Bundle ID terminálu pro `cmd` a *Otevřít v terminálu*, např. `com.googlecode.iterm2` |

Když se něco chová divně, příkaz `defaults write local.finderpathbar debug -bool true` zapne výpis toho, co aplikace dělá (viz aplikace Konzole).

</details>

<details>
<summary><b>Když něco nefunguje</b></summary>
<br>

- **Po restartu řádek zmizel.** Aplikace neběží. Otevřete FinderPathBar ze složky Aplikace a v nabídce u její ikony v řádku nabídek zapněte **Spouštět po přihlášení**.
- **Řádek je vidět, ale neukazuje cestu.** FinderPathBar nemá povolení ovládat Finder. Povolte ho v **Nastavení systému → Soukromí a zabezpečení → Automatizace**.

</details>

<details>
<summary><b>Omezení</b></summary>
<br>

- Je to překryv, takže se při tažení nebo změně velikosti okna o zlomek vteřiny opožďuje.
- Když má okno víc panelů, vyhrazený řádek zabere lišta panelů Finderu. V takovém okně se adresní řádek přesune dolů, přes řádek cesty Finderu.
- Tlačítko **+** pro nový panel je pod řádkem schované. ⌘T funguje dál.
- *Otevřít v novém okně* neumí místo okna otevřít panel: Finder k tomu bez oprávnění Zpřístupnění nenabízí žádnou cestu.
- Zkoušeno na macOS 26 s výchozím panelem nástrojů Finderu. Jiné verze a styly panelu můžou potřebovat doladění popsané výše.

</details>

<details>
<summary><b>Odinstalace</b></summary>
<br>

V nabídce u ikony v řádku nabídek vypněte **Spouštět po přihlášení**, aplikaci ukončete a smažte. Pokud nechcete prázdný řádek, zvolte ve Finderu **Zobrazení → Skrýt řádek panelů**. Nastavení odstraníte takto:

```bash
defaults delete local.finderpathbar
```

</details>

## Mohlo by se vám hodit i toto

**[Universal Self-Control](https://github.com/Thominho/universal-self-control/blob/main/README.cs.md)** – máte jednu klávesnici a myš pro dva Macy a kurzor vám pořád utíká na ten druhý? Tahle aplikace v horní liště je udrží na Macu, který si vyberete. Umí i vypnout vestavěnou klávesnici a trackpad MacBooku.

---

<div align="center">

⭐ **Pokud vám to usnadnilo práci, budeme rádi za hvězdičku.** Jinak se nedozvíme, že to někomu k něčemu je.

[Licence MIT](LICENSE)

</div>
