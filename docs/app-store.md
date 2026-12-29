# App-Store-Unterlagen

Vorbereitete Texte und Angaben für den Eintrag in App Store Connect. Zeichenzahlen sind Apples Obergrenzen. Stand: Version 1.0.1, Texte am 29.12.2026 ergänzt: Die neuen Funktionen stehen in der Beschreibung in ihren Abschnitten, dazu „Neue Funktionen“, ein Werbetext zur Version und Hinweise für die Prüfung. Version 1.0 ist am 29.12.2026 erschienen.

## Grunddaten

| Feld | Wert |
|---|---|
| Name (30) | Bleistift – Texteditor (Deutsch), Bleistift – Text Editor (Englisch) |
| Untertitel (30) | Für Text, Markup und Code |
| Bundle-ID | com.stefanradermacher.bleistift |
| SKU | bleistift-macos |
| Primäre Sprache | Deutsch (zusätzlich Englisch) |
| Kategorie | Produktivität (zweite: Entwicklerwerkzeuge) |
| Altersfreigabe | 4+ |
| Preis | Kostenlos, mit In-App-Käufen |
| Copyright | 2026 Stefan Radermacher |
| Support-URL | https://stefanradermacher.com/projects/bleistift/support |
| Marketing-URL | https://stefanradermacher.com/projects/bleistift |
| Datenschutz-URL | https://stefanradermacher.com/projects/bleistift/datenschutz |

Die englischen Fassungen, USA und UK, heißen „Bleistift – Text Editor“, passend zu „Leser – PDF Reader“ und „Motiv – Image Viewer“. Der deutsche Eintrag heißt entsprechend „Bleistift – Texteditor“, wie „Leser – PDF-Betrachter“; das hilft bei der Suche, weil Apple den Namen stärker gewichtet als die Schlüsselwörter. Auf dem Mac selbst heißt die App nur „Bleistift“, im Fließtext ohne Artikel. Der Eintrag in App Store Connect ist im November 2026 neu angelegt worden; der frühere Eintrag „Schreibmaschine“ (Bundle-ID com.stefanradermacher.schreibmaschine) ist nach der Umbenennung entfernt worden. Weil „Texteditor“ und „Editor“ schon im Namen stehen und „Text“, „Markup“ und „Code“ im Untertitel, wiederholen die Schlüsselwörter sie nicht; Apple durchsucht Name, Untertitel und Schlüsselwörter gemeinsam.

Die Beschreibung folgt dem Leitsatz: Sie beginnt mit den drei Abschnitten Text, Markup und Code, damit gleich sichtbar wird, dass Markdown und andere Auszeichnungssprachen ein Schwerpunkt sind, nicht nur eine Vorschau nebenbei.

## Werbetext (170)

Texteditor für Text, Markup und Code: Markdown gestaltet und mit Vorschau, Suchleiste, Textbefehle, Gliederung, eine Sitzung, die nichts vergisst. Kostenlos, werbefrei.

Für Version 1.0.1 **statt** des allgemeinen Texts eintragen. Nach einigen Wochen wieder den allgemeinen nehmen; der Werbetext lässt sich ohne neue Version ändern.

Neu in 1.0.1: Markdown auch ganz als Vorschau, Log-Dateien, die mitlaufen, LaTeX mit Sprung ins PDF, C, C++ und Java. Kostenlos, werbefrei.

## Beschreibung (4000)

Bleistift ist ein Texteditor für den Mac, für Text, Markup und Code: für einfachen Text, den man oft umformt, für Notizen und Dokumente in Markdown und genauso für Quelltexte. Kein IDE-Ersatz, sondern ein Werkzeug zum Schreiben. Keine Anmeldung, keine Werbung.

