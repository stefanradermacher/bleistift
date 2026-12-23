<!--
Texte des Handbuchs. Daraus erzeugt `swift scripts/make_manual.swift` das PDF
(mit „en“ die englische Fassung).

Oben stehen die Angaben für Titelseite und Dokumentinformationen, danach der Inhalt:
  # Kapitel             beginnt eine neue Seite und einen Eintrag in der Gliederung
  ## Überschrift        Zwischenüberschrift
  Text                  Absatz; Zeilenumbrüche sind egal, eine Leerzeile trennt Absätze
                        (das gilt auch für die Angaben oben)
  - Punkt               Aufzählungspunkt
  > Hinweis             Text im farbigen Kasten
  ![Text](Pfad)         Bildschirmfoto über die ganze Breite, darunter der Text;
                        fehlt die Datei, wird es ausgelassen
  | Befehl | Kürzel |   Zeile der Tastaturkürzel-Tabelle

Die App heißt „Bleistift“, im Fließtext wie in Menünamen und Titeln ohne Artikel.
-->

Dokumenttitel: Bleistift – Handbuch
Thema: Texteditor für macOS
Untertitel: Handbuch zum Texteditor für macOS
Leitsatz: Für Text, Markup und Code.
Einleitung: Kein IDE-Ersatz, sondern ein Werkzeug zum Schreiben: mit Suchleiste, Textbefehlen und einer Sitzung, die nichts vergisst.
Kostenlos, werbefrei und ohne Datensammlung.

# Über dieses Handbuch

Bleistift ist ein Texteditor für macOS: vor allem für einfachen Text, der oft umgeformt wird, aber genauso brauchbar für Code. Bleistift will keine Entwicklungsumgebung sein, sondern ein Werkzeug zum Schreiben. Dieses Handbuch beschreibt in wenigen Kapiteln, was die App kann und wie sie sich bedienen lässt.

## Was Bleistift ausmacht

- Suchen und Ersetzen in einer Leiste über dem Text, nicht in einem eigenen Fenster
- Ein Menü voller Textbefehle und eine Befehlspalette, die jeden Befehl findet
- Eine eigene Sitzung, die Fenster, Tabs und ungesicherte Texte nie verliert
- Syntaxhervorhebung, Einrückung, Klammern und Faltung für Code
- Mehrere Einfügemarken, Lesezeichen und eine geteilte Ansicht
- Kostenlos und quelloffen unter der Apache-Lizenz 2.0, ohne Werbung und ohne Datensammlung
- Nur Apple-Frameworks, keine Fremdkomponenten
- Deutsch und Englisch

# Dokumente und Fenster

Textdateien öffnest du per Doppelklick, über „Ablage → Öffnen …“ (⌘O) oder indem du sie auf das Symbol von Bleistift im Dock oder auf ein Fenster von Bleistift ziehst, ob auf den Text, die Titelleiste oder die Dokumentliste. Hältst du beim Loslassen über dem Text die ⌥-Taste gedrückt, wird stattdessen der Pfad der Datei eingefügt. Ein neues Dokument legst du mit ⌘N an.

## Tabs oder Fenster

Neue Dokumente kommen als Tab ins vordere Fenster oder in ein eigenes Fenster, so wie es in den Einstellungen unter „Neue Dokumente öffnen“ steht. Die Einstellung „Tabs bevorzugen“ von macOS spielt dabei keine Rolle. Tabs lassen sich wie überall auf dem Mac zu Fenstern machen und wieder zusammenführen.

## Zwischen Dokumenten wechseln

⌥⌘→ und ⌥⌘← gehen zum nächsten und vorigen Dokument, über alle Fenster hinweg. ⌘1 bis ⌘8 springen zu den ersten acht Dokumenten, ⌘9 zum letzten. Die Reihenfolge zeigt „Fenster → Dokumente“. ⌃⇥ wechselt wie gewohnt zwischen den Tabs eines Fensters.

## Die Dokumentliste

Mit ⌃⌘S erscheint links eine Liste aller offenen Dokumente, bei mehreren Fenstern nach Fenster gegliedert. Ein Punkt hinter dem Namen zeigt ungesicherte Änderungen, ein Klick holt das Dokument nach vorn.

## Der Inspektor

„Darstellung → Inspektor“ (⌥⌘0) blendet rechts eine Seitenleiste mit zwei Tabs ein, für alle Fenster zugleich; ihre Breite lässt sich am Rand ziehen, das X oben rechts blendet sie wieder aus.

- **Informationen:** Name, Ort, Größe und Datum der Datei, mit einem Knopf, der sie im Finder zeigt; Sprache, Kodierung, Zeilenenden und Einrückung des Textes; Zeilen, Wörter, Zeichen und Bytes, ab 50 Wörtern auch die Lesedauer. Ist Text ausgewählt, stehen die Zahlen für die Auswahl darunter. Zuletzt das Zeichen an der Einfügemarke, groß, mit Unicode-Codepunkt, Namen und den Bytes in der Kodierung der Datei. So lassen sich geschützte Leerzeichen, Zeichen ohne Breite oder ähnlich aussehende Buchstaben erkennen, und es zeigt sich gleich, ob ein Zeichen in der Kodierung überhaupt vorkommt.
- **Gliederung:** dieselben Einträge wie bei „Gehe zu Symbol“, nach Ebene eingerückt. Der Eintrag, in dem die Einfügemarke steht, ist ausgewählt; ein Klick oder die Pfeiltasten springen zu einem anderen, das Feld darüber filtert die Liste.

![Der Inspektor mit der Gliederung einer Swift-Datei](docs/screenshots/6-inspektor.png)

## Sichern, Kodierung und Zeilenenden

Bleistift schreibt eine Datei nur, wenn du sie mit ⌘S sicherst, es sei denn, du schaltest das automatische Sichern ein (siehe unten). Zeichenkodierung und Zeilenenden erkennt Bleistift beim Öffnen und behält sie beim Sichern bei. Beides steht in der Statusleiste und lässt sich dort per Klick ändern. Die gängigen Kodierungen stehen direkt im Menü, alle übrigen, die macOS kennt, unter „Weitere Kodierungen“, nach Schriftraum geordnet. Erscheinen Umlaute falsch, liest „Ablage → Erneut öffnen mit Kodierung“ die Datei in einer anderen Kodierung.

