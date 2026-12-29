<p align="center">
  <img src="Resources/Assets.xcassets/AppIcon.appiconset/icon_128x128@2x.png" alt="App-Symbol von Bleistift" width="128">
</p>

<h1 align="center">Bleistift</h1>

<p align="center">Ein kostenloser, quelloffener Texteditor für macOS. Für Text, Markup und Code.</p>

<p align="center">
  <a href="https://apps.apple.com/app/id6839185597"><strong>Im Mac App Store laden</strong></a>
</p>

<p align="center">
  <a href="https://stefanradermacher.com/projects/bleistift">Website</a> ·
  <a href="docs/Bleistift-Handbuch.pdf">Handbuch</a> ·
  <a href="README.md">English</a>
</p>

![Markdown im Editor mit mitlaufender Vorschau daneben](docs/screenshots/3-vorschau.png)

## Worum es geht

Bleistift ist ein nativer Editor für Klartext, den man oft umformt, für Notizen und Dokumente in Markdown und genauso für Quellcode. Keine IDE, sondern ein Werkzeug zum Schreiben.

## Funktionen

- **Textbefehle:** Zeilen sortieren und verbinden, Dubletten entfernen, Absätze umbrechen, Schreibweise ändern, kodieren und vieles mehr.
- **Markdown:** direkt im Text gestaltet, mit einer Vorschau, die beim Tippen folgt.
- **Code:** Syntaxfarben, Gliederung, Code-Faltung, Lesezeichen und geteilte Ansicht.
- **Mehrere Einfügemarken:** und Blockauswahl.
- **Befehlspalette:** jeder Menübefehl mit ein paar Buchstaben erreichbar.
- **Suchen und Ersetzen:** mit regulären Ausdrücken, Vorschau und Suche in allen offenen Dokumenten.
- **Vergleichen und übernehmen:** zwei Texte nebeneinander, Unterschiede mit einem Klick übernehmen.
- **Eigene Skripte:** in jeder Sprache, die auf dem Mac läuft.
- **Nichts geht verloren:** Fenster, Tabs und ungesicherte Texte kommen wieder, auch nach einem Absturz.
- **Schreibmodi:** Schreibmaschine, Fokus und ablenkungsfrei.

![Zwei Fassungen einer Datei im Vergleich nebeneinander](docs/screenshots/4-vergleich.png)

![Swift-Code mit Syntaxfarben, Zeilennummern und Lesezeichen](docs/screenshots/1-code.png)

## Voraussetzungen

- macOS 15 oder neuer
- Deutsch und Englisch

Bleistift ist kostenlos, mit allen Funktionen. Keine Werbung, keine Abonnements. Die optionalen In-App-Käufe sind freiwillige Trinkgelder und schalten nichts frei.

## Datenschutz

Kein Tracking, keine Analyse, keine Datensammlung. Bleistift baut selbst keine Verbindung ins Internet auf; nur das freiwillige Trinkgeld läuft über den App Store. Deine Texte und Einstellungen bleiben auf deinem Mac. Siehe [Datenschutzerklärung](https://stefanradermacher.com/projects/bleistift/datenschutz).

## Dokumentation und Hilfe

- [Handbuch](docs/Bleistift-Handbuch.pdf), auch in der App unter „Hilfe“
- [Hilfe](https://stefanradermacher.com/projects/bleistift/support)
- [Fehler melden oder Funktion vorschlagen](https://github.com/stefanradermacher/bleistift/issues) (bitte keine vertraulichen Dateien anhängen)

## Selbst bauen

Nötig ist Xcode 27 oder neuer. `Bleistift.xcodeproj` öffnen und ⌘R drücken, oder ohne Xcode-Oberfläche und ohne Installation:

```sh
./build.sh --no-install
```

Die App liegt dann unter `build/Bleistift.app`. Ohne `--no-install` installiert das Skript sie außerdem nach `/Applications`. Ein Entwicklerkonto ist nicht nötig. Alles Weitere steht in der [Entwicklerdokumentation](docs/development.md).

Die offizielle fertige App gibt es nur im Mac App Store.

## Lizenz und Kennzeichen

Der Quellcode steht unter der [Apache-Lizenz 2.0](LICENSE). Der Name „Bleistift“, das App- und das Dokumentsymbol und das Skript, das sie zeichnet sind nicht Teil des lizenzierten Werks; siehe [TRADEMARKS.md](TRADEMARKS.md) und [NOTICE](NOTICE).

---

**[SR Projects](https://stefanradermacher.com/projects/)** · Kleine, schnelle Werkzeuge. Ohne Tracking. Ohne Werbung. Ohne Schnickschnack.

Ebenfalls von SR Projects: [Leser](https://github.com/stefanradermacher/leser), ein PDF-Betrachter, und [Motiv](https://github.com/stefanradermacher/motiv), ein Bildbetrachter für macOS.