Text
• Menü „Text“ mit Befehlen für Zeilen, Absätze, Leerraum, Schreibweise, Spalten und Kodierungen, etwa Zeilen sortieren und verbinden oder Dubletten entfernen
• Ohne Auswahl wirkt jeder Befehl auf das, was sinnvoll ist, vom Wort bis zum Dokument
• Befehlspalette: jeder Befehl mit ein paar Buchstaben erreichbar
• Schreibmaschinen-Modus, der die aktuelle Zeile in der Mitte hält, Fokus-Modus und ablenkungsfreier Vollbildmodus

Markup
• Markdown gestaltet direkt im Text: Überschriften, Fett, Kursiv, Code, Links und Zitate, die Zeichen bleiben dabei sichtbar
• Listen, Aufgaben und Zitate setzen sich beim Zeilenumbruch fort; Fett, Kursiv, Code und Links per Tastenkürzel
• Vorschau neben dem Text, die beim Tippen mitläuft, oder allein im ganzen Fenster; Druck fertig gesetzt wie in der Vorschau
• Markdown-Tabellen auf einen Befehl ausrichten, JSON formatieren oder verkleinern
• HTML, XML, YAML, JSON und CSS mit Syntaxhervorhebung, die meisten auch mit Gliederung
• LaTeX mit Syntaxhervorhebung und Gliederung; mit SyncTeX springst du aus dem Text zur Stelle im PDF und zurück

Code
• Syntaxhervorhebung für Swift, C, C++, Java, PHP, JavaScript, Python, Shell, SQL, Lua und weitere Sprachen; eigene Sprachen als kleine YAML-Dateien
• Gliederung: Mit ⇧⌘O springst du zu jeder Überschrift, Klasse und Funktion
• Klammern und Anführungszeichen schließen sich selbst, Vorkommen des ausgewählten Worts sind hervorgehoben
• Einrückung, Zeilen- und Blockkommentare, Code-Faltung
• Mehrere Einfügemarken und Blockauswahl, Lesezeichen, geteilte Ansicht
• Log-Dateien öffnen am Ende und laufen mit, Fehler und Warnungen sind farbig

Suchen und ersetzen
• Suchleiste im Fenster, mit Trefferzahl und allen Treffern hervorgehoben
• Groß-/Kleinschreibung, ganze Wörter, reguläre Ausdrücke mit Vorschau beim Ersetzen, Suche in der Auswahl
• Suchen und Ersetzen in allen offenen Dokumenten, Gehe zu Zeile und Spalte

Vergleichen
• Zwei Texte nebeneinander, Zeile für Zeile ausgerichtet: ein Dokument mit seiner gesicherten Fassung, der Zwischenablage, einem anderen Dokument oder einer Datei
• Unterschiede mit einem Klick übernehmen, das Ergebnis als Unified Diff weitergeben
• Das Lineal zeigt, welche Zeilen seit dem letzten Sichern neu oder geändert sind

Inspektor
• Eine Seitenleiste mit allem über Datei und Text, von der Kodierung bis zur Lesedauer, und der Gliederung zum Filtern und Springen
• Zeigt das Zeichen an der Einfügemarke mit Unicode-Namen, auch geschützte Leerzeichen

Eigene Skripte
• Eigene Befehle als Skripte in jeder Sprache, die auf dem Mac läuft; sie bekommen die Auswahl oder das Dokument und geben Text zurück

Nichts geht verloren
• Eine eigene Sitzung stellt Fenster, Tabs und ungesicherte Texte wieder her, auch nach einem Absturz
• Beim Beenden keine Nachfragen
• Eine Datei aus dem Finder öffnet genau diese Datei, nicht die alte Sitzung
• Merkt sich für jede Datei Position, Auswahl und Darstellung

Für jede Datei
• Erkennt Zeichenkodierung und Zeilenenden und behält sie beim Sichern bei
• Ändert ein anderes Programm die Datei, lädt Bleistift sie neu oder fragt nach
• Auch Dateien mit vielen Megabyte öffnen in einem Augenblick
• Drucken mit Zeilennummern, Syntaxfarben, Kopf- und Fußzeile
• Tabs oder Fenster, schneller Wechsel zwischen offenen Dokumenten