Auf Wunsch räumt Bleistift beim Sichern auf: Unter „Einstellungen → Dateien → Beim Sichern“ werden dann Leerzeichen und Tabs am Zeilenende entfernt, und die Datei endet mit einem Zeilenumbruch. Die Zeile mit der Einfügemarke bleibt dabei unberührt, ebenso zwei Leerzeichen am Ende einer Markdown-Zeile, die dort einen Zeilenumbruch bedeuten. Das Aufräumen ist eine Änderung wie jede andere und lässt sich mit ⌘Z zurücknehmen.

Ändert ein anderes Programm eine offene Datei, etwa git oder ein zweiter Editor, lädt Bleistift sie von selbst neu, solange du nichts Ungesichertes darin hast; Einfügemarke und Scrollposition bleiben, wo sie waren. Hast du ungesicherte Änderungen, fragt eine Leiste unter der Titelleiste: „Neu laden“ übernimmt die Datei, „Behalten“ bleibt bei deinem Text, den ⌘S dann über die Datei schreibt, und „Vergleichen“ stellt beides nebeneinander: Unterschiede aus der Datei übernimmst du in deinen Text und sicherst das Ergebnis. Wird eine offene Datei gelöscht oder verschoben, bleibt dein Text erhalten und gilt als ungesichert; „Sichern unter …“ legt ihn wieder ab.

## Automatisch sichern

Unter „Einstellungen → Dateien → Automatisch sichern“ schreibt Bleistift geänderte Dateien auch ohne ⌘S. „Beim Verlassen“ sichert, sobald Fenster oder Tab den Fokus verlieren, Bleistift in den Hintergrund geht oder du ein Dokument schließt; ein geändertes Dokument wird dann beim Schließen gesichert statt nachgefragt. „Beim Verlassen und in Schreibpausen“ sichert zusätzlich, wenn du 15 Sekunden nichts tippst. Das ist praktisch, wenn ein anderes Programm die Datei liest, etwa ein Compiler, ein Webserver oder git.

Nie automatisch gesichert werden unbenannte Dokumente, die bleiben in der Sitzung. Auch eine Datei, die ein anderes Programm geändert, gelöscht oder schreibgeschützt hat, bleibt unangetastet, ebenso Text mit Zeichen, die die Kodierung der Datei nicht kennt; hier entscheidest du mit ⌘S. Die Marken im Lineal zeigen weiterhin, was sich seit deinem letzten ⌘S geändert hat, nicht seit dem letzten automatischen Sichern.

## Frühere Fassungen

Jedes Mal, wenn du eine Datei öffnest oder sicherst, von Hand oder automatisch, hebt Bleistift diesen Stand in einem eigenen Bereich auf dem Mac auf. „Ablage → Zurück zu“ führt sie auf: oben „Zuletzt gesichert“ und „Zuletzt geöffnet“, darunter die früheren Fassungen mit Datum und Uhrzeit. Eine Fassung zu wählen ersetzt den Text wie eine gewöhnliche Bearbeitung, ⌘Z holt deinen Text also zurück. Hältst du ⌥ gedrückt, wird aus jedem Eintrag ein Vergleich: Die Fassung erscheint neben deinem Text, und du übernimmst nur, was du brauchst.

Wie viele Fassungen je Datei bleiben, legt „Einstellungen → Dateien → Frühere Fassungen aufbewahren“ fest, voreingestellt 20; älter als 14 Tage wird keine. Gleiche Stände werden nur einmal gespeichert, Dateien über 10 MB gar nicht. „Verlauf löschen …“ am Ende des Menüs entfernt die Fassungen der Datei, die Datei selbst bleibt, wie sie ist. Benennst du eine offene Datei um oder verschiebst sie, nimmt sie ihre Fassungen mit.

## Drucken

„Ablage → Drucken …“ (⌘P) druckt das Dokument, umbrochen auf die Breite des Papiers und in den hellen Farben. Im Druckdialog stehen unter „Bleistift“ die eigenen Optionen: die Schriftgröße für das Papier (voreingestellt 10 pt), Syntaxfarben, Zeilennummern und eine Kopf- und Fußzeile mit Dateiname oder Dateipfad, Datum und Seitenzahl. Bei Markdown-Dateien wählst du, ob der Text so gedruckt wird wie im Editor oder gesetzt wie in der Vorschau, mit echten Überschriften, Listen und Tabellen. Ist Text ausgewählt, druckt „Auswahl in Bleistift“ unter „Seiten“ nur ihn, mit den Zeilennummern aus dem Dokument. Die Vorschau links folgt jeder Änderung, und Bleistift merkt sich die Optionen für das nächste Mal.

## Log-Dateien

Protokolle liest man von unten: Was zuletzt geschah, steht am Ende. Eine Log-Datei öffnet Bleistift deshalb am Ende, und schreibt ein Programm neue Zeilen hinein, rückt die Ansicht mit, solange das Ende zu sehen ist. Scrollst du nach oben, um einen älteren Eintrag zu lesen, bleibt die Ansicht stehen; scrollst du wieder ganz nach unten, folgt sie den neuen Zeilen wieder.

Als Log-Datei gilt eine Datei, deren Name zu einem Muster unter „Einstellungen → Log-Dateien“ passt, voreingestellt `*.log`. Dabei steht `*` für beliebige Zeichen und `?` für eines. Zu jedem Muster legst du fest, ob die Dateien nur gelesen werden. Das ist bei `*.log` voreingestellt: Ein versehentlich getipptes Zeichen machte die Datei sonst zu einem geänderten Dokument, und Bleistift könnte sie nicht mehr von selbst neu laden. Für eine einzelne Datei schalten „Darstellung → Als Log-Datei anzeigen“ und „Darstellung → Nur lesen“ beides um, auch für Dateien, die zu keinem Muster passen; Bleistift merkt sich das für die Datei. Die Statusleiste zeigt dann „Log“ und „nur lesen“.

