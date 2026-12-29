# Hier weitermachen

**Stand 29.12.2026.**

- **Veröffentlicht zuletzt:**
  [`v7.2.2.136`](https://github.com/HansWurst81675/Eudora7.2/releases/tag/v7.2.2.136)
  (06.11.2026, Latest; ZIP byte-gleich mit Gregors getestetem Paket): [E-239](BEFUNDE.md#e-239)
  (kein Absturz beim Beenden bei offenem Hinweis) und [E-169](BEFUNDE.md#e-169) (`PrintBackground`).
  Voller Prüfstandslauf 110/110, Gregors Test bestanden ([Testplan](TESTPLAN.md#test-7-2-2-136)).
- **Bauten 20261229a/b vom 29.12.2026** (Zweig `20261228g_fix_crash`), von Gregor getestet
  und bestätigt:
  - Crash-Guards in `msgdoc.cpp`, `fileutil.cpp`, `TocFrame.cpp` — kein Absturz mehr.
  - V2-Crash-Fix (6 Dateien): die Zugriffverletzung im Mshtml/OLE-Abbau, wenn das
    Nachrichtsfenster mit Strg+W geschlossen wird, ist behoben — kontrollierter OLE-Abbau
    mit den Markerzeilen `E-301`/`E-302`; vier Test-Sitzungen (22:51, 23:27, 23:42, 00:06)
    ohne Absturz und ohne neuen `Exception.log` ([E-137](BEFUNDE.md#e-137), Nachtrag).
  - [E-249](BEFUNDE.md#e-249) (Preview-Nachladen nach Filter-Transfer): die
    5-Schichten-Behebung ist in den Bauten; die vier Sitzungen ohne Absturz, der gezielte
    Filter/Move-Burst-Messlauf steht noch aus.
  - Header-Anzeige: beide rc-Fixes plus `read.css` verifiziert (29.12.2026: `eud1`–`eud4`,
    `eud9` (PVTABLE), GMX-Mail in beiden Fenstern, `E-86`-Fixup-Zeile im Log).
    Entscheidung: `read.css` **halten** (vendor-intendiertes Override in
    `TridentView.cpp`); `tools/paket-bauen.ps1` kopiert sie seither automatisch nach
    `Mailverzeichnis\` (hart, im Build 20261229b im ZIP verifiziert) — [BAUEN](../Doku/BAUEN.md).
  - Receipt-Button im Verfassen-Fenster (Disposition-Notification-To, „bleibt gedrückt“) und
    `MDNSendAddress=1` unter `[Settings]`: am 28.12.2026 ging die Empfangsbestätigung mit der
    Kontoadresse als Absender hinaus, keine `550` — [FUNKTIONEN](../Doku/FUNKTIONEN.md),
    [EINSTELLUNGEN](EINSTELLUNGEN.md).
- **Offene Entscheidungen (Gregor):** (a) Log-Marker `E-180`/`E-181`/`E-182` behalten oder
  entfernen (E-180 loggt bei jedem UI-Update — 1,3-MB-Log beobachtet); (c) ein Rest in
  `mainfrm.cpp` rund um das Schließen mit Strg+W ([E-137](BEFUNDE.md#e-137));
  (d) 0xA0-Subject-Sanitize; optional: `read.css` eliminieren (zwei Diagnostik-Schritte
  vorbereitet).
- **Nächste Werkzeugaufgabe** ([LEKTOR-151](../Befunde/LEKTOR-151.md#l-151.1)):
  `testlauf.ps1` vergleicht `Exception.log` vor und nach jedem Lauf; `pruefe-behoben-belegt.pl`
  verlangt auch bei „überholt“ ein Ziel ([L-152.3](../Befunde/LEKTOR-152.md#l-152.3)).
- **Offen für Gregor:** eigene Anzeige mit dem Suchverhalten aus [E-193](BEFUNDE.md#e-193)
  (Vorschlag: später).
- Ältere Stände: [Frühere Stände](#fruehere-staende) am Ende dieser Datei.

`main` ist gesperrt und wird nur von Gregor per Merge bewegt; jeder Agent arbeitet in seinem
eigenen Arbeitsbaum und Zweig (siehe [AGENTEN.md](AGENTEN.md)). Ziel und Kriterien:
[ZIEL.md](../ZIEL.md). Fassungsgeschichte: [CHANGELOG.md](../CHANGELOG.md).

**Was bisher geschah:** [WEITERMACHEN-bis-7.2.0.md](WEITERMACHEN-bis-7.2.0.md)
— alle Stand-Blöcke, die Paketgeschichte und die alten Pläne bis zum Release
7.2.1.128, zum Nachschlagen. Dort wird nichts mehr fortgeschrieben.

**Was zu tun ist, steht an genau einer Stelle:** in der Liste
[Nach dem Release 7.2.1](#nach-dem-release) darunter. [AUFGABEN.md](AUFGABEN.md)
ist seit dem 30.10.2026 nur noch zum Nachschlagen. Eine Aufgabe „nach dem
Release“ oder „nach 7.2.1“ an anderer Stelle dieser Datei oder in AUFGABEN.md
weist der Commit-Haken ab (`tools/pruefe-nach-dem-release.pl`).

## <a id="nach-dem-release"></a>Nach dem Release 7.2.1

Angelegt am 30.10.2026 nach Gregors Vorgabe vom 29.10.2026: *„wichtig ist,
daß es nicht wieder überall etwas verstreut ist“*. Je Zeile: was, warum, wo
die Einzelheiten stehen. Einzelheiten nur dort, hier nur der Verweis.

### Aufgaben ohne Befundnummer

Von Hand geführt. Erledigtes wird gestrichen, nicht abgehakt — die
Geschichte steht im Commit.

| Was | Warum | Wo die Einzelheiten stehen |
|---|---|---|
| **Zuerst (dritte Wiederholung):** Schranke im `pre-commit`: nach jeder neuen Marke `v7.2.2.N` jedes Urteil und jede Standzeile mit „kommt mit dem (Test)paket 7.2.2.N“, „offen bis zum Release“, „Was noch fehlt: das Release“ oder „nicht veröffentlicht“ neben der veröffentlichten Nummer rot melden; Gegenprobe: der Stand vor `1e254e17` | dreimal dasselbe Muster ([L-150.1](../Befunde/LEKTOR-150.md#l-150.1), [L-151.4](../Befunde/LEKTOR-151.md#l-151.4), [L-153.1/L-153.2](../Befunde/LEKTOR-153.md#l-153.2)); `pruefe-release-buchfuehrung.pl` prüft nur, ob die Nummer genannt wird | [LEKTOR-153](../Befunde/LEKTOR-153.md#l-153.1) |
| `release-veroeffentlichen.ps1` soll `pruefe-datenverlust.pl` fahren und laufende Rollen (`tools/AGENTEN-LAUFEN.md`) abweisen | am 03.11.2026 ging 7.2.2.132 hinaus, während der CHRONIST noch lief und den gemessenen Mailverlust (E-188) mitbrachte | [CHRONIST 06.11.2026](../Arbeitsweise/CHRONIST-2026-11-06.md) |
| `TestE169` schärfen: er bemerkt 4 von 5 vorübergehenden Änderungen an `CTridentView::Print` nicht, u. a. ein nie zurückgesetztes `Print_Background=yes` | ein dauerhaft gesetzter Wert druckt in jedem Programm, das über den Internet Explorer druckt, Hintergründe | [PRÜFER-103 K3](../Befunde/PRUEFER-103.md#k3) |
| `testplan-voraussetzungen.pl`: Wert im betroffenen Schritt statt im ganzen Abschnitt suchen; INI-Änderung per `Copy-Item` erkennen; nicht nur innerhalb von `if (Test-Path $dokupruefer)`; die 20 Messskripte ohne `VORAUSSETZUNG-HANDTEST` nachtragen; jeder Handtest-Schritt nennt die Prüfstand-Betriebsart, die ihn nur mit Anwender-Eingaben nachspielt | der unausführbare Schritt 2 vom 06.11.2026 hatte zwei Ursachen, die Schranke fängt nur `Alert=1` | [PRÜFER-103 K6](../Befunde/PRUEFER-103.md#k6), [L-153.6](../Befunde/LEKTOR-153.md#l-153.6), [CHRONIST 06.11.2026](../Arbeitsweise/CHRONIST-2026-11-06.md) |
| **Zuerst, vor jedem neuen Thema:** den Rückstand an Regressionstests abarbeiten. Umfang aus `perl tools/pruefe-regressionstest.pl` (30.10.2026 vormittags: 11 kritische Befunde ohne jede Prüfung, alle noch offen, also erst mit ihrer Behebung testbar; E-120 auf Gregors Ja herabgestuft (kein Programmfehler); neu getestet E-60, E-64, E-72, E-82, S-1, S-8, E-156, E-3, E-23, E-32, V-1, nachmittags E-15, E-19, E-21, E-28, E-57, E-58, E-75, E-86, E-104, E-115, M-1 und über den Prüfstand E-13; E-2 über seine Ursache Z-2 gedeckt). Dazu die Schwächen dieser Tests aus [PRÜFER-66 K3/K4](../Befunde/PRUEFER-66.md#k3) und [PRÜFER-67 K4](../Befunde/PRUEFER-67.md#k4): `#if 0` und PowerShell-Blockkommentare `<# … #>` werden nicht weggeworfen, andere Schreibweisen (`ASSERT (`, `_ASSERTE(`, `UnwrapText(` ohne `::`) bleiben grün | Gregor 23.10.2026, festgehalten in [ZIEL.md](../ZIEL.md); die Reihenfolge von damals steht im Archiv | [Archiv, „Die Reihenfolge“](WEITERMACHEN-bis-7.2.0.md#regressionstests), [L-100.1](../Befunde/LEKTOR-100.md#l-100.1) |
| Restliche Zusicherungen wie bei E-15 und E-19 entfernen: `tocdoc.cpp:680, 700, 725, 751` (`ASSERT(0)` für Out, Trash, Junk und ein gleichnamiges normales Postfach) und `settings.cpp:1490` (`ASSERT(QCGetTaskStatusView())`) | feuern nur im Debug-Bau auf normalen Wegen; die Tests lesen nur den behobenen Zweig | [PRÜFER-67 K2/K3](../Befunde/PRUEFER-67.md#k2) |
| Übersicht „Was Eudora kann“: Menüs, *Tools → Options*, Filteraktionen und die relevanten `Eudora.ini`-Schlüssel (`IDS_INI_*` in `EudoraRes.rc`); nur am Programm Bestätigtes in die FAQ | Gregor 29.10.2026: *„ja, mach das nach dem release. zusätzich die tools -> options einstellungen. und auch aus relevantes der eudora.ini“* | [Doku/FAQ.md](../Doku/FAQ.md) |
| Formprüfung: eine angekündigte Tabelle, Liste oder Spalte muss am Ziel des Verweises auch so dastehen | LEKTOR-96 fand Ankündigungen ohne passende Form; das Werkzeug ist vorgeschlagen, nicht gebaut | [LEKTOR-96, Vorschlag](../Befunde/LEKTOR-96.md#werkzeug), [L-96.6](../Befunde/LEKTOR-96.md#l-96.6), [CHRONIST 29.10. abends](../Arbeitsweise/CHRONIST-2026-10-29b.md), Vorschlag 3 |
| `pruefe-tabellenzeilen.pl` sieht einen senkrechten Strich in einer Codespanne nicht als Zellgrenze | GitHub trennt dort die Zelle und schneidet die Zeile ab; die Schranke ist dafür blind | [L-96.3](../Befunde/LEKTOR-96.md#l-96.3), [PRUEFER-65 K3](../Befunde/PRUEFER-65.md#k3) |
| Alte Nummernform in Meldungstexten und in `Releases/PAKETE.md` | Texte nennen noch das Schema vor dem 29.10.2026 | [PRUEFER-65 K4](../Befunde/PRUEFER-65.md#k4) |
| Schnüren aus einem frischen Arbeitsbaum: `Plugins\EudoraUnicodeFix*` und die VC++-Laufzeit (`mfc140.dll`, `msvcp140.dll`, `vcruntime140.dll`) liegen nur im `Bin/Release` des Hauptbaums, `paket-bauen.ps1` holt sie nicht; ein relatives `-Zip` landet im Hauptbaum | beim Schnüren von 7.2.1.131 von Hand nachkopiert; ob ein Paket aus einem frischen Baum sie still weglässt, ist nicht nachgesehen (die dritte Lücke, `perl` für den Prüfbericht, schließt `44ca6e75`) | [PAKETE](../Releases/PAKETE.md), Abschnitt 7.2.1.131, Zeile *Gebaut im Arbeitsbaum*; [L-128.7](../Befunde/LEKTOR-128.md#l-128.7); verwandt [E-151](BEFUNDE.md#e-151) |
| `Intern/FILTER.md` nennt verrutschte Zeilenangaben | die Verweise zeigen auf andere Stellen als beschrieben | [L-92.2](../Befunde/LEKTOR-92.md#l-92.2) |
| Übersprungene Tests zählen in `TinyTest` als bestanden (`TestOTShimAndocken.cpp:602`, `:609`, `:625`) | ein Test, der seine Vorbedingung nicht findet und ohne Prüfung endet, sieht aus wie ein grüner; dieselbe Klasse wie die blinden Tests vom 31.10.2026 (gemessen von PRÜFER) | [PRÜFER-69 K2](../Befunde/PRUEFER-69.md#k2), [L-111.5](../Befunde/LEKTOR-111.md#l-111.5) |
| Urteilsköpfe ohne Urteilswort und Fett im Fett: E-3, E-23, V-1 (kritisch, nach dem Wortlaut erledigt) und 13 weitere stehen in der Stufentabelle unter „ohne Urteilswort“; „bestätigt“ und „kein Fehler“ fehlen in der Liste der Erledigt-Wörter von `offene-befunde.pl`; in 19 Urteilen liest `fettstellen.pl` bei verschachteltem Fett Fließtext als Fettstelle | heute ohne Folge für die offene Liste; künftig könnte ein erledigter Befund darauf hängen bleiben, nie ein offener herausfallen (gemessen von PRÜFER) | [PRÜFER-69 K4](../Befunde/PRUEFER-69.md#k4), [K5](../Befunde/PRUEFER-69.md#k5) |
| Schranke `pruefe-changelog-zuwachs.pl` bauen: ein Commit mit Code ohne CHANGELOG-Zuwachs wird abgewiesen | am 29.10.2026 zweimal an einem Tag ein Commit ohne CHANGELOG | [CHRONIST 29.10. abends](../Arbeitsweise/CHRONIST-2026-10-29b.md), Vorschlag 1 |
| Schranke: ein Ergebnis im TESTPLAN gegen das Urteil in BEFUNDE.md | E-166 stand 87 Minuten nur im TESTPLAN als bestanden | [CHRONIST 29.10. abends](../Arbeitsweise/CHRONIST-2026-10-29b.md), Vorschlag 2 |
| `PreToolUse`-Haken gegen das Schreiben von `.md`-Dateien über die Befehlszeile | braucht Gregors Ja; die Frage allein stellen | [CHRONIST 29.10. abends](../Arbeitsweise/CHRONIST-2026-10-29b.md), Vorschlag 5 |
| Merge-Commit `80f340d5` mit der Nachricht `;rgb:…` klären; dazu der Hinweis `git pull` in `tools/pruefe-branch.pl:256` | Herkunft ungeklärt; nach einem Umschreiben der Geschichte ist `git pull` der falsche Rat | [CHRONIST 29.10. abends](../Arbeitsweise/CHRONIST-2026-10-29b.md), „Für die Hauptsitzung“ |
| Gedächtnisindex `MEMORY.md` kürzen (22 KB am 30.10.2026) | er wird zu Beginn jeder Sitzung geladen | [Stand 29.10.2026](../Arbeitsweise/stand-29-10-2026.md), Nachtrag 21:55 |
| Gregors Frage vom 29.10.2026, 09:11, beantworten: *„wie kam es denn überhaupt dazu?“* | die Antwort war angekündigt und kam nicht | [CHRONIST 29.10. abends](../Arbeitsweise/CHRONIST-2026-10-29b.md), [gedaechtnis-ist-oeffentlich](../Arbeitsweise/gedaechtnis-ist-oeffentlich.md) |
| Kriterium 0 (das Paket läuft ohne Nachinstallieren) auf einem Rechner ohne Visual Studio | nie auf einem solchen Rechner gemessen | [L-77.3](../Befunde/LEKTOR-77.md#l-77.3), [ZIEL.md](../ZIEL.md) |
| Neun Messskripte liegen nur unter `C:\Temp` (`messen-*.ps1`) | ein Aufräumen, und die Messungen sind unwiederholbar; am 30.10.2026 alle neun noch vorhanden | [Archiv, Punkt E](WEITERMACHEN-bis-7.2.0.md#offene-arbeiten) |
| Schranke gegen halbe Sätze in Texten nach außen | angefangen, nicht fertig | [Archiv, „Angefangen und nicht fertig“](WEITERMACHEN-bis-7.2.0.md#angefangen) |
| Alte Punkte ohne Nummer gegen den heutigen Stand prüfen und entweder einen Befund anlegen oder streichen: Regressionstests C, Spurmarke D, `Probe.mbx` G, Fenster nach Neustart nicht im Vollbild, `EuMemMgr.dll` ohne Projekt, neun Zeigerstellen aus X-3 | stammen aus der Zeit vor 7.2.1; ob sie noch zutreffen, ist am 30.10.2026 nicht nachgemessen | [Archiv](WEITERMACHEN-bis-7.2.0.md), [AUFGABEN.md](AUFGABEN.md) D3a |
| `tools/pruefbericht.pl:392` verweist auf eine „Ergebnistabelle im Kopf von TESTPLAN je Kriterium“, die es nicht gibt; die Buchführung in `Intern/TESTPLAN.md:584` endet am 23.10.2026 | der Satz kommt in jeden neuen Prüfbericht | [L-96.6](../Befunde/LEKTOR-96.md#l-96.6) |
| `PurgeIniSetting` schreibt am Zwischenspeicher vorbei: eine zurückgesetzte Einstellung kann wirkungslos bleiben, wenn sie in derselben Sitzung geändert wurde. Als Befund anlegen (die dort vorgeschlagene Nummer E-167 wurde nie vergeben) | am Quelltext belegt, nicht gemessen | [PRUEFER-64 K5](../Befunde/PRUEFER-64.md#k5) |
| Kleinigkeiten in den Messskripten und in `testlauf.ps1` | laut Prüfbericht offen | [PRUEFER-64 K6](../Befunde/PRUEFER-64.md#k6) |
| Die Spurzeile zu E-137 sagt nicht, ob eine Marke verworfen wurde | aus der Zeile allein lässt sich ein Strg+W ohne Leiste nicht von einem verworfenen Klick unterscheiden | [PRUEFER-63 K2](../Befunde/PRUEFER-63.md#k2) |
| `verlauf-messen.pl --offen`: jede Frage Gregors ohne Antwort auflisten | Einwurf ohne Antwort, am 29.10.2026 zum dritten Mal | [CHRONIST 30.10.](../Arbeitsweise/CHRONIST-2026-10-30.md), Vorschlag 1 |
| Vor „nichts läuft mehr“ auch die Hintergrundaufträge prüfen, nicht nur Git | am 29.10.2026 lief ein Auftrag unbemerkt weiter | [CHRONIST 30.10.](../Arbeitsweise/CHRONIST-2026-10-30.md), Vorschlag 2 |
| `pruefe-release-buchfuehrung.pl` prüft nur Absätze mit vier festen Wendungen, nicht jeden Satz über den Gegenwartsstand | LEKTOR-99 fand drei veraltete Stellen hinter grüner Prüfung | [CHRONIST 30.10.](../Arbeitsweise/CHRONIST-2026-10-30.md), Vorschlag 4; [L-100.8](../Befunde/LEKTOR-100.md#l-100.8) |
| Prüfwerkzeuge, die still nichts sehen: `testlauf.ps1` erkennt keinen Absturz während der Messung (am 05.11.2026 zweimal: [E-239](BEFUNDE.md#e-239), [LEKTOR-151](../Befunde/LEKTOR-151.md#l-151.1); Schranke über `Exception.log` ist die nächste Werkzeugaufgabe), `pruefe-startwege.pl:163`, `pruefe-rueckstrich.pl` liest keine `stand-*.md`, `pruefe-nachgestellt.pl` seit 1.0.121 blind | ein grüner Prüfstand sagt dann nichts | [CHRONIST 29.10. abends](../Arbeitsweise/CHRONIST-2026-10-29b.md), Punkt 6; [E-157](BEFUNDE.md#e-157) |
| `tools/arbeitsbaum-frei.pl --belegen` bucht den ersten freien statt des aktuellen Arbeitsbaums | am 23.10.2026 zweimal falsch, einmal der Hauptbaum; das Werkzeug ist seither unverändert | [Archiv, „Kleinere Reste“](WEITERMACHEN-bis-7.2.0.md#kleinere-reste) |
| Die offenen Punkte in `Intern/AUFGABEN.md` prüfen und hierher übernehmen oder streichen: Tabelle „Was sonst noch offen ist“, C3, E1–E3, F | AUFGABEN.md ist seit dem 30.10.2026 nur noch zum Nachschlagen | [AUFGABEN.md](AUFGABEN.md), [L-100.2](../Befunde/LEKTOR-100.md#l-100.2) |

Von Gregor **zurückgestellt**, nicht von selbst aufgreifen: die
Hostnamenprüfung (siehe [AUFGABEN.md](AUFGABEN.md) am Ende).

### Offene Befunde

Diese Tabelle wird aus `BEFUNDE.md` **erzeugt** — `tools/offene-befunde.pl`
setzt sie und weist im pre-commit ab, wenn ein Befund fehlt oder einer
darinsteht, der längst behoben ist. Von Hand eintragen lohnt nicht; der
nächste Lauf überschreibt es. Was jeweils als Nächstes zu messen ist, steht in
der letzten Spalte und ausführlich in [BEFUNDE.md](BEFUNDE.md).

<!-- offene-befunde: Anfang -->

| Kennung | worum es geht | zuletzt gemessen | was noch fehlt |
|---|---|---|---|
| **[E-248](BEFUNDE.md#e-248)** | Aus einem frischen Klon lässt sich kein Release-ZIP schnüren — tools/paket-bauen.ps1 b… | 07.11.2026 an 7.2.2.137 | der Bau schreibt die fünf versionierten MIDL-Ausgaben `EudoraExe_i.c`, `EudoraExe_p.c`, `GoogleDesktopSearchAPI_i.c`, `GoogleDesktopSearchAPI_p.c`, `… |
| **[E-247](BEFUNDE.md#e-247)** | Ein & im Betreff oder in der Absenderadresse wird in der gedruckten Kopf- bzw. Fußzeile a… | **nie gemessen** | am Prüfstand mit einem Betreff wie *„Tom & Jerry &u“* nachmessen — die Vorschau muss den Betreff wörtlich zeigen, keinen Pfad. **Stufe: unkrit… |
| **[E-245](BEFUNDE.md#e-245)** | Die Namensschranke pruefe-namen-gestaget.pl sieht drei Wege nicht — einen Namen im Datei… | **nie gemessen** | Dateinamen (`git diff --cached --name-only`) und Commit-Nachricht (`commit-msg`-Haken bzw. `git log --format=%B` im pre-push) mitprüfen; Binärdateie… |
| **[E-244](BEFUNDE.md#e-244)** | Liegt der Klon in einem Pfad mit Leerzeichen, startet kein Prüfserver — alle Fälle mit… | **nie gemessen** | die Argumente mit Leerzeichen selbst in Anführungszeichen setzen (auch das Mailverzeichnis in `testlauf.ps1`) (oder `Start-Process` mit einer einzige… |
| **[E-243](BEFUNDE.md#e-243)** | Prüfstand-Werkzeuge konnten echte Eudora-Instanzen unter C:\Temp treffen — Postfächer … | 06.11.2026 an 7.2.2.136 | der Merge von `e151_pruefstand_klon`; die Messskripte prüfen die Marke nicht selbst (sie laufen nur über `pruefstand-lauf.ps1`/`testlauf.ps1`, die s… |
| **[E-242](BEFUNDE.md#e-242)** | Druck und Druckvorschau tragen die Kopf- und Fußzeile des Internet Explorer statt der von… | 07.11.2026 an 7.2.2.137 | Gregors Test an 7.2.2.138 (Schritt 4: Kopf und Fuß weiter richtig); offen als Randfälle K2 (Absturz bei offener Vorschau lässt Eudoras Werte in der… |
| **[E-240](BEFUNDE.md#e-240)** | *File → Print Preview* zeigt lange nichts an — wer es nicht weiß, klickt erneut — z… | 07.11.2026 an 7.2.2.137 | weder die gehaltene Sanduhr noch die Abweisung des zweiten Klicks ist gemessen — beides erst, wenn die Vorschau einmal langsam aufgeht, also beim er… |
| **[E-236](BEFUNDE.md#e-236)** | Das Fenster „Update Eudora“ zeigt die Website des Computer History Museum — Eudora … | **nie gemessen** | Auslöser und Abstand am Quelltext belegen (`CNagManager.cpp`), am Prüfstand nachstellen; die Richtung ist entschieden (Entscheidung 38: auf die GitH… |
| **[E-233](BEFUNDE.md#e-233)** | Eine IMAP-Mail, deren Betreff direkt hinter Subject: umbricht, steht in der Postfachliste … | **nie gemessen** | am IMAP-Prüfserver nachstellen mit der Prüfmail aus `tools/messen-e221.ps1` (`Subject:` mit Umbruch), dann vor dem Abschneiden bei `\r\n` den Leerra… |
| **[E-224](BEFUNDE.md#e-224)** | Das Protokoll gibt Zeichen über 127 falsch kodiert aus — \130 steht für ü, Ü, ø und… | **nie gemessen** | die Masken in `Eudora71/QCUtils/src/debug.cpp:373-376` berichtigen oder `\xHH` schreiben, mit Regressionstest; nebenbei auf dem Zweig `e223_e222_e193r… |
| **[E-222](BEFUNDE.md#e-222)** | Ein Klick auf das Anhangsymbol einer S/MIME-signierten Mail meldet „Plugin Error: %3C533… | 05.11.2026 an 7.2.2.135 | der Rest mit den zwei Kopfzeilen (siehe Nachtrag). **Nachtrag nach [PRÜFER-100](../Befunde/PRUEFER-100.md) (05.11.2026):** K4 — gemessen ist nur ei… |
| **[E-212](BEFUNDE.md#e-212)** | Prüfstände tragen noch Debug-Fassungen der Import-Erweiterungen — NSImport.eif, OEImpo… | 02.11.2026 an 7.2.1.131 — **veraltet** | die drei `.eif` in die Liste von `pruefstaende-auffrischen.ps1` aufnehmen und einmal über alle Prüfstände fahren; für Gregor nichts zu prüfen (Pa… |
| **[E-211](BEFUNDE.md#e-211)** | Eine neue Nachricht, die sich nicht anlegen lässt, lässt Eudora auf ihrer Persönlichkei… | 02.11.2026 an 7.2.1.131 (Quelltext) — **veraltet** | ein Lauf am Programm, und der Fehlerfall lässt sich nicht herbeiführen; für Gregor nichts zu prüfen (das Paket 7.2.2.132 ist seit dem 03.11.2026 d… |
| **[E-210](BEFUNDE.md#e-210)** | Change Password kopiert das POP-Konto ungeprüft in 128 Byte — ein Konto ab 128 Zeichen … | 02.11.2026 an 7.2.1.131 (Quelltext) — **veraltet** | die Messung am Programm (ein POP-Konto ab 128 Zeichen über *Change Password*); für Gregor nichts zu prüfen (das Paket 7.2.2.132 ist seit dem 03.11.… |
| **[E-209](BEFUNDE.md#e-209)** | Liegt das Mailverzeichnis auf einem Laufwerk ohne 8.3-Kurznamen in einem Pfad mit Leerzeic… | **nie gemessen** | die Messung an einem Laufwerk ohne 8.3-Namen (Datenlaufwerk, Netzfreigabe); die Behebung ist mit v7.2.2.132 ausgeliefert. **Stufe: unkritisch** (fragt… |
| **[E-208](BEFUNDE.md#e-208)** | Fehlt der Registryeintrag CommandLine\Current ganz, startet Eudora per Doppelklick nicht … | **nie gemessen** | Gregors Entscheidung; danach die Messung am Prüfstand mit gelöschtem `Current`, eigene Werte gezielt zurückgesetzt. **Stufe: wichtig** (Start verwe… |
| **[E-206](BEFUNDE.md#e-206)** | Speichern unter als .txt aus dem Nachrichtenfenster ohne Kopfzeilen verliert die Zitatzeic… | 02.11.2026 an 7.2.1.131 — **veraltet** | Entscheidung, ob und wann es angegangen wird; Vorschlag aus PRÜFER-86: ohne Kopfzeilen unter derselben Bedingung wie `GetAllText` den Rumpf des Rohte… |
| **[E-198](BEFUNDE.md#e-198)** | Eine gespeicherte oder an ein Programm übergebene mehrteilige Nachricht mit unübersetzte… | **nie gemessen** | den Zeichensatz des Textteils ermitteln (er steht in Eudoras Zusammenfassung bzw. im Teilkopf) und im multipart-Zweig dieselbe Prüfung wie im einteil… |
| **[E-195](BEFUNDE.md#e-195)** | Der Speicherdialog für Nachrichten bietet .rtf an, liefert aber Klartext — die Datei he… | 03.11.2026 an 7.2.2.132 — **veraltet** | das Signaturfenster — es bietet weiter *Rtf Files* an und schreibt dort Text (siehe oben); die Behebung für die Nachrichten- und Verfassen-Fenster… |
| **[E-194](BEFUNDE.md#e-194)** | Eudoras interne Markierung <x-flowed> steht in der gespeicherten Textdatei — *Speichern … | 03.11.2026 an 7.2.2.132 — **veraltet** | K3, K4 und eine Prüfnachricht mit Anhang (K9) als Rest (das Paket 7.2.2.132 ist seit dem 03.11.2026 draußen); der Hochladeweg (PRUEFER-27 F3) bleibt… |
| **[E-193](BEFUNDE.md#e-193)** | Die Suche mit Umlauten oder € liefert widersprüchliche Ergebnisse — *Find Messages* m… | 05.11.2026 an 7.2.2.134 | Gregors Frage zur eigenen Anzeige: mit abgeschalteter Microsoft-Anzeige (Paige-Ansicht `PgReadMsgView`, `ReadMessageFrame.cpp:275-282`, `PaigeEdtView.… |
| **[E-189](BEFUNDE.md#e-189)** | Beim Verschieben innerhalb eines IMAP-Kontos OHNE UIDPLUS steht die verschobene Mail im Zi… | 01.11.2026 an 7.2.1.130 — **veraltet** | die Löschvermutung messen; bestätigen am Prüfserver ohne `COPYUID` (Fall `E-189`) oder an einem echten Server ohne UIDPLUS — Gregors Server melde… |
| **[E-184](BEFUNDE.md#e-184)** | Beim Verschieben zwischen IMAP-Ordnern mit UIDPLUS kann Eudora die Zusammenfassung einer f… | 01.11.2026 an 7.2.1.130 — **veraltet** | K4 aus PRÜFER-75 (Warteschlange nach Neustart, klein); PRÜFER-78 K2 (Teilkopie, klein); PRÜFER über die K3-Behebung erledigt… |
| **[E-178](BEFUNDE.md#e-178)** | Im Bearbeiten-Modus einer Nachricht machen Link einfügen und Festbreite Emoji schon auf d… | 02.11.2026 an 7.2.1.130 — **veraltet** | für Gregor entfällt der Test vorerst, gemessen am Prüfstand ([TESTPLAN](TESTPLAN.md#e-178-naechstes)); offen ist die Antwort auf markierten Text… |
| **[E-177](BEFUNDE.md#e-177)** | Die Filteraktion *„an Programm übergeben"* schreibt in ihre Zwischendatei eine falsche … | 02.11.2026 an 7.2.1.130 — **veraltet** | K3 (ausgehende Nachrichten) messen und entscheiden, ob dort eine Angabe hingehört. Ein eigener Test für Gregor ist nicht nötig: der Weg braucht ein… |
| **[E-176](BEFUNDE.md#e-176)** | Die Behebung von E-28 liest beim Schließen einer verworfenen neuen Nachricht aus einer sc… | **nie gemessen** | die Messung unter Page-Heap, und ein Test, der `CSummary` und `CMessageFrame` echt anlegt (`TestE176.cpp` liest nur den Quelltext). **Was es zum Messe… |
| **[E-173](BEFUNDE.md#e-173)** | Im Filterfenster sind die Labels der Aktion *Make Label* einmal ausgegraut und nicht wähl… | **nie gemessen** | erst **nach dem Release 7.2.1** — nachstellen (unter welcher Bedingung ist die Liste grau: neuer Filter, bestimmte vorherige Aktion, Persönlichkeit… |
| **[E-170](BEFUNDE.md#e-170)** | Das Label einer Mail geht verloren, wenn man sie innerhalb eines IMAP-Kontos in einen ande… | 03.11.2026 an 7.2.2.132 — **veraltet** | messen, warum das Label am 29.10.2026 an Paket 1.0.127 fehlte — nächste Spur (Vermutung): die alte Zusammenfassung stand nach dem automatischen L… |
| **[E-159](BEFUNDE.md#e-159)** | Ein Prüfstandslauf an 7.2.0.122 endete mit einem Absturz in Eudora.exe selbst, den nieman… | 26.10.2026 an 7.2.0.122 — **veraltet** | den Versatz gegen die Symbole eines Baus 7.2.0.122 auflösen (die PDB dieses Zwischenstands ist überschrieben; ein Neubau von `62f6047c` mit denselbe… |
| **[E-157](BEFUNDE.md#e-157)** | Die Prüfstandsläufe verändern Gregors Windows-Registry und sehen keine Abstürze — je… | 26.10.2026 an 7.2.0.124 — **veraltet** | nach jedem Testpaket dieselbe Zählung für Gregors Paketverzeichnis (für 7.2.0.124 muss sie null sein); ein Fall im Prüfstand, der einen echten Abs… |
| **[E-151](BEFUNDE.md#e-151)** | Die Prüfstandsfälle lassen sich aus einem frischen Klon nicht ausführen — die Verzeic… | 06.11.2026 an 7.2.2.136 | der Merge; ein voller Lauf nach der Berichtigung der Pfadfälle (erwartet 107 von 107 bei 3 übersprungenen) und Gregors Lauf auf einem zweiten Rechne… |
| **[E-147](BEFUNDE.md#e-147)** | Die Reparatur zerstörter Umlaute und Sonderzeichen aus dem Plug-in EudoraUnicodeFix soll … | **nie gemessen** | Gregors Entscheidung, ob ohne diese Antwort gebaut wird; danach (nach 7.2.1) die Reparatur an der Stelle einbauen, an der eingehender Text gespeichert… |
| **[E-143](BEFUNDE.md#e-143)** | Aus dem Suchfenster und aus Filtern kommt der Out-Hinweis je Nachricht — zwanzig Treffer… | 02.11.2026 an 7.2.1.130 — **veraltet** | der Filterteil ist am Programm gemessen (Gregor, 01. und 02.11.2026, [TESTPLAN](TESTPLAN.md#e-143-naechstes)) bis auf das Übergehen eines alten Out-F… |
| **[E-142](BEFUNDE.md#e-142)** | Ein Entwurf aus einem IMAP-Ordner nach Out gezogen ergibt in Out eine LEERE Nachricht — … | 26.10.2026 an 7.2.0.124 — **veraltet** | vor 7.2.1 nichts — Gregors Entscheidung 13 (26.10.2026): *Send Again* aus IMAP ergibt eine leere Mail (T6), das kommt erst nach 7.2.1 dran; Entwürf… |
| **[E-136](BEFUNDE.md#e-136)** | Ein Zeichen, das richtig auf dem Bildschirm steht, wird beim Speichern zerstört — aus … | 02.11.2026 an 7.2.1.130 — **veraltet** | *Speichern unter* als `.htm` am Programm messen; für Gregor entfällt der Test vorerst, der Strg-S-Weg ist am Prüfstand gemessen… |
| **[E-133](BEFUNDE.md#e-133)** | Zeigt die Registry auf ein Mailverzeichnis, das es nicht mehr gibt, weigert sich Eudora zu… | 03.11.2026 an 7.2.2.132 — **veraltet** | die Messung der Wege *Yes*, *Cancel* und eines Starts mit Anhang oder `mailto:` (K6). **Am 23.10.2026 dabei geblieben:** Gregor fragte, ob `Eudora sta… |
| **[E-129](BEFUNDE.md#e-129)** | Nach einem Verschieben in einen IMAP-Ordner ohne Verbindung und sofortigem Beenden zeigt d… | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | beide Mängel stehen noch — (1) warum beim Beenden ohne Serververbindung nur **ein** statt fünf Verzeichniseinträgen geschrieben wird, ist nicht u… |
| **[E-128](BEFUNDE.md#e-128)** | Eine gespeicherte Nachricht heißt .txt und enthält HTML — der Anwender erfährt es nic… | 03.11.2026 an 7.2.2.132 — **veraltet** | der IMAP-Schutz (K2) ist am Prüfstand nicht gemessen (die Fälle holen über POP). Gregors Blick am Paket 7.2.2.132 ist am 03.11.2026 bestanden… |
| **[E-126](BEFUNDE.md#e-126)** | Eine gesendete Mail, die genau während eines Abgleichs des Ziel-IMAP-Ordners dorthin vers… | 23.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | jede Messung — die Vermutung aus [PRÜFER-33](../Befunde/PRUEFER-33.md) Q1 ist nie beobachtet worden, weder bei Gregor noch am Prüfstand, und dort… |
| **[E-124](BEFUNDE.md#e-124)** | Microsoft Defender stuft eine Eudora-Fassung als Trojaner ein und beendet das laufende Pro… | 28.10.2026 an 7.2.0.127 — **veraltet** | der Vorgang bei Microsoft ist **abgewiesen** (zu viele Dateien im Upload, siehe die Messung unten) — nachzuholen ist eine **neue** Einreichung mit *… |
| **[E-123](BEFUNDE.md#e-123)** | Nach einem Neustart mitten in einer Übertragung lokal → IMAP können eingebettete Bilde… | 22.10.2026 an 7.2.0.121 — **veraltet** | der Verlust eingebetteter Bilder nach **Absturz, Defender, Stromausfall oder erzwungenem Herunterfahren**. Abgearbeitet ist nur der ordentliche Beende… |
| **[E-109](BEFUNDE.md#e-109)** | Die Schranken waren da und haben nicht gehalten — *„es gibt viele schranken, die genau… | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | die drei Forderungen sind nicht umgesetzt — je Schranke ein Testfall für ihre **bekannte Grenze**, eine Unterscheidung zwischen *geprüft und frei*… |
| **[E-98](BEFUNDE.md#e-98)** | Die beiden Optionen im Speicherdialog fehlen — *Kopfzeilen einschließen* (Include Heade… | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | zweierlei ist nicht gemessen — welche Vorgabe für *Kopfzeilen einschließen* und *Absätze raten* tatsächlich greift, solange die Kästchen fehlen… |
| **[E-92](BEFUNDE.md#e-92)** | der Weiterleitungskopf ist bei Thunderbird eine ausgerichtete kleine Tabelle — auf Grego… | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | unsere eigene Seite — ein Vergleichsbild aus Eudora zur selben Nachricht liegt nicht vor, es ist also offen, ob unser Weiterleitungskopf überhaupt… |
| **[E-91](BEFUNDE.md#e-91)** | zitierte Bereiche stehen bündig im Text, ohne Randbalken und Einrückung — auf Gregors … | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | die **Messung selbst** — ungeklärt ist, ob Gregors Bild den Lese- oder den Verfassenweg zeigte und ob die Nachricht überhaupt ein `blockquote` tru… |
| **[E-90](BEFUNDE.md#e-90)** | Emoji in Betreffzeilen fallen ersatzlos weg (bis 7.2.0.58: sie erschienen als ?) — Grego… | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | nichts, was für sich zu beheben wäre — `?` ist die bessere von zwei Möglichkeiten, solange Eudora durchgehend ANSI/MBCS gebaut ist (Begründung i… |
| **[E-78](BEFUNDE.md#e-78)** | die Standardanordnung der Leisten wird bei jedem Start nachgezogen, obwohl der Zustand ges… | 22.10.2026 an 7.2.0.121 — **veraltet** | die Auswertung der vorhandenen Spurmarken und danach die Behebung — `E-78 nach SetDockState` und `E-78 vor/nach LoadWazooBarConfig` (`mainfrm.cpp`,… |
| **[E-47](BEFUNDE.md#e-47)** | beim Öffnen der Kurznamen-/Verzeichnisdienst-Leiste kommt der Fehlerdialog *„Directory … | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | eine Entscheidung, keine Behebung — `MFC71.DLL` und `MSVCP71.dll` hat Microsoft nicht zur Weitergabe freigegeben, `RegisterCOMObjects()` scheitert d… |
| **[E-39](BEFUNDE.md#e-39)** | wird die Persönlichkeit gelöscht, die Eudora in dem Moment als „aktuelle“ führt (nu… | 02.11.2026 an 7.2.1.131 — **veraltet** | am Programm sieht den Weg seit der Behebung von [E-203](#e-203) kein Prüfstandsfall mehr — gesichert ist die Behebung durch `TestE39.cpp`; die Fäl… |
| **[S-6](BEFUNDE.md#s-6)** | Bereiche überlagern sich | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | das Nachstellen — ob sich die Bereiche heute überhaupt noch überlagern, ist seit dem 30.08.2026 **nie geprüft** worden. Die beiden damals genannt… |
| **[NP2-3](BEFUNDE.md#np2-3)** | BitBltTransparent meldet Erfolg, ohne gezeichnet zu haben | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | die Behebung selbst — `CPaletteDC::BitBltTransparent` (`OTShim_Werkzeugleiste.cpp:239`) meldet unverändert Erfolg, ohne gezeichnet zu haben. Seit d… |
| **[NP3-3](BEFUNDE.md#np3-3)** | Kommentar zu CreateFromBitmap zählt die Aufrufstellen falsch | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | eine Zeile Text — der Kommentar in `OTShim_Bild.h:326-330` sagt weiterhin *„an drei von fünf Stellen"* und zählt die Aufrufstellen damit falsch.… |
| **[S-3](BEFUNDE.md#s-3)** | erster Lauf durch Gregor: drei Beobachtungen | 05.11.2026 an 7.2.2.133 — **veraltet** | allein S-3c (die beiden Laufzeitbibliotheken) — `MFC71.DLL` und `MSVCP71.dll` fehlen dauerhaft, damit fallen die Verzeichnisdienste aus (Protokoll `… |
| **[NP2-2](BEFUNDE.md#np2-2)** | SysColorChange() tut nicht, was daneben steht | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | nur die Berichtigung des irreführenden Kommentars an `OTShim_Werkzeugleiste.cpp:326-328` (**nicht** an den drei Stellen, die hier bis zum 22.10.2026… |
| **[NP3-2](BEFUNDE.md#np3-2)** | OnToolHitTest als int statt INT_PTR — x64-Sperre | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | die Umstellung auf `INT_PTR` — `OnToolHitTest` ist an elf Stellen noch `int`: `OTShim_Reiter.cpp:1032`/`.h:570`, `OTShim_Werkzeugleiste.cpp:595`, `P… |
| **[PR-2](BEFUNDE.md#pr-2)** | Nachprüfung des 31.08.: neun Punkte | **nie gemessen** | PR-2.2 bis PR-2.7 einzeln gegen den heutigen Stand prüfen und schließen oder als überholt kennzeichnen (Liste in [PRUEFBERICHT.md](PRUEFBERICHT.md)… |
| **[A-1](BEFUNDE.md#a-1)** | Erscheinungsbild: fünf Punkte umgesetzt | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | nur `SECDockBar::SetControlBarWidthsInRow` (`OTShim.cpp:2830`) ist ein leerer Rumpf — die prozentualen Zeilenbreiten. **Niemand ruft sie auf**, die… |
| **[AN-1](BEFUNDE.md#an-1)** | Anhänge: lange Dateinamen abgeschnitten, Endung fehlt — elf Ursachen (Teile B5.1 bis B5… | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | allein **B5.7** — der IMAP-Weg ruft `SetExtension` nicht auf. Zehn der elf Teile sind behoben; im Test fiel es nicht auf, weil alle drei Namen schon… |
| **[NP3-1](BEFUNDE.md#np3-1)** | ZeigeInhaltsfenster läuft, bevor Eudora das Fenster umhängt | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | die Umstellung der Reihenfolge — `ZeigeInhaltsfenster` (`OTShim_Reiter.cpp:1500-1503`) läuft weiterhin, bevor Eudora das Fenster umhängt (`Create`… |
| **[P-1](BEFUNDE.md#p-1)** | der POP-Abrufpfad gegengelesen, elf Altlasten benannt | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | die neun Altlasten **P-1.5b bis P-1.5j** — wortgleich wie in `567a5d8`, keine davon angefasst. Nach Aufwand-Nutzen zuerst die beiden Einzeiler: **P-… |
| **[R-1](BEFUNDE.md#r-1)** | die Fehlerklasse hinter E-11 ausgezählt | 22.10.2026 an 7.2.0.121 (Quelltext) — **veraltet** | die 21 Änderungen selbst — 137 Vorkommen, 116 richtig gepaart, **21** zu ändern (16 `falsch`, 4 `lockbuffer`, 1 `danach`), seit dem 07.09.2026 kei… |
| **[Z-1](BEFUNDE.md#z-1)** | alle Zahlen und Fundstellen des 31.08. nachgerechnet | **nie gemessen** | die elf Zeilen der Abweichungstabelle unten einzeln gegen heute lesen und je schließen oder als überholt mit Ziel kennzeichnen. **Stufe: werkzeug**… |

<!-- offene-befunde: Ende -->

## <a id="entscheidungen"></a>Geltende Entscheidungen

Gregors Entscheidungen vom 25. bis 29.10.2026, nummeriert, damit sie nicht
wieder gefragt werden. Werkzeuge verweisen mit „Entscheidung N,
Intern/WEITERMACHEN.md“ hierher; die Nummern bleiben deshalb fest. Ältere
Entscheidungen stehen im [Archiv](WEITERMACHEN-bis-7.2.0.md) bei ihrem
Stand-Block.

1. **Was 7.2.1.x heißt** — ohne Einschränkung weitergebbar außer den README-Punkten, alles implementiert und getestet, Testergebnisse im Repo, Tests dürfen nachkommen (wörtlich in [ZIEL.md](../ZIEL.md)). **7.2.0.123 ist nur das Testpaket**, veröffentlicht wird **7.2.1.\<n\>** mit der Marke **`v7.2.1.<n>`** (seit dem Release heißen auch Testpakete 7.2.1.\<n\>, Entscheidung 20).
2. **Vor 7.2.1 beheben:** [E-137](BEFUNDE.md#e-137) — erster Teil von Gregor am 26.10.2026 an Paket 1.0.123 bestätigt, zweiter Teil an 1.0.124 bestätigt (T1, zweiter Durchgang), an 1.0.125 nicht bestanden (U1), fünfter Anlauf mit Korrektur eingebaut, von Gregor am 27.10.2026 an 1.0.127 bestätigt (V1–V3 aus seinem Protokoll, Gegenprobe V6) — **eingelöst** — *„sollte z.b. nur das filter fenster geschlossen werden. alternativ mit Ctrl-L (wie öffnen, so wieder schließen)"*: Strg+W versteckt nur die Wazoo-Leiste; [E-142](BEFUNDE.md#e-142) — der vereinbarte Hinweis (eingebaut am 26.10.2026, von Gregor an 1.0.123 gemessen, TESTPLAN N3); [E-146](BEFUNDE.md#e-146) (*„plus: e-146"*), dazu „Server lehnt Umbenennen ab" (**behoben am 26.10.2026**, am Prüfstand rot und grün). **In die README unter „Bekannte Fehler":** [E-144](BEFUNDE.md#e-144), [E-143](BEFUNDE.md#e-143), [E-139](BEFUNDE.md#e-139), [E-136](BEFUNDE.md#e-136), [AN-1](BEFUNDE.md#an-1) (Endung über IMAP).
3. **Logzeile** in `eudora.log`, aus welchem Verzeichnis `rootcerts.p7b` geladen wurde (*„zeile im log, ja"*). **Eingebaut am 26.10.2026** (`QCWorkerSocket.cpp`, Test `TestRootCertsLog.cpp`), am laufenden Programm gemessen an Gregors Paket 1.0.123 (TESTPLAN K3, Protokollzeile mit dem Programmverzeichnis).
4. **E-132:** Gregor testet nur Schritt 1–4 (*„schritt 5 geht nicht"* — Schritt 4 merkt sich die Antwort in der `DEudora.ini`); der ganze Weg wird ein Prüfstandsfall.
5. **Regressionstests:** die rote Probe ohne Behebung nur einmal beim Anlegen eines Tests, danach genügt grün.
6. **Message-ID — kein Befund:** die Message-ID (`msgdoc.cpp` `AssignMessageId`, z. B. `<7.2.0.122.2.20261025200323.06321090@127.0.0.1>`) entspricht RFC 5322; Randfälle (Rücksendeadresse ohne `@` ergibt `wheresmymailserver.com`) werden nicht aufgenommen — *„mir reicht, wenn wir generell hier nicht gegen die standards verstoßen"* (Gregor, 25.10.2026).
7. **Entschieden von Gregor am 26.10.2026:** die Nebenwirkung von E-77 auf ältere Nachrichten mit Ablage in einen Umlaut-Ordner (PRÜFER-49 K3) und die offenen Befunde [E-140](BEFUNDE.md#e-140) (seit 31.10.2026 im Quellstand behoben), [E-141](BEFUNDE.md#e-141), [E-145](BEFUNDE.md#e-145) (seit 30.10.2026 im Quellstand behoben) kommen **in die README** unter „Bekannte Fehler“, behoben wird nach 7.2.1. Wo es jetzt steht: [Nach dem Release 7.2.1](#nach-dem-release).
8. **Entschieden von Gregor am 26.10.2026, beim Test an 7.2.0.123:** [E-137](BEFUNDE.md#e-137) zweiter Teil (Strg+W nach einem Klick auf eine Beschriftung der Leiste schließt die Mail) ist zu beheben (Antwort „A“), mit neuem Testpaket 7.2.0.124 — *„erstmal teste ich weiter, dann aber A“*. Eingebaut auf dem Zweig `0.123_ergebnisse`.
9. **Entschieden von Gregor am 26.10.2026:** die E-142-Rückfrage wählt **No** vor — *„no wäre besser“*; bis dahin war *Yes* vorgewählt (ein unbedachtes Enter legte die leere Nachricht in `Out` an). Eingebaut auf dem Zweig `0.123_ergebnisse`.
10. **Entschieden von Gregor am 26.10.2026:** die Versionsnummer ist **einheitlich** — das Release heißt überall **7.2.1.N** (Fenstertitel, Dateiversion, `VERSION`, ZIP `Eudora72-7.2.1.N-release.zip`, Marke `v7.2.1.N`), **ohne RC und ohne die Zählung „Paket 1.0.x“** (*„die versionsnummer soll schon einheitlich sein“*, *„ja, ohne RC und ohne 1.0.x“*). Testpakete bleiben 7.2.0.N und nur lokal bei Gregor (**seit dem 30.10.2026 abgelöst durch Entscheidung 20:** nach dem Release heißen auch Testpakete 7.2.1.N). Die Werkzeuge, die `VERSION` als `1.0.x` lesen, werden beim Schnüren des Release in einem Zug umgestellt. **Bestätigt und genauer gefasst am 29.10.2026** (Gregor: *„1. ja, 2. ja, 3. ja“* auf drei Punkte): 1. die Titelzeile heißt `Eudora 7.2.1.N+<commit> <Zeit>`, ohne „/ Paket“; 2. `VERSION` trägt dieselbe ganze Nummer wie `Version.h`; 3. die **Endnummer zählt über alle Formen weiter**, das erste Release heißt also **7.2.1.128** (nicht 7.2.1.1). Dazu: *„ja, direkt 7.2.1.128 bauen, ich teste dann das erste release“* — kein Testpaket 7.2.0.128. **Umgestellt** in `a5febb70` (15 Werkzeuge) und nach [LEKTOR-95](../Befunde/LEKTOR-95.md#l-95.4) `ausliefern.pl`; beschrieben in [PAKETE](../Releases/PAKETE.md#drei-zählungen-und-wie-sie-zusammenhängen).
11. **Entschieden von Gregor am 26.10.2026:** **kein** Hinweis in der README für Anwender von `v1.0.120` zu den Debug-Fassungen im Paket ([E-156](BEFUNDE.md#e-156)) — *„eine solche meldung brauchen wir nicht.“* Die Frage aus [LEKTOR-73](../Befunde/LEKTOR-73.md) bis [LEKTOR-75](../Befunde/LEKTOR-75.md) ist damit beantwortet.
12. **Entschieden von Gregor am 26.10.2026 (zu TESTPLAN T4 an 1.0.124):** ein Entwurf, der aus einem IMAP-Ordner zurück nach `Out` gezogen wird, nachdem Eudora ihn vom Server neu geladen hat, wird **abgelehnt** (E-125-Hinweis), nicht wieder als Entwurf erkannt — *„ja, die ablehnung reicht, wenn man es über message -> send again verschicken kann.“* **Bedingung:** *Message → Send Again* muss aus dem IMAP-Ordner heraus eine sendbare Nachricht ergeben; Gregor hat es an 1.0.124 geprüft (T6): die Mail ist leer, die Bedingung ist **nicht** erfüllt — siehe Entscheidung 13 ([E-142](BEFUNDE.md#e-142)).
13. **Entschieden von Gregor am 26.10.2026, nach T6:** *Send Again* aus einem IMAP-Ordner ergibt eine leere Mail (T6 nein), damit lässt sich ein Entwurf, der einmal in einem IMAP-Ordner lag, in Eudora nicht mehr verschicken. Das kommt **erst nach 7.2.1** dran, Gregor: *„nur dokumentieren, evtl. mit nummer im befund, daß wir es später lösen wollen.“* Entwürfe bleiben im lokalen `Out` (*„einfach im out lassen?“* — *„dann reicht es ja.“*). Steht in der README unter „Bekannte Fehler“ ([E-142](BEFUNDE.md#e-142)). Wo es jetzt steht: [Nach dem Release 7.2.1](#nach-dem-release).
14. **Entschieden von Gregor am 26.10.2026:** **keine Code-Signatur** — *„ich verdiene mit dem projekt kein geld, werde daher keins für zertifikate ausgeben.“* Gegen den Defender-Fehlalarm ([E-124](BEFUNDE.md#e-124)) bleibt die neue Einreichung bei Microsoft (nur die `Eudora.exe`), *„nicht heute“*; gegen die Download-Sperre ([E-138](BEFUNDE.md#e-138)) der Hinweis in der README.
15. **Entschieden von Gregor am 29.10.2026:** die Behebung von [E-166](BEFUNDE.md#e-166) bleibt im Zweig und geht **mit dem Release 7.2.1** hinaus (*„können wir erst nach dem release machen. ist nicht dringend. reicht unter 'bekannte fehler'“*; auf die Rückfrage „zurücknehmen oder drin lassen“: *drin lassen*). **Kein Testpaket 7.2.0.128 dafür** — Gregor prüft es an der Release-Fassung: *„ich werde es mit der release version überprüfen.“* Der Prüfschritt steht in [TESTPLAN](TESTPLAN.md#e-166-am-release). In der README steht E-166 unter „Bekannte Fehler“.
16. **Entschieden von Gregor am 29.10.2026:** die neuen Befunde [E-169](BEFUNDE.md#e-169) bis [E-172](BEFUNDE.md#e-172) werden **erst nach dem Release 7.2.1** behandelt — *„die findigs können wir erst nach dem release beheben. das muß nur erstmal nur als befund drin stehen.“* Für das Release stehen sie in der README unter „Bekannte Fehler“. Wo sie jetzt stehen: [Nach dem Release 7.2.1](#nach-dem-release).
17. **Entschieden von Gregor am 29.10.2026:** die veröffentlichten Release-Texte `v1.0.113`, `v1.0.117`, `v1.0.120` werden berichtigt (*„ja, die release-texte auf github berichtigen“*) — erledigt am selben Tag, 2 + 2 + 3 Links von `blob/main/BEFUNDE.md` auf `blob/main/Intern/BEFUNDE.md`, mit `gh release view` nachgezählt.
18. **Entschieden von Gregor am 29.10.2026:** Firmennamen von **Werbe-Absendern** bleiben im Repo — *„werbe absender sind unkritisch“*. Alles andere aus seinem Postfach (Betreffzeilen, Personen- und Kontonamen, Adressen, Anhangnamen) kommt nicht ins öffentliche Repo — *„solche daten haben jetzt und in zukunft nicht im öffentlichen repo zu suchen!“*; die Git-Geschichte wird nicht umgeschrieben (Gregor lehnt das Aufheben der Sperre auf `main` ab).
19. **Entschieden von Gregor am 29.10.2026:** weitere Release-Texte berichtigt (*„ja, release texte bereinigen“*) — `v1.0.72`, `v1.0.84` (ein Wort aus einer Werbe-Betreffzeile), `v1.0.2`, `v1.0.3`, `v1.0.10`, `v1.0.43` (tote Links); erledigt am selben Tag, auf GitHub nachgezählt 0 Treffer. Die gemergten Zweige auf GitHub hat Gregor selbst gelöscht.
20. **Entschieden von Gregor am 30.10.2026:** **ab dem Release 7.2.1.128 heißt jede neue Fassung 7.2.1.N** — Testpaket wie Release; das nächste Paket ist **7.2.1.129** (*„7.2.1.129 ist richtig. ab dem release geht es dann mit 7.2.1 weiter“*). Das ändert Entscheidung 10, nach der Testpakete 7.2.0.N heißen sollten. Ein Release ist damit ein Testpaket, das Gregor getestet und freigegeben hat, unter derselben Nummer. Die Endnummer zählt weiter wie bisher. **Seit dem 02.11.2026 ergänzt durch Entscheidung 25:** 7.2.1.N bleibt für Fehlerbehebungen, Fassungen mit neuen Funktionen heißen 7.2.2.N.
21. **Entschieden von Gregor am 31.10.2026:** [E-136](BEFUNDE.md#e-136) auf **unkritisch** (*„unkritisch“*, nach der Stufenliste) — sichtbar nur bei Entitäten im HTML, nur nach Bearbeiten mit Strg-S oder *Speichern unter* `.htm`. Begründung im Befund.
22. **Entschieden von Gregor am 01.11.2026:** [AN-1](BEFUNDE.md#an-1) auf **unkritisch** (*„ja, AN-1 auf unkritisch“*) — offen ist nur noch B5.7, nichts geht verloren.
23. **Entschieden von Gregor am 01.11.2026:** [E-170](BEFUNDE.md#e-170) — **„Label mitnehmen“**, nicht als IMAP-Schlüsselwort auf den Server ([Entscheidung](../Arbeitsweise/entscheidung-e170-e143-01-11.md)).
24. **Entschieden von Gregor am 01.11.2026:** [E-143](BEFUNDE.md#e-143) — **„Out nicht anbieten“** im Transfer-Menü für Filter, dazu *„zusätzlich eine zeile im log“*. Umgesetzt als **ausgegraut** (der Eintrag steht da, ist aber nicht wählbar); das Suchfenster ist nicht Teil der Entscheidung. Von Gregor am 02.11.2026 an 7.2.1.130 an allen drei Filterwegen bestätigt. **Suchfenster entschieden am 02.11.2026:** *„ja, ein hinweis reicht, richtig.“* — ein Hinweis je Übertragung statt je Nachricht, noch nicht eingebaut.
25. **Entschieden von Gregor am 02.11.2026:** **7.2.1.N für Fehlerbehebungen, 7.2.2.N mit neuen Funktionen** — neue Funktionen gehören nicht in 7.2.1.x, sondern in 7.2.2.x (*„ja, da skönnen wir dann in 7.2.2.x aufnehmen“*); das erste Paket der Reihe heißt **7.2.2.132** (*„7.2.2.132, ja“*), die Endnummer zählt über beide Reihen weiter, die Marke heißt `v7.2.2.N`. Für 7.2.2 gelten dieselben Punkte wie für 7.2.1.x, dazu für jede neue Funktion ein Schritt im [TESTPLAN](TESTPLAN.md) und, wo es geht, ein Prüfstandsfall ([ZIEL.md](../ZIEL.md#maßstab-für-die-fassung-722), [Entscheidung](../Arbeitsweise/entscheidung-7-2-2-umfang.md)). Ergänzt Entscheidung 20. Erste Fassung: `v7.2.2.132`, veröffentlicht am 03.11.2026; die Werkzeuge kennen die Reihe seit `7a8118e5`, `606789ba` und `ddd7b374` ([LEKTOR-142](../Befunde/LEKTOR-142.md#l-142.3) L-142.3). **Die Nummer präzisiert Entscheidung 26:** nach 7.2.2.132 gibt es kein 7.2.1.N mehr.
26. **Entschieden von Gregor am 04.11.2026:** **seit 7.2.2.132 heißt jede Fassung 7.2.2.N, auch eine, die nur Fehler behebt** — das nächste Paket ist **7.2.2.133** (Gregor: *„7.2.2.133“* auf die Frage aus [LEKTOR-143](../Befunde/LEKTOR-143.md#l-143.4) L-143.4). Die Reihe 7.2.1 ist abgeschlossen; ein 7.2.1.133 wäre kleiner als das veröffentlichte 7.2.2.132, und Windows wie jeder Versionsvergleich hielten es für älter. Was Entscheidung 25 über den Inhalt sagt (neue Funktionen erst ab 7.2.2, Testplan-Schritt je Funktion), gilt weiter; nur die Lesart „zwei Reihen nebeneinander“ ist überholt.
27. **Entschieden von Gregor am 04.11.2026:** [E-193](BEFUNDE.md#e-193) (Suche mit Umlauten oder €) wird **zweistufig** umgesetzt — Gregor: *„wenn zweistufig, dann bin ich damit einverstanden: ohne umlaute = wie bisher (=schnell), mit umlauten = zusätzlicher aufwand.“* Ein Suchwort nur aus ASCII: wie bisher nur der Index. Ein Suchwort mit Umlaut oder €: erst der Index, dann jeden Treffer mit der genauen Textsuche nachprüfen, falsche Treffer verwerfen. Nicht erfasst bleiben Mails, die der Index gar nicht liefert, und HTML-Entitäten (zweiter Schritt). Zweig: `e193_suche_zweistufig` (von Gregor bestätigt); Reihenfolge nach E-188 und E-199; erst alte gegen neue Fassung messen, dann Gregor das Ergebnis zeigen ([Entscheidung](../Arbeitsweise/entscheidung-e193-zweistufig.md)). Ersetzt die Empfehlung „bei Umlaut oder € ohne Index suchen“.
28. **Entschieden von Gregor am 04.11.2026:** [E-188](BEFUNDE.md#e-188), [PRÜFER-95](../Befunde/PRUEFER-95.md#k3) K3 — **„Sicherheit vor Platz“.** Verweigert der Server dauerhaft einen Teil einer Mail, bleibt sie „nicht geladen“ (auch über einen Neustart) und wird bei jedem Anzeigen neu geholt; die Postfachdatei und die Anhangdateien wachsen dabei. Ein eigenes Merkzeichen nur für die Löschschranke, das nur im Speicher lebt, ist abgelehnt (nach einem Neustart wäre der Schutz weg). Ob *Compact* die Datei bei IMAP-Ordnern verkleinert, ist nicht gemessen ([Entscheidung](../Arbeitsweise/entscheidung-e188-k3-sicherheit-vor-platz.md)).
29. **Entschieden von Gregor am 04.11.2026:** [E-123](BEFUNDE.md#e-123), [E-124](BEFUNDE.md#e-124), [E-126](BEFUNDE.md#e-126) und [E-129](BEFUNDE.md#e-129) bekommen die Stufe **unkritisch (Randfall)** — Gregor: *„unkritisch (Randfall)“*, in Fortsetzung seiner Entscheidung vom 23.10.2026. Die Befunde bleiben offen; kritisch ohne jede Prüfung ist seither 0 ([Entscheidung](../Arbeitsweise/entscheidung-randfaelle-unkritisch.md)).
30. **Entschieden von Gregor am 04.11.2026:** der Release-Text von `v7.2.2.132` bekommt unter „Bekannte Fehler“ den Rat, scheinbar doppelte Einträge nach dem Verschieben zwischen zwei IMAP-Konten **nicht zu löschen** (Fall `E-188d`; der Rat „neu abgleichen“ gilt nicht, er ist gemessen wirkungslos). Der Satz zum Rückstand an Regressionstests ([L-142.7](../Befunde/LEKTOR-142.md#l-142.7)) kommt nicht nachträglich, sondern erst ab dem nächsten Release in die Vorlage der Release-Notizen ([Entscheidung](../Arbeitsweise/entscheidung-release-text-7-2-2-132-nachtrag.md)).
31. **Entschieden von Gregor am 05.11.2026:** **`MFC71.DLL` und `msvcp71.dll` werden nicht mit ausgeliefert**; die Release-Notizen nennen Dateien, Fassung und Herkunft aus einer vorhandenen Eudora-7.1-, Hermes- oder Visual-Studio-2003-Installation und raten von DLL-Download-Seiten ab; **das S/MIME-Plugin wird später aus `plugins/SMIME` neu gebaut**, damit es nur noch `mfc140`/`msvcp140` braucht (Gregor: *„dein vorschlag: 1 + 2 sind gut. so machen wir es.“* und *„S/MIME-Plugins als Befund für ein späteres Paket aufnehmen - ja, gute idee.“*; [S-3c](BEFUNDE.md#s-3c)). Lokale Test-ZIPs für Gregor dürfen die beiden DLLs enthalten (*„baue mir dann lokal ein 2.134 zip mit diesen DLLs drin“*).
32. **Entschieden von Gregor am 05.11.2026:** [E-193](BEFUNDE.md#e-193) — findet *Edit → Find* ab der Markierung nichts mehr, **sucht es einmal von oben weiter, markiert den Treffer und scrollt ihn ins Bild** (*„A, aber dann dorthin scrollen, um es sichtbar zu machen.“*); umgesetzt im Testpaket 7.2.2.135.
33. **Entschieden von Gregor am 05.11.2026:** ***Forget Password(s)* löscht nur das gespeicherte Kennwort, das Häkchen „Remember password“ bleibt gesetzt** (*„können wir aber so drin lassen.“*), mit Hinweis für Anwender (*„der hinweis sollte drin stehen zu "fortget password checkbox"“*; [FAQ 21](../Doku/FAQ.md), [E-223](BEFUNDE.md#e-223)).
34. **Entschieden von Gregor am 05.11.2026:** **Auf GitHub kommen nur solide, getestete Bauten** (*„nein, eilt nicht. es sollten nur solide builds und getestete ergebnisse auf github.“*, auf die Frage, ob das getestete Testpaket 7.2.2.135 trotz offenem [E-239](BEFUNDE.md#e-239) veröffentlicht wird). 7.2.2.135 bleibt Testpaket; das nächste Release frühestens 7.2.2.136 nach Behebung von E-239 und Gregors Test. Ein Release mit offenem kritischem Befund wird nicht vorgeschlagen ([Arbeitsweise/entscheidung-kein-release-135-05-11.md](../Arbeitsweise/entscheidung-kein-release-135-05-11.md)).
35. **Entschieden von Gregor am 05.11.2026:** [E-151](BEFUNDE.md#e-151) — **der Prüfstand läuft aus jedem Klon oder Fork** (Zweig `e151_pruefstand_klon`): `Pruefstand starten.cmd` fragt auf fremden Rechnern den Nutzer selbst (*„zu 1: die abfrage ist ok. macht sinn.“*), der S/MIME-Fall ohne `MFC71.DLL`/`msvcp71.dll` wird übersprungen (*„zu 2: ja, überspringen.“*), die lokalen Prüfserver werden nach Abbruch oder Absturz aufgeräumt (*„beim absturz muß er aufgeräumt werden, so daß nicht bei 3x starten auch 3 mail server im hintergrund laufen“*); die Anleitung steht auf GitHub (*„eine anleitung dazu sollte dann auch im github stehen“*) mit der gemessenen Dauer ([Arbeitsweise/entscheidung-e151-pruefstand-klon-05-11.md](../Arbeitsweise/entscheidung-e151-pruefstand-klon-05-11.md)).
36. **Entschieden von Gregor am 05.11.2026:** [E-169](BEFUNDE.md#e-169) — **Hintergründe beim Drucken und in der Druckvorschau werden schaltbar, Vorgabe aus** (*„B: schaltbar mit default = OFF + bescheribung bei den help -> settings reference und FAQ …“*, präzisiert: *„Intern/EINSTELLUNGEN.md das meinte ich“*); beschrieben in `Intern/EINSTELLUNGEN.md`, *Help → Settings Reference* und der FAQ ([Arbeitsweise/entscheidung-e169-hintergrund-drucken-05-11.md](../Arbeitsweise/entscheidung-e169-hintergrund-drucken-05-11.md)).
37. **Entschieden von Gregor am 06.11.2026:** [E-240](BEFUNDE.md#e-240) — die Druckvorschau, die beim ersten Aufruf nach dem allerersten Start mehrere Sekunden ohne Rückmeldung braucht, wird **erst nach dem Release 7.2.2.136** angegangen (*„ja, e-240 nach dem release. aber notieren, damit nichts verloren geht“*); Abhilfe dann eine Rückmeldung (Sanduhr), schneller laden lässt es sich nicht.
38. **Entschieden von Gregor am 06.11.2026:** [E-236](BEFUNDE.md#e-236) — das Fenster *„Update Eudora“* wird **nicht abgeschaltet, sondern zeigt die Release-Seite des Projekts auf GitHub** (*„e-236: nach github, nicht abschalten.“*).
39. **Entschieden von Gregor am 06.11.2026:** [E-151](BEFUNDE.md#e-151), [E-243](BEFUNDE.md#e-243) — **die Prüfverzeichnisse liegen in einem eigenen Unterordner mit Marke**, Vorgabe `C:\Temp\Eudora72-Pruefstand`, jeder andere Ordner als Parameter (*„ja, eigener unterordner mit marke. man kann auch ähnlich wie bei start von eudora auch das arbeitsverzeichnis als parameter übergeben.“*). Anlass: unter `C:\Temp` können Eudora-Instanzen mit echten Mails liegen; sein Test auf einem zweiten Rechner ist zurückgestellt.
40. **Entschieden von Gregor am 06.11.2026 und 07.11.2026:** Umfang 7.2.2.137 — [E-242](BEFUNDE.md#e-242) und [E-240](BEFUNDE.md#e-240) sicher, [E-241](BEFUNDE.md#e-241) nur bei geklärter Ursache (*„ja, 2.137 so, nach e151“*); dazu [E-71](BEFUNDE.md#e-71) (Vorgabe bleibt, Hinweis in der Doku). Zweige `e71_filterbericht` und `e242_e240_druckvorschau` (Auswahl am 07.11.2026); danach ein lokales Test-ZIP (*„am ende mach mir ein lokales zip zum testen“*).

## Wie man misst

Alles, was man dafür braucht, steht bereit — es muss niemand danebensitzen.

**Protokollierung einschalten.** In `Mailverzeichnis\Eudora.ini` unter
`[Settings]`:

```
LogLevel=32896
```

Ohne diese Zeile schreibt Eudora nichts: `PutDebugLog` prüft die Maske und kehrt
sonst sofort zurück (`QCUtils/src/debug.cpp:140`). 32896 = `DEBUG_MASK_MISC`
(0x8000) + `DEBUG_MASK_TOC_CORRUPT` (0x80). Danach stehen die Spurmarken mit
[`E-27`](BEFUNDE.md#e-27) in `Mailverzeichnis\eudora.log`.

**Absturzbericht auswerten:**

```bash
perl tools/absturz-auswerten.pl
```

Findet `Exception.log` und `Eudora.map` selbst und macht aus jeder Stapelzeile
einen Funktionsnamen. Bei Berichten vor 7.2.0.13 sagt es, dass es nicht geht,
statt zu raten.

**Unter dem Debugger laufen lassen** — muss die **32-Bit**-PowerShell sein:

```
C:\Windows\SysWOW64\WindowsPowerShell\v1.0\powershell.exe -ExecutionPolicy Bypass -File tools\stapel-untersuchen.ps1 -Exe <Paket>\Eudora.exe -Argumente "<Mailverzeichnis>"
```

Er fängt die tödliche Ausnahme ab und **tastet den Stapel ab** — die EBP-Kette
taugt bei Paige nichts, die DLL ist ohne Rahmenzeiger übersetzt.

**Eudora ohne Maus bedienen.** Meldungsfenster der Klasse `#32770` mit
`SendMessage(h, WM_COMMAND=0x0111, IDOK=1, 0)` schließen, dann
`PostMessage(hauptfenster, 0x0111, 32797, 0)` an die Fensterklasse
`EudoraMainWindow` für *Neue Nachricht* (`ID_MESSAGE_FORWARD` ist 32799).
Fensterliste über `EnumWindows` + `GetWindowThreadProcessId`; bei
`GetClassName`/`GetWindowText` unbedingt `CharSet=CharSet.Unicode`.

## Bauen und packen

```powershell
powershell -ExecutionPolicy Bypass -File tools\bauen.ps1 -Konfiguration Release
```

Meldet Erfolg nur, wenn vier unabhängige Prüfungen zustimmen. **MSBuild kann 0
zurückgeben und trotzdem nichts gebaut haben.**

Paket schnüren und prüfen:

```powershell
powershell -ExecutionPolicy Bypass -File tools\paket-bauen.ps1 -Ziel <Verzeichnis> -Zip Releases\Eudora72-<VERSION>-release.zip -AusBauverzeichnis -Bauart Release
powershell -ExecutionPolicy Bypass -File tools\paket-pruefen.ps1 -Paket <Verzeichnis>
```

**Eine Nummer je Bau.** Vor dem Packen `Eudora71/Version.h` und `VERSION`
hochsetzen und committen — sonst trägt die Bau-Kennung ein Sternchen und der
Bau ist nicht reproduzierbar.

## Nach einem frischen Klon

```bash
sh tools/hooks-einrichten.sh
```

Das war es. Zeilenenden sind seit `.gitattributes` (`* -text`) kein Thema mehr —
nachgemessen: ein frischer Auscheck mit erzwungenem `core.autocrlf=true` meldet
null geänderte Dateien.

## Wie hier gearbeitet wird

- [AGENTEN.md](AGENTEN.md) — Koordination paralleler Arbeit, aus fünf gemessenen
  Kollisionen
- [Arbeitsweise/](../Arbeitsweise) — die Lehren aus diesem Projekt, eine Datei je
  Lehre. **Vor dem Anfangen lesen**, besonders
  [mannschaft-fuehren.md](../Arbeitsweise/mannschaft-fuehren.md): ein Auftrag ohne
  konkrete Beobachtung liefert nichts, und jeder Rücklauf wird selbst
  nachgemessen
- Die Quellen sind **Latin-1 mit gemischten Zeilenenden**. `tools/pruefe-bytes.pl`
  vor jedem Commit; das Edit-Werkzeug zerstört beides lautlos

## <a id="fruehere-staende"></a>Frühere Stände

Kurzfassung der Stand-Absätze, die bis zum 29.12.2026 oben standen. Einzelheiten stehen in
den verlinkten Befunden, im [CHANGELOG](../CHANGELOG.md) und in
[Releases/PAKETE.md](../Releases/PAKETE.md).

- **29.12.2026:** Bauten 20261229a/b (Zweig `20261228g_fix_crash`) von Gregor bestätigt:
  Crash-Guards, V2-Crash-Fix (Nachtrag zu [E-137](BEFUNDE.md#e-137), Marker
  `E-301`/`E-302`), [E-249](BEFUNDE.md#e-249) gebaut (gezielter Messlauf ausstehend),
  Header-Anzeige: beide rc-Fixes + `read.css` verifiziert (Entscheidung: `read.css` halten;
  `paket-bauen.ps1` kopiert sie automatisch), Receipt-Button und `MDNSendAddress=1`
  (28.12.2026, keine `550`).
- **20.11.2026:** Stand vor dem Dezember: gemergt am 06.11.2026 #228
  (`paket_7_2_2_136`, Release-Stand 7.2.2.136), #229 (`e151_pruefstand_klon` –
  [E-151](BEFUNDE.md#e-151), Schutz echter Eudora-Ordner,
  [E-243](BEFUNDE.md#e-243), Entscheidung 39), #230, #231 (Datenschutz Teil 1/2);
  Testpaket 7.2.2.138 auf dem Sammelzweig `paket_7_2_2_137`
  ([Entscheidung 40](#entscheidungen)): [E-71](BEFUNDE.md#e-71) (Bericht ab Werk aus,
  [FAQ 23](../Doku/FAQ.md#23-warum-ist-der-filterbericht-leer)),
  [E-242](BEFUNDE.md#e-242), [E-240](BEFUNDE.md#e-240), [E-247](BEFUNDE.md#e-247);
  [E-241](BEFUNDE.md#e-241) nicht dabei — seit 07.11.2026 per Doku erledigt (Zweig
  `e241_vorschau_tasten`); neue Schranke `tools/testplan-voraussetzungen.pl`; Text von
  `v7.2.2.133` auf GitHub nachgezogen ([LEKTOR-150](../Befunde/LEKTOR-150.md#l-150.3)).
- **05.11.2026 abends:** Testpaket 7.2.2.135 von Gregor getestet, nicht veröffentlicht
  (Entscheidung 34); Testpaket 7.2.2.136 geschnürt ([E-239](BEFUNDE.md#e-239),
  [E-169](BEFUNDE.md#e-169)); gemergt #225, #226, #227 (`doku_weitermachen_kopf`).
- **05.11.2026, tagsüber:** Release `v7.2.2.133` veröffentlicht (von Gregor am 04.11.2026
  getestet, am 05.11.2026 freigegeben). Sein Test fand [E-222](BEFUNDE.md#e-222),
  [E-223](BEFUNDE.md#e-223), [E-224](BEFUNDE.md#e-224) und einen Rest von
  [E-193](BEFUNDE.md#e-193) (*Edit → Find*); die Behebungen für E-222, E-223 und den E-193-Rest kamen in die
  Testpakete 7.2.2.134 und 7.2.2.135 (Zweig `e223_e222_e193rest`); E-224 ist offen.
- **04.11.2026 abends, Sammelzweig `paket_7_2_2_133`:** Testpaket 7.2.2.133 mit
  [E-192](BEFUNDE.md#e-192), [E-193](BEFUNDE.md#e-193), [E-220](BEFUNDE.md#e-220),
  [E-221](BEFUNDE.md#e-221) und aus `main` [E-188](BEFUNDE.md#e-188),
  [E-199](BEFUNDE.md#e-199); geschnürt am 04.11.2026 (Bau `3d3789d3`), gemergt als #225.
- **04.11.2026 abends, Zweig `e193_suche_zweistufig`:** *Find Messages* mit Umlaut oder €
  nimmt die genaue Suche; am Prüfstand 11 von 11 Wörtern richtig auf beiden Wegen (vorher 8
  von 11).
- **04.11.2026:** Auch eine Fassung, die nur Fehler behebt, trägt **7.2.2.N**
  (Entscheidung 26). [E-199](BEFUNDE.md#e-199) (Zweig `e199_festbreite`) am Prüfstand rot an
  `main`, grün mit der Behebung; [E-188](BEFUNDE.md#e-188) (Zweig `e188_loeschschranke`,
  gemergt als #220) am Prüfstand 10 von 10 grün; Entscheidungen 27 bis 30 (zweistufige
  Suche, „Sicherheit vor Platz“). Die geringen Reste aus PRÜFER-94 bis PRÜFER-97 stehen bei
  [E-188](BEFUNDE.md#e-188).
- **03.11.2026 abends:** Release `v7.2.2.132` veröffentlicht (#217; von Gregor getestet,
  alle zwölf Schritte bestanden). Zu [E-188](BEFUNDE.md#e-188) Gregor: *„Stehen lassen“* —
  das Release blieb, die Warnung steht in den Release-Notizen. Reihenfolge danach (Gregor
  03.11.2026): [E-188](BEFUNDE.md#e-188)/[E-192](BEFUNDE.md#e-192),
  [E-199](BEFUNDE.md#e-199), [E-129](BEFUNDE.md#e-129), [E-193](BEFUNDE.md#e-193),
  [E-198](BEFUNDE.md#e-198).
- **03.11.2026:** Zweige `e221_betreff_gefaltet` ([E-221](BEFUNDE.md#e-221)),
  `e220_dateiname_vorschlag` ([E-220](BEFUNDE.md#e-220); Gregor *„So lassen“*: neue
  Postfachdateien bleiben ohne Umlaute), `about_dialog_github` ([E-216](BEFUNDE.md#e-216)),
  `e170_label_ohne_uidplus` ([E-170](BEFUNDE.md#e-170)) und `e128_endung_aus_inhalt`
  ([E-128](BEFUNDE.md#e-128)); gemergt #211 bis #216.
- **03.11.2026, Zweig `messungen_e188_e193` (nur Messungen):** [E-188](BEFUNDE.md#e-188) —
  beim Verschieben in ein anderes IMAP-Konto oder nach lokal konnte die Mail auf dem Server
  verloren gehen (kritisch, seither behoben); [E-193](BEFUNDE.md#e-193) — *Find Messages*
  lag falsch, *Edit → Find* richtig (damalige Messung an neun Testmails).
- **02.11.2026 abends:** Release `v7.2.1.131` (#204; von Gregor getestet, alle sieben
  Schritte bestanden); gemergt #199 bis #210, darunter das Hilfe-Menü (A-5) und
  [E-39](BEFUNDE.md#e-39).
- **31.10. bis 01.11.2026:** Testpakete 7.2.1.129 und 7.2.1.130. Gregor 31.10.2026: *„ja, ich
  denke, wir machen wieder mehrere fehlerbehebungen, bis ich ein build zum testen nehme.“*
- **29.10.2026:** das erste Release 7.2.1, `v7.2.1.128`, nach Gregors Test
  ([E-166](BEFUNDE.md#e-166) auf Hauptrechner und Laptop bestanden).
- Davor: [WEITERMACHEN-bis-7.2.0.md](WEITERMACHEN-bis-7.2.0.md).