Ehrlich und offen
• Kostenlos und quelloffen unter der Apache-Lizenz 2.0
• Keine Werbung, kein Tracking, keine Analyse
• Bleistift baut selbst keine Verbindung ins Internet auf; nur das freiwillige Trinkgeld läuft über den App Store. Deine Texte und Einstellungen bleiben auf deinem Mac
• Wer mag, kann die Entwicklung mit einem freiwilligen Trinkgeld unterstützen. Es schaltet nichts frei, Bleistift bleibt vollständig kostenlos.

## Schlüsselwörter (100, mit Komma, ohne Leerzeichen)

Markdown,HTML,JSON,YAML,Vergleich,Diff,Syntax,Suchen,Ersetzen,Notizen,Skripte,Schreiben,LaTeX,Log

## Neue Funktionen (4000)

Neu in Version 1.0.1

• Markdown in drei Ansichten: nur Text, Text und Vorschau oder nur die Vorschau im ganzen Fenster. Umschalten in der Statusleiste oder mit ⌃⌥⌘P, ⌥⌘P und ⌃⌘P; Suche und Gliederung funktionieren auch in der Vorschau. In welcher Ansicht Markdown-Dateien öffnen, legst du in den Einstellungen fest
• Log-Dateien öffnen am Ende und laufen mit, wenn neue Zeilen dazukommen. Fehler, Warnungen und Stacktraces sind farbig, und mit ⇧⌘O springst du von Fehler zu Fehler
• LaTeX: Syntaxhervorhebung und Gliederung, dazu mit SyncTeX der Sprung vom Text zur Stelle im PDF (⌃⌘J) und zurück, mit Leser oder Skim
• Syntaxhervorhebung und Gliederung für C, C++ und Java
• Befehl „bleistift“ für das Terminal: öffnet Dateien, auf Wunsch in einer bestimmten Zeile, oder die Ausgabe eines anderen Befehls

Verbessert

• Zeilen verbinden (⇧⌘J) lässt sich ohne Auswahl wiederholen und hängt jedes Mal die nächste Zeile an
• ⌘+ und ⌘- vergrößern und verkleinern auch die Markdown-Vorschau
• Unter macOS 15 erklären die Einstellungen, wie du Bleistift im Finder zur Standard-App machst

Behoben

• War Bleistift als Standard-App für HTML festgelegt, öffneten sich auch Links aus Mail und anderen Apps in Bleistift. HTML steht deshalb nicht mehr zur Auswahl

## Englische Texte

Für die Sprachen „Englisch (USA)“ und „Englisch (UK)“ in App Store Connect, beide mit denselben Texten und Screenshots.

**Name (30):** Bleistift – Text Editor

**Untertitel (30):** For text, markup, and code

**Werbetext (170):**

A text editor for text, markup, and code: formatted Markdown with a preview, a find bar, text commands, an outline, and a session that forgets nothing. Free, no ads.

Für Version 1.0.1:

New in 1.0.1: Markdown as a full-width preview, log files that follow along, LaTeX with a jump to the PDF, and C, C++, and Java. Free, no ads.

**Beschreibung (4000):**

Bleistift is a text editor for the Mac, for text, markup, and code: for plain text that you often reshape, for notes and documents in Markdown, and just as much for source code. Not an IDE, but a tool for writing. No sign-in, no ads.

Text
• A Text menu with commands for lines, paragraphs, white space, case, columns, and encodings: sort and join lines, remove duplicates, wrap paragraphs, and much more
• Without a selection, every command works on what makes sense: the document, the line, the paragraph, or the word
• Command palette: every command within reach of a few letters
• Typewriter mode that keeps the current line in the middle, focus mode, and a distraction-free full screen mode