In Log-Dateien sind Fehler und Ausnahmen rot, Warnungen orange, INFO blau, DEBUG und Zeitstempel grau. Bleistift kennt die Formate von Laravel und dem PHP-Fehlerprotokoll, Python, Java, Node.js, nginx, Apache und syslog. In Stacktraces treten Frames aus Bibliotheken ganz zurück, etwa aus `vendor`, `site-packages` oder `node_modules`; bei Frames aus deinem eigenen Code bleibt der Pfad mit Zeilennummer blau sichtbar. Auch Zahlen, IP-Adressen, IDs, Links und Angaben wie `user=stefan` sind gefärbt. „Gehe zu Symbol“ (⇧⌘O) führt alle Fehler und Ausnahmen auf, so springst du von einem zum nächsten. Eine Datei im Log-Modus ohne eigene Sprache wird ebenso gefärbt, auch wenn sie nicht auf `.log` endet.

Öffnest du eine Log-Datei, erklärt ein Hinweis den Modus, einmal je Start von Bleistift; mit „Nicht mehr anzeigen“ bleibt er weg. Zurück holt ihn „Einstellungen → Log-Dateien → Beim Öffnen einer Log-Datei den Modus erklären“.

## Aus dem Terminal öffnen

Mit dem Befehl `bleistift` öffnest du Dateien aus dem Terminal: `bleistift notizen.txt` öffnet eine Datei und legt sie an, wenn es sie noch nicht gibt, `bleistift *.log` öffnet mehrere, und `git diff | bleistift` öffnet die Ausgabe eines Befehls als neuen Text. `bleistift --line 24 notizen.txt` öffnet eine Datei in Zeile 24. Ohne Datei holt `bleistift` die App nach vorn, `bleistift --help` erklärt den Rest.

Installiert wird der Befehl mit „Bleistift → Befehlszeilen-Werkzeug installieren …“. Bleistift lädt dazu ein Installationspaket aus dem Bleistift-Projekt auf GitHub in den Download-Ordner; von Apple geprüft, öffnet es sich ohne Warnung. Das Installationsprogramm von macOS legt den Befehl nach `/usr/local/bin` und fragt dafür nach deinem Passwort. Unter „Anpassen“ wählst du zusätzlich den Kurzbefehl `b`; gibt es schon einen Befehl `b`, bleibt er unverändert. Am Ende bietet macOS an, das Paket in den Papierkorb zu legen.

Der Befehl selbst gehört zu Bleistift, das Paket legt nur einen Verweis auf ihn an. So ist er mit jedem Update von Bleistift auf dem neuesten Stand, und das Paket braucht es nur einmal. Ob der Befehl installiert ist, zeigt „Einstellungen → Allgemein → Befehlszeile“. `bleistift --uninstall` entfernt ihn wieder.

# Die Sitzung

Viele Mac-Apps überlassen es macOS, nach dem Neustart wieder zu öffnen, was offen war. Ob das klappt, hängt von Systemeinstellungen und der Art des Beendens ab. Bleistift führt deshalb eine eigene Sitzung: alle Fenster mit ihren Tabs, die Dateien darin und alle ungesicherten Texte.

## Nichts geht verloren

Ungesicherte Texte und Änderungen sichert Bleistift laufend in einem eigenen Bereich auf dem Mac, nicht in deinen Dateien. Beim Beenden gibt es deshalb keine Nachfrage. Beim nächsten Start kommt alles zurück, als geändert markiert, auch nach einem Absturz.

## Start mit einer Datei

Startest du Bleistift ohne Datei, stellt die App die letzte Sitzung wieder her, öffnet ein neues Dokument oder nichts, je nach Einstellung. Öffnest du dagegen eine Datei aus dem Finder, erscheint nur diese. Die Sitzung davor bleibt als „vorige Sitzung“ erhalten: „Fenster → Sitzung → Vorige Sitzung wiederherstellen“ holt sie zurück.

> „Fenster → Sitzung“ zeigt jederzeit, was zur Sitzung gehört und was beim nächsten Start wiederkommt.

## Jede Datei merkt sich ihren Zustand

Für jede Datei merkt sich Bleistift Auswahl, sichtbaren Ausschnitt, Umbruch, Zeilennummern, Schriftgröße, Lesezeichen, Faltungen, eine geteilte Ansicht und ob sie als Log-Datei oder nur zum Lesen erscheint. Beim nächsten Öffnen ist alles wieder so, wie du es verlassen hast. Die Datei selbst bleibt dabei unverändert.

# Suchen und Ersetzen

⌘F öffnet die Suchleiste über dem Text, ⌥⌘F zusätzlich die Ersetzen-Zeile. Gesucht wird beim Tippen. Alle Treffer sind im Text markiert und am rechten Rand als Striche zu sehen, daneben steht, der wievielte Treffer gerade ausgewählt ist.

![Die Suchleiste mit allen Treffern im Text](docs/screenshots/2-suche.png)

## Weitersuchen

↩ und ⇧↩ springen zum nächsten und vorigen Treffer, ⌘G und ⇧⌘G auch bei geschlossener Leiste. Eine Auswahl wird beim Öffnen zum Suchbegriff, ⌘E übernimmt sie ohne die Leiste zu öffnen. Die letzten 20 Begriffe stehen im Menü der Lupe im Suchfeld, ↓ öffnet es ebenfalls. Esc schließt die Leiste.

Auch ohne Suchleiste zeigt Bleistift, wo ein Wort noch vorkommt: Wählst du ein ganzes Wort aus, etwa mit einem Doppelklick, bekommen seine anderen Vorkommen einen leichten Rahmen, und am rechten Rand stehen kleine Striche für das ganze Dokument. ⌃G wählt dann das nächste Vorkommen dazu aus. Abschalten lässt sich das in den Einstellungen unter „Darstellung“.

## Schalter

- Aa: Groß- und Kleinschreibung beachten
- W: nur ganze Wörter
- .*: reguläre Ausdrücke; ein ungültiger Ausdruck wird rot gemeldet
- Nur in der Auswahl suchen

