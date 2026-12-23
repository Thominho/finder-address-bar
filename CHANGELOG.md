# Changelog

English first, then Czech. / Nejdřív anglicky, pak česky.

## v1.4.4

- **The app is signed with a Developer ID and notarized by Apple.** macOS no longer blocks it when you download it in a browser, so the trip to **Open Anyway** in System Settings is gone.
- After this update macOS may ask once more whether FinderPathBar may control Finder. Allow it; from now on it recognizes the app across updates.
- From this version on, the app only installs updates signed by the same developer.

Česky:

- **Aplikace je podepsaná certifikátem Developer ID a notarizovaná u Applu.** Když ji stáhnete v prohlížeči, macOS ji už neblokuje, takže odpadá cesta do Nastavení systému na **Přesto otevřít**.
- Po této aktualizaci se macOS může ještě jednou zeptat, jestli smí FinderPathBar ovládat Finder. Povolte to; od teď aplikaci pozná i po aktualizaci.
- Od této verze aplikace nainstaluje jen aktualizace podepsané stejným vývojářem.

## v1.4.3

- **The address bar goes together with its window** when you close or minimize it. It used to stay on screen for about half a second after the window was gone, because while Finder animates a window away, macOS holds back every change to other apps' windows. The bar now goes the moment you press the close or minimize button, or ⌘W.
- To make ⌘W work this way, the app handles ⌘W itself while an ordinary Finder window with an address bar is in front, and asks Finder to close that window or tab, exactly as ⌘W would. With Quick Look, a dialog or an Info window in front, ⌘W is left to Finder.
- The bar of a new window, or of one brought back from the Dock, appears sooner.

Česky:

- **Adresní řádek zmizí spolu se svým oknem**, když okno zavřete nebo minimalizujete. Dřív zůstával vidět asi půl vteřiny po zmizení okna, protože když Finder okno animovaně odklízí, macOS mezitím odkládá všechny změny oken jiných aplikací. Teď řádek zmizí hned při stisku tlačítka pro zavření nebo minimalizaci, nebo při ⌘W.
- Aby to šlo i s ⌘W, aplikace tuto zkratku obslouží sama, když je vepředu běžné okno Finderu s adresním řádkem, a požádá Finder o zavření okna nebo panelu, stejně jako by to udělalo ⌘W. Když je vepředu náhled, dialog nebo okno Informací, nechá ⌘W Finderu.
- Řádek nového okna nebo okna vráceného z Docku se objeví dřív.

## v1.4.2

- When an update check cannot reach GitHub, for example because the network is not up yet right after login, it is tried again after 1, 5, 15 and 30 minutes and then every hour, instead of six hours later.

Česky:

- Když kontrola aktualizací nezastihne GitHub, třeba proto, že hned po přihlášení ještě nejede síť, zkusí se znovu po 1, 5, 15 a 30 minutách a pak každou hodinu, místo až za šest hodin.

## v1.4.1

- Dropping files on a folder name no longer takes the keyboard away from Finder.

Česky:

- Přetažení souborů na název složky už Finderu nebere klávesnici.

## v1.4.0

- **Subfolders from the path:** the › after a folder lists its subfolders, like in Windows Explorer. The … at the start lists the folders that do not fit.
- **Right-click menu** on a folder name or empty space in the bar: open in a new window, open in the terminal or VS Code, copy the path. ⌘-click or a middle click opens a folder in a new window.
- **Drop files on a folder name** to move them there, like on Finder's own path bar; ⌥ copies, and to another disk they are copied unless ⌘ is held. Finder does the work; when names are taken it asks whether to replace them.
- **`cmd` or `terminal`** typed into the bar opens the terminal in the folder, like in Windows Explorer; **`code`** opens VS Code. A file or folder of that name still wins. `defaults write local.finderpathbar terminal com.googlecode.iterm2` picks another terminal.
- **No diacritics needed:** `ucetnictvi` finds `Účetnictví` in suggestions, with Tab and with Enter.