Markup
• Markdown formatted right in the text: headings, bold, italic, code, links, and quotes, with the marks still visible
• Lists, tasks, and quotes continue on a new line; bold, italic, code, and links have keyboard shortcuts
• A preview beside the text that follows as you type, or on its own in the whole window; printing typeset as in the preview
• Align Markdown tables with one command, and format or minify JSON
• HTML, XML, YAML, JSON, and CSS with syntax highlighting, most of them with an outline too
• LaTeX with syntax highlighting and an outline; with SyncTeX, jump from the text to the place in the PDF and back

Code
• Syntax highlighting for Swift, C, C++, Java, PHP, JavaScript, Python, Shell, SQL, Lua, and more; your own languages as small YAML files
• Outline: jump to any heading, class, or function with ⇧⌘O
• Brackets and quotation marks close themselves, and occurrences of the selected word are highlighted
• Indentation, line and block comments, and code folding
• Multiple insertion points and block selection, bookmarks, and split view
• Log files open at the end and follow along, with errors and warnings in color

Find and replace
• A find bar in the window instead of a window of its own, with the match count and all matches highlighted
• Match case, whole words, regular expressions with a preview when replacing, and search in the selection
• Find and replace in all open documents, and go to line and column

Compare
• Two texts side by side, aligned line by line: a document with its saved version, the clipboard, another document, or a file
• Take over a difference with a click, and pass the result on as a unified diff
• The ruler shows which lines are new or changed since the last save

Inspector
• A sidebar with everything about the file and the text, from the encoding to the reading time, and the outline to filter and jump
• Shows the character at the insertion point with its Unicode name, so no-break spaces and look-alike letters stand out

Scripts of your own
• Commands of your own as scripts in any language that runs on the Mac; they get the selection or the document and give back text

Nothing gets lost
• Its own session brings back windows, tabs, and unsaved texts, even after a crash
• No questions when quitting; unsaved texts are kept
• Open a file from the Finder and you get exactly that file, not the old session
• Remembers position, selection, and view for every file

For every file
• Recognizes text encoding and line endings and keeps them when saving
• If another program changes the file, Bleistift reloads it, or asks if you have changed something yourself
• Even large files of many megabytes open in an instant
• Printing with line numbers, syntax colors, and header and footer
• Tabs or windows, quick switching between all open documents, and files simply dragged onto the window

Honest and open
• Free and open source under the Apache License 2.0
• No ads, no tracking, no analytics
• Bleistift itself never connects to the internet; only the voluntary tip goes through the App Store. Your texts and settings stay on your Mac
• If you like, you can support the development with a voluntary tip. It unlocks nothing; Bleistift stays completely free.

**Schlüsselwörter (100):**

markdown,html,json,yaml,compare,diff,syntax,find,replace,notes,scripts,plain text,writing,latex,log

**Neue Funktionen (4000):**

New in version 1.0.1

• Markdown in three views: text only, text and preview, or only the preview in the whole window. Switch in the status bar or with ⌃⌥⌘P, ⌥⌘P, and ⌃⌘P; find and the outline work in the preview too. The settings decide which view Markdown files open in
• Log files open at the end and follow along as new lines arrive. Errors, warnings, and stack traces are in color, and ⇧⌘O takes you from error to error
• LaTeX: syntax highlighting and an outline, and with SyncTeX the jump from the text to the place in the PDF (⌃⌘J) and back, with Leser or Skim
• Syntax highlighting and an outline for C, C++, and Java
• The “bleistift” command for the Terminal: opens files, at a certain line if you like, or the output of another command

Improved

• Join Lines (⇧⌘J) can be repeated without a selection and adds the next line each time
• ⌘+ and ⌘- also make the Markdown preview larger and smaller
• On macOS 15, the settings explain how to make Bleistift the default app in the Finder

Fixed

• With Bleistift as the default app for HTML, links from Mail and other apps opened in Bleistift too. HTML is therefore no longer offered

## In-App-Käufe

Typ für alle drei: Verbrauchsartikel. Sie schalten nichts frei.