## Ersetzen

„Ersetzen“ ersetzt den aktuellen Treffer und geht zum nächsten, „Alle ersetzen“ ersetzt alle in einem einzigen Widerrufen-Schritt. Bei regulären Ausdrücken setzt $1 Gruppen ein, \n und \t stehen für Zeilenumbruch und Tab, und eine Vorschau zeigt das Ergebnis.

## In allen offenen Dokumenten

⇧⌘F sucht in allen offenen Dokumenten. Die Treffer stehen in einer Seitenleiste, nach Dokument gegliedert; ein Klick springt zur Stelle. „Alle ersetzen“ gilt für alle Dokumente, jedes kann es einzeln widerrufen. In Ordnern sucht Bleistift bewusst nicht.

## Gehe zu Zeile

⌘L öffnet dieselbe Leiste zum Springen: 120 geht zu Zeile 120, 120:15 zusätzlich zu Spalte 15, +10 und -10 springen relativ.

## Gehe zu Symbol

⇧⌘O zeigt die Gliederung des Dokuments: in Markdown die Überschriften, in Code die Klassen, Funktionen und ähnliches, nach ihrer Ebene eingerückt. Ausgewählt ist der Eintrag, in dem die Einfügemarke gerade steht. Ein paar Buchstaben filtern die Liste, ↩ springt zum Eintrag, Esc lässt alles, wie es war. In der Befehlspalette geht dasselbe mit einem @ vor dem Suchbegriff. Was zur Gliederung gehört, legt die Sprachdefinition fest.

# Text umformen

Das Menü „Text“ enthält Befehle, die Text in einem Schritt umformen. Jeder Befehl lässt sich mit ⌘Z widerrufen, ⌘R führt den letzten noch einmal aus.

- Zeilen: duplizieren, löschen, verschieben, verbinden, teilen, sortieren, Dubletten entfernen, umkehren, mischen, nummerieren, leere Zeilen entfernen
- Absätze: umbrechen und Umbrüche entfernen, einrücken und ausrücken, als Zitat markieren
- Leerraum: Leerzeichen am Zeilenende entfernen, Tabs und Leerzeichen umwandeln
- Schreibweise: Groß- und Kleinschreibung, auch camelCase, snake_case und kebab-case
- Spalten: an einem Zeichen ausrichten, Markdown-Tabellen formatieren
- Kodieren: URL, Base64 und HTML, JSON formatieren oder verkleinern

## Ohne Auswahl

Ohne Auswahl wirkt ein Befehl auf das, was sinnvoll ist: Sortieren und Kodieren auf das ganze Dokument, Verschieben und Einrücken auf die Zeile, Umbrechen auf den Absatz, die Schreibweise auf das Wort an der Einfügemarke. „Zeilen verbinden“ hängt die nächste Zeile an die aktuelle; die Einfügemarke bleibt an der Verbindungsstelle, sodass jedes weitere ⇧⌘J die folgende Zeile anhängt.

## Die Befehlspalette

⇧⌘P öffnet die Befehlspalette. Ein paar Buchstaben genügen, „zverb“ findet zum Beispiel „Zeilen verbinden“. Die Palette kennt jeden Menübefehl und zeigt Menüpfad und Tastenkürzel; die zuletzt benutzten Befehle stehen oben.

## Auswahl erweitern

⌥↑ erweitert die Auswahl Schritt für Schritt: Wort, Text in Anführungszeichen, Text in Klammern, Zeile, Absatz, alles. ⌥↓ geht zurück.

# Mehrere Stellen zugleich

## Mehrere Einfügemarken

Mit ⌘-Klick setzt du eine weitere Einfügemarke, mit ⌘-Ziehen eine weitere Auswahl. Tippen, Löschen, ↩, ⇥, die Pfeiltasten und Einsetzen wirken an allen Stellen zugleich. Stehen so viele Zeilen in der Zwischenablage wie Einfügemarken, bekommt jede ihre eigene Zeile. Esc oder ein einfacher Klick führt zu einer Einfügemarke zurück.

- ⌥-Ziehen wählt einen Block, mit einer Einfügemarke oder Auswahl in jeder Zeile
- ⌃G wählt das Wort an der Einfügemarke und dann jeweils das nächste Vorkommen dazu
- ⇧⌘L setzt ans Ende jeder Zeile der Auswahl eine Einfügemarke
- ⌃⌘G macht aus allen Treffern der Suche Auswahlen

## Lesezeichen

⌘B oder ein Klick auf die Zeilennummer setzt ein Lesezeichen, ein zweiter entfernt es. ⌥⌘↓ und ⌥⌘↑ springen zum nächsten und vorigen. „Bearbeiten → Lesezeichen“ listet alle mit dem Text ihrer Zeile. Lesezeichen wandern beim Bearbeiten mit ihrer Zeile und werden für jede Datei gemerkt.

## Die geteilte Ansicht

„Darstellung → Nebeneinander teilen“ (⌃⌘T) oder „Untereinander teilen“ (⌃⌥⌘T) zeigt den Text ein zweites Mal, mit eigener Auswahl und eigenem Ausschnitt. So lässt sich an einer Stelle schreiben und eine andere im Blick behalten. ⌥⌘J wechselt zur anderen Hälfte, ⌃⇧⌘W hebt die Teilung auf.

![Die geteilte Ansicht](docs/screenshots/5-geteilt.png)

# Schreiben

## Zählen

Links in der Statusleiste steht, wie viele Wörter der Text hat, bei einer Auswahl etwa „12 von 1.234 Wörtern“. Ein Klick darauf zeigt alle Zählungen, also Wörter, Zeichen, Zeichen ohne Leerzeichen, Zeilen und Absätze, und lässt wählen, welche in der Leiste steht.

## Schreibmaschinen-Modus

Unter „Darstellung → Schreibmaschinen-Modus“ bleibt die Zeile mit der Einfügemarke in der Mitte des Fensters stehen, und der Text läuft an ihr vorbei, wie das Papier in einer Schreibmaschine. Der Blick bleibt dabei immer an derselben Stelle.