Česky:

- **Podsložky přímo z cesty:** › za složkou nabídne její podsložky, jako v Průzkumníku Windows. … na začátku nabídne složky, které se nevešly.
- **Nabídka na pravém tlačítku** u názvu složky nebo v prázdném místě řádku: otevřít v novém okně, otevřít v terminálu nebo ve VS Code, kopírovat cestu. ⌘-klik nebo kliknutí prostředním tlačítkem otevře složku v novém okně.
- **Přetažení souborů na název složky** je do ní přesune, stejně jako na řádku cesty Finderu; s ⌥ se zkopírují a na jiný disk se kopírují, pokud nedržíte ⌘. Práci udělá Finder; když už tam položky stejného jména jsou, zeptá se, jestli je nahradit.
- **`cmd` nebo `terminal`** napsané do řádku otevře ve složce terminál, jako v Průzkumníku Windows; **`code`** otevře VS Code. Soubor nebo složka toho jména má dál přednost. Jiný terminál nastavíte příkazem `defaults write local.finderpathbar terminal com.googlecode.iterm2`.
- **Bez diakritiky:** `ucetnictvi` najde `Účetnictví` v návrzích, s Tabem i s Enterem.

## v1.3.0

- **⌘L or ⌃L** jumps into the address bar of the front Finder window, like ⌘L in a browser or Ctrl+L in Windows Explorer.
- **Clickable path:** the bar shows folder names you can click to go there. Click empty space in the bar to type.
- **Suggestions while typing:** recent paths and matching folders in a list under the bar; ↓ and ↑ move through it.
- **Windows network paths** such as `\\server\share` open as `smb://server/share`.
- Folder names appear in the system language, as in Finder.
- **The path updates right away** after going back, forward or into a folder, instead of up to a second later. Finder is also asked far less often, which takes load off it.

Česky:

- **⌘L nebo ⌃L** skočí do adresního řádku předního okna Finderu, jako ⌘L v prohlížeči nebo Ctrl+L v Průzkumníku.
- **Klikací cesta:** řádek ukazuje názvy složek, na které jde kliknout a přejít do nich. Kliknutím do prázdného místa začnete psát.
- **Návrhy při psaní:** naposledy zadané cesty a odpovídající složky v seznamu pod řádkem; ↓ a ↑ jím procházejí.
- **Síťové cesty z Windows** jako `\\server\sdileni` se otevřou jako `smb://server/sdileni`.
- Názvy složek jsou v jazyce systému, stejně jako ve Finderu.
- **Cesta se aktualizuje hned** po přechodu zpět, vpřed nebo do složky, ne až za vteřinu. Finder se navíc ptá mnohem méně často, takže ho aplikace tolik nezatěžuje.

## v1.2.0

- Updates itself from this project's releases. Turn it off or check by hand in the menu bar icon.
- A path to a file opens it in its default app; a path to an app starts it.
- Web addresses open in the browser: `https://…`, `http://…`, and `www.…` or a common domain such as `seznam.cz` when no file of that name exists.

Česky:

- Sama se aktualizuje z vydání tohoto projektu. Vypnout nebo zkontrolovat ručně jde v nabídce u ikony v řádku nabídek.
- Cesta k souboru ho otevře ve výchozí aplikaci, cesta k aplikaci ji spustí.
- Webové adresy se otevřou v prohlížeči: `https://…`, `http://…`, a `www.…` nebo běžná doména jako `seznam.cz`, pokud neexistuje soubor toho jména.

## v1.1.0

- On first launch the app offers to start at login, so the bar does not disappear after a restart.

Česky:

- Při prvním spuštění aplikace nabídne spouštění po přihlášení, aby řádek po restartu nezmizel.

## v1.0.0

- First release: an editable address bar under the toolbar of every Finder window.

Česky:

- První vydání: editovatelný adresní řádek pod panelem nástrojů každého okna Finderu.