| Referenzname | Produkt-ID | Anzeigename | Beschreibung | Preis |
|---|---|---|---|---|
| Trinkgeld Kaffee | com.stefanradermacher.bleistift.tip.coffee | Ein Kaffee | Kleines Trinkgeld für Bleistift. | 1,99 € |
| Trinkgeld Frühstück | com.stefanradermacher.bleistift.tip.breakfast | Ein Frühstück | Mittleres Trinkgeld für Bleistift. | 4,99 € |
| Trinkgeld Abendessen | com.stefanradermacher.bleistift.tip.dinner | Ein Abendessen | Großes Trinkgeld für Bleistift. | 9,99 € |

Als Prüfbild für jeden Artikel dient `screenshots/trinkgeld.png`.

Die Beschreibung darf in App Store Connect höchstens 45 Zeichen lang sein, der Anzeigename 30. In der Beschreibung fehlt vorn das „Ein“, und es heißt „Großes“ statt „Großzügiges“ Trinkgeld. Auf Englisch (USA und UK) heißen die Artikel „Coffee“, „Breakfast“ und „Dinner“ mit „A small/medium/generous tip for Bleistift.“

Die Anzeigenamen stimmen mit denen im Trinkgeldfenster der App überein („Ein Kaffee“, „Ein Frühstück“, „Ein Abendessen“; englisch „Coffee“, „Breakfast“, „Dinner“), damit in Apples Kaufbestätigung dasselbe steht wie auf dem Knopf. Aus dem Store kommt nur der Preis.

## Datenschutzangaben im Fragebogen

„Es werden keine Daten erfasst.“ Bleistift sendet nichts an eigene oder fremde Server. Die Berechtigung für ausgehende Netzwerkverbindungen (`com.apple.security.network.client`) hat die App nur, weil die Webansicht (WebKit) der Markdown-Vorschau ohne sie in der Sandbox nicht startet; die Vorschau lädt nichts aus dem Netz. Einstellungen, Sitzung, ungesicherte Texte und der Zustand pro Datei liegen ausschließlich lokal im Container der App. Eigene Skripte des Nutzers laufen auf seinem Mac und gehören nicht zur App. Käufe wickelt Apple ab.

Dieselbe Aussage steht maschinenlesbar in `Resources/PrivacyInfo.xcprivacy`: kein Tracking, keine Tracking-Domains, keine erfassten Datentypen.

## Hinweise für die Prüfung

Bleistift ist ein Texteditor. Es gibt keine Anmeldung, kein Konto und keine Testzugangsdaten. Dateien ändert die App nur, wenn man sie ausdrücklich sichert (⌘S); ungesicherte Texte hält sie in ihrem Container, damit beim Beenden nichts verloren geht.

Die drei In-App-Käufe sind freiwillige Trinkgelder für die Weiterentwicklung. Sie schalten keine Funktionen frei; alle Funktionen sind ohne Kauf verfügbar. Zu finden sind sie unter „Bleistift → Über Bleistift“ und „Hilfe → Bleistift unterstützen …“.

Berechtigungen:
- `com.apple.security.network.client` braucht allein die Markdown-Vorschau: Sie zeigt das HTML in einer WKWebView, deren Hilfsprozesse in einer sandboxierten App ohne diese Berechtigung nicht starten. Eine Content-Security-Policy verbietet der Seite jeden Netzzugriff; Links öffnen im Browser.
- `com.apple.security.files.user-selected.read-write` zum Öffnen und Sichern der Dateien, die der Nutzer wählt.
- `com.apple.security.files.bookmarks.app-scope`, damit die Sitzung beim nächsten Start die zuletzt offenen Dateien wieder öffnen kann, nur Dateien, die der Nutzer selbst geöffnet hat.
- `com.apple.security.print` für „Ablage → Drucken …“; ohne sie verweigert macOS in der Sandbox den Druckdialog.