## Ablenkungsfreier Modus

„Darstellung → Ablenkungsfreier Modus“ (⌃⇧⌘F) zeigt den Text im Vollbild in einer schmalen Spalte, ohne Statusleiste, Seitenleisten und Zeilennummern. Die Breite der Spalte steht in den Einstellungen unter „Schreiben“. Derselbe Befehl oder das Verlassen des Vollbilds bringt alles zurück, wie es vorher war.

## Fokus-Modus

Unter „Darstellung → Fokus-Modus“ bleibt nur der Absatz mit der Einfügemarke kräftig, der übrige Text tritt zurück. Genau genommen ist es die Zeile mit der Einfügemarke; in Fließtext, in dem jeder Absatz eine Zeile ist, also der ganze Absatz.

> Die drei Modi lassen sich verbinden: Im ablenkungsfreien Modus mit Schreibmaschinen- und Fokus-Modus steht der aktuelle Absatz mitten im Bildschirm, und alles andere tritt zurück.

## Markdown gestaltet

In Markdown-Dateien zeigt Bleistift die Auszeichnungen gleich im Text: Überschriften stehen größer und fett, `**fett**` und `*kursiv*` erscheinen fett und kursiv, `~~durchgestrichen~~` durchgestrichen, Code hat einen leichten Hintergrund, Links stehen in Linkfarbe, Zitate bekommen einen Balken am Rand. Die Zeichen dafür bleiben blass sichtbar, du bearbeitest also weiterhin genau den Text, der in der Datei steht. Umbrochene Zeilen von Listenpunkten und Zitaten beginnen unter dem Text, nicht unter dem Zeichen davor. Ausschalten lässt sich das unter „Darstellung → Markdown gestaltet darstellen“.

## Listen und Auszeichnungen

Ein ↩ in einem Listenpunkt beginnt den nächsten, mit derselben Einrückung, bei nummerierten Listen mit der nächsten Zahl, bei Aufgaben mit einem leeren Kästchen; ↩ in einem leeren Punkt beendet die Liste. Bei Zitaten geht es genauso weiter. ⇥ rückt einen Listenpunkt ein, ⇧⇥ rückt ihn aus. Im Menü „Text → Markdown“ setzen „Fett“ (⌃⌘B), „Kursiv“ (⌃⌘I), „Code“ (⌃⌘C) und „Durchgestrichen“ die Zeichen um die Auswahl oder das Wort an der Einfügemarke, ein zweites Mal nehmen sie sie wieder weg. „Link“ (⌃⌘K) macht aus der Auswahl den Text eines Links und wählt die Stelle für die Adresse aus.

## Markdown-Vorschau

Eine Markdown-Datei hat drei Ansichten: „Nur Text“ (⌃⌥⌘P), „Text und Vorschau“ (⌥⌘P) und „Nur Vorschau“ (⌃⌘P). Du wechselst sie unter „Darstellung → Markdown-Vorschau“ oder mit dem Umschalter rechts in der Statusleiste; ⌥⌘P und ⌃⌘P führen ein zweites Mal gedrückt zurück zum Text. Die Stelle im Dokument bleibt dabei erhalten.

Die Vorschau zeigt, wie der Text gesetzt aussieht: Überschriften, Hervorhebungen, Listen und Aufgabenlisten, Zitate, Codeblöcke, Tabellen und Links. Neben dem Text folgt sie dem Tippen nach einem kurzen Augenblick und scrollt mit. Links öffnen sich im Browser. Die Vorschau lädt nichts aus dem Internet; Bilder neben der Datei zeigt sie nur, wenn Bleistift sie lesen darf, sonst steht an ihrer Stelle ihre Beschreibung.

„Nur Vorschau“ ist zum Lesen da: Das gesetzte Dokument füllt das Fenster, in einer Spalte mit angenehmer Zeilenlänge. Suchen (⌘F) und die Gliederung arbeiten dann in der Vorschau. Befehle, die den Text ändern, sind so lange abgeschaltet, auch Widerrufen.

In welcher Ansicht Markdown-Dateien aufgehen, legt „Einstellungen → Darstellung → Markdown-Dateien öffnen als“ fest. Schaltest du eine Datei auf eine andere Ansicht um, öffnet Bleistift sie wieder in dieser. Neue und leere Dokumente zeigen immer den Text.

![Eine Markdown-Notiz, gestaltet und mit Vorschau](docs/screenshots/3-vorschau.png)

# Code

Bleistift erkennt die Sprache einer Datei an Name, Endung oder erster Zeile und färbt sie entsprechend. Mitgeliefert werden Swift, Markdown, PHP, JavaScript und TypeScript, Python, JSON, YAML, INI und TOML, Shell, HTML, XML, CSS, SQL, Lua, C, C++, Java, TeX/LaTeX und Log-Dateien. Headerdateien (.h) gelten als C++, dessen Regeln auch für C passen. Die Sprache lässt sich unter „Format → Sprache“ oder in der Statusleiste wählen.

![Swift mit Syntaxhervorhebung, Zeilennummern und Lesezeichen](docs/screenshots/1-code.png)

## Einrückung

Ob eine Datei mit Tabs oder Leerzeichen eingerückt ist und wie breit, erkennt Bleistift aus dem Text. Ändern lässt es sich unter „Format → Einrückung“ oder in der Statusleiste. ⇥ und ⇧⇥ rücken eine Auswahl über mehrere Zeilen ein und aus, ↩ übernimmt die Einrückung der Zeile davor.

## Kommentare und Klammern

⌘/ setzt oder entfernt Kommentarzeichen vor den Zeilen der Auswahl. ⌥⌘/ schließt die Auswahl, ohne Auswahl die Zeile, in einen Blockkommentar wie /* … */ oder <!-- … --> ein; steht die Einfügemarke in einem Blockkommentar, nimmt es ihn wieder heraus. Sprachen ohne Blockkommentare bekommen Zeilenkommentare. Die Klammer neben der Einfügemarke und ihr Gegenstück werden hervorgehoben, ⇧⌘M springt zum Gegenstück.