Eigene Skripte: Das Menü „Skripte“ zeigt ausführbare Dateien aus dem Ordner, den macOS für die Skripte der App vorsieht (`~/Library/Application Scripts/com.stefanradermacher.bleistift`), und führt sie über `NSUserUnixTask` aus, nur auf Befehl des Nutzers. Die App selbst bringt für dieses Menü keine Skripte mit; „Beispielskripte installieren …“ schreibt drei kleine Shell-Beispiele erst dann in den Ordner, wenn der Nutzer ihn in einem Öffnen-Dialog bestätigt.

Bleistift fragt an seltenen Stellen, ob die App zur Standard-App für Text und Code werden soll. Die Frage erscheint als schmale Leiste unter der Titelleiste, erst nachdem die App an drei verschiedenen Tagen benutzt wurde, höchstens zweimal insgesamt, und die eigentliche Umstellung bestätigt macOS selbst. In den Einstellungen lässt sich das jederzeit zurücksetzen.

Neu in 1.0.1:
- Der Befehl `bleistift` für das Terminal ist ein kleines Shell-Skript im App-Bundle (`Contents/Resources/bleistift`), das Dateien über `open` an Bleistift übergibt. Die App installiert nichts: „Bleistift → Befehlszeilen-Werkzeug installieren …“ erklärt den Befehl und öffnet erst nach einem Klick auf „Herunterladen“ im Browser den Link zu einem signierten, notarisierten Paket. Es enthält keine Programme, sondern legt nur einen Verweis auf das Skript in `/usr/local/bin` an. Der Befehl ist freiwillig; alle Funktionen der App sind ohne ihn verfügbar.
- „Bearbeiten → Im PDF zeigen“ (⌃⌘J) ist in TeX-Dokumenten aktiv. Dafür liest Bleistift die SyncTeX-Datei neben dem PDF und bittet beim ersten Mal in einem Öffnen-Dialog um Lesezugriff auf den Projektordner; ein Bookmark (`files.bookmarks.app-scope`) merkt sich ihn.

Zum Testen eignet sich jede beliebige Textdatei; das Handbuch öffnet „Hilfe → Bleistift-Handbuch“.

**English** (für das Feld „Notizen“ unter „Informationen zur App-Prüfung“; die Prüfer arbeiten meist mit englischer Oberfläche):

Bleistift is a text editor. There is no sign-in, no account, and no demo credentials. The app changes files only when the user explicitly saves them (⌘S); it keeps unsaved texts in its container so that nothing is lost on quitting.

The three in-app purchases are voluntary tips for further development. They do not unlock any features; everything is available without a purchase. They can be found under “Bleistift → About Bleistift” and “Help → Support Bleistift…”.

Entitlements:
- `com.apple.security.network.client` is needed only by the Markdown preview: it shows the HTML in a WKWebView, whose helper processes do not start in a sandboxed app without this entitlement. A content security policy forbids the page any network access; links open in the browser.
- `com.apple.security.files.user-selected.read-write` to open and save the files the user chooses.
- `com.apple.security.files.bookmarks.app-scope` so that the session can reopen the files that were last open on the next launch, only files the user opened.
- `com.apple.security.print` for “File → Print…”; without it, macOS refuses the print panel in the sandbox.

Scripts of your own: the Scripts menu lists executable files from the folder macOS provides for the app's scripts (`~/Library/Application Scripts/com.stefanradermacher.bleistift`) and runs them through `NSUserUnixTask`, only when the user chooses one. The app itself ships no scripts for this menu; “Install Example Scripts…” writes three small shell examples into the folder only after the user confirms it in an open panel.

On rare occasions, Bleistift asks whether it should become the default app for text and code. The question appears as a slim bar below the title bar, only after the app has been used on three different days, at most twice in total, and macOS itself confirms the actual change. It can be reset in the settings at any time.