Klammern und Anführungszeichen schließen sich von selbst: Auf `(` folgt gleich `)`, die Einfügemarke steht dazwischen. Tippst du die schließende Klammer selbst, springt die Einfügemarke nur darüber, und ⌫ zwischen einem leeren Paar löscht beide Zeichen. Vor einem Wort kommt kein Gegenstück dazu, ebenso wenig bei einem Apostroph in einem Wort. Ist Text ausgewählt, setzt eine Klammer oder ein Anführungszeichen die Zeichen um die Auswahl; in Markdown gilt das auch für `*`, `_` und `~`. Welche Zeichen sich schließen, legt die Sprachdefinition fest, in reinem Text sind es die Klammern und `"`. Abschalten lässt es sich in den Einstellungen unter „Bearbeiten“.

## Faltung

Blöcke, die tiefer eingerückt sind als die Zeile davor, lassen sich falten. ⌃⌘← faltet den Block um die Einfügemarke, ⌃⌘→ entfaltet ihn, mit ⇧ dazu gilt es für alles. Im Zeilenlineal erscheinen Pfeile, sobald die Maus darüber ist. Hinter einer gefalteten Zeile steht ⋯, ein Klick darauf entfaltet sie.

## LaTeX: zwischen Quelltext und PDF

In einem TeX-Dokument zeigt „Bearbeiten → Im PDF zeigen“ (⌃⌘J) die Zeile der Einfügemarke im fertigen PDF, ebenso ein Klick mit ⇧⌘ in den Text. Das Dokument muss dafür mit der Option „-synctex=1“ übersetzt sein; neben dem PDF liegt dann eine Datei mit der Endung „synctex.gz“. Das passende PDF findet Bleistift selbst, auch von einem Kapitel in einer eigenen Datei aus. Beim ersten Mal bittet Bleistift um Zugriff auf den Ordner des Projekts. Wählst du gleich den Ordner, in dem alle deine Projekte liegen, kommt die Frage nicht wieder.

Welches Programm das PDF zeigt, legst du unter „Einstellungen → LaTeX“ fest. Leser hebt die Zeile kurz hervor, Skim springt an die Stelle. Andere Programme lassen sich über eine Adresse ansprechen oder öffnen nur das PDF.

Zurück geht es mit einem Klick mit ⇧⌘ ins PDF. In Leser wählst du dafür in den Einstellungen unter „LaTeX“ Bleistift als Editor; was in Skim einzutragen ist, steht zum Kopieren unter „Einstellungen → LaTeX“.

# Eigene Sprachen

Jede Sprache ist eine kleine YAML-Datei mit regulären Ausdrücken. „Format → Sprache → Definition dieser Sprache bearbeiten“ öffnet eine Kopie der mitgelieferten Definition, die du anpassen kannst. Neue Sprachen legst du in den Ordner, den „Ordner mit eigenen Sprachen zeigen“ öffnet. Beim Sichern wird eine Änderung sofort wirksam; enthält die Datei einen Fehler, nennt Bleistift die Zeile.

## Aufbau einer Definition

- name, extensions, filenames und interpreters: wie die Sprache heißt und woran sie erkannt wird
- comment: Zeichen für Zeilen- und Blockkommentare, für ⌘/ und ⌥⌘/
- indent: Breite der Einrückung und ob mit Tabs eingerückt wird
- rules: die Regeln zum Färben, jede mit einem scope wie keyword, string oder comment

## Regeln

Eine Regel nennt entweder Wörter (words), ein Muster in einer Zeile (match) oder einen Bereich von begin bis end, der auch über mehrere Zeilen gehen darf. In jeder Zeile gewinnt die Regel, die am frühesten trifft; Kommentare und Zeichenketten gehören deshalb nach oben.

> Reguläre Ausdrücke stehen am besten in einfachen Anführungszeichen, darin gilt der Backslash als gewöhnliches Zeichen: '\d+' bleibt \d+.

# Vergleichen

„Ablage → Vergleichen“ stellt zwei Texte nebeneinander: das Dokument mit seiner gesicherten oder einer früheren Fassung (mit ⌥ unter „Ablage → Zurück zu“), mit dem Inhalt der Zwischenablage, mit einem anderen offenen Dokument oder mit einer Datei. Der Vergleich öffnet sich in einem eigenen Fenster, das sich wie jedes andere zu den Tabs ziehen lässt.

![Ein Dokument im Vergleich mit seiner gesicherten Fassung](docs/screenshots/4-vergleich.png)

Beide Seiten scrollen gemeinsam. Wo auf einer Seite Zeilen fehlen, lässt Bleistift Platz, sodass zusammengehörige Zeilen auf gleicher Höhe stehen. Zeilen, die es nur auf einer Seite gibt, egal auf welcher, sind blau; Zeilen, die sich unterscheiden, sind rot, die abweichenden Zeichen darin kräftiger. Auf Wunsch sind auch die gleichen Zeilen grün („Gleiche Zeilen grün“ unten rechts), sonst bleiben sie weiß. Die Leiste am rechten Rand zeigt alle Unterschiede im ganzen Text, ein Klick springt hin.

## Unterschiede abarbeiten

⌃⌘↓ und ⌃⌘↑ oder die Pfeile unten links springen zum nächsten und vorigen Unterschied; daneben steht „Unterschied 3 von 12“. Beide Seiten sind gewöhnliche Editoren, der Vergleich folgt dem Tippen. Ein Klick in die linke Hälfte eines Blocks im Mittelstreifen übernimmt ihn von rechts nach links, ein Klick in die rechte Hälfte umgekehrt; ⌘Z nimmt das zurück. ⌘S sichert die Seite, in der die Einfügemarke steht. Gesicherte Fassung und Zwischenablage sind nur zum Lesen da.

## Optionen und Ergebnis

Unten rechts lassen sich Leerraum und Groß-/Kleinschreibung ignorieren. „Unterschiede kopieren“ und „Unterschiede als neues Dokument“ geben den Vergleich als Unified Diff weiter, wie ihn `diff -u` schreibt.

# Skripte

Eigene Umformungen lassen sich als Skripte in jeder Sprache schreiben, die auf dem Mac läuft: Shell, Perl, Python, Ruby, Swift oder was sonst installiert ist. Sie liegen im Skriptordner, den „Skripte → Skriptordner öffnen“ im Finder zeigt, und erscheinen im Menü „Skripte“ und in der Befehlspalette. Neue Skripte sind sofort da. Unterordner werden zu Untermenüs, eine Nummer vor dem Namen bestimmt nur die Reihenfolge: „01 Sortieren.sh“ heißt im Menü „Sortieren“. „Beispielskripte installieren …“ legt drei Beispiele in den Ordner.

Ein Skript bekommt Text über die Standardeingabe und gibt Text über die Standardausgabe zurück. Es muss ausführbar sein (im Terminal: chmod +x) und mit einer Zeile wie #!/bin/zsh beginnen. Ohne weitere Angaben bekommt es die Auswahl, ohne Auswahl das ganze Dokument, und sein Ergebnis ersetzt genau das. Ein Zweizeiler mit sort ist so schon ein eigener Sortierbefehl. Den Pfad der Datei bekommt es als erstes Argument, die Zeile der Einfügemarke als zweites.

## Eingabe und Ausgabe

Zwei Zeilen am Anfang des Skripts, in seiner Kommentarschreibweise, ändern das:

- @input selection: die Auswahl, ohne Auswahl das Dokument (so ohne Angabe)
- @input document: immer das ganze Dokument
- @input none: nichts
- @output replace-selection: ersetzt, was hineinging (so ohne Angabe)
- @output replace-document: ersetzt das ganze Dokument
- @output insert: fügt hinter der Auswahl ein
- @output new-document: öffnet ein neues Dokument
- @output copy: legt das Ergebnis in die Zwischenablage
- @output none: verwirft das Ergebnis

Ein Ergebnis zu ersetzen ist ein Schritt, den ⌘Z zurücknimmt. Endet ein Skript mit einem Fehler, zeigt Bleistift, was es auf die Fehlerausgabe geschrieben hat. Ändert sich der Text, während ein Skript läuft, wird das Ergebnis nicht eingesetzt, sondern bietet es als neues Dokument an.

> Skripte laufen außerhalb der Sandbox von Bleistift, mit deinen Rechten; sie können alles, was ein Programm im Terminal kann. Lege nur Skripte in den Ordner, denen du traust.

# Darstellung und Einstellungen

Zeilennummern (⌥⌘L), Zeilenumbruch (⌃⌘W) und unsichtbare Zeichen (⌥⌘I) gelten für jedes Fenster einzeln. Neben den Zeilennummern zeigt ein schmaler Balken, welche Zeilen seit dem letzten Sichern mit ⌘S neu oder geändert sind, und ein kleiner Keil, wo Zeilen gelöscht wurden; nach ⌘S verschwinden die Marken. Ob und in welchen Farben sie erscheinen, legt „Einstellungen → Darstellung → Änderungen im Lineal“ fest. ⌘+ und ⌘- ändern die Schriftgröße, ⌘0 stellt sie zurück.

## Blättern und springen

Bild ↑ und Bild ↓ blättern um eine Fensterhöhe und nehmen die Einfügemarke mit. Pos1 und Ende gehen an Anfang und Ende der Zeile, ⌘Pos1 und ⌘Ende (wie ⌘↑ und ⌘↓) an Anfang und Ende des Dokuments; mit ⇧ wird jeweils ausgewählt. Pos1 und ⌘← springen zuerst hinter die Einrückung, ein zweites Mal an den echten Zeilenanfang. Wer das Verhalten von macOS bevorzugt, bei dem diese Tasten nur blättern, schaltet es in den Einstellungen unter Bearbeiten aus.

## Die Statusleiste

Unten im Fenster stehen Zeile und Spalte, die Größe der Auswahl, Sprache, Einrückung, Zeichenkodierung und Zeilenenden, bei Log-Dateien und Dateien nur zum Lesen außerdem „Log“ und „nur lesen“. Alles außer der Position lässt sich per Klick ändern.

## Einstellungen

- Allgemein: was beim Start ohne Datei geschieht, Tabs oder Fenster, die Standard-App für Text und Code und der Befehl `bleistift` für das Terminal
- Dateien: automatisches Sichern, wie viele frühere Fassungen bleiben, Aufräumen beim Sichern, Kodierung und Zeilenenden für neue Dokumente
- Darstellung: Schrift, Zeilenhöhe (von +0 % bis +100 % über das, was die Schrift braucht, voreingestellt +20 %), Vorgaben für neue Fenster, Hervorhebung von Syntax, aktueller Zeile und Vorkommen des ausgewählten Worts, Ansicht und Gestaltung von Markdown-Dateien, Änderungen im Lineal
- Bearbeiten: Tabbreite und Einrückung, Klammern automatisch schließen, Bild ↑/↓, Pos1 und Ende, Umbruchspalte
- Schreiben: Schreibmaschinen-Modus, Fokus-Modus und die Breite der Textspalte im ablenkungsfreien Modus
- Log-Dateien: die Muster für Log-Dateien, je mit „Nur lesen“, und der Hinweis beim Öffnen
- LaTeX: das Programm, das PDFs zeigt, und die Ordner, auf die Bleistift dafür zugreifen darf