New in 1.0.1:
- The `bleistift` command for the Terminal is a small shell script inside the app bundle (`Contents/Resources/bleistift`) that passes files to Bleistift through `open`. The app installs nothing itself: “Bleistift → Install Command Line Tool…” explains the command and, only after a click on “Download”, opens the link to a signed and notarized package in the browser. The package contains no programs; it only creates a link to the script in `/usr/local/bin`. The command is optional, and every feature of the app is available without it.
- “Edit → Show in PDF” (⌃⌘J) is active in TeX documents. For it, Bleistift reads the SyncTeX file next to the PDF and asks once, in an open panel, for read access to the project folder; a bookmark (`files.bookmarks.app-scope`) remembers it.

Any text file is suitable for testing; “Help → Bleistift Manual” opens the manual.

## Screenshots

In `docs/screenshots/` (deutsch) und `docs/screenshots/en/`, 2880 × 1800 Pixel (Fenster mit 1440 × 900 Punkten, ohne Schatten, Schrift 15 pt), wie bei Leser. Die Inhalte liegen in `Testdateien/Screenshots/de` und `en`; die Debug-Schritte `frame:`, `bookmarks:`, `top:`, `find:`, `comparewindow:` und `support` richten die Fenster ein, `.build/shoot.sh` nimmt sie auf (mit `ACTIVATE=1` als aktives Fenster).

| Datei | Inhalt |
|---|---|
| 1-code.png | Swift (`TextDiff.swift`) mit Syntaxhervorhebung, Zeilennummern und Lesezeichen |
| 2-suche.png | Suchleiste mit allen Treffern im Text und Marken in der Leiste rechts |
| 3-vorschau.png | Markdown-Notiz, im Editor gestaltet, mit Vorschau daneben |
| 4-vergleich.png | Vergleich mit der gesicherten Fassung, Unterschiede farbig |
| 5-geteilt.png | Geteilte Ansicht mit zwei Stellen derselben Datei |
| 6-inspektor.png | Inspektor mit der Gliederung von `TextDiff.swift` |
| trinkgeld.png | Fenster „Bleistift unterstützen“ mit Preisen, Prüfbild für die In-App-Käufe, 1280 × 800 wie bei Leser und Motiv; aufgenommen aus Xcode mit `Config/Bleistift.storekit`, die das Schema beim Ausführen lädt |

Für den englischen Eintrag derselbe Satz mit englischer Oberfläche in `docs/screenshots/en/` (`1-code.png`, `2-search.png`, `3-preview.png`, `4-compare.png`, `5-split.png`, `6-inspector.png`). Screenshots hängen in App Store Connect an der jeweiligen Lokalisierung: Der deutsche Satz gehört zu „Deutsch“, der englische zu „Englisch“.

Das Handbuch zeigt dieselben Bilder: Code, Suche, Vorschau, Vergleich, geteilte Ansicht und Inspektor.

Aufgenommen mit Schrift 15 pt über die Argumente des Debug-Builds, etwa `EXTRA="-fontSize 15 -inspectorTab outline -showsInspector YES" ACTIVATE=1 .build/shoot.sh …`; Inspektor vom 16.11.2026, Vorschau vom 25.11.2026 mit `Testdateien/Screenshots/de/Reise-La-Pineda.md` und `en/Trip-La-Pineda.md`, Trinkgeld vom 25.11.2026 mit dem neuen Icon, die übrigen vom 22.10.2026 zeigen noch den aktuellen Stand.

## TestFlight

Für interne Tester (Mitglieder des Entwicklerkontos) genügen der App-Eintrag und ein hochgeladener Build; Apple prüft nichts, und die Frage nach der Verschlüsselung entfällt, weil `ITSAppUsesNonExemptEncryption = false` in der Info.plist steht.

Für externe Tester prüft Apple den ersten Build kurz. Unter „TestFlight → Testinformationen“ werden dann gebraucht: eine Beta-Beschreibung (der Werbetext reicht), eine E-Mail-Adresse für Rückmeldungen (bleistift@stefanradermacher.com), die Datenschutz-URL und die Hinweise für die Prüfung von oben. Store-Texte und Screenshots braucht TestFlight nicht.

## Vor dem Hochladen