Soll Bleistift Textdateien per Doppelklick öffnen, legt „Allgemein → Standard-App → Als Standard festlegen“ sie dafür fest: für reinen Text, Markdown, JSON, YAML, XML, CSS, JavaScript, Swift, Python, PHP, Shell-Skripte, SQL, Lua, TeX/LaTeX, TOML und INI, Diff sowie Log-Dateien, die sonst die Konsole öffnet. macOS fragt dabei für jedes Format einzeln nach. „Anpassen …“ zeigt alle Formate mit der App, die sie gerade öffnet, und legt jedes einzeln fest, auch CSV, das sonst meist in der Tabellenkalkulation bleibt. HTML-Dateien bietet Bleistift nicht an, weil macOS sie an den Standard-Browser koppelt: Links aus Mail und anderen Apps kämen sonst bei Bleistift an. Hat eine frühere Version HTML übernommen, steht es dort noch und lässt sich zurückgeben. „Zurücksetzen“ gibt die Formate der App zurück, die sie vorher hatten. Nach einigen Tagen fragt Bleistift auch selbst einmal in einem Balken unter der Titelleiste nach, höchstens zweimal. Unter macOS 15 und frühen Versionen von macOS 26 geht das nur im Finder: eine Datei auswählen, „Ablage → Informationen“, unter „Öffnen mit“ Bleistift wählen und „Alle ändern …“ klicken, für jedes Format einmal. Die Einstellungen nennen dann diesen Weg statt des Knopfs.

Als Schrift ist SF Mono voreingestellt, die Monospace-Schrift von macOS. Weil macOS sie in der Schriftenpalette nicht anzeigt, führt der Knopf „Standard“ zu ihr zurück.

# Tastaturkürzel

Alle Kürzel sind normale Menübefehle. In den Systemeinstellungen unter „Tastatur → Tastaturkurzbefehle → App-Tastaturkurzbefehle“ lassen sie sich ändern.

| Suchen, Suchen und ersetzen | ⌘F, ⌥⌘F |
| Weitersuchen, Rückwärts suchen | ⌘G, ⇧⌘G |
| In allen offenen Dokumenten suchen | ⇧⌘F |
| Gehe zu Zeile, Gehe zu Symbol | ⌘L, ⇧⌘O |
| Im PDF zeigen (TeX) | ⌃⌘J, Klick mit ⇧⌘ |
| Befehlspalette | ⇧⌘P |
| Letzten Textbefehl erneut ausführen | ⌘R |
| Zeile duplizieren, löschen | ⌘D, ⌘⌫ |
| Zeilen verschieben | ⌥⇧↑, ⌥⇧↓ |
| Zeilen verbinden | ⇧⌘J |
| Einrücken, Ausrücken | ⌘], ⌘[ |
| Zeilen-, Blockkommentar, passende Klammer | ⌘/, ⌥⌘/, ⇧⌘M |
| Auswahl erweitern, verkleinern | ⌥↑, ⌥↓ |
| Nächstes Vorkommen dazu auswählen | ⌃G |
| Alle Treffer auswählen | ⌃⌘G |
| Einfügemarke in jeder Zeile der Auswahl | ⇧⌘L |
| Lesezeichen setzen, nächstes, voriges | ⌘B, ⌥⌘↓, ⌥⌘↑ |
| Falten, Entfalten (mit ⇧: alles) | ⌃⌘←, ⌃⌘→ |
| Nebeneinander, untereinander teilen | ⌃⌘T, ⌃⌥⌘T |
| Zur anderen Hälfte, Teilung aufheben | ⌥⌘J, ⌃⇧⌘W |
| Dokumentliste, Inspektor | ⌃⌘S, ⌥⌘0 |
| Nächster, voriger Unterschied im Vergleich | ⌃⌘↓, ⌃⌘↑ |
| Markdown: nur Text, Text und Vorschau, nur Vorschau | ⌃⌥⌘P, ⌥⌘P, ⌃⌘P |
| Ablenkungsfreier Modus | ⌃⇧⌘F |
| Markdown fett, kursiv, Code, Link | ⌃⌘B, ⌃⌘I, ⌃⌘C, ⌃⌘K |
| Nächstes, voriges Dokument | ⌥⌘→, ⌥⌘← |
| Dokument 1 bis 8, letztes Dokument | ⌘1 – ⌘8, ⌘9 |
| Schrift vergrößern, verkleinern, zurücksetzen | ⌘+, ⌘-, ⌘0 |
| Zeilennummern, Umbruch, unsichtbare Zeichen | ⌥⌘L, ⌃⌘W, ⌥⌘I |

# Fragen und Antworten

## Ist Bleistift eine Entwicklungsumgebung?

Nein, und das bleibt so. Es gibt keine Projekte, keine Autovervollständigung und kein Bauen oder Ausführen. Bleistift ist ein Werkzeug zum Schreiben und Umformen von Text, der aber gern auch Code sein darf.

## Wo bleiben meine ungesicherten Texte, wenn ich die App beende?

Sie bleiben in der Sitzung und kommen beim nächsten Start zurück. In eine Datei geschrieben wird nur mit ⌘S, außer du hast das automatische Sichern eingeschaltet. Ein unbenanntes Dokument, das du selbst schließt, fragt dagegen, ob es gesichert werden soll; Schließen ist eine bewusste Handlung, Beenden nicht.

## Ich habe eine Datei aus dem Finder geöffnet, und meine anderen Fenster sind weg.

Startet Bleistift wegen einer Datei, erscheint nur diese. „Fenster → Sitzung → Vorige Sitzung wiederherstellen“ holt die anderen Fenster zurück.

## Wie groß darf eine Datei sein?

So groß, wie der Arbeitsspeicher erlaubt. Eine Logdatei von 100 MB mit einer Million Zeilen öffnet in etwa einer Sekunde, und Sprünge an jede Stelle gehen sofort. Zeilen mit mehr als 10.000 Zeichen, etwa in minifiziertem JSON, bleiben ungefärbt. Enthält eine Datei eine Zeile mit mehr als 100.000 Zeichen, öffnet ihr Fenster mit Zeilenumbruch, weil eine so lange Zeile ohne Umbruch viel Zeit und Speicher kostet; ⌃⌘W schaltet ihn trotzdem ab.

## Warum sucht Bleistift nicht in Ordnern?

Weil Bleistift keine Projekte kennt. Die Suche in allen offenen Dokumenten deckt ab, was gerade in Arbeit ist; für Ordner gibt es den Finder und Werkzeuge auf der Kommandozeile.

## Was bringen mir die Trinkgelder?

Nichts außer meinem Dank. Sie schalten keine Funktionen frei; Bleistift ist und bleibt vollständig kostenlos.