- [x] Vertrag, Händlerstatus (DSA) und DAC7-Angaben: gelten für das ganze Konto und sind mit Leser erledigt
- [x] Bundle-ID com.stefanradermacher.bleistift auf developer.apple.com unter „Identifiers“ registriert
- [x] App-Eintrag „Bleistift“ in App Store Connect angelegt (Name, primäre Sprache, Bundle-ID, SKU)
- [x] Texte, Screenshots, Kategorie, Altersfreigabe, Datenschutzangaben und Preise im neuen Eintrag eingetragen
- [x] Support- und Datenschutzseite unter /projects/bleistift online
- [x] Drei Verbrauchsartikel mit den neuen Produkt-IDs angelegt
- [x] Quellcode: GitHub-Repo (öffentlich seit 22.10.2026) am 25.11.2026 von schreibmaschine in bleistift umbenannt, die alte Adresse leitet weiter
- [x] Screenshots und Prüfbild mit dem neuen Namen und Symbol aufgenommen
- [x] Build-Nummer erhöht (80; die Zählung läuft weiter, auch wenn der neue Eintrag bei null beginnt)
- [x] Archiv erstellt, validiert und hochgeladen; Bleistift 1.0 (80) am 25.11.2026 zur Prüfung eingereicht
- [x] 1.0 (80) am 14.12.2026 nach Richtlinie 2.1(a) abgelehnt: Absturz beim Sichern auf einer Vorabversion von macOS 27.2 (`Date >=` seit dem 27.2-SDK schwach gelinkt); Korrektur 1.0 (93) vom Zweig `release/1.0` am 14.12.2026 eingereicht
- [x] Rückfrage zu 1.0 (93) nach Richtlinie 2.1(b) am 21.12.2026 beantwortet; Bleistift 1.0 (93) am 29.12.2026 freigegeben und erschienen: https://apps.apple.com/app/id6839185597
- [x] Alter Eintrag „Schreibmaschine“ entfernt (Build 78 war am 16.11.2026 eingereicht und wurde am 25.11.2026 zurückgezogen)

## Einreichen

Die Reihenfolge ist wichtig, weil der erste Verbrauchsartikel nur zusammen mit einer App-Version geprüft wird:

1. Auf der Versionsseite den Build auswählen und „Zur Prüfung hinzufügen“. Das legt einen Übermittlungsentwurf an. Dafür müssen unter „App-Informationen“ Kategorie und Inhaltsrechte gesetzt sein.
2. Auf der Seite jedes In-App-Kaufs „Zur Prüfung hinzufügen“. Sein Status „In Vorbereitung zur Übermittlung“ ist dabei normal.
3. Im Entwurf prüfen, dass Version und alle Käufe enthalten sind, dann „Zur Prüfung übermitteln“.

## Nach der Freigabe

Für 1.0 am 29.12.2026 erledigt (READMEs, GitHub-Profil, Webseite, Tag `v1.0-build93`). Für 1.0.1 und spätere Versionen:

- [ ] Webseite: Version in `VERSIONS` in `projects/assets/js/app.js` ändern (Eintrag `bleistift`) und den Cache-Breaker erhöhen.
- [ ] Webseite: Produktseite, Hilfe und Tastaturkürzel um die neuen Funktionen ergänzen; für 1.0.1 Markdown-Ansichten, Log-Dateien, LaTeX, neue Sprachen und der Befehl `bleistift`.
- [ ] Webseite: Datenschutz mit neuem Stand; für 1.0.1 die für LaTeX freigegebenen Ordner, die gemerkte Ansicht je Datei und der Link zum Paket auf GitHub.
- [ ] Veröffentlichten Stand taggen (`v‹Version›-build‹Nummer›`).
- [ ] GitHub: Kommentar „Available in …“ in den Issues der Version, Meilenstein schließen.

Der Link zum Store (`https://apps.apple.com/app/id6839185597`) bleibt bei Updates gleich.
