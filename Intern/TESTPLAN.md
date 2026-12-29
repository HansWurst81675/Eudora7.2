# Testplan für Gregor

**Stand 29.12.2026:** Quellstand 7.2.2.139 (aus dem Sammelzweig `20261228g_fix_crash`; die Dezember-Bauten 20261229a/b vom 29.12.2026 trugen noch 7.2.2.138, Test unten); davor Quellstand 7.2.2.138 (Testpaket, Stand 20.11.2026, Test unten); davor Quellstand 7.2.2.137 (Testpaket, von Gregor am 07.11.2026 getestet, Schritt 4 nicht bestanden); davor Quellstand 7.2.2.136 (Release `v7.2.2.136`, veröffentlicht am 06.11.2026; geschnürt am 05.11.2026, voller Prüfstandslauf am 06.11.2026 110/110 grün, von Gregor am 06.11.2026 getestet und freigegeben — *„ja zum release“*, Ergebnis unter dem Test; Stand 06.11.2026; davor 7.2.2.135: Testpaket, geschnürt am 05.11.2026, nicht veröffentlicht; davor 7.2.2.134: Testpaket, geschnürt am 05.11.2026, nicht veröffentlicht; davor 7.2.2.133: Release `v7.2.2.133`, geschnürt am 04.11.2026, von Gregor am 04.11.2026 getestet, veröffentlicht am 05.11.2026; davor 7.2.2.132: Release `v7.2.2.132`, veröffentlicht am 03.11.2026, die erste Fassung der Reihe 7.2.2; `VERSION` gleich; geschnürt am 03.11.2026, liegt neben Gregors letztem Testverzeichnis, ZIP daneben; davor 7.2.1.131, Release `v7.2.1.131`, veröffentlicht am 02.11.2026), Stand 06.11.2026 (zuletzt getestet am 06.11.2026 7.2.2.136: Schritte 1, 2, 3, 5 und 6 bestanden, als `v7.2.2.136` veröffentlicht; davor am 05.11.2026 7.2.2.135: alle vier Schritte bestanden, nicht veröffentlicht (Gregor 05.11.2026: nur solide, getestete Bauten auf GitHub); davor am 04.11.2026 7.2.2.133, danach als `v7.2.2.133` veröffentlicht; davor 04.11.2026: auch eine Fassung nur mit Fehlerbehebungen trägt künftig 7.2.2.N, [Entscheidung 26](WEITERMACHEN.md); davor 03.11.2026: E-170 aus Gregors Ergebnis-ZIP vom 02.11.2026 ausgewertet; zuletzt getestet am 03.11.2026 7.2.2.132: alle zwölf Schritte bestanden, danach als `v7.2.2.132` veröffentlicht; davor am 02.11.2026 7.2.1.131, damals Release-Kandidat: alle sieben Schritte bestanden, siehe unten, danach als `v7.2.1.131` veröffentlicht; davor am 01. und 02.11.2026 das Testpaket 7.2.1.130: E-140 an beiden Fenstern und E-143 im Filterteil bestätigt; davor am 31.10.2026 das Testpaket 7.2.1.129: E-139 bestanden, E-165 bestätigt; davor am 29.10.2026 das Release 7.2.1.128, E-166 bestanden)

## <a id="test-7-2-2-139"></a>Dein Test an 7.2.2.139 — ca. 10 Minuten, an deinem echten System

7.2.2.139 enthält alles aus 7.2.2.138, dazu die Behebung des
Nachrichtenfenster-Absturzes beim Schließen ([E-250](BEFUNDE.md#e-250),
Nachtrag bei [E-137](BEFUNDE.md#e-137)), die wieder sichtbaren Kopfzeilen der
Nachrichtenansicht ([E-251](BEFUNDE.md#e-251)), die eingebauten Crash-Guards
und die Behebung des IMAP-Vorschau-Absturzes ([E-249](BEFUNDE.md#e-249)),
sowie den Empfangsbestätigungs-Knopf im Verfassen-Fenster
([FUNKTIONEN](../Doku/FUNKTIONEN.md)). Alle Punkte wurden an deinen Bauten
20261229a/b vom 29.12.2026 (dort noch mit der Nummer 7.2.2.138) bereits von
dir bestätigt; dieser Durchgang prüft sie am gepackten Release. Bitte das
Paket 7.2.2.139 nehmen, das wie die bisherigen Releases neben deinem letzten
Testverzeichnis liegt: die `read.css` (540 Bytes) muss in deinem
`Mailverzeichnis` liegen — sie kommt jetzt automatisch ins Paket
([BAUEN](../Doku/BAUEN.md)).

| # | Ort | Schritt | Bestanden, wenn … |
|---|---|---|---|
| 1 | lokal | Das Paket starten wie die bisherigen, mit deinem Mailverzeichnis. | die Titelzeile mit `Eudora 7.2.2.139+` beginnt. |
| 2 | lokal | Im `Mailverzeichnis` nach der `read.css` schauen und im Explorer prüfen. | die Datei ist da und hat 540 Bytes. |
| 3 | lokal | Eine Mail öffnen und das Nachrichtenfenster mit **Strg+W schließen — fünfmal hintereinander** ([E-250](BEFUNDE.md#e-250)). | kein Absturz, kein neues `Exception.log`; in der `eudora.log` zu jedem Schließen `E-301` und `E-302`, am Ende `Logging shutdown`. |
| 4 | lokal | Die GMX-Sicherheitsmail (oder eine andere HTML-Mail mit eigener `<body>`-Formatierung) öffnen ([E-251](BEFUNDE.md#e-251)). | Absender, Betreff und Datum stehen sichtbar über dem Text. |
| 5 | POP/IMAP | Mit geöffnetem IMAP-Ordnerfenster Mail abrufen, wenn ein Filter eine Mail verschoben oder gelöscht hat, während sie als Vorschau noch lädt ([E-249](BEFUNDE.md#e-249)). | kein Absturz, kein neues `Exception.log`; die `E-249:`-Protokollzeilen zeigen, welche Schicht gegriffen hat. |
| 6 | lokal | Eine Mail an dich selbst verfassen: im Verfassen-Fenster den **Empfangsbestätigungs-Knopf** gedrückt halten und senden ([FUNKTIONEN](../Doku/FUNKTIONEN.md)). | der Knopf bleibt gedrückt, bis du ihn wieder loslässt; die gesendete Mail trägt das Kopfzeilenfeld `Disposition-Notification-To` mit deiner Absenderadresse; die Bestätigung wird zugestellt (kein 550-Abweis) — dafür muss `MDNSendAddress=1` unter `[Settings]` in der `Eudora.ini` stehen. |
| 7 | lokal | Eudora beenden (*File → Exit*). | kein Fehlerdialog, sauberes Ende im Protokoll. |

Bitte je Schritt *bestanden* oder *nicht bestanden* melden und die
`eudora.log` mitschicken (`LogLevel=58527` wie bisher genügt): die Zeilen
`E-180 …`/`E-181 …`/`E-182 …`, `E-249: …`, `E-301 …` und `E-302 …` zeigen,
wann welche Behebung gegriffen hat.

## <a id="test-7-2-2-138"></a>Dein Test an 7.2.2.138 — ca. 5 Minuten, an deinem echten System

7.2.2.138 enthält alles aus 7.2.2.137, dazu die Sanduhr bis zur
Druckvorschau ([E-240](BEFUNDE.md#e-240)). Schritt 2 und 3 sind am Prüfstand
**nicht** nachzustellen (dort ist die Vorschau nach 0,1 s da) — nur an deinem
System messbar. Das Test-ZIP `Eudora72-7.2.2.138-test-mit-smime-dlls.zip`
liegt neben deinem letzten Testverzeichnis.

| # | Ort | Schritt | Bestanden, wenn … |
|---|---|---|---|
| 1 | lokal | Das Paket starten wie die bisherigen, mit deinem Mailverzeichnis. | die Titelzeile mit `Eudora 7.2.2.138+` beginnt. |
| 2 | lokal | Nach einem **Neustart des Rechners** Eudora starten, eine Mail öffnen, *File → Print Preview* — einmal klicken und dabei die Maus **ruhig über Eudora bewegen**. | bis die Vorschau da ist, die Sanduhr zu sehen ist, auch während die Maus sich bewegt. |
| 3 | lokal | Im selben Durchgang wie Schritt 2: **während** du auf die Vorschau wartest, *File → Print Preview* ein **zweites Mal** klicken (beim zweiten Aufruf nach dem Start ist die Vorschau schnell da, dann lässt sich das nicht mehr prüfen). | genau **eine** Vorschau aufgeht. |
| 4 | lokal | In der Vorschau Kopf- und Fußzeile ansehen (wie Schritt 2 bei 7.2.2.137). | oben Absender, Datum, Betreff und *„Page 1 of …“*, unten *„Printed for …“* — kein `file:///`. |
| 5 | lokal | Eudora beenden (*File → Exit*). | kein Fehlerdialog. |

**Ergebnis (Gregor, 07.11.2026, ausgewertet an zwei `eudora.log`; ohne Inhalte):** Schritt 1 **bestanden** (Titel `Eudora 7.2.2.138+dfa32f0c`); Schritt 2 **nicht prüfbar** (berichtigt nach [LEKTOR-163](../Befunde/LEKTOR-163.md#l-163.1); zuerst stand hier „bestanden“) — das Vorschaufenster kam in sechs Aufrufen nach 250–300 ms (`E-242 Vorschaufenster da nach 250 ms`), also beim ersten Schlag des Zeitgebers: eine Wartezeit gab es nicht, die Sanduhr-Abhilfe ist nie gelaufen. Die 36 609 ms an 7.2.2.137 waren der allererste Aufruf nach dem Rechnerstart; der Unterschied kommt nicht von der Abhilfe. Bei einer HTML-Mail mit Bildern aus dem Netz blieb der Inhalt im schon offenen Fenster eine Weile leer (*„ja, es erscheint, verzögert“*), bei anderen Mails *„erscheint sofort“* — das Nachladen in der Vorschau, die in einem eigenen Thread läuft, kann Eudora nicht sehen; Schritt 3 (zweiter Klick) **nicht prüfbar**, weil das Fenster zu schnell da war; Schritt 4 Kopf und Fuß laut Protokoll gesetzt (`E-242 gesetzt: … gesetzt=1 … gesetzt=1`), zurückgestellt jeweils erst beim Schließen; Schritt 5 sauber beendet (`E-33 ExitInstance`, `Logging shutdown`).

Bitte die `eudora.log` mitschicken: die Zeilen `E-240 …` und `E-242 …`
zeigen, wann die Vorschau da war und ob der zweite Klick abgewiesen wurde
(`E-240 weiterer Aufruf, waehrend die Vorschau noch laedt - ignoriert`).

## <a id="test-7-2-2-137"></a>Dein Test an 7.2.2.137 — ca. 10 Minuten, an deinem echten System

7.2.2.137 enthält alles aus 7.2.2.136, dazu Eudoras Kopf- und Fußzeile in
der Druckvorschau ([E-242](BEFUNDE.md#e-242)), eine Sanduhr bei der
Druckvorschau ([E-240](BEFUNDE.md#e-240)) und den Hinweis zum Filterbericht
([E-71](BEFUNDE.md#e-71)) und `&` im Betreff wörtlich in Kopf und Fuß
([E-247](BEFUNDE.md#e-247)). Bitte das **Test-ZIP**
`Eudora72-7.2.2.137-test-mit-smime-dlls.zip` nehmen (liegt neben deinem
letzten Testverzeichnis): `MFC71.DLL` und `msvcp71.dll` liegen darin schon
neben der `Eudora.exe`. Am Prüfstand gemessen
sind Schritt 2 (Vorschau, rot ohne und grün mit der Behebung) und Schritt 5
(mit einem Filter in einen IMAP-Ordner); **Schritt 3 (Papier) ist nirgends
gemessen**, Schritt 4 am Prüfstand nicht nachzustellen.

| # | Ort | Schritt | Bestanden, wenn … |
|---|---|---|---|
| 1 | lokal | Das Paket so starten wie deine bisherigen Testpakete, mit deinem Mailverzeichnis. | die Titelzeile mit `Eudora 7.2.2.137+` beginnt. |
| 2 | lokal | Eine Mail öffnen, *File → Print Preview* ([E-242](BEFUNDE.md#e-242)). | oben links Absender, Datum und Betreff stehen, oben rechts *„Page 1 of …“*, unten links *„Printed for <deine Adresse>“* und unten rechts das Datum — **nicht** `file:///C:/Users/…`. |
| 3 | lokal | In der offenen Vorschau auf das Druckersymbol klicken und drucken — auf Papier oder auf *Microsoft Print to PDF*. Danach einmal *File → Print* ohne Vorschau. | auf beiden Ausdrucken dieselbe Kopf- und Fußzeile steht wie in Schritt 2. |
| 4 | lokal | **Freiwillig:** nach einem Neustart des Rechners Eudora starten, eine Mail öffnen, *File → Print Preview* — einmal klicken und warten, **die Maus dabei nicht bewegen** (sonst verschwindet die Sanduhr vorzeitig, PRÜFER-106 K6) ([E-240](BEFUNDE.md#e-240)). | bis die Vorschau da ist, eine Sanduhr steht; die Zeit bitte grob stoppen. |
| 5 | POP | *Tools → Options → Getting Attention* → **Generate filter report** anhaken, dann Post abrufen, die einer deiner Filter in ein anderes Postfach verschiebt ([E-71](BEFUNDE.md#e-71)). | *Tools → Filter Report* je Zielpostfach einen Eintrag mit Anzahl zeigt (das Fenster öffnet sich von selbst). Danach den Haken wieder so setzen, wie du ihn willst. |
| 6 | lokal | Eudora beenden (*File → Exit*). | kein Fehlerdialog kommt und das Fenster verschwindet. |

**Ergebnis (Gregor, 07.11.2026, ausgewertet an seiner `eudora.log` und den zwei gedruckten PDFs; ohne Inhalte):** Schritt 1 **bestanden** (Titel `Eudora 7.2.2.137+7e102069`); Schritt 2 **bestanden** (Bildschirmfoto: Kopf mit Absender, Datum, Betreff und *„Page 1 of 3“*, Fuß *„Printed for …“* mit Datum); Schritt 3 **bestanden** (beide PDFs je drei Seiten mit *„Printed for“* und *„Page n of 3“*, kein `file:///`; Rückstellung `E-242 zurueck (Druck, 10 s ohne Dialog) nach 22297 ms`); Schritt 4 **nicht bestanden** — `E-240 Vorschau: zurueck nach 94 ms`, `E-242 Vorschaufenster da nach 36609 ms`, die Sanduhr verschwand vorher ([E-240](BEFUNDE.md#e-240), Abhilfe für 7.2.2.138); Schritt 5 **bestanden** (`E-71 Bericht: eintraege=1 fenster=1`, Bildschirmfoto mit zwei Zielpostfächern); Schritt 6 sauber beendet (`Logging shutdown`). Nebenbei gemeldet: Bild ↑/↓ in der Vorschau geht weiter nicht ([E-241](BEFUNDE.md#e-241), nicht im Paket).

Bitte je Schritt *bestanden* oder *nicht bestanden* melden und die
`eudora.log` mitschicken: die Zeilen `E-240 …` und `E-242 …` zeigen, wann
Eudora die Druckeinstellung gesetzt und wieder hergestellt hat und wie lange
die Vorschau brauchte (`LogLevel=58527` wie bisher genügt).

## <a id="test-7-2-2-136"></a>Dein Test an 7.2.2.136 — ca. 10 Minuten, an deinem echten System

7.2.2.136 enthält alles aus 7.2.2.135, dazu die Behebung des Absturzes beim
Beenden ([E-239](BEFUNDE.md#e-239)) und den Schalter `PrintBackground` für den
Druck ([E-169](BEFUNDE.md#e-169)). Bitte das **Test-ZIP**
`Eudora72-7.2.2.136-test-mit-smime-dlls.zip` aus dem Austauschordner
nehmen: `MFC71.DLL` und `msvcp71.dll` liegen darin schon neben
der `Eudora.exe`.

**Voraussetzung für Schritt 2 bis 4:** *Tools → Options → Getting Attention* → *Use an alert dialog box* angehakt (`Alert=1` in `[Settings]`). Ohne das zeigt Eudora nach dem Abruf keinen Hinweis, und der Fehlerweg ist nicht erreichbar (bei Gregor am 06.11.2026 `Alert=0`; nachgetragen nach seinem Test). Für Schritt 3 zusätzlich das Symbol im Infobereich: Eudora zeigt es von selbst nur bei neuer Mail, immer mit `AlwaysShowTrayIcon=1` bzw. *Always Show Tray Icon* im Menü des Symbols (`mainfrm.cpp:2290-2322`). **Die Schritte 2 und 3 hat am 06.11.2026 zusätzlich der Prüfstand gemessen** (Gregor: *„dann mußt du das jetzt leider selbst testen!“*; sechs Läufe 11:31 bis 11:34, siehe `tools/TESTLAEUFE.md`); Gregor hat sie danach mit `Alert=1` an seinem System selbst gemacht (Ergebnis unten).

| # | Ort | Schritt | Bestanden, wenn … |
|---|---|---|---|
| 1 | lokal | Das Paket so starten wie deine bisherigen Testpakete, mit deinem Mailverzeichnis. | die Titelzeile mit `Eudora 7.2.2.136+` beginnt. |
| 2 | POP | **Pflicht:** Eudora normal beenden (*File → Exit*), auch einmal **direkt nach einem Abruf** (*File → Check Mail*, dann sofort *File → Exit*). *(Bis 06.11.2026 stand hier zusätzlich: „den Hinweis offen lassen und das Hauptfenster schließen“ — das geht nicht: der offene Hinweis sperrt das Hauptfenster, *File → Exit* und das Schließkreuz sind dann nicht erreichbar, siehe [E-239](BEFUNDE.md#e-239). Gregor am 06.11.2026: *„wieder falsche beschreibung … wie soll ich eudora schließen?“* Den Weg bei offenem Hinweis erreicht ein Anwender nur über das Symbol im Infobereich, Schritt 3.)* | kein Fehlerdialog kommt und das Fenster verschwindet. |
| 3 | POP | **Pflicht, nur wenn das Eudora-Symbol im Infobereich (Taskleiste unten rechts) bei dir sichtbar ist, sonst überspringen:** Post abrufen, den Hinweis nach dem Abruf offen lassen, Rechtsklick auf das Eudora-Symbol im Infobereich → *Exit* ([E-239](BEFUNDE.md#e-239), PRÜFER-102 K7: diesen Weg erreicht ein Anwender selbst). | kein Absturz und kein Fehlerdialog kommt; nach *OK* auf den Hinweis beendet sich Eudora von selbst, und beim nächsten Start ist die abgerufene Mail da. |
| 4 | POP | **Freiwillig:** Post abrufen, den Hinweis offen lassen und Windows abmelden. Wieder anmelden, Eudora starten. | die abgerufene Mail da ist und keine Fehlermeldung kommt. |
| 5 | lokal | Eine HTML-Mail mit farbigen Knöpfen oder Hintergrundbildern: *File → Print Preview* und ein Ausdruck auf Papier, einmal mit `PrintBackground=0` (Vorgabe, nichts eintragen) und einmal mit `PrintBackground=1` in `[Settings]` der `Eudora.ini` — Eudora vorher beenden ([E-169](BEFUNDE.md#e-169)). | mit `0` wie bisher ohne Hintergründe; mit `1` erscheinen die farbigen Flächen und Hintergrundbilder in Vorschau und Ausdruck. |
| 6 | lokal | Eudora beenden (*File → Exit*). | kein Fehlerdialog kommt und das Fenster verschwindet. |

Bitte je Schritt *bestanden* oder *nicht bestanden* melden; bei *nicht
bestanden* ein Bildschirmfoto oder die Zeilen aus der `eudora.log`.

**Ergebnis (Gregor, 06.11.2026):** Schritte 1, 2, 3, 5, 6 **bestanden**, Schritt 4 (freiwillig) nicht gemacht. Ausgewertet an seiner `eudora.log` (ZIP im Austauschordner, 11:25): zehn Sitzungen mit 7.2.2.136, alle sauber beendet, kein Absturzeintrag. Schritt 2 nach Berichtigung: normales Beenden, auch direkt nach dem Abruf; *Ctrl+Q* bei offenem Hinweis kommt nicht an (Sitzung 9: kein `WM_CLOSE` während des Hinweises), nach *OK* läuft Eudora weiter. Schritt 3 (Gregor: *„bei tray icon -> exit passiert erstmal nichts … erst nach OK“*): Sitzung 10 `E-239 Beenden aufgeschoben: ein modaler Dialog ist offen` (0.13), nach *OK* `E-239 Beenden nachgeholt: der modale Dialog ist zu` (1.13), danach `ExitInstance` und `Logging shutdown`. Vorher bei ihm `Alert=0` — der Testplan nannte die Voraussetzung nicht ([E-239](BEFUNDE.md#e-239), seither Schranke `tools/testplan-voraussetzungen.pl`). Schritt 5 für die Vorschau bestanden, ein Ausdruck auf Papier ist nicht berichtet — mit `PrintBackground=0` wie bisher ohne Hintergründe (weiße Schrift unsichtbar, ein Bild mit eigenem schwarzem Grund als schwarzer Balken), mit `PrintBackground=1` die schwarze Fläche, der blaue Knopf *Zum Angebot* und das Logo in der Vorschau. Dabei neu gemeldet: [E-240](BEFUNDE.md#e-240) (Vorschau braucht beim ersten Aufruf lange, ohne Rückmeldung; nach dem Release), [E-241](BEFUNDE.md#e-241) (*Bild ↑*/*Bild ↓* blättern nicht), [E-242](BEFUNDE.md#e-242) (Kopf-/Fußzeile vom Internet Explorer, Anmeldename im Pfad auf dem Ausdruck).

## <a id="test-e-151"></a>Prüfstand aus einem frischen Klon ([E-151](BEFUNDE.md#e-151)) — eine bis anderthalb Stunden, in einer VM oder einem eigenen Windows-Konto

**Prüfung: manuell.** Der Prüfstand soll aus jedem Klon laufen (du am
05.11.2026: *„ich möchte separat von hier (oder auch jemand, der die repo
forkt oder clonet) die tests nach eigenen änderungen durchführen"*). Anleitung:
[Doku/PRUEFSTAND.md](../Doku/PRUEFSTAND.md).

**Zurückgestellt (Gregor 06.11.2026):** *„komme erstmal nicht dazu, es auf
einem extra PC zu testen.“*. Seither (Entscheidung 39)
entstehen die Prüfverzeichnisse unter `C:\Temp\Eudora72-Pruefstand`, und der
Prüfstand fasst nur Verzeichnisse mit seiner Marke an ([E-243](BEFUNDE.md#e-243));
wegen der Registry trotzdem ein eigenes Windows-Konto oder eine VM nehmen.
**Gemessen an der Entwicklermaschine (06.11.2026, Starter, Release
`v7.2.2.136` von GitHub):** 49 Verzeichnisse angelegt, 106 Fälle, 103
bestanden; die 3 roten (`E-133p`, `E-133q`, `E-216l`) prüften den Pfad und sind
berichtigt, einzeln unter beiden Wurzeln grün; dazu neu `E-133r`. Ein voller
Lauf nach der Berichtigung steht aus.

| # | Ort | Schritt | Bestanden, wenn … |
|---|---|---|---|
| 1 | lokal | Repo klonen (`git clone https://github.com/HansWurst81675/Eudora7.2.git`) in einen Ordner **ohne Leerzeichen** im Pfad; Git für Windows ist für alle Benutzer installiert. | der Ordner `Testdaten\pruefstand\` 49 Unterordner hat. |
| 2 | lokal | Bauen: `powershell -File tools\bauen.ps1` (oder ohne Bau weiter – dann wird das Release geprüft). | `Eudora71\Bin\Release\Eudora.exe` da ist. |
| 3 | lokal | `Pruefstand starten.cmd` doppelklicken, Frage mit `j` beantworten, nichts anklicken. | vorher eine erwartete Dauer genannt wird und danach 49 Verzeichnisse unter `C:\Temp\Eudora72-Pruefstand` „angelegt“ stehen. |
| 4 | lokal | Ende abwarten. | `Ergebnis: 107 Faelle, 107 bestanden, 0 fehlgeschlagen` und genau drei `[UEBR]` (`E-166a`, `E-166b`, `E-222w`) – ohne `MFC71.DLL`/`msvcp71.dll`. Die 107 sind aus der Fallliste gezählt, ein voller Lauf mit allen 107 steht noch aus (siehe oben). |
| 5 | lokal | Das Fenster mitten im Lauf schließen, dann `Pruefstand starten.cmd` erneut. | der zweite Start meldet „Pruefserver-Rest beendet“ (oder gar keinen Rest) und läuft durch; im Task-Manager steht danach kein `perl.exe` mehr. |

## <a id="test-7-2-2-135"></a>Dein Test an 7.2.2.135 — ca. 5 Minuten, an deinem echten System

7.2.2.135 enthält alles aus 7.2.2.134 und die Behebung für *Edit → Find*
([E-193](BEFUNDE.md#e-193)). Bitte das **Test-ZIP**
`Eudora72-7.2.2.135-test-mit-smime-dlls.zip` aus dem Austauschordner
nehmen: `MFC71.DLL` und `msvcp71.dll` liegen darin schon neben
der `Eudora.exe`, du musst nichts dazukopieren.

| # | Ort | Schritt | Bestanden, wenn … |
|---|---|---|---|
| 1 | lokal | Das Paket so starten wie deine bisherigen Testpakete, mit deinem Mailverzeichnis. | die Titelzeile mit `Eudora 7.2.2.135+` beginnt. |
| 2 | lokal | *Tools → Find Messages* mit „führung“. Die Outlook-Rundmail aus der Trefferliste per Doppelklick öffnen, **sofort** *Edit → Find* „führung“, *Weitersuchen*. Danach noch einmal *Weitersuchen* ([E-193](BEFUNDE.md#e-193)). | das Wort **markiert** ist **und** im sichtbaren Bereich steht (du siehst es, ohne zu scrollen), ohne vorher in den Text zu klicken — das kann nur dein Test zeigen, der Prüfstand misst es nicht. Beim zweiten *Weitersuchen* springt die Markierung zum nächsten Treffer; nach dem letzten springt sie **stumm** wieder zum ersten (kommt das Wort nur einmal vor, bleibt sie dort), es kommt kein *„not found“*. *„not found“* kommt nur noch, wenn das Wort gar nicht in der Mail steht (deine Entscheidung A, 05.11.2026). |
| 3 | lokal | Falls du eine S/MIME-signierte Mail hast: öffnen und auf das `.ems`-Symbol klicken ([E-222](BEFUNDE.md#e-222)). | **nicht** mehr *„Plugin no longer available“* kommt, sondern der Inhalt oder das Ergebnis der Signaturprüfung. Kommt *„Couldn't load the system security components (CAPICOM)“*, ist unsere Behebung in Ordnung; dann fehlt bei dir CAPICOM — bitte Bildschirmfoto, das wird ein eigener Punkt. |
| 4 | lokal | Eudora beenden (*File → Exit*). | kein Fehlerdialog kommt und das Fenster verschwindet. |

Bitte je Schritt *bestanden* oder *nicht bestanden* melden; bei *nicht
bestanden* ein Bildschirmfoto oder die Zeilen aus der `eudora.log`.

**Ergebnis 05.11.2026, Gregor an 7.2.2.135** (Test-ZIP mit `MFC71.DLL`/`msvcp71.dll`, `eudora.log` bis 20:05 und Bildschirmfotos im Austauschordner): **alle vier Schritte bestanden.**

| # | Ergebnis |
|---|---|
| 1 | **bestanden** — `Version 7.2.2.135` im Protokoll (Start 19:59:29), Titelzeile `Eudora 7.2.2.135+1cf4a59f 2026-11-05 16:30` |
| 2 | **bestanden** — *Find Messages* nahm die genaue Suche (93 HTML-Mails in 110 ms), danach kein *„not found“* mehr im Protokoll; Gregors Bildschirmfoto zeigt das Wort in der Fußzeile **markiert und im sichtbaren Bereich**, ohne Klick ([E-193](BEFUNDE.md#e-193)). Das zweite *Weitersuchen* (stummer Sprung zum ersten Treffer) ist nur aus dem Protokoll geschlossen (kein *„not found“*), nicht eigens angesehen |
| 3 | **bestanden**, 21:15 (Gregors Bildschirmfotos): der Klick auf das `.ems`-Symbol ruft das S/MIME-Plugin auf; es meldet *„Signature verification failed … Stammzertifikat, das beim Vertrauensanbieter nicht als vertrauenswürdig gilt … Would you like to view the certificate of the signature?“* — ein echtes Prüfergebnis des Plugins. Gregor: *„ja, nach "yes" konnte ich den inhalt der mail lesen, das ist gut.“* Über dem Inhalt stehen zwei Zeilen Kopftext, siehe Nachtrag in [E-222](BEFUNDE.md#e-222) |
| 4 | **bestanden** — ein einziger Schließwunsch, sauberes Ende bis `E-33 ExitInstance: erreicht`, kein Absturz |

## <a id="test-7-2-2-134"></a>Dein Test an 7.2.2.134 — ca. 10 Minuten, an deinem echten System

7.2.2.134 ist ein **Testpaket** mit zwei Fehlerbehebungen aus deinem Test an
7.2.2.133. `MFC71.DLL` und `msvcp71.dll` liegen diesmal **im Test-ZIP** (`Eudora72-7.2.2.134-test-mit-smime-dlls.zip`, im Austauschordner) neben der
`Eudora.exe`; du musst nichts dazukopieren. Für Schritt 4 den PC nehmen, an dem
S/MIME unter *Special → Message Plug-ins Settings* in der Liste steht.

| # | Ort | Schritt | Bestanden, wenn … |
|---|---|---|---|
| 1 | lokal | Das Paket so starten wie deine bisherigen Testpakete, mit deinem Mailverzeichnis. | die Titelzeile mit `Eudora 7.2.2.134+` beginnt. |
| 2 | lokal | *Special → Message Plug-ins Settings*. | *S/MIME Plugin* und *SpamHeaders Plugin* in der Liste stehen. |
| 3 | POP | Beim POP-Konto zuerst unter *Tools → Options → Checking Mail* das Häkchen *Save password* **abwählen**, OK; dann *Special → Forget Password(s)*. *File → Check Mail*, Kennwort eingeben, im Dialog das Häkchen *Remember password* **setzen**, OK. Eudora beenden, neu starten, noch einmal *Check Mail* ([E-223](BEFUNDE.md#e-223)). Ohne das Abwählen sagt der Schritt nichts: *Forget Password(s)* löscht nur das Kennwort, das Häkchen bleibt, und dann speicherte auch der alte Bau sofort ([PRÜFER-100](../Befunde/PRUEFER-100.md) K1). | beim zweiten *Check Mail* **keine** Kennwortfrage kommt. |
| 4 | lokal | Eine S/MIME-signierte Mail öffnen und auf das `.ems`-Symbol klicken ([E-222](BEFUNDE.md#e-222)). | **nicht** mehr *„Plugin no longer available“* kommt, sondern der Inhalt oder das Ergebnis der Signaturprüfung. Kommt *„Couldn't load the system security components (CAPICOM)“*, ist unsere Behebung in Ordnung; dann fehlt bei dir CAPICOM — bitte Bildschirmfoto, das wird ein eigener Punkt. |
| 5 | lokal | Die Outlook-Rundmail aus deinem letzten Test öffnen, **zuerst einmal in den Text der Mail klicken**, dann *Edit → Find* „führung“ ([E-193](BEFUNDE.md#e-193)). | das Wort gefunden wird. Wenn nicht: in der `eudora.log` die letzte Zeile `E-86: Anzeigedatei …` suchen und genau diese `eud*.htm` aus deinem `%TEMP%` in den Testordner legen — sie wird nur am Prüfstand verwendet, nicht im Repo. |
| 6 | lokal | Eudora beenden (*File → Exit*). | kein Fehlerdialog kommt und das Fenster verschwindet. |

Bitte je Schritt *bestanden* oder *nicht bestanden* melden; bei *nicht
bestanden* ein Bildschirmfoto oder die Zeilen aus der `eudora.log`.

**Ergebnis 05.11.2026, Gregor an 7.2.2.134** (Test-ZIP mit `MFC71.DLL`/`msvcp71.dll`, Bildschirmfotos und `eudora.log` bis 13:33 im Austauschordner):

| # | Ergebnis |
|---|---|
| 1 | **bestanden** — Titelzeile `Eudora 7.2.2.134+888cc82b 2026-11-05 10:27` |
| 2 | **bestanden** — *S/MIME Plugin, v1.0.0.8* und *SpamHeaders Plugin (Paid Mode Only), v1.1.3* in der Liste, ohne dass Gregor etwas kopiert hat |
| 3 | **bestanden** — POP und IMAP fragen nur einmal; auch mit vorher **abgewähltem** Häkchen (Gregor: *„auch wenn ich die checkbox deaktiviere, wird die passwort abfrage nur 1x angezeigt“*). Der erste Durchgang mit noch gesetztem Häkchen zählte nicht (PRÜFER-100 K1) |
| 4 | **offen** — keine signierte Mail zur Hand |
| 5 | **nicht bestanden, Ursache gefunden** (von Gregor): *Find Messages* öffnet die Mail mit dem Treffer **markiert**; *Edit → Find* sucht ab dieser Markierung weiter wie *Weitersuchen*, und kommt das Wort nur einmal vor, meldet es *„not found“* und springt nicht nach oben. Nach Klick und Scrollen wird es gefunden. Im Protokoll 13:31: *Find Messages* genaue Suche, 95 HTML-Mails in 125 ms, danach siebenmal `"f\130hrung" not found.`. Behebung von Gregor entschieden ([E-193](BEFUNDE.md#e-193)): von oben weitersuchen, Treffer markieren und sichtbar scrollen |
| 6 | **bestanden** — alle 16 Starts von 7.2.2.134 im Protokoll enden mit `E-33 ExitInstance: erreicht` |

Nebenbei erschien während Schritt 3 das Fenster *Update Eudora* mit der Website des Computer History Museum ([E-236](BEFUNDE.md#e-236)).

## <a id="test-7-2-2-133"></a>Dein Test an 7.2.2.133 — ca. 15 Minuten, an deinem echten System

**Hier steht nur, was der Prüfstand nicht kann:** deine echten Konten und
Server, deine großen Postfächer, deine Einstellungen und Filter. 7.2.2.133 ist
ein **Testpaket** mit Fehlerbehebungen, keine neue Funktion (nach deinem Test am 04.11.2026 am 05.11.2026 als `v7.2.2.133` veröffentlicht). Wichtigster
Punkt ist die Suche (Schritt 4); bei ihr misst nur dein Bestand, ob sie schnell
genug ist. Für die Schritte 6 und 7 bitte nur Mails nehmen, die du dir selbst
geschickt hast.

| # | Ort | Schritt | Bestanden, wenn … |
|---|---|---|---|
| 1 | lokal | Das Paket so starten wie deine bisherigen Testpakete, mit deinem Mailverzeichnis. | die Titelzeile mit `Eudora 7.2.2.133+` beginnt. |
| 2 | POP | Post abrufen (*File → Check Mail*). | neue Post im lokalen *In* ankommt und *Task Errors* nichts meldet. |
| 3 | SMTP | Eine Mail an dich selbst senden, Betreff mit Umlauten, 40 bis 60 Zeichen lang ([E-221](BEFUNDE.md#e-221)). | sie beim nächsten Abruf in der Postfachliste mit dem **ganzen** Betreff steht, die ersten Zeichen eingeschlossen. |
| 4 | lokal | *Tools → Find Messages* mit einem Wort ohne Umlaut, dann mit „€“, mit „ä“, mit „öft“ und mit einem Umlaut-Wort aus einer HTML-Mail ([E-193](BEFUNDE.md#e-193), ausführlich [unten](#e-193-naechstes)). | ohne Umlaut alles wie bisher; mit Umlaut oder € nur Mails, in denen das Zeichen wirklich steht, die HTML-Mail ist dabei, und die Dauer ist für dich in Ordnung — wenn nicht: ungefähr wie lange, bei wie vielen Mails. |
| 5 | lokal | Die Mail aus Schritt 3 markieren, *File → Save As* ([E-220](BEFUNDE.md#e-220)). | im Feld *Dateiname* der ganze Betreff mit Umlauten steht und *Speichern* ohne Änderung die Datei anlegt. |
| 6 | IMAP | In einem IMAP-Ordner zwei oder drei eigene Mails markieren, die Liste vorher nach **Datum** sortiert, und mit *Entf* in den Papierkorb — nur wenn Löschen bei dir in den IMAP-Papierkorb verschiebt, sonst überspringen ([E-192](BEFUNDE.md#e-192)). | im Papierkorb jede Mail mit ihrem eigenen Betreff steht und beim Öffnen ihren eigenen Text zeigt. |
| 7 | IMAP | Eine eigene Mail aus einem IMAP-Ordner in ein **lokales** Postfach ziehen ([E-188](BEFUNDE.md#e-188)). | sie im lokalen Postfach vollständig ist (öffnen) und erst danach im IMAP-Ordner verschwindet. |
| 8 | lokal | Eine empfangene Mail öffnen, in den Bearbeiten-Modus schalten (Knopf mit dem Hinweistext *Edit the message*), ein Wort markieren, *Festbreite* ([E-199](BEFUNDE.md#e-199)). | das Wort in fester Breite erscheint und **kein** `t;` im Text steht. |
| 9 | lokal | Eudora beenden (*File → Exit*). | kein Fehlerdialog kommt und das Fenster verschwindet. |

Bitte je Schritt *bestanden* oder *nicht bestanden* melden; bei *nicht
bestanden* ein Bildschirmfoto oder die Zeilen aus der `eudora.log`.

**Ergebnis 04.11.2026, Gregor an 7.2.2.133** (Bildschirmfotos und `eudora.log`, ausgewertet in [BEFUNDE](BEFUNDE.md)): einzelne Schritte nicht als *bestanden* oder *nicht bestanden* gemeldet. Gefunden: [E-222](BEFUNDE.md#e-222) (S/MIME-Mail lässt sich nicht öffnen), [E-223](BEFUNDE.md#e-223) („Remember password“ erst beim zweiten Mal), [E-224](BEFUNDE.md#e-224) (Protokoll kodiert Umlaute falsch). Zu Schritt 4 nahm *Find Messages* mit Umlaut die genaue Suche (132 HTML-Mails in 141–156 ms); *Edit → Find* übersah das Wort in einer Outlook-Rundmail (Nachtrag zu [E-193](BEFUNDE.md#e-193)). [E-222](BEFUNDE.md#e-222), [E-223](BEFUNDE.md#e-223) und [E-224](BEFUNDE.md#e-224) aus dem Original, beim Rest von [E-193](BEFUNDE.md#e-193) ist die Ursache offen; keiner mit Mailverlust. Freigabe am 05.11.2026, veröffentlicht als [`v7.2.2.133`](https://github.com/HansWurst81675/Eudora7.2/releases/tag/v7.2.2.133).

## <a id="test-7-2-2-132"></a>Dein Test an 7.2.2.132 — ca. 15 Minuten, an deinem echten System

**Hier steht nur, was der Prüfstand nicht kann:** deine echten Konten und
Server, dein Mailverzeichnis, dein Browser, deine Einstellungen und Filter.
Was der Prüfstand selbst misst, steht im Kasten darunter und braucht dich
nicht. 7.2.2.132 war ein **Testpaket**, die erste Fassung mit neuen
Funktionen (Hilfe-Menü, About-Dialog, *Speichern unter*); nach deinem Ja ist
es am 03.11.2026 als `v7.2.2.132` veröffentlicht. Das Paket liegt neben deinem letzten
Testverzeichnis, das ZIP daneben.

| # | Ort | Schritt | Bestanden, wenn … |
|---|---|---|---|
| 1 | lokal | Das Paket so starten wie deine bisherigen Testpakete, mit deinem Mailverzeichnis. | die Titelzeile mit `Eudora 7.2.2.132+` beginnt. |
| 2 | POP | Post abrufen (*File → Check Mail*). | neue Post im lokalen *In* ankommt und *Task Errors* nichts meldet. |
| 3 | IMAP | Einen Ordner deines IMAP-Kontos öffnen und Post abrufen. | die Liste kommt und *Task Errors* nichts meldet. |
| 4 | SMTP | Eine Mail mit Umlauten und `€` an dich selbst senden. | sie rausgeht und beim nächsten Abruf mit richtigen Umlauten und `€` ankommt. |
| 5 | lokal | Ein vorhandener Filter von dir läuft beim Abruf aus Schritt 2 mit. | er wirkt wie gewohnt (Mail im Zielpostfach, Label gesetzt, je nach Filter). |
| 6 | lokal | *Help → Keyboard Shortcuts* ([A-5](BEFUNDE.md#a-5)). | dein Standard-Browser eine Seite *Eudora — Tastenkürzel* öffnet, mit richtigen Umlauten und oben der Fassung 7.2.2.132; Eudora zeigt keine Meldung. |
| 7 | lokal | *Help → Settings Reference* ([A-5](BEFUNDE.md#a-5)). | der Browser eine zweite Seite *Eudora — Einstellungen und Eudora.ini-Schlüssel* öffnet, mit einer Tabelle je Seite von *Tools → Options*. |
| 8 | lokal | *Help → About Eudora* ([E-216](BEFUNDE.md#e-216)), ansehen, noch nichts drücken. | unten fünf Knöpfe in einer Reihe stehen — *Close*, *Visit Web Site*, *Latest Release*, *Credits*, *Copy info* —, keiner einen anderen überdeckt und die Zeilen *Log* und *Mail folder from* ganz zu lesen sind. |
| 9 | lokal | Im selben Dialog **nur** *Latest Release* drücken — der einzige Klick in diesem Dialog, der einen Browser öffnet —, danach *Close*. | der Browser die GitHub-Seite des neuesten Releases öffnet (`…/Eudora7.2/releases/…`; seit dem 03.11.2026 ist das 7.2.2.132 selbst, bei deinem Test war es noch 7.2.1.131) und Eudora **keine** Meldung *„The release page could not be opened …“* zeigt. |
| 10 | lokal | In der **Postfachliste** eines lokalen Postfachs eine HTML-Mail markieren, *File → Save As*; dann dieselbe Mail öffnen und noch einmal *File → Save As* ([E-128](BEFUNDE.md#e-128)). | aus der Liste der Dateityp **Mail Files (*.eml)** vorgewählt ist, aus dem geöffneten Fenster **HTML Files (*.htm)**; beide Dialoge mit *Cancel* schließen genügt. |
| 11 | lokal | *Tools → Signatures*, eine Signatur per Doppelklick öffnen, **nichts ändern**, *File → Save As*, als `.txt` an einen Ort deiner Wahl speichern, das Fenster schließen ([E-207](BEFUNDE.md#e-207)). | die gespeicherte Datei nicht leer ist, sondern den Text der Signatur enthält. |
| 12 | lokal | Eudora beenden (*File → Exit*). | kein Fehlerdialog kommt und das Fenster verschwindet. |

Bitte je Schritt *bestanden* oder *nicht bestanden* melden; bei *nicht
bestanden* ein Bildschirmfoto oder die Zeilen aus der `eudora.log`. Die
ausführlichen Abschnitte weiter unten ([A-5](#a-5-naechstes),
[E-128](#e-128-naechstes), [E-216](#e-216-naechstes)) sind freiwillig.

**Ergebnis 03.11.2026, Gregor an 7.2.2.132 (mit einer Kopie seines
Mailverzeichnisses): alle zwölf Schritte bestanden** — vom Hauptagenten an
Gregors Bildschirmfotos und an der `eudora.log` des Laufs nachgelesen (nur
lokal ausgewertet; aus Gregors Testdaten steht hier nichts — keine
Betreffzeilen, Namen, Dateinamen oder Inhalte):

| # | Beleg |
|---|---|
| 1 | Titelzeile `Eudora 7.2.2.132+561f3ebf 2026-11-03 11:46` (Bildschirmfoto) |
| 2, 3 | Abrufaufgaben POP und IMAP laufen durch, keine Task-Fehler; IMAP-Teile übersetzt (`E-85 imap: …`) |
| 4 | zweimal `E-88 auf der Leitung`; die Antwort kam mit richtigen Umlauten und `€` an (Bildschirmfoto) |
| 5 | ein vorhandener Filter greift beim Abruf (`E-64 Match=1`) |
| 6, 7 | beide Hilfeseiten im Browser, Statuszeilentexte wie beschrieben (Bildschirmfotos) |
| 8, 9 | fünf Knöpfe ohne Überlappung; *Latest Release* öffnet die Release-Seite (`About: Latest Release geoeffnet …`) |
| 10 | Endung richtig vorgeschlagen und gespeichert: Postfachliste `endung=eml`, Nachrichtenfenster `endung=htm`; die `.htm` trägt `<meta … charset=windows-1252>` ([E-196](BEFUNDE.md#e-196)). **Neu gefunden:** der vorgeschlagene **Dateiname** verliert Umlaute, ist bei 63 Zeichen abgeschnitten. Der ganze Pfad mit doppeltem Rückstrich im Feld, den Windows ablehnte, kam nach Gregors eigener Einschätzung aus dem Explorer hineinkopiert; am Prüfstand ließ er sich nicht nachstellen. Eigener Befund `E-220` (Zweig `e220_dateiname_vorschlag`). |
| 11 | die gespeicherte Signatur ist nicht leer ([E-207](BEFUNDE.md#e-207)) |
| 12 | `CloseDown … liefere TRUE`, kein Fehlerdialog |

Einzige Fehlerzeile: `Error opening LMOS file … lmos.dat` — die Datei für
„Leave on Server“ fehlt, seit Wochen so, nicht neu in 7.2.2.132.

> **Am Prüfstand erledigt, nur zur Kenntnis — keine Schritte für dich.**
> Jede Neuerung in 7.2.2.132 hat einen Prüfstandsfall. Voller Lauf am Bau
> `Eudora 7.2.2.132+561f3ebf 2026-11-03 11:46` (dem Bau im Paket): **81
> Fälle, 81 bestanden** — vier E-170-Fälle erst nach einer Berichtigung im
> Messskript, das ein Anführungszeichen mitlas (das Programm war richtig, siehe
> [CHANGELOG](../CHANGELOG.md)); dazu 408 Unit-Tests und 19 Schranken,
> [PRUEFBERICHT](../Releases/PRUEFBERICHT.md) **BESTANDEN**.
>
> | Befund | Fall | Was der Prüfstand misst |
> |---|---|---|
> | [A-5](BEFUNDE.md#a-5) Hilfe-Menü | `A-5p`, `A-5p-log` | beide Einträge im Menü; fehlt eine Seite, kommt die Meldung mit dem erwarteten Pfad, Eudora läuft weiter |
> | [E-216](BEFUNDE.md#e-216) About-Dialog | `E-216p`, `E-216l` | fünf Knöpfe, keiner überlappt, *Latest Release* führt zur GitHub-Seite, Pfadzeilen mit Platz für zwei Zeilen, auch mit langem Pfad |
> | [E-128](BEFUNDE.md#e-128) Endung beim Speichern | `E-128p`, `E-128k`, `E-128t` | `.eml`/`.htm`/`.txt` je nach Inhalt und Fenster |
> | [E-194](BEFUNDE.md#e-194), [E-195](BEFUNDE.md#e-195), [E-196](BEFUNDE.md#e-196) Speichern unter | `E-194p`, `E-194k` | keine `<x-flowed>`-Zeilen, kein *Rtf Files* für Nachrichten, `.htm` mit Zeichensatz |
> | [E-205](BEFUNDE.md#e-205) Datum beim Speichern | `E-205p` | Abweichung `0h`, Zone wie die des Rechners |
> | [E-207](BEFUNDE.md#e-207) Signatur speichern | `E-207p` | `.txt` und `.htm` enthalten den Text |
> | [E-133](BEFUNDE.md#e-133) fehlendes Mailverzeichnis | `E-133p`, `E-133q` | Rückfrage statt Ende, Registry danach berichtigt |
> | [E-39](BEFUNDE.md#e-39), [E-203](BEFUNDE.md#e-203) Persönlichkeit löschen, *Change Password* | `E-203p`, `E-203v`, `E-203w` | kein gelöschter Abschnitt kommt wieder, die vorige Persönlichkeit ist wieder die aktuelle |
> | [E-204](BEFUNDE.md#e-204) Kennwort einer gelöschten Persönlichkeit | `E-204p`, `E-204w` | die neue Persönlichkeit fragt nach ihrem Kennwort |
> | [E-170](BEFUNDE.md#e-170) Label ohne UIDPLUS | `E-170p`, `E-170o`, `E-170m`, `E-170f`, `E-170g`, `E-170c`, `E-170s` (IMAP-Prüfserver) | das Label bleibt, eine fremde Mail bekommt keines |
> | [E-141](BEFUNDE.md#e-141), [E-179](BEFUNDE.md#e-179) aus 7.2.1.131 | `E-141p`, `E-141g`, `E-179p` | keine falsche Meldung beim Entwurf nach *Out*; Emoji im Textteil bleiben Zeichenangaben |

## <a id="test-7-2-1-131"></a>Dein Test an 7.2.1.131 — ca. 10 Minuten, an deinem echten System

**Hier steht nur, was der Prüfstand nicht kann:** deine echten Konten und
Server, dein Mailverzeichnis, deine Einstellungen und Filter. Was der
Prüfstand selbst misst, steht im Kasten darunter und braucht dich nicht.
Mit diesem Test entscheidest du, ob 7.2.1.131 als Release auf GitHub geht.

| # | Ort | Schritt | Bestanden, wenn … |
|---|---|---|---|
| 1 | lokal | Das Paket so starten wie deine bisherigen Testpakete, mit deinem Mailverzeichnis. | die Titelzeile mit `Eudora 7.2.1.131+` beginnt. |
| 2 | POP | Post abrufen (*File → Check Mail*). | neue Post im lokalen *In* ankommt und *Task Errors* nichts meldet. |
| 3 | IMAP | Einen Ordner deines IMAP-Kontos öffnen und Post abrufen. | die Liste kommt und *Task Errors* nichts meldet. |
| 4 | Senden (SMTP) | Eine Mail mit Umlauten und `€` an dich selbst senden. | sie rausgeht und beim nächsten Abruf mit richtigen Umlauten und `€` ankommt. |
| 5 | lokal | Ein vorhandener Filter von dir läuft beim Abruf aus Schritt 2 mit. | er wirkt wie gewohnt (Mail im Zielpostfach, Label gesetzt, je nach Filter). |
| 6 | lokal → IMAP | Eine Mail aus einem **lokalen** Postfach markieren und mit *Transfer* in einen Ordner deines **IMAP**-Kontos übertragen. | in der `eudora.log` eine Zeile `E-122 IMAP-Eingangsdatum aus Date:-Kopf: … uebernommen` steht ([E-122](BEFUNDE.md#e-122); Protokollbereich *Misc*, in deiner `Eudora.ini` eingeschaltet). **Nicht bestanden:** die Zeile fehlt oder endet mit `nicht lesbar - bleibt`. |
| 7 | lokal | Eudora beenden (*File → Exit*). | kein Fehlerdialog kommt und das Fenster verschwindet. |

Bitte je Schritt *bestanden* oder *nicht bestanden* melden; bei *nicht
bestanden* ein Bildschirmfoto oder die Zeilen aus der `eudora.log`.

**Ergebnis 02.11.2026, Gregor an 7.2.1.131 (mit seinem Mailverzeichnis von
7.2.1.128): alle sieben Schritte bestanden** — vom Hauptagenten an der
`eudora.log` (ab dem Start von 7.2.1.131, 1809 Zeilen) und an Gregors
Bildschirmfoto nachgelesen:

| # | Beleg |
|---|---|
| 1 | Titelzeile `Eudora 7.2.1.131+a2f29b69* 2026-11-02 13:23` (Bildschirmfoto); Log `Version 7.2.1.131`, `rootcerts.p7b` aus dem neuen Paket |
| 2, 3 | Abrufaufgaben laufen durch (`E-83 … FERTIG`), keine Task-Fehler; IMAP-Teile übersetzt (`E-85 imap: … utf-8 … uebersetzt=ja`) |
| 4 | `Preparing messages to Send` / `E-88 auf der Leitung`; die Antwort auf „test mit üöäß“ zeigt €, öfters, älter, über, streß richtig (Bildschirmfoto) |
| 5 | Filter `From:service.freenet.de` greift beim Abruf (`E-64 Match=1`) |
| 6 | zweimal `E-122 IMAP-Eingangsdatum aus Date:-Kopf: … uebernommen`, Korrektur je 3600 s (Ortszone) |
| 7 | `CloseDown … liefere TRUE`, kein Fehlerdialog |

Einzige Fehlerzeile: `Error opening LMOS file … lmos.dat: OsError=2` —
stand schon zweimal in früheren Läufen derselben Log (Datei für „Leave on
Server“ fehlt), nicht neu in 7.2.1.131.

> **Am Prüfstand erledigt, nur zur Kenntnis — keine Schritte für dich.**
> Jede Behebung in 7.2.1.131 hat einen Prüfstandsfall, der am alten Bau rot
> und am neuen grün war. Voller Lauf am Bau `Eudora 7.2.1.131+a2f29b69*
> 2026-11-02 13:23` (dem Bau im Paket): **53 Fälle, 53 bestanden**, dazu 362
> Unit-Tests und 19 Schranken, [PRUEFBERICHT](../Releases/PRUEFBERICHT.md)
> **BESTANDEN**.
>
> | Befund | Fall | Ergebnis am Prüfstand |
> |---|---|---|
> | [E-143](BEFUNDE.md#e-143) Suchfenster nach Out | `E-143s` | drei Treffer, **ein** Hinweis (`hinweise=1`); am Bau ohne die Änderung drei. Deine früheren Schritte 6–8 sind [freiwillig](#e-143-naechstes) |
> | [E-122](BEFUNDE.md#e-122) Eingangsdatum nach IMAP | `E-122p` (IMAP-Prüfserver) | `differenz-min=0` für +0200 und −0500; alter Bau −60. Der [frühere Abschnitt](#e-122-naechstes) ist freiwillig, Pflicht ist nur Schritt 6 oben |
> | [E-177](BEFUNDE.md#e-177) *Notify Application* | `E-177p` | keine falsche Zeichensatzangabe mehr (`falsche-angabe=0`); vorher rot |
> | [E-178](BEFUNDE.md#e-178) Bearbeiten-Modus | `E-178p` | Link, Festbreite und Speichern lassen Emoji stehen; die Antwort auf markierten Text ist **nicht** gemessen |
> | [E-136](BEFUNDE.md#e-136) Strg+S | `E-178p` (`gespeichert=passt`) | die Zeichen bleiben erhalten; eine Gegenprobe gibt es dafür nicht |
> | [E-184](BEFUNDE.md#e-184), [E-189](BEFUNDE.md#e-189) Verschieben im IMAP-Konto | `E-184`, `E-184m`, `E-189` (IMAP-Prüfserver) | keine fremde Zusammenfassung überschrieben, auch bei mehreren Mails und ohne UIDPLUS |

## <a id="release-7-2-1-128"></a>Release 7.2.1.128 — getestet am 29.10.2026

> **Getestet am 29.10.2026: das Release 7.2.1.128** (Ergebnisse [Laptop](#ergebnis-e-166-laptop), [Hauptrechner](#ergebnis-e-166-hauptrechner), [VM](#ergebnis-7-2-1-128)), abgelegt am 29.10.2026 als
> `%USERPROFILE%\Eudora72-7.2.1.128-release` (neben 1.0.127; ZIP daneben im
> Repo unter `Releases\Eudora72-7.2.1.128-release.zip`). Die Titelzeile zeigte
> `Eudora 7.2.1.128+640e1a0e 2026-10-29 12:36`. Das Mailverzeichnis darin
> war leer bis auf `Eudora.ini`. **Neu gegenüber 1.0.127 ist im Programm nur
> E-166**, sein Schritt steht [weiter unten](#e-166-am-release) und brauchte
> das **leere** Mailverzeichnis dieses Pakets. [E-87/E-88](#e-87-am-release)
> ist schon bestanden (29.10.2026 an 1.0.127), der Kurztest V1 bis V6 am
> 27.10.2026 an 1.0.127 ([Ergebnis](#ergebnis-7-2-0-127)). Darüber hinaus
> hat Gregor geprüft, was er selbst wählte (Gregor am 29.10.2026: *„ich werde es noch
> testen … auch andere dinge, nicht nur e-166“*). Die neun Kriterien aus
> [ZIEL.md](../ZIEL.md) ([Teil 1](#teil-1-kriterien)) bekommen **keinen eigenen
> Durchgang** — Gregor am 29.10.2026: *„ja, das funktioniert alles. … das ist
> inzwischen schon alles mehrfach getestet und geprüft, läuft stabil.“* Seine
> Ergebnisse stehen direkt hierunter. Mit seinem Ja wurde es am 29.10.2026
> als `v7.2.1.128` veröffentlicht.
> Davor veröffentlicht war `v1.0.120`. Am Bau vorher geprüft: 314
> Unit-Tests, 19 Schranken, 41 Prüfstandsfälle, alle grün
> ([PRUEFBERICHT](../Releases/PRUEFBERICHT.md)).

## <a id="e-72-verneint"></a>In 7.2.1.129: Filter mit „doesn't appear“ trifft nur die richtigen Nachrichten ([E-72](BEFUNDE.md#e-72))

**Mit dem Paket 7.2.1.129 auszuführen.** Bis
7.2.1.128 traf eine Filterbedingung *„… doesn't appear“* **jede**
Nachricht. Geprüft wird nur mit **Make Label**. Verschoben wird nichts —
**aber nur, wenn kein anderer Filter *Manual* angekreuzt hat**: *Filter
Messages* lässt jeden manuellen Filter laufen, auch einen mit *transfer*
([LEKTOR-104 L-104.2](../Befunde/LEKTOR-104.md#l-104.2)). Alles im **lokalen**
Postfach *In* (nicht IMAP).

0. *Tools → Filters*: bei **allen** vorhandenen Filtern nachsehen, ob
   *Manual* angekreuzt ist, und es für die Dauer des Tests abhaken (danach
   wieder setzen). Wer das nicht will, nimmt ein eigenes, leeres
   Testverzeichnis mit ein paar Nachrichten.
1. *Tools → Filters*, neuer Filter, *Manual* ankreuzen, sonst nichts.
2. Bedingung: Kopfzeile **`Reply-To:`**, Verb **doesn't appear**, Wert leer.
3. Aktion: **Make Label** mit einem Label, das in *In* noch keine Nachricht trägt.
4. Im lokalen *In* alle Nachrichten markieren, *Special → Filter Messages*
   über das Menü (nicht Strg+J — die Taste kann auf *Junk* umgelegt sein und
   verschiebt dann alles nach `Junk`, [E-75](BEFUNDE.md#e-75)).
5. **Bestanden:** das Label steht **nur** an Nachrichten ohne `Reply-To:`;
   eine Nachricht **mit** `Reply-To:` (z. B. von einem Newsletter, im
   Quelltext der Nachricht zu sehen) bleibt ohne Label. **Nicht bestanden:**
   alle Nachrichten tragen das Label.
6. Danach den Filter löschen und das Label wieder entfernen.
7. Die in Schritt 0 abgehakten Filter wieder auf *Manual* setzen.

Am Quelltext und im Regressionstest `TestE72.cpp` gesichert; am Programm
habe ich es nicht gefahren.

### <a id="ergebnis-e-166-laptop"></a>Ergebnis 29.10.2026 an 7.2.1.128: E-166 auf Gregors Laptop, erstmals mit Junk-Werkzeugen — bestanden

* **E-166: bestanden.** Die Junk-Frage kam einmal, als zum ersten Mal ein
  Junk-Werkzeug geladen war, und danach nicht wieder. Grundlage sind
  `Eudora.ini` und `eudora.log` aus `C:\Temp\Eudora72-7.2.1.128-release`, von
  Gregor in drei Ständen gesichert (21:28, 21:35, 21:37), in jedem Kopf
  `Version 7.2.1.128`.
* Ausgangslage: dasselbe Mailverzeichnis lief vorher in fünf Sitzungen
  **ohne** `MFC71.DLL` und `MSVCP71.dll`. Ohne diese laden die Junk-Zusätze
  nicht ([FILTER.md](FILTER.md#warum-die-junk-bewertung-hier-nicht-arbeitet)),
  und Eudora fragt nur, wenn mindestens einer geladen ist
  (`eudora.cpp`, `!pJunkList->IsEmpty() && (askedBits&introAsked)==0`).
  Deshalb stand in der INI `AskedAboutJunk=4`: das Bit „Junk-Postfach
  geklärt“ (4) war gesetzt, das Bit „Frage gestellt“ (2) nie.
* Sechste Sitzung, erstmals mit den beiden DLLs: `Dialog: "At least one junk
  mail identification tool is installed, and ready to filter junk."`. Gregor
  sicherte die INI bei offener Frage: `AskedAboutJunk=4`. Er antwortete *No*
  (`Dismissed with 2`). Danach in der INI `AskedAboutJunk=6` und
  `UseJunkMailbox=0`, die Sitzung endet mit `Logging shutdown`.
* Siebte Sitzung, 21:37:01, Start über `Eudora.exe` direkt, laut Protokoll
  dasselbe Mailverzeichnis: **keine** Junk-Frage, `Logging shutdown`, in der
  INI weiter `AskedAboutJunk=6`. Gregor: *„kam nicht, frage blieb weg.“*
* Belegt am Quelltext, nicht am Original-Programm gemessen: Die Bedingung in
  `eudora.cpp:1792` ist seit dem Original-Import `567a5d87` unverändert. Die
  Frage gehört also zum ersten Start mit einem Junk-Werkzeug, nicht zum ersten
  Start überhaupt. Wer die beiden DLLs
  später nachrüstet, bekommt sie also genau einmal.

### <a id="ergebnis-e-166-hauptrechner"></a>Ergebnis 29.10.2026 an 7.2.1.128: E-166 auf Gregors Hauptrechner — bestanden laut Protokoll

* **E-166: bestanden** nach der Regel [unten](#e-166-am-release): die Junk-Frage
  kam beim ersten Start und danach nicht wieder. Grundlage ist
  `eudora_20261029.zip` (`eudora.log`; `eudora.log_v1` ist ein früherer Stand
  derselben Datei und enthält nichts Zusätzliches), Release-Verzeichnis
  `C:\Temp\Eudora72-7.2.1.128-release`, in jedem Kopf `Version 7.2.1.128`.
* Erster Start 19:14:36 mit leerem Mailverzeichnis (`Search.xml does not exist`,
  `In.mbx` mit Größe 0). Dort `Dialog: "At least one junk mail identification
  tool is installed, and ready to filter junk."` (0.00) und
  `Dismissed with 2` (0.06). Die Junk-Zusätze haben also geladen, anders als in
  der VM. Ob mit *No* geantwortet wurde, zeigt das Protokoll nicht.
* Danach 11 weitere Starts von 19:14:49 bis 19:21:18: in keinem eine Junk-Frage.
  Insgesamt kommt sie **einmal** in 12 Sitzungen vor. Jede Sitzung endet mit
  `Logging shutdown` (12 von 12), und es gibt keine Fehlerzeile.
* **Nicht im Protokoll belegt:** Schritt 2 (*Tools → Personalities* →
  `<Dominant>` → *Properties* → OK). Dieser Schritt schreibt keine Zeile. Der
  Konto-Assistent ist ebenfalls nicht zu sehen (`YesNoDialog` schreibt keine
  `Dismissed`-Zeile, siehe [E-166](BEFUNDE.md#e-166)). Ein Konto bestand
  spätestens um 19:19:01 (Verbindungen zu `mx.freenet.de:110` und `:25`).
  **Gregor bestätigte am 29.10.2026, dass er Schritt 2 gemacht hat.** Damit ist
  der Fehlerweg (`CPersonality::Modify` ohne `FlushINIFile`) durchlaufen.
* `Eudora.ini` nach dem Test, laut Gregor: `AskedAboutJunk=6`. Die Antwort ist
  also auf der Platte angekommen. Das ist derselbe Wert wie am Prüfstand in
  Lauf 1 und im nachgemessenen Lauf 9 ([E-166](BEFUNDE.md#e-166)). Ohne den
  Ausfall hätte der Wert gefehlt. Belegt ist Schritt 2 damit nicht: Ohne ihn
  käme ebenfalls 6 heraus.
* Nebenbei im Protokoll: Strg+W um 19:21:13 (E-137-Zeile, `fokus=ListBox`). Kein
  Auftrag, nur notiert.

### <a id="ergebnis-7-2-1-128"></a>Ergebnis 29.10.2026 an 7.2.1.128 (Gregors VM)

* **E-166: an der VM nicht prüfbar** — die Junk-Frage kam gar nicht, auch nicht
  beim ersten Start mit leerem Mailverzeichnis. Gregor prüft E-166 **später auf
  seinem Hauptrechner**; dort am selben Tag bestanden ([oben](#ergebnis-e-166-hauptrechner)).
* Senden an sich selbst, Abruf und Weiterleiten über GMX gingen; im
  `eudora.log` (13:59) keine Fehlerzeile, jede Sitzung endet sauber.
* Passwortfrage beim Start trotz abgeschaltetem *Check Mail*: kein Abruf,
  sondern das Nachladen der markierten Nachricht in einem offenen IMAP-Fenster
  (zweimal *„1 message(s) left to download“* direkt nach dem Start im
  Protokoll).
* Labels im Filterfenster einmal ausgegraut → neuer Befund [E-173](BEFUNDE.md#e-173),
  nach dem Release.
* Die neun Kriterien bekommen keinen eigenen Durchgang (Gregors Entscheidung,
  siehe oben).

## <a id="e-139-naechstes"></a>In 7.2.1.129: der Rechtschreibhinweis lässt sich abschalten ([E-139](BEFUNDE.md#e-139))

**Mit dem Paket 7.2.1.129 auszuführen.** Bis
7.2.1.128 kam die Meldung *„Die Rechtschreibpruefung ist in dieser Fassung
nicht verfuegbar …“* nach jedem Programmstart wieder. Geprüft wird am
**lokalen** Postfach *In* (nicht IMAP).

1. Eudora starten, im lokalen *In* eine Nachricht öffnen, *Reply*.
2. Die Meldung kommt jetzt mit dem Titel **Note** und dem Kästchen
   **„Don't show this again“**. Ankreuzen, *OK*. Die Antwort ohne Speichern
   schließen.
3. Eudora beenden und neu starten, wieder eine Nachricht öffnen, *Reply*:
   **die Meldung darf nicht mehr kommen.**
4. Zurücknehmen, falls gewünscht: in der `Eudora.ini` (Abschnitt
   `[Settings]`) die Zeile `WarnSpellUnavailable=0` löschen — beim nächsten
   Start kommt die Meldung wieder einmal.

Am Prüfstand am 31.10.2026 so gefahren (zwei Läufe mit
`tools/messen-e139.ps1`, Befund [E-139](BEFUNDE.md#e-139)): neuer Bau Lauf 1
mit Kästchen, Lauf 2 ohne Meldung; 7.2.1.128 in beiden Läufen mit Meldung,
ohne Kästchen. Der Prüfstandsfall `E-139p` prüft Lauf 1.

**Ergebnis 31.10.2026, Gregor an 7.2.1.129: bestanden** — *„bestätige neue meldung. nach checkbox aktivieren kommt sie nach dem neustarte nicht mehr, wird nicht mehr angezeigt. PASSED“*; in seinem Protokoll `E-139 Rechtschreibhinweis: abgeschaltet (WarnSpellUnavailable=0)`.

**Bestätigt am 01.11.2026 abends, Gregor an 7.2.1.130:** *„E-139 kommt in 1.130 nicht mehr vor.“*

## <a id="e-140-naechstes"></a>In 7.2.1.129: „Speichern unter“ aus dem Nachrichten- und Verfassen-Fenster nennt den Zeichensatz ([E-140](BEFUNDE.md#e-140))

**Mit dem Paket 7.2.1.129 auszuführen.** Bis
7.2.1.128 schrieb *File → Save As* nur aus der **Postfachliste** eine
Zeichensatzangabe in die Datei, aus dem geöffneten Nachrichtenfenster und
aus dem Verfassen-Fenster nicht. Geprüft wird am **lokalen** Postfach *In*.

1. Eine Nachricht mit Umlauten (und möglichst einem €-Zeichen) im lokalen
   *In* per **Doppelklick öffnen**, sodass sie in einem eigenen Fenster steht,
   und **in diesem Fenster** *File → Save As*, als `.txt` speichern. Nicht aus
   der Postfachliste heraus speichern — das ist ein anderer Weg, der schon
   vorher richtig war. In der `eudora.log` steht danach eine Zeile mit
   `E-140 speichern aus Nachrichtenfenster:`.
2. Auf dieselbe Nachricht *Reply*, im Verfassen-Fenster *File → Save As*,
   als `.txt` speichern; die Antwort danach ohne Speichern schließen.
3. Beide Dateien im Editor öffnen: oben stehen jetzt
   `MIME-Version: 1.0`, `Content-Type: text/plain; charset="windows-1252"`
   (oder `ISO-8859-1`) und `Content-Transfer-Encoding: 8bit`, darunter eine
   Leerzeile und der Text mit richtigen Umlauten.

Am Prüfstand am 31.10.2026 so gefahren (Fall `E-140p`).

**Bestätigt am 01.11.2026, Gregor an 7.2.1.130, nur Schritt 2 (Verfassen-Fenster):** die Datei trägt den MIME-Kopf mit `charset="windows-1252"`, Umlaute und € stimmen. **Schritt 1 bitte noch einmal:** die erste Datei kam laut Protokoll aus der Postfachliste (`E-101 speichern:` ohne `E-140 speichern aus Nachrichtenfenster:`), nicht aus dem geöffneten Fenster. **Am 02.11.2026 nachgeholt, bestanden:** im Protokoll `E-140 speichern aus Nachrichtenfenster:`, die Datei trägt den MIME-Kopf mit `charset="windows-1252"`, € und Umlaute stimmen. **E-140 ist damit an beiden Fenstern bestätigt.** Dabei aufgefallen und als Befunde aufgenommen: [E-194](BEFUNDE.md#e-194) (`<x-flowed>` in der Datei aus der Postfachliste), [E-195](BEFUNDE.md#e-195) (`.rtf` liefert Klartext; Gregor: RTF ist nicht nötig) und [E-196](BEFUNDE.md#e-196) (`.htm` ohne Zeichensatzangabe). Alle drei am 02.11.2026 im Quellstand behoben und **am Prüfstand erledigt** (Fälle `E-194p`/`E-194k`) — kein Testschritt für Gregor.

## <a id="e-165-naechstes"></a>In 7.2.1.129: die Vervollständigungsbox im To:-Feld ([E-165](BEFUNDE.md#e-165))

**Mit dem Paket 7.2.1.129 auszuführen.** Auf
deinem Bildschirm sah die Box am 27.10.2026 mit einem Treffer verbaut aus
(grauer Balken unten, Box höher als der Eintrag). In der VM war die Box mit
**zwei** Treffern zu niedrig und hatte eine Bildlaufleiste; das ist
behoben. Deinen Fall mit **einem** Treffer konnte ich nicht nachstellen.

1. Neue Nachricht, im `To:`-Feld die ersten Buchstaben eines Kurznamens
   tippen, zu dem es **einen** Treffer gibt — dann einen mit **zwei oder
   mehr** Treffern.
2. Die Box soll jeden Eintrag ganz zeigen, **ohne** grauen Balken
   (waagrechte Bildlaufleiste) und ohne leere Fläche darunter.
3. Wenn nicht: ein Bildschirmfoto genügt; die Maße stehen dann in der
   `eudora.log` als Zeile `E-165 Box: …`.

**Ergebnis 31.10.2026, Gregor an 7.2.1.129, mit zwei und drei Treffern: besser** — *„sieht besser aus e-165“* (Bildschirmfotos: kein grauer Balken, keine Bildlaufleiste). Mit **einem** Treffer zeigt Eudora keine Box, sondern ergänzt im Feld (Gregor, Bildschirmfoto). Gregor: *„ja, e-165 behoben“*.

## <a id="e-136-naechstes"></a>In 7.2.1.129: gehen Emoji beim Speichern noch verloren? ([E-136](BEFUNDE.md#e-136))

> **Strg+S ist am Prüfstand gemessen (02.11.2026, an 7.2.1.130):** mit der
> E-178-Messung `tools/messen-e178.ps1` (Fall `E-178p`) — nach einer
> Änderung im Bearbeiten-Modus und *Strg+S* stehen `&#128293;` und `&#1046;`
> in `In.mbx`, `gespeichert=passt`. Eine Gegenprobe am alten Bau gibt es für
> diesen Weg nicht: dort ist `gespeichert=kaputt` ein Folgefehler der
> Festbreite ([E-178](BEFUNDE.md#e-178)), und der Bau hatte den Strg-S-Weg
> schon behoben.

> **Für Gregor entfällt dieser Test vorerst — er misst sich am Prüfstand.**
> Die Prüfnachricht `Testdaten/e136-zeichen-als-entitaet.eml` (🔥 und Ж als
> HTML-Entität) kommt auf Gregors Weg nicht nach *In*: eine Mail mit Emoji
> kommt über den Server heute nicht unbeschädigt an (siehe
> [E-178](#e-178-naechstes)). Der Prüfstand legt sie direkt ins lokale
> Postfach.

**Was der Prüfstand tut:** die Prüfnachricht im lokalen *In* öffnen, in den
Bearbeiten-Modus schalten, formatieren, speichern (`ID_FILE_SAVE`), dann
`In.mbx` lesen — 🔥 und Ж stehen dort als `&#128293;` bzw. `&#1046;`,
**keine** Fragezeichen. Die einzelnen Schritte stehen beim
[E-178](#e-178-naechstes)-Abschnitt.

**Zum zweiten Weg, *Speichern unter*:** *File → Save As* aus
dem Nachrichtenfenster (`.txt`, `.htm` ohne Kopfzeilen) macht aus Emoji in
7.2.1.129 weiter `??` — ein zweiter Weg, in 7.2.1.129 noch nicht behoben
([PRÜFER-68](../Befunde/PRUEFER-68.md) K1, im Befund nachgetragen). Für `.htm` ist er im Quellstand seit
dem 31.10.2026, 22:12 behoben (nach dem Schnüren von 7.2.1.129: Bau `11643ee1` um 21:28, ZIP um 21:31) und kommt mit
7.2.1.130 (am Programm noch nicht gemessen; erwartet: 🔥 steht als `&#128293;` in der Datei); als `.txt` bleibt das Ersatzzeichen (eine windows-1252-Textdatei
kann kein Emoji tragen).

## <a id="e-178-naechstes"></a>In 7.2.1.130: Link, Festbreite und Antwort auf markierten Text lassen Emoji stehen ([E-178](BEFUNDE.md#e-178))

> **Am Prüfstand gemessen am 02.11.2026 (Fall `E-178p`):** am Bau mit der
> Behebung `fett=passt kursiv=passt tt=passt link=passt gespeichert=passt`,
> am Bau 7.2.1.128 ohne sie `tt=kaputt link=kaputt gespeichert=kaputt antwort=kaputt`.
> **Antwort: nicht gemessen.** Am Bau mit der Behebung meldet die Messung
> zwar `antwort=passt`, die gespeicherte Antwort zitiert aber die ganze
> Nachricht statt der Markierung — die reparierte Stelle lief nicht, das ist
> kein Beleg ([PRÜFER-82](../Befunde/PRUEFER-82.md) K1). Am alten Bau zitierte
> die Antwort nur die Markierung, dort ist `antwort=kaputt` echt.
> **Fett und Kursiv waren nie betroffen** (sie laufen über `ExecCommand`) —
> betroffen waren Festbreite, *Make Hyperlink* und die Antwort auf markierten
> Text. Die frühere Überschrift nannte Fett und Kursiv; das war am Quelltext
> vermutet, nicht gemessen.

> **Für Gregor entfällt dieser Test vorerst — er misst sich am Prüfstand.**
> Am 02.11.2026 an 7.2.1.130 versucht, nach der früheren Fassung dieses
> Abschnitts: eine HTML-Mail mit 🔥 und Ж aus dem Webmailer, über IMAP
> abgerufen und nach *In* übertragen. Schon beim Öffnen standen Fragezeichen
> da — im Betreff stand `tesmail  ?).` (zwei Leerzeichen: ein Zeichen fiel
> weg, eines wurde `?`; welches welches war, ist ungeklärt — Vermutung: das
> Emoji fiel weg wie bei [E-90](BEFUNDE.md#e-90), Ж wurde `?`) — und im Text
> (die UTF-8-Mail wird beim Abruf nach windows-1252
> übersetzt, `E-85 imap: … uebersetzt=ja`; alles außerhalb von windows-1252
> wird `?`, [E-147](BEFUNDE.md#e-147)). Beide Befunde hat Gregor bis nach 7.2.1
> zurückgestellt. **Eine Mail mit Emoji kann über den Server heute nicht
> unbeschädigt ankommen** — die frühere Vorbereitung war nicht ausführbar,
> das hätte vor dem Schreiben geprüft werden müssen.
>
> Gemessen wird E-178 stattdessen am Prüfstand mit der Prüfnachricht
> `Testdaten/e136-zeichen-als-entitaet.eml`, in der 🔥 und Ж als HTML-Entitäten
> (`&#128293;`, `&#1046;`) stehen und den Empfang deshalb überstehen (Fall
> `E-178p`). Einen Testschritt für Gregor gibt es erst wieder, wenn eine
> Emoji-Mail auf seinem Weg nach *In* kommen kann.

**Was der Prüfstand tut** (`tools/messen-e178.ps1`, Einzelheiten in
[WERKZEUGE](../tools/WERKZEUGE.md)). Er schickt Befehlsbotschaften an
gemessene Fenster und drückt keine Taste; die Prüfnachricht liegt zweimal im
lokalen *In*.

1. Die erste Abschrift öffnen und in den Bearbeiten-Modus schalten
   (`ID_EDIT_MESSAGE`, Hinweistext *Edit the message*).
2. Text über Emoji und Ж markieren, *Fett* geben, danach *Kursiv* — beide
   nur zur Kontrolle, sie waren nie betroffen.
3. Nur das Emoji markieren, *Make Hyperlink* geben und eine Adresse
   eintragen.
4. Wieder über Emoji und Ж markieren und *Festbreite* geben.
5. Nach jedem der Schritte 2 bis 4 das Dokument der Anzeige lesen: 🔥 und Ж
   stehen da, **kein** `?`. War ein Schritt kaputt, setzt der Prüfstand die
   Nachricht vor dem nächsten zurück — vor dem Speichern nicht.
6. Speichern (*Strg+S*, `ID_FILE_SAVE`) und `In.mbx` lesen: `&#128293;` und
   `&#1046;` stehen darin.
7. In der zweiten Abschrift Text mit dem Emoji markieren, *Reply*, die
   Antwort speichern und `Out.mbx` lesen. **Dieser Schritt misst am neuen Bau
   bisher nichts:** die Antwort zitierte die ganze Nachricht, nicht die
   Markierung (siehe oben).

**Bestanden** heißt `passt` bei `tt`, `link` und `gespeichert` — und bei
`antwort` erst, wenn die Antwort nachweislich nur die Markierung zitiert.
Das Urteil sieht bei `tt` und `link` nur die beiden Zeichen (bei `gespeichert` verlangt es seit `1e96dc3a` mindestens ein `<TT>` und weder Platzhalter noch `T>`-Rest): einen leeren Link oder ein Vollzitat
erkennt es nicht. Den `t;`-Rest aus [E-199](BEFUNDE.md#e-199) erkennt seit
`4ae1c87e` die Wirkprobe (Zeile `E178 MUELL`; nicht hinter einem Buchstaben
oder einer Ziffer).

Bis 7.2.1.129 machten *Make Hyperlink* und *Festbreite* aus dem Emoji schon
auf dem Bildschirm `??` (gemessen am 02.11.2026 am Bau 7.2.1.128+d3a625fd\*,
die erste Messung am Programm).

## <a id="e-170-naechstes"></a>Erledigt am 03.11.2026: das Label bleibt beim Verschieben im IMAP-Konto ([E-170](BEFUNDE.md#e-170))

**Ergebnis 02.11.2026, Gregor an 7.2.1.131 (ausgewertet am 03.11.2026 aus seinem Ergebnis-ZIP): Schritt 3 und 4 bestanden.** Das Bildschirmfoto zeigt die verschobene Mail im Zielordner mit ihrem Label; in der `eudora.log` steht `E-170 Labels beim Verschieben im Konto: mit-label=1 alte-uids=1 neue-uids=1 gesetzt=0 grund=ok`. Gregors Server meldet also neue Nummern (UIDPLUS), und schon der alte Weg nimmt das Label mit. Die Erwartung, die hier vorher stand („Schritt 3 tritt bei Gregors Server vermutlich **nicht** ein“), ist widerlegt. Ungeklärt bleibt, warum das Label am 29.10.2026 an Paket 1.0.127 fehlte ([E-170](BEFUNDE.md#e-170)). Gregor muss den Abschnitt nicht wiederholen.

**Bis 03.11.2026 stand hier:** Bekannt offen — nicht als bestanden erwarten (Stand 02.11.2026). Am Prüfstand gemessen: mit einem Server, der neue Nummern meldet (UIDPLUS), behielt schon 7.2.1.128 das Label; ohne diese Meldung geht es auch an 7.2.1.131 verloren. Aussagekräftig sei nur Schritt 4 (welcher `grund=` dort steht).

**Die Schritte bleiben zum Nachlesen stehen; auszuführen sind sie nicht mehr.** Ursprünglich: mit dem Paket 7.2.1.130. **IMAP-Konto**,
zwei Ordner **desselben** Kontos.

1. Eine Mail in einem IMAP-Ordner mit einem Label versehen (z. B. grün), wie
   am 29.10.2026.
2. Die Mail in einen anderen Ordner desselben IMAP-Kontos verschieben.
3. Den Zielordner öffnen und warten, bis Eudora ihn abgeglichen hat: die Mail
   trägt ihr Label.
4. Nur, wenn das Label fehlt: in der `eudora.log` stehen zwei Zeilen (Protokollbereich
   *Misc*, 0x8000 — in deiner `Eudora.ini` steht `LogLevel=58527`, da ist er an; in der
   Vorgabe 25759 ist er aus):
   `E-170 Labels beim Verschieben im Konto: … grund=keine-neuen-uids vorgemerkt=1 schon-da=0`
   und danach `E-170 Labels beim Verschieben im Konto, nach dem Abgleich: … grund=…`.
   Steht dort `grund=mehrdeutig`, lag im Ziel gleichzeitig eine gleich aussehende
   neue Mail — dann bleibt das Label mit Absicht aus. Bei jedem anderen Grund bitte
   beide Zeilen schicken.

## <a id="e-143-naechstes"></a>In 7.2.1.130: Out wird einem Filter nicht angeboten ([E-143](BEFUNDE.md#e-143))

**Mit dem Paket 7.2.1.130 auszuführen, nicht mit 7.2.1.129.** Lokales
Postfach oder IMAP, gleich.

1. *Tools → Filters*, einen Filter auswählen oder neu anlegen, als Aktion
   *Transfer To* wählen und auf die Postfach-Schaltfläche der Aktion klicken.
2. Im aufklappenden Menü ist **Out grau** und lässt sich nicht wählen; alle
   anderen Postfächer gehen wie bisher.
3. Danach im Hauptmenü *Transfer* öffnen (mit markierter Nachricht): dort ist
   Out **nicht** grau — die Sperre gilt nur für Filter.
4. Eine Nachricht im **Postfachfenster** markieren, *Special → Make Filter* (oder Rechtsklick → *Make Filter*), *Transfer to*
   und die Postfach-Schaltfläche: Out ist **grau**. Dasselbe aus einer **geöffneten**
   Nachricht heraus (*Make Filter* im Nachrichtenfenster): Out ist **grau**. An genau
   diesen beiden Wegen hatte die erste Fassung versagt (PRÜFER-71 K3, PRÜFER-72 K1).
5. Falls du einen **älteren** Filter mit Ziel Out hast: Post abrufen. Es kommt
   **kein** Hinweisdialog, der Abruf läuft durch, und in der `eudora.log`
   steht `E-143 Filter "<Name>": Ziel ist Out - uebergangen, nichts uebertragen`.

**Bestätigt am 01.11.2026, Gregor an 7.2.1.130, Schritt 4 aus dem Postfachfenster:** im Bildschirmfoto ist Out im Menü von *Make Filter* grau, alle anderen Postfächer sind wählbar. **Am 02.11.2026 ebenso Schritt 1–2 im Filterfenster** (*Tools → Filters*, *Transfer To*): Out grau, alle anderen wählbar. **Ebenso am 02.11.2026 Schritt 3 und 4 vollständig:** im Hauptmenü *Transfer* ist Out wählbar, *Make Filter* aus der geöffneten Nachricht zeigt Out grau. **Schritt 5 entfällt bei Gregor** — er hat keinen alten Filter mit Ziel Out; das Übergehen ist am Programm noch nicht gemessen.

**Suchfenster — in 7.2.1.131, am Prüfstand erledigt (Fall `E-143s`); für dich nur freiwillig**, siehe [Dein Test an 7.2.1.131](#test-7-2-1-131). Gregors
Entscheidung vom 02.11.2026: ein Hinweis je Übertragung. Lokales Postfach *In*.

6. *Edit → Find → Find Messages* (oder Strg+F), ein Wort suchen, das in
   **mehreren empfangenen** Mails vorkommt (z. B. drei Treffer).
7. Alle Treffer in der Liste markieren, dann im Hauptmenü *Transfer → Out*.
8. **Bestanden:** genau **ein** Hinweis *„Messages can't be transferred to the
   Out mailbox …“*, nach *OK* ist nichts in Out, die Treffer stehen weiter in
   *In*. **Nicht bestanden:** der Hinweis kommt je Treffer.

Am Prüfstand am 02.11.2026 so gefahren (Fall `E-143s`): neuer Bau ein Hinweis
bei drei Treffern, der Bau ohne die Änderung drei.

## <a id="e-122-naechstes"></a>In 7.2.1.131, freiwillig: Eingangsdatum einer nach IMAP übertragenen Mail ([E-122](BEFUNDE.md#e-122))

**Freiwillig, mit 7.2.1.131** (in 7.2.1.130 ist die Behebung nicht drin).
Schritt 3 steckt als Pflicht in [deinem Test an 7.2.1.131](#test-7-2-1-131)
(Schritt 6); der Rest ist am IMAP-Prüfserver gemessen. Bis dahin trug eine Mail, die man aus einem **lokalen**
Postfach in einen **IMAP-Ordner** überträgt, dort ein Eingangsdatum, das um die
Zeitzone deines Rechners zu früh lag (im Winter eine Stunde, im Sommer zwei).
Der `Date:`-Kopf der Mail selbst blieb richtig; falsch war nur das Datum, nach
dem der Server und andere Programme „nach Eingang“ sortieren.

1. Im lokalen *In* eine Mail aussuchen, deren Uhrzeit du kennst (Spalte
   *Date*), z. B. 10:15.
2. Die Mail markieren und mit *Transfer* in einen Ordner deines IMAP-Kontos
   übertragen (am besten einen Ordner, in dem sonst wenig liegt).
3. **Bestanden:** in der `eudora.log` steht danach eine Zeile
   `E-122 IMAP-Eingangsdatum aus Date:-Kopf: … uebernommen`
   (Protokollbereich *Misc*, in deiner `Eudora.ini` eingeschaltet). **Nicht
   bestanden:** die Zeile fehlt oder sagt `nicht lesbar`.
4. Zusätzlich, nur wenn dein Webmailer ein **Eingangsdatum** zeigt (manche
   zeigen nur das Datum aus dem `Date:`-Kopf der Mail, und das war nie
   falsch — dann sagt dieser Schritt nichts): die Eingangszeit stimmt mit der
   Uhrzeit aus Schritt 1 überein und liegt nicht eine oder zwei Stunden
   früher (wie viel, hängt vom Datum der Mail ab: Sommerzeit zwei, Winterzeit
   eine Stunde).

Der Prüfstand misst das Eingangsdatum direkt am Server (Fall `E-122p`, aus dem
Protokoll des IMAP-Prüfservers, nicht aus einer Anzeige): am 02.11.2026 neuer
Bau `differenz-min=0` für +0200 und −0500, alter Bau `differenz-min=-60`
([PRÜFER-83](../Befunde/PRUEFER-83.md) K4, [LEKTOR-126](../Befunde/LEKTOR-126.md) L-126.1).

## <a id="a-5-naechstes"></a>Mit 7.2.2.132: Help → Keyboard Shortcuts / Settings Reference ([A-5](BEFUNDE.md#a-5))

**Erst mit dem Paket 7.2.2.132 auszuführen** — in 7.2.1.x gibt es die beiden
Einträge nicht. **Ort: lokal, egal welches Konto**; es wird keine Post
gebraucht.

1. Eudora starten (mit `Eudora starten.cmd` aus dem Paket), Menü *Help*
   öffnen. Hinter *Tip of the Day* stehen, durch Trennlinien abgesetzt,
   *Keyboard Shortcuts* und *Settings Reference*. Mit der Maus darauf zeigen:
   die Statuszeile unten sagt *Shows all keyboard shortcuts in your web
   browser* bzw. *Shows Tools > Options and the Eudora.ini keys in your web
   browser*.
2. *Help → Keyboard Shortcuts* wählen. **Bestanden:** dein Standard-Browser
   öffnet eine Seite *Eudora — Tastenkürzel* mit den Tabellen *Strg +
   Buchstabe*, *Strg + Ziffer* usw.; Umlaute sind richtig, oben stehen die
   Fassung 7.2.2.132 und der Stand der Vorlage.
3. *Help → Settings Reference* wählen. **Bestanden:** eine zweite Seite
   *Eudora — Einstellungen und Eudora.ini-Schlüssel* mit je einer Tabelle pro
   Seite von *Tools → Options* (*Getting Started* bis *Find Messages*), danach
   die Tabelle der `Eudora.ini`-Schlüssel ohne Optionsseite und am Ende
   *6. Die Abschnitte der `Eudora.ini`* mit der Liste der Schlüssel, die ein
   zusätzliches Konto eigens haben kann (`[Persona-<Name>]`).
4. **Gegenprobe:** Eudora beenden, im Paketordner den Ordner `Hilfe` in
   `Hilfe-weg` umbenennen, Eudora wieder starten, *Help → Keyboard Shortcuts*
   wählen. **Bestanden:** eine Meldung *The help page Tastenkuerzel.html could
   not be found* mit dem vollständigen Pfad, an dem sie erwartet wird; nach
   *OK* läuft Eudora normal weiter, kein Absturz, kein Browser. Dasselbe mit
   *Settings Reference* (`Einstellungen.html`). Danach den Ordner wieder in
   `Hilfe` zurückbenennen.
5. **Erst nach dem Beenden** von Eudora (vorher steht nichts in der Datei,
   Eudora schreibt das Protokoll gepuffert) die `eudora.log` im
   Mailverzeichnis öffnen. Sie zeigt je Wahl eine Zeile — nach einem
   Durchgang durch Schritt 2 bis 4 also vier (die Gegenprobe läuft in einem
   eigenen Start; die Zeilen der Schritte 2 und 3 stehen in der Datei vom
   ersten Start, wenn du sie nicht dazwischen ansiehst): `Hilfe:
   Tastenkuerzel.html geoeffnet`, `Hilfe: Einstellungen.html geoeffnet`,
   `Hilfe: Tastenkuerzel.html fehlt`, `Hilfe: Einstellungen.html fehlt`
   (Protokollbereich *Misc*, in deiner `Eudora.ini` eingeschaltet).

## <a id="e-128-naechstes"></a>Mit 7.2.2.132: Speichern unter schlägt die passende Endung vor ([E-128](BEFUNDE.md#e-128))

**Erst mit dem Paket 7.2.2.132 auszuführen.** **Ort: lokal**, eine HTML-Mail
in einem lokalen Postfach (etwa *In*). Am Prüfstand gemessen am 03.11.2026
(Fälle `E-128p`, `E-128k`, `E-128t`); hier geht es nur um deinen Blick an
deinem System.

1. In der **Postfachliste** eine HTML-Mail markieren, *File → Save As*.
   Bestanden, wenn als Dateityp **Mail Files (*.eml)** gewählt ist und die
   gespeicherte Datei auf `.eml` endet. Ein Doppelklick öffnet sie im
   Mailprogramm.
2. Dieselbe Mail **öffnen**, *File → Save As*: gewählt ist **HTML Files
   (*.htm)**; die Datei endet auf `.htm` und zeigt im Browser die Mail.
3. Eine **Textmail ohne Umlaute** aus der Postfachliste speichern: gewählt
   ist **Text Files (*.txt)**. Eine Textmail **mit** Umlauten bekommt
   **Mail Files (*.eml)** — so gewollt (deine Entscheidung vom 03.11.2026):
   Eudora setzt dann einen Kopf mit dem Zeichensatz davor.
4. **Ort: IMAP, offline** (freiwillig): *File → Work Offline*, in einem
   IMAP-Ordner eine Mail markieren, die noch nie geöffnet war, *File → Save
   As*. Bestanden, wenn **vor** dem Dialog keine Frage „online gehen?“
   kommt. Am Prüfstand ist dieser Weg nicht gemessen.

Wer eine andere Endung will, wählt sie im Dialog wie bisher.

## <a id="e-216-naechstes"></a>Mit 7.2.2.132: About-Dialog ([E-216](BEFUNDE.md#e-216))

**Erst mit dem Paket 7.2.2.132 auszuführen** — in 7.2.1.x gibt es den Knopf
nicht. **Ort: lokal, egal welches Konto**; es wird keine Post gebraucht.

1. Eudora starten (mit `Eudora starten.cmd` aus dem Paket), *Help → About
   Eudora* wählen. **Bestanden:** unten stehen fünf Knöpfe in einer Reihe —
   *Close*, *Visit Web Site*, *Latest Release*, *Credits*, *Copy info* —,
   keiner überdeckt einen anderen, jede Beschriftung ist ganz zu lesen. Die
   Zeilen *Log: …* und *Mail folder from: …* sind ganz zu lesen; ist eine
   länger als die Dialogbreite, steht der Rest in einer zweiten Zeile (bei
   *Log* meist der Zusatz *keine E-nn-Marken*, wenn das Protokoll nicht alle
   Bereiche schreibt).
2. *Latest Release* drücken. **Bestanden:** dein Standard-Browser öffnet die
   GitHub-Seite des Projekts mit dem neuesten Release (Adresse
   `https://github.com/HansWurst81675/Eudora7.2/releases/…`), dort lässt sich
   das ZIP herunterladen. **Eudora zeigt dabei keine Meldung** — kommt neben
   dem Browser ein Fenster *„The release page could not be opened …“*, ist
   das ein Fehler, auch wenn die Seite aufging. Der About-Dialog bleibt offen
   und geht mit *Close* zu.
3. *Copy info* drücken und in einen Editor einfügen. **Bestanden:** dieselben
   Zeilen wie im Dialog, auch die Herkunftszeile ungekürzt.

## <a id="e-193-naechstes"></a>Im nächsten Paket nach 7.2.2.132: Find Messages mit Umlauten und € ([E-193](BEFUNDE.md#e-193))

**Erst mit dem nächsten Paket nach 7.2.2.132 auszuführen.** **Ort: lokal,
deine großen Postfächer** (am besten lokale POP-Postfächer; bei IMAP findet die
Suche nur, was Eudora schon geladen hat). *Tools → Find Messages* (Strg+Umschalt+F),
*Anywhere*, *contains*.

1. Ein Wort **ohne** Umlaut suchen (etwa ein Name).
   **Bestanden:** Treffer wie bisher, so schnell wie bisher (unten steht
   *Powered by X1*).
2. „€“ suchen.
   **Bestanden:** nur Mails, in denen wirklich ein € steht — nicht mehr
   fast alle Mails wie in 7.2.2.132 (dort 110).
3. „ä“ suchen, danach „öft“.
   **Bestanden:** nur Mails mit „ä“ bzw. „öft“; eine Mail, in der nur „oft“
   steht, kommt bei „öft“ nicht mehr.
4. Ein Wort mit Umlaut suchen, das du aus einer **HTML-Mail** kennst.
   **Bestanden:** die Mail ist unter den Treffern.
5. Bei 2 bis 4 auf die **Dauer** achten.
   **Bestanden:** du kannst damit leben. Mit Umlaut sucht Eudora jetzt
   ohne Index, Mail für Mail; am Prüfstand mit neun Mails dauerte das
   0,4 s, an deinem Bestand weiß es niemand. Ist es zu langsam, sag mir
   ungefähr wie lange und wie viele Mails.

## <a id="e-220-naechstes"></a>Im nächsten Paket nach 7.2.2.132: Speichern unter schlägt einen speicherbaren Namen vor ([E-220](BEFUNDE.md#e-220))

**Erst mit dem nächsten Paket nach 7.2.2.132 auszuführen** — in 7.2.2.132
fehlen die Umlaute noch. **Ort: lokal, ein POP-Postfach** (z. B. *In*); eine
Nachricht, deren Betreff Umlaute und ein `|` oder `:` enthält.

1. In der Postfachliste die Nachricht markieren, *File → Save As…*.
   **Bestanden:** im Feld *Dateiname* steht der ganze Betreff mit Umlauten,
   ohne `|`/`:` und ohne doppelte Leerzeichen, Punkte einer Versionsnummer
   bleiben stehen, kein Pfad; *Speichern* ohne
   Änderung legt die Datei an.
2. Dieselbe Nachricht öffnen, im Nachrichtenfenster *File → Save As…*.
   **Bestanden:** wie 1, Endung `.htm` bei einer HTML-Nachricht.

## <a id="e-171-naechstes"></a>In 7.2.1.129: Suche aus dem Rechtsklickmenü ohne Markierung ([E-171](BEFUNDE.md#e-171))

**Mit dem Paket 7.2.1.129 auszuführen.** Lokales
Postfach *In* (nicht IMAP).

1. Eine Mail per Doppelklick öffnen, **nichts** markieren.
2. Rechtsklick in den Text → *Search Mailfolder*.
3. Das Fenster *Find Messages* geht auf, **ohne** die Meldung *„There has
   been an internal error during the search“*. Begriff eintragen,
   *Search* — dann wird gesucht.
4. Gegenprobe: ein Wort markieren, Rechtsklick → *Search Mailfolder* —
   die Suche startet sofort mit diesem Wort.

Am Prüfstand am 31.10.2026 Schritt 1–3 so gefahren (Fall `E-171p`).

**Bestätigt am 01.11.2026 an 7.2.1.130, gemessen an Gregors Protokoll:** im Abschnitt *Version 7.2.1.130* dreimal `E-171 Suche: kein Suchtext, Fenster ohne Start`, jedes Mal gefolgt vom Öffnen von *Find Messages*; keine Meldung *„internal error during the search“*, sauberes Beenden.

## <a id="e-166-am-release"></a>Am Release 7.2.1 zusätzlich: die Junk-Frage kommt nur einmal ([E-166](BEFUNDE.md#e-166))

> Kein eigenes Testpaket — du prüfst es an der Release-Fassung (Entscheidung
> 15 in [WEITERMACHEN](WEITERMACHEN.md)), **zuerst**, in einem frisch
> ausgepackten Release-Verzeichnis. Alles im **lokalen** Eudora, kein
> IMAP-Ordner. Voraussetzung: ein **leeres** Mailverzeichnis im Release-Verzeichnis,
> sonst ist die Frage schon beantwortet und kommt gar nicht.

1. Eudora mit `Eudora starten.cmd` im Release-Verzeichnis starten. Es kommen der
   Konto-Assistent und die Frage *„Automatically put junk mail in the Junk
   mailbox?“*. Den Assistenten wie gewohnt ausfüllen, die Frage mit **No**
   beantworten.
2. *Tools → Personalities*, in der Liste Rechtsklick auf **`<Dominant>`** →
   *Properties*, das Fenster mit **OK** schließen (nichts ändern).
3. Eudora mit *File → Exit* beenden und mit `Eudora starten.cmd` neu starten.

**Bestanden:** in Schritt 1 kam die Junk-Frage, und beim zweiten Start kommt
sie **nicht** wieder. Kommt sie wieder, ist E-166 nicht behoben — bitte
melden. **Kam sie schon in Schritt 1 nicht**, ist der Schritt **nicht
prüfbar** (die Junk-Zusätze laden nur, wenn `MFC71.DLL` und `MSVCP71.dll` auf
dem Rechner liegen, [FILTER.md](FILTER.md#warum-die-junk-bewertung-hier-nicht-arbeitet))
— dann bitte so melden, nicht als bestanden.

## <a id="e-87-am-release"></a>Weiterleiten behält die HTML-Formatierung ([E-87](BEFUNDE.md#e-87), [E-88](BEFUNDE.md#e-88)) — bestanden an 1.0.127, am Release nicht mehr nötig

> Beide galten seit September als behoben; bestätigt hat es Gregor am
> 29.10.2026 an 1.0.127 (Ergebnis unten). Geeignet ist jeder **Newsletter mit farbigen Kästen, Hintergründen und
> Bildern** (etwa einer von waipu.tv) — keine reine Textmail.

1. Den Newsletter in der Postfachliste markieren, *Message → Forward*.
2. **Im Verfassenfenster:** stehen Kästen, Farben und Bilder da — oder nur
   Fließtext mit blauen Verweisen?
3. An dich selbst senden und abholen. **Beim Empfang:** sieht die Mail aus
   wie das Original im Lesefenster?

**Bestanden:** in Schritt 2 und 3 ist die Formatierung erhalten. Kleine
Abweichungen im Verfassenfenster sind bekannt (der Editor kennt kein CSS);
entscheidend ist, was **ankommt**.

**Ergebnis 29.10.2026, an 1.0.127 (vor dem Release, auf Gregors Wunsch
vorgezogen): bestanden.** Gregor leitete einen HTML-Newsletter zweimal
weiter, an zwei eigene Konten; sein Bildschirmfoto der angekommenen Mail
zeigt Bilder, Kästen und farbige Knöpfe wie das Original (Schritt 3); sein
zweites Bildschirmfoto zeigt das Original im Lesefenster zum Vergleich —
Hintergrund, Bilder, Überschriften, umrandete Kästen und Knöpfe stimmen
überein.
Protokoll: beim Verfassen `IsHTML=1`, beim Absenden `Fassung=ORIGINAL
(unveraendert)` mit 159 350 Byte statt der 37 609 Byte der Editor-Fassung,
auf der Leitung `IsHTML=1 SendPlainOnly=0`; Empfang einmal per POP, einmal
per IMAP als `text/HTML`. Schritt 2 (Verfassenfenster) ist nicht im Bild.

## Kurztest 7.2.0.127 — bestanden am 27.10.2026

> Das Paket kommt nach `%USERPROFILE%\Eudora72-1.0.127-release`, neben dein
> 1.0.125. Geprüft wird nur, was sich gegenüber 7.2.0.125 geändert hat, dazu
> U2 bis U4 aus 7.2.0.125, die noch offen waren (jetzt V2, V3 und V5).

**Vorbereitung:** den Inhalt von `%USERPROFILE%\Eudora72-1.0.125-release\Mailverzeichnis`
nach `%USERPROFILE%\Eudora72-1.0.127-release\Mailverzeichnis` kopieren, **ohne**
`eudora.log`. Dann **nur** mit `Eudora starten.cmd` im neuen Verzeichnis
starten. In der Titelzeile muss **7.2.0.127** und **Paket 1.0.127** stehen.

**Oder mit leerem Stand** (Gregor, 27.10.2026: außerhalb der VM, Mail frisch abrufen): das ZIP
`Releases\Eudora72-1.0.127-release.zip` aus der VM mitnehmen (es liegt nicht auf GitHub;
SHA-256 `fe72349f19b2503b9266d752e2e20407024bb892ab972eaad1430d3f870f2a2f`), auspacken und das
mitgelieferte `Mailverzeichnis` **behalten** — darin steht die `Eudora.ini` mit `LogLevel=58527`,
ohne sie bleibt das Protokoll leer und ich kann ein „nein“ nicht auswerten. Konto einrichten,
Mail abrufen, dann V1 bis V6. Für V6 ein Postfach nehmen, das nach dem Start nicht offen ist
(etwa `Trash`; `Junk` gibt es in einem frischen Stand nicht immer).

| Nr. | Was | Wo | Was zu tun ist | Was herauskommen muss |
|---|---|---|---|---|
| V1 | [E-137](BEFUNDE.md#e-137) | lokal, eine Mail aus `In` geöffnet | das Filterfenster öffnen (*Tools → Filters*) und abdocken, so dass es **schwebt**; erst in die Mail klicken, dann auf die **Titelzeile** des Filterfensters klicken, dann **Strg+W** | nur das Filterfenster verschwindet, die Mail bleibt offen |
| V2 | [E-137](BEFUNDE.md#e-137) | wie V1 | Filterfenster wieder öffnen (schwebend); erst in die Mail klicken, dann auf den **Rand** des Filterfensters klicken, dann **Strg+W** | wie V1 |
| V3 | [E-137](BEFUNDE.md#e-137) | wie V1 | Filterfenster wieder öffnen und **andocken**; erst in die Mail klicken, dann auf eine **Beschriftung** im Filterfenster (etwa „Match“), dann **Strg+W** | wie V1 |
| V4 | [E-160](BEFUNDE.md#e-160) | lokal | *Tools → Personalities* öffnen (Register *Persona*), in die Liste rechtsklicken → *New...* | der Assistent für die neue Persönlichkeit erscheint **ohne** vorherige Windows-Meldung „kein E-Mail-Programm zugeordnet“; danach den Assistenten schließen, ohne etwas anzulegen |
| V5 | [E-156](BEFUNDE.md#e-156) | – | während des ganzen Tests | kein Absturz; danach zähle ich im Windows-Ereignisprotokoll, es müssen **null** Abstürze aus `Eudora72-1.0.127-release` sein |
| V6 | [E-137](BEFUNDE.md#e-137) (Gegenprobe, [PRÜFER-62](../Befunde/PRUEFER-62.md) K1) | lokal | die Leiste *Mailboxes* öffnen (*Tools → Mailboxes*), dort ein lokales Postfach **doppelklicken**, das gerade **nicht** offen ist (etwa `Junk`; ist es offen, vorher schließen), gleich danach **Strg+W** | das eben geöffnete Postfach geht zu, die Leiste *Mailboxes* bleibt stehen |

Geht V1, V2, V3 oder V6 schief, genügt mir die Nummer und *nein*, etwa *„V2 nein“*: Ich lese dann in deiner
`eudora.log` die Zeilen `E-137 Strg-W angekommen`.

### <a id="ergebnis-7-2-0-127"></a>Ergebnis am Testpaket 7.2.0.127

| Nr. | Ergebnis (Gregor) | Datum | Bemerkung |
|---|---|---|---|
| V1 | **ja** (aus dem Protokoll) | 27.10.2026 | Gregor testete außerhalb der VM mit leerem Stand und frisch abgerufener Post und sagte: *„du kannst die ergebnisse jetzt übernehmen.“* Sein `eudora.log` (geteilter Ordner `test_0.127`), Sitzung 16:37: zweimal `E-137 Strg-W angekommen: leiste-mit-fokus=nein zuletzt-angeklickte-leiste=ja fokus=ListBox mdi-gewechselt=nein`, danach `Wazoo-Leiste wird versteckt`. Das ist der Weg aus V1/V2: Fokus in der Postfachliste, Klick auf den schwebenden Rahmen, die Leiste wird versteckt. Ob ein Klick auf die Titelzeile oder auf den Rand ging, zeigt die Zeile nicht |
| V2 | **ja** (aus dem Protokoll) | 27.10.2026 | wie V1, dieselben zwei Zeilen |
| V3 | **ja** (aus dem Protokoll) | 27.10.2026 | zwei Zeilen mit dem Fokus in der Leiste, beide gleich gefolgt von `Wazoo-Leiste wird versteckt`: Protokollzeile 3172 (Programmzeit 9.31) `E-137 Strg-W angekommen: leiste-mit-fokus=ja zuletzt-angeklickte-leiste=ja fokus=ListBox` und Zeile 3186 (10.23) `… leiste-mit-fokus=ja zuletzt-angeklickte-leiste=ja fokus=Button` — ein Knopf oder Gruppenfeld wie „Match“. Ob die Leiste angedockt war, zeigt das Protokoll nicht. Zusammen mit V1/V2 (Zeilen 2835 und 3100) genau vier Zeilen `E-137 Strg-W angekommen` |
| V4 | **ja** | 27.10.2026 | Gregor: *„V4: PASSED“* — keine Windows-Meldung beim Anlegen einer Persönlichkeit ([E-160](BEFUNDE.md#e-160)) |
| V5 | **ja** | 27.10.2026 | Gregor: *„der absturz war keiner: defender hat eudora einfach wieder plötzlich beendet.“* Dazu: kein `Exception`-Eintrag im Protokoll. Microsoft Defender nahm die `Eudora.exe` um 16:47 in Quarantäne, danach erschien „Error Loading Resource DLL (EudoraRes.dll)“; das ist der bekannte Fehlalarm [E-124](BEFUNDE.md#e-124), kein Absturz von Eudora. Das Windows-Ereignisprotokoll liegt auf Gregors Rechner draußen und ist nicht gezählt |
| V6 | **ja** | 27.10.2026 | Gregor: *„V6: passed“*. Dazu im Protokoll, Sitzung 16:49: sieben Mal `mdi-gewechselt=ja` ohne `Wazoo-Leiste wird versteckt`, Strg+W schloss also jedes Mal ein Fenster statt einer Leiste. Ob ein Doppelklick in *Mailboxes* vorausging, zeigt das Protokoll nicht |

**Nebenbei, kein Testpunkt:** Strg+K auf die Mail „<eigene Testmail>“ (von `<Gregors Adresse>` an `<Gregors Adresse>`) brachte *„Eudora could not find any usable addresses … except maybe your own address“*. Das ist das Verhalten des Originals: Eudora nimmt die eigene Adresse vorher heraus (`namenick.cpp:1763-1764`, *Include yourself* = aus); bei einer Mail eines anderen Absenders kommt der Dialog.

## Kurztest 7.2.0.125 — überholt durch 7.2.0.127

> Das Paket kommt nach `%USERPROFILE%\Eudora72-1.0.125-release`, neben dein
> 1.0.124. Geprüft wird nur, was sich gegenüber 7.2.0.124 geändert hat.

**Vorbereitung:** den Inhalt von `%USERPROFILE%\Eudora72-1.0.124-release\Mailverzeichnis`
nach `%USERPROFILE%\Eudora72-1.0.125-release\Mailverzeichnis` kopieren, **ohne**
`eudora.log`. Dann **nur** mit `Eudora starten.cmd` im neuen Verzeichnis
starten. In der Titelzeile muss **7.2.0.125** und **Paket 1.0.125** stehen.

| Nr. | Was | Wo | Was zu tun ist | Was herauskommen muss |
|---|---|---|---|---|
| U1 | [E-137](BEFUNDE.md#e-137) | lokal, eine Mail aus `In` geöffnet | das Filterfenster öffnen (*Tools → Filters*) und abdocken, so dass es **schwebt**; erst in die Mail klicken, dann auf die **Titelzeile** des Filterfensters klicken, dann **Strg+W** | nur das Filterfenster verschwindet, die Mail bleibt offen |
| U2 | [E-137](BEFUNDE.md#e-137) | wie U1 | Filterfenster wieder öffnen (schwebend); erst in die Mail klicken, dann auf den **Rand** des Filterfensters klicken, dann **Strg+W** | wie U1 |
| U3 | [E-137](BEFUNDE.md#e-137) | wie U1 | Filterfenster wieder öffnen und **andocken**; erst in die Mail klicken, dann auf eine **Beschriftung** im Filterfenster (etwa „Match“), dann **Strg+W** | wie U1 |
| U4 | [E-156](BEFUNDE.md#e-156) | – | während des ganzen Tests | kein Absturz; danach zähle ich im Windows-Ereignisprotokoll, es müssen **null** Abstürze aus `Eudora72-1.0.125-release` sein |

### <a id="ergebnis-7-2-0-125"></a>Ergebnis am Testpaket 7.2.0.125

| Nr. | Ergebnis (Gregor) | Datum | Bemerkung |
|---|---|---|---|
| U1 | **nein** | 26.10.2026 | Gregor: *„E-137, T1 FAILED“* (gemeint ist U1). Im Protokoll nach dem Klick auf den Rahmen keine E-137-Zeile; neuer Anlauf für 7.2.0.126 ([E-137](BEFUNDE.md#e-137)). Nebenbei gefunden: [E-160](BEFUNDE.md#e-160) (Windows-Meldung bei *Persona* → *Neu*) |
| U2 | — | | nicht getestet, geht in V2 an 7.2.0.127 auf |
| U3 | — | | nicht getestet, geht in V3 an 7.2.0.127 auf |
| U4 | — | | nicht getestet, geht in V5 an 7.2.0.127 auf |

## Kurztest 7.2.0.124 — abgeschlossen

> Das Paket kommt nach `%USERPROFILE%\Eudora72-1.0.124-release`, neben dein
> 1.0.123. Geprüft wird nur, was sich gegenüber 7.2.0.123 geändert hat; alles
> andere hast du an 7.2.0.123 bestätigt (Ergebnistabelle unten).

**Vorbereitung:** den Inhalt von `%USERPROFILE%\Eudora72-1.0.123-release\Mailverzeichnis`
nach `%USERPROFILE%\Eudora72-1.0.124-release\Mailverzeichnis` kopieren, **ohne**
`eudora.log`. Dann **nur** mit `Eudora starten.cmd` im neuen Verzeichnis
starten. In der Titelzeile muss **7.2.0.124** und **Paket 1.0.124** stehen.

| Nr. | Was | Wo | Was zu tun ist | Was herauskommen muss |
|---|---|---|---|---|
| T1 | [E-137](BEFUNDE.md#e-137) | lokal, eine Mail aus `In` geöffnet | das Filterfenster öffnen (*Tools → Filters*), auf eine **Beschriftung** darin klicken (etwa „Match“), dann **Strg+W** — einmal angedockt, einmal schwebend (abgedockt) | nur das Filterfenster verschwindet, die Mail bleibt offen |
| T2 | [E-119](BEFUNDE.md#e-119) | lokal | auf die Einladungs-Mail antworten (das große grüne Bild von heute) | das Bild erscheint vollständig, keine Fläche mit Streifen |
| T3 | [E-158](BEFUNDE.md#e-158) | lokal | eine **Text**mail (etwa *„<eigene Testmail>“*) an dich selbst weiterleiten und abrufen | am Ende der angekommenen Mail steht **kein** `</x-html>` |
| T4 | [E-142](BEFUNDE.md#e-142) | **IMAP** *Gelöscht* | einen Entwurf anlegen (*Message → New Message*, an dich selbst, *File → Save*, Fenster schließen — er liegt in `Out`), in *Gelöscht* ziehen, dann zurück nach `Out` ziehen | die Rückfrage kommt, **No** ist vorgewählt; **Enter** drücken: nichts passiert. Entwurf danach löschen |
| T5 | [E-156](BEFUNDE.md#e-156) | – | während des ganzen Tests | kein Absturz; danach zähle ich im Windows-Ereignisprotokoll, es müssen **null** Abstürze aus `Eudora72-1.0.124-release` sein |
| T6 | [E-142](BEFUNDE.md#e-142), Entscheidung 12 | **IMAP** *Gelöscht* | den Entwurf aus T4 (liegt noch in *Gelöscht*) **öffnen**, dann *Message → Send Again* | es öffnet sich eine neue Mail mit Empfänger, Betreff und Text des Entwurfs; *Send* schickt sie ab, sie kommt bei dir an. Danach den Entwurf in *Gelöscht* löschen |

### <a id="ergebnis-7-2-0-124"></a>Ergebnis am Testpaket 7.2.0.124

| Nr. | Ergebnis (Gregor) | Datum | Bemerkung |
|---|---|---|---|
| T1 | **ja** im zweiten Durchgang, **nein** im ersten | 26.10.2026 | Zweiter Durchgang: Gregor *„E-137, T1 PASSED“*; Protokoll sechsmal `E-137 Strg-W: Wazoo-Leiste wird versteckt`. Erster Durchgang: Gregor: *„FAILED: CTRL-W schließt nicht filter fenster“*, geklickt *„mal oben, mal seitlich“* (Titelzeile und Rand des schwebenden Fensters). Klicks **in** die Leiste wirkten (Protokoll dreimal `E-137 Strg-W`). Ursache und Behebung: [E-137](BEFUNDE.md#e-137), dritter Teil |
| T2 | **ja** | 26.10.2026 | Gregors Bild: Antwort auf die Einladungs-Mail, das große grüne Bild steht vollständig, keine Streifen. Protokoll: `E-119 data-Bild als Datei: …data-8e094058.jpg laenge=201951` — mehr als 65.535 Zeichen, an 7.2.0.123 wurde genau dort abgeschnitten ([E-119](BEFUNDE.md#e-119)). Im selben Bild die bekannte Meldung zur Rechtschreibprüfung ([E-139](BEFUNDE.md#e-139)) |
| T3 | **ja** | 26.10.2026 | Gregor: *„E-158: PASS“* — die weitergeleitete Textmail endet ohne `</x-html>` ([E-158](BEFUNDE.md#e-158)) |
| T4 | **nein** | 26.10.2026 | Gregor: neue Mail angelegt, nach IMAP *Gelöscht* verschoben, zurück nach `Out` — statt der Rückfrage kam *„Messages can't be transferred to the Out mailbox“* (Gregors Bild). Gemessen in Gregors `eudora.log` an 1.0.124 (26.10.2026): neuer Entwurf gespeichert (Programmzeit 14:12, `E-88 … Fassung=EDITOR`), nach IMAP *Gelöscht* hochgeladen (14:30, `E-121 Hochgeladen: ergebnis=1 neue-uid=15`), danach den Ordner geöffnet und die Nachricht vom Server neu geladen (14:50, `1 message(s) left to download`), dann das Zurückziehen nach `Out` abgelehnt (15:01, `E-125 Xfer nach Out abgelehnt: quelle=Gelöscht (<Dominant>)`) — Eudora hielt sie nicht mehr für einen Entwurf, die E-142-Rückfrage kam deshalb nicht. Nichts ging verloren, das Original liegt weiter in *Gelöscht*. Vermutung, nicht gemessen: beim Neuladen vom Server geht die Entwurfsmarke verloren; an 1.0.123 (TESTPLAN N3) kam die Rückfrage, vermutlich weil die Nachricht noch nicht neu geladen war. Entschieden: Entscheidungen 12 und 13 in [WEITERMACHEN](WEITERMACHEN.md) — die Ablehnung bleibt, Entwürfe bleiben in `Out` ([E-142](BEFUNDE.md#e-142)) |
| T5 | **ja** | 26.10.2026 | Gregors Test an 1.0.124 abgeschlossen (eudora.log bis 20:11, drei Programmläufe); Windows-Ereignisprotokoll (Anwendung, Ereignis 1000) ab 13:00: **0** Abstürze aus `Eudora72-1.0.124-release`; im Protokoll keine Zeile `Ausnahme` |
| T6 | **nein** | 26.10.2026 | Gregor am 26.10.2026 an 1.0.124: *„message -> send again liefert eine leere mail.“* (Gregors Bild: neue Mail ohne Empfänger, Betreff und Text, nur der Absender). Die Bedingung aus Entscheidung 12 ist damit **nicht** erfüllt: ein aus IMAP neu geladener Entwurf lässt sich weder nach `Out` ziehen noch per *Send Again* verschicken. Das Original liegt weiter im IMAP-Ordner. |

## Testpaket 7.2.0.123 — abgeschlossen am 26.10.2026

**Starten mit `Eudora starten.cmd`** im neuen Verzeichnis — **einzige Ausnahme ist
Teil 0 A**, dort wird `Eudora.exe` doppelgeklickt. In der
Titelzeile muss **7.2.0.123** und **Paket 1.0.123** stehen — sonst läuft
ein anderes Paket.

**Wo:** Jeder Schritt sagt, in welchem Postfach. *Lokal* heißt die Postfächer
oben in der Liste (`In`, `Out`, `Trash`); *IMAP* heißt die Ordner unter
deinem GMX-Konto.

**Was du mir zurückgibst:** je Zeile *ja* oder *nein* (bei *nein* ein Satz,
was stattdessen kam). Ich trage es unten in die
[Ergebnistabelle](#ergebnis-7-2-0-123) und in die Buchführung ein; das
`eudora.log` lese ich danach selbst (wie vereinbart nur lesen).

### Teil 0 — Reihenfolge und Vorbereitung (bitte genau in dieser Reihenfolge)

**A. Zuerst M1 — bevor das neue Paket irgendwie anders gestartet wurde.** Der
Starttest braucht eine *fremde* Installation, und das ist dein 1.0.122. Wird
das neue Paket vorher über `Eudora starten.cmd` gestartet, merkt sich Eudora
das neue Verzeichnis, und die Rückfrage aus M1 kommt zu Recht nicht mehr.

1. Dein **1.0.122** einmal mit seinem `Eudora starten.cmd` starten und mit
   *File → Exit* beenden. Danach steht es als zuletzt benutzte Installation in
   der Registry.
2. Im Explorer das **Änderungsdatum** von
   `%USERPROFILE%\Eudora72-1.0.122-release\Mailverzeichnis\Eudora.ini` notieren.
3. Im neuen Verzeichnis `%USERPROFILE%\Eudora72-1.0.123-release` die
   **`Eudora.exe` doppelklicken** und [M1](#m1-e132) Schritt 1 bis 4 fahren.
   Für Schritt 3 und 4 („fremde `Eudora.ini` unverändert“): das Änderungsdatum
   aus 2. muss gleich bleiben.
4. Nach Schritt 4 läuft Eudora mit einem eigenen, leeren Mailverzeichnis und
   öffnet deshalb den Assistenten für ein neues Konto: mit *Abbrechen*
   schließen, dann *File → Exit*.

**B. Deine Daten in das neue Paket.** Der Inhalt von
`%USERPROFILE%\Eudora72-1.0.122-release\Mailverzeichnis` in
`%USERPROFILE%\Eudora72-1.0.123-release\Mailverzeichnis` kopieren
(überschreiben). **Zwei Ausnahmen, beide nicht mitkopieren:** `eudora.log` —
sonst ist das Protokoll aus M1 Schritt 4 überschrieben, und das alte enthält
selbst `E-132`-Zeilen, die wie ein Nachweis aussehen; und, falls vorhanden,
`rootcerts.p7b` — sonst prüft K3 die alte Zertifikatsliste statt der neuen
([E-148](BEFUNDE.md#e-148)).

**C. Ab jetzt nur noch mit `Eudora starten.cmd`** im neuen Verzeichnis, dann
Teil 1 und Teil 2 in beliebiger Reihenfolge.

### <a id="teil-1-kriterien"></a>Teil 1 — die neun Kriterien aus ZIEL.md, kurz

| Nr. | Kriterium | Was zu tun ist | Was herauskommen muss |
|---|---|---|---|
| K0/K1 | startet, Hauptfenster | `Eudora starten.cmd` doppelklicken | Hauptfenster, Titelzeile mit 7.2.0.123 / Paket 1.0.123 |
| K2 | Darstellung | ein paar Nachrichten in `In` (lokal) öffnen, darunter eine HTML-Mail mit Bildern | richtig dargestellt, **keine** Meldung *„Encountered an improper argument"* |
| K3 | Abruf | bei GMX und bei freenet Mail abrufen | Abruf geht, **kein** Zertifikatsfehler (das prüft zugleich die neue Zertifikatsliste, [E-148](BEFUNDE.md#e-148)) |
| K4 | keine Abstürze | während des ganzen Tests | Eudora bleibt stehen |
| K5 | schreiben und senden | eine Mail an dich selbst schreiben und senden | kommt an |
| K6 | weiterleiten | die angekommene Mail weiterleiten | geht |
| K7 | beenden | *File → Exit* | Eudora schließt sauber |
| K8 | offene Fenster | zwei Postfächer öffnen, Menü *Window* | beide stehen dort und lassen sich wählen |

### Teil 2 — was neu ist und nur du am Programm prüfen kannst

| Nr. | Befund | Wo | Was zu tun ist | Was herauskommen muss |
|---|---|---|---|---|
| N1 | [E-137](BEFUNDE.md#e-137) Strg+W | lokal, `In` offen | mit **Strg+L** das Adressbuch öffnen, **angedockt**, hineinklicken, dann **Strg+W** | nur das Adressbuch verschwindet, Eudora bleibt offen; ein zweites Strg+W schließt `In` |
| N1b | [E-137](BEFUNDE.md#e-137), *File → Close* | lokal, `In` offen | Adressbuch mit Strg+L öffnen (angedockt), hineinklicken, dann *File → Close* | wie N1: nur das Adressbuch verschwindet (so am 25.10.2026 entschieden, *„a) ist ok.“*) |
| N2 | [E-137](BEFUNDE.md#e-137), schwebend | wie N1 | das Adressbuch aus dem Rahmen ziehen (schwebend), hineinklicken, **Strg+W** | nur das Adressbuch verschwindet |
| N3 | [E-142](BEFUNDE.md#e-142) Hinweis | lokal `Out` und **IMAP** `Gelöscht` (der Papierkorb unter deinem GMX-Konto, nicht das lokale `Trash`) | einen Entwurf anlegen (*Message → New Message*, an dich selbst, Betreff `N3`, *File → Save*, Fenster schließen — er liegt in `Out`), in den IMAP-Ordner `Gelöscht` ziehen, dann von dort **zurück** nach `Out` ziehen | eine Rückfrage *„Moving or copying a draft from an IMAP mailbox to Out may give an empty message …“*. **No** drücken: nichts passiert, keine weitere Meldung. **Nicht Yes** — dann entsteht in `Out` die bekannte leere Nachricht. Danach den Entwurf in `Gelöscht` löschen |
| N4 | [E-77](BEFUNDE.md#e-77) Umlaute | IMAP | die Ordnerliste unter dem GMX-Konto ansehen | *Entwürfe*, *Gelöscht* mit Umlauten, nicht `Entw&APw-rfe` |
| N5 | [E-77](BEFUNDE.md#e-77)/[E-146](BEFUNDE.md#e-146) Umbenennen | IMAP | einen Testordner `Test-ä` anlegen, in `Test-ö` umbenennen, öffnen; im GMX-Webmailer nachsehen; dann in Eudora löschen | heißt in Eudora und im Webmailer `Test-ö`, lässt sich öffnen, keine Fehlermeldung |
| N6 | [E-113](BEFUNDE.md#e-113) breite Bilder | lokal | auf eine Nachricht mit einem sehr breiten Bild antworten | das Bild passt im Antwortfenster in die Breite, unverzerrt |
| N7 | [E-119](BEFUNDE.md#e-119) Bilder im HTML | lokal | falls du eine Mail hast, deren Bilder direkt im HTML stecken (manche Newsletter): antworten | Bild statt grauem Kasten. Hast du keine, schreib *keine Mail dafür* — der Prüfstand hat es gemessen |

### Teil 3 — die Handfälle aus Teil M

| Nr. | Fall | Was zu tun ist |
|---|---|---|
| M1 | [E-132](BEFUNDE.md#e-132), Schritt 1–4 | **schon in Teil 0 A erledigt** — dort steht die Vorbereitung; nur Schritt 1 bis 4 (Schritt 5 geht nicht, entschieden am 25.10.2026) |
| M3 | [E-125](BEFUNDE.md#e-125) | wie in [M3](#m3-e125) beschrieben |

### <a id="ergebnis-7-2-0-123"></a>Ergebnis am Testpaket 7.2.0.123 — je Kriterium

*Ausgefüllt am 26.10.2026 nach deiner Rückmeldung. Ohne diese Tabelle gäbe es kein
Release 7.2.1 (ZIEL.md: „Ein Release ohne dokumentierte Ergebnisse gibt es
nicht").*

| Nr. | Ergebnis (Gregor) | Datum | Bemerkung |
|---|---|---|---|
| K0/K1 | **ja** | 26.10.2026 | Titelzeile *„Eudora 7.2.0.123 / Paket 1.0.123+82372232 2026-10-26 08:50 - Eudora72-1.0.123-release“* (Gregors Bild) |
| K2 | **ja** | 26.10.2026 | Gregor: *„keine meldung“*; im `eudora.log` keine Zeile `Ausnahme …`, daneben Marken derselben Klasse (`E-137 Strg-W`, `rootcerts.p7b geladen aus:`) — die leere Spur zählt also |
| K3 | **ja**, mit Bemerkung | 26.10.2026 | GMX über IMAP sofort; freenet über POP: der erste Versuch zu `194.97.208.37:995` hing über eine Minute ohne jede Protokollzeile, bis Gregor ihn stoppte; der zweite über `194.97.208.36:995` kam in 19 s durch. Kein Zertifikatsfehler. Ursache des Hängens nicht gemessen |
| K4 | **nein** | 26.10.2026 | Windows verzeichnete um 10:05 einen Absturz von `Eudora72-1.0.123-release\Eudora.exe` in `ucrtbased.dll` (von Gregor nicht bemerkt); Ursache Debug-Fassungen im Paket ([E-156](BEFUNDE.md#e-156)), behoben für 7.2.0.124 |
| K5 | **ja**, mit Befund | 26.10.2026 | Gregor: *„k5: PASSED, am ende der mail steht aber: </x-html>“* — betrifft die weitergeleitete Mail, nicht diese: siehe K6 und [E-158](BEFUNDE.md#e-158) |
| K6 | **nein** | 26.10.2026 | die weitergeleitete Mail endet mit sichtbarem `</x-html>` (Gregors Bild); Ursache [E-158](BEFUNDE.md#e-158), behoben für 7.2.0.124 |
| K7 | **ja** | 26.10.2026 | Gregor: *„läßt sich beenden“*; Protokoll endet mit `Logging shutdown` |
| K8 | **ja** | 26.10.2026 | Gregor: *„K8: PASSED“* |
| N1 | **ja**, mit Bemerkung | 26.10.2026 | Gregor: *„e-137 PASSED“*; Protokoll dreimal `E-137 Strg-W`. Einmal griff Strg+W im schwebenden (abgedockten) Filterfenster nicht (keine E-137-Zeile), von Gregor nachgestellt: Mail auswählen, dann ins schwebende Filterfenster klicken, Strg+W schließt das Mailfenster — der zweite Teil von [E-137](BEFUNDE.md#e-137); die Behebung ist in 7.2.0.124 eingebaut, am Programm noch nicht gemessen (Kurztest T1) |
| N1b | **ja** | 26.10.2026 | Gregor: *„e-137 PASSED“* |
| N2 | **ja** | 26.10.2026 | Gregor: *„e-137 PASSED“* |
| N3 | **ja** | 26.10.2026 | Rückfrage mit dem neuen Text aus dem IMAP-Ordner *Gelöscht* (Gregors Bild), *No* gedrückt; Protokoll `E-142 Hinweis Entwurf aus IMAP nach Out: quelle=Gelöscht (<Dominant>) antwort=nein`, danach kein *„No messages were transferred!“*. Vorgewählt ist *Yes* |
| N4 | **ja** | 26.10.2026 | *Entwürfe* und *Gelöscht* mit Umlauten (Gregors Bild); Protokoll `E-77 Ordnername: server="Entw&APw-rfe"` |
| N5 | **ja** | 26.10.2026 | Gregor: *„E-146: PASSED“*, *„E-77 PASSED“*; zweiter Durchlauf mit `Temp1_öüß_20261026_1052` (anlegen, Mail hinein und heraus, löschen) im Protokoll ohne Fehler. Einmal meldete ein älterer Ordner `Temp2_ÖÄÜß_b` beim Abgleich *„unknown folder“* — nicht nachgestellt |
| N6 | **ja** | 26.10.2026 | Gregor: *„E-113 passed“*; Protokoll: `E-113 Deckel: seite=477 vorher=600x80 nachher=477x64` und vier weitere, Seitenverhältnis erhalten |
| N7 | **nein** | 26.10.2026 | beim Antworten erschien ein großes `data:`-Bild als grüne Fläche mit Streifen (Gregors Bild); Ursache gefunden ([E-119](BEFUNDE.md#e-119) zweiter Teil, 16-Bit-Zähler), behoben für 7.2.0.124 |
| M1 | **ja** | 26.10.2026 | Schritt 1 Rückfrage (Bild), 2 *No* vorgewählt (Bild), 3 *Cancel*: die genannte fremde `Eudora.ini` (`C:\Temp\E67`, siehe Bemerkung unten) unverändert seit 08:57:34, Gregors 1.0.122 ebenfalls; 4 Protokoll `E-132 Startverzeichnis: gefunden="…Eudora72-1.0.122-release\Mailverzeichnis" … fremd=1` und `eigenes gewaehlt="…Eudora72-1.0.123-release\Mailverzeichnis"` |
| M3 | **ja** | 26.10.2026 | Hinweis erschien (Gregors Bild), kein *„No messages were transferred!“*, Protokoll `E-125 Xfer nach Out abgelehnt: quelle=In ziel=Out kopie=0 einzeln=0`; Schritt 4 (Entwurf über das lokale `Trash` zurück nach `Out`) laut Gregor *„sollte passen“*, im Protokoll ab 11:15 keine `E-125`-Zeile |
| Protokoll | — | | von mir gelesen: aus M1 die Zeilen `E-132 Startverzeichnis: … fremd=1` und `E-132 Startverzeichnis: eigenes gewaehlt=…`; **keine** Zeile `Ausnahme in Fensterbotschaft` oder `Ausnahme ausserhalb einer Fensterbotschaft`; dafür `rootcerts.p7b geladen aus: %USERPROFILE%\Eudora72-1.0.123-release\rootcerts.p7b (vorhanden)` (das **Programm**verzeichnis), `E-137 Strg-W` aus N1/N1b/N2 und `E-142 Hinweis … antwort=nein` aus N3 |

**Beim Test gefunden (26.10.2026):** Die erste M1-Rückfrage nannte `C:\Temp\E67\Mailverzeichnis`, einen meiner Prüfstände. Jeder Eudora-Start schreibt `HKCU\Software\Qualcomm\Eudora\CommandLine\Current`, auch die Starts des Prüfstands auf Gregors Rechner; mein letzter Start um 08:57 hatte den Eintrag auf `C:\Temp\E67` gesetzt. Seit 7.2.0.114 fragt Eudora vorher; Hermes 7.1 oder ein Eudora vor 7.2.0.114 würde per Doppelklick still in diesem Prüfstand arbeiten. Der Prüfstand muss den Eintrag sichern und zurückschreiben ([E-157](BEFUNDE.md#e-157), seit 26.10.2026 im Prüfstand behoben).

**Die Abschnitte direkt hierunter sind Nachschlagewerk, kein Auftrag.**
[C10](#c10) (die Auswahlbox) und [C9](#c9) (das Adressbuch) hast du am
21.10.2026 bestätigt. [C8](#c8) ist derselbe Starttest wie [M1](#m1-e132)
und wird dort geführt.

### <a id="c10"></a>Die Auswahlbox im `To:`-Feld — bleibt sie gleich groß?

**Worum es geht.** Du hast es am 21.10.2026 an 1.0.119 gemeldet, während du dein
Ziel für diesen Weg beschrieben hast: *„das Fenster wird bei jeder Änderung
(z.B. nächster Eintrag) kleiner!"* Die Box verlor bei jedem Cursor-Schritt
16 Pixel in Höhe und Breite und war nach fünf Schritten nicht mehr zu sehen
(gemessen: `100 × 62`, `84 × 46`, `68 × 30`, `52 × 14`, `36 × 14`, `20 × 14`).
Behoben in 7.2.0.120, siehe [E-135](BEFUNDE.md#e-135).

**Vorbereitung** — die Box erscheint nur, wenn mehrere Kurznamen **mit
demselben Anfang** im Adressbuch stehen. Über *Tools → Address Book* und
**New** drei Stück anlegen, zum Beispiel `hans`, `hanna`, `hannes` (oder in
`NNdbase.txt` nachsehen, ob du schon welche hast).

**Was zu tun ist** — eine Minute, kein Netz nötig:

1. Eine neue Nachricht öffnen (*Message → New Message*).
2. Im Feld *To:* die ersten zwei Buchstaben tippen, also `ha`. Die Auswahlbox
   klappt auf.
3. Mit **Cursor runter** fünfmal durch die Liste gehen, Schritt für Schritt.

**Was passieren soll.** Die Box behält bei jedem Schritt **dieselbe Größe** —
gemessen konstant `108 × 70` Bildpunkte über sechs Schritte. Sie darf nicht
schrumpfen, und nach fünf Schritten muss noch alles lesbar sein.

**Dein eigentliches Ziel, bitte mitprüfen** — du hast es so beschrieben:
*„dann mit tab wird der eintrag übernommen, die mail adresse erscheint im To:
feld."* Also: den gewünschten Namen ansteuern, **Tab** drücken, und im Feld
*To:* muss die Mailadresse stehen.

**Was ich NICHT gemessen habe:** ob sich ein Hermes 7.1 ebenso verhielt — der
Quelltext dieser Datei ist seit dem ersten Commit unverändert, aber das belegt
nichts über das Verhalten. Und: `InitList` rechnet die Position ohne
`ScreenToClient` um, die beiden anderen Stellen mit. Ob das ein zweiter Fehler
ist, steht offen. Wenn die Box an der **falschen Stelle** steht statt unter dem
Feld, bitte melden — das wäre dieser zweite Fall.

### <a id="c9"></a>Das Adressbuch — kommt ein neuer Kurzname an?

**Worum es geht.** Du hast es am 21.10.2026 gemeldet: *„adressbuch übernimmt
nichts."* Im Formular stand `hans`, im Baum weiter `Untitled`. Und dazu
*„es war 1x nicht richtig, 1x richtig gespeichert, jetzt wieder falsch."*
Behoben in 7.2.0.119, siehe [E-134](BEFUNDE.md#e-134).

**Was zu tun ist** — eine Minute:

1. *Tools → Address Book* öffnen.
2. Auf **New** klicken. Im Baum erscheint ein Eintrag `Untitled`, **und er ist
   jetzt ausgewählt** (vorher war das Adressbuch selbst ausgewählt).
3. Oben im Feld *Nickname* den Text ersetzen durch `hans`.
4. Irgendwo anders hinklicken, damit das Feld den Fokus verliert.

**Was passieren soll.** Der Baum zeigt **`hans`**, nicht mehr `Untitled`.

**Und die Gegenprobe, die den Fehler erst sichtbar gemacht hat:** Eudora
beenden, dann in deinem Mailverzeichnis die Datei `NNdbase.txt` öffnen. Dort
muss `alias hans` stehen. An 1.0.118 stand dort dreimal `alias Untitled`.

**Bitte auch das probieren**, denn hier habe ich nur den einen Weg gemessen:
einen **vorhandenen** Eintrag anklicken und umbenennen — das ging vorher schon
und darf nicht kaputtgegangen sein. Und einen Namen eingeben, den es **schon
gibt**: dann soll die bekannte Meldung kommen und der alte Name stehenbleiben.

**Was ich NICHT gemessen habe:** ob `Untitled` auch dann angenommen wird, wenn
du den Namen über *Einfügen* aus der Zwischenablage setzt statt ihn zu tippen.
Der Weg geht durch dieselbe Stelle, aber gemessen ist er nicht.

### <a id="c8"></a>Der Starttest — nimmt sich Eudora ein fremdes Mailverzeichnis?

**Worum es geht.** Startest du `Eudora.exe` **direkt** (Doppelklick) statt über
`Eudora starten.cmd`, sucht Eudora sich das Mailverzeichnis selbst — und findet
über die Registry das Verzeichnis, mit dem **zuletzt irgendeine** Eudora
gestartet wurde. Bisher nahm es das wortlos und schrieb hinein. Genau das hat
der Melder aus [Issue #102](https://github.com/HansWurst81675/Eudora7.2/issues/102)
erlebt; danach startete seine Hermes 7.1 nicht mehr
([E-131](BEFUNDE.md#e-131)). Ab 1.0.114 **fragt** Eudora vorher — seit **1.0.115** nur noch dann, wenn das Verzeichnis wirklich fremd ist (in 1.0.114 kam die Frage bei **jedem** Start, auch über das eigene Verzeichnis; Gregor hat das am 21.10.2026 gemeldet), seit **1.0.116** auf **allen** Startwegen und mit gemerkter Antwort, und seit **1.0.117** auch dann, wenn im fremden Ordner **keine** `Eudora.ini` liegt — der Fall einer kopierten Sicherung.

**Vorbereitung.** Testverzeichnis `%USERPROFILE%\Eudora72-1.0.117-release`, am 21.10.2026 bereitgestellt. *(Bis zum 21.10.2026 stand hier `Eudora72-1.0.115-release` mit dem Zusatz „das Paket ist noch nicht geschnürt" — 1.0.115, 1.0.116 und 1.0.117 liegen alle drei bei dir, [LEKTOR-46](../Befunde/LEKTOR-46.md#l-46.5).)*
Dein bisheriges `Eudora72-1.0.113-release` **stehen lassen** — es ist in diesem
Test die „fremde Installation". Notier dir vorher Datum und Uhrzeit von
`Eudora72-1.0.113-release\Mailverzeichnis\Eudora.ini`; daran siehst du am Ende,
ob etwas hineingeschrieben wurde.

**Schritt 1 — ein Mal mit 1.0.113 starten und beenden.** Ganz normal über
`Eudora starten.cmd`. Damit zeigt die Registry auf dessen Mailverzeichnis;
nur so ist es nachher das „fremde".

**Schritt 2 — in 1.0.117 die `Eudora.exe` doppelklicken.** **Nicht**
`Eudora starten.cmd`.

*So ist es richtig:* es kommt ein Fenster **Eudora 7.2** mit der Meldung
*„Eudora found an existing mail folder that belongs to another installation"*
und dem Pfad deines 1.0.113-Verzeichnisses, dazu drei Schaltflächen:

| Taste | was passiert |
|---|---|
| **Yes** | das fremde Verzeichnis wird benutzt — **und beschrieben** |
| **No** | Eudora legt sich ein eigenes `Mailverzeichnis` neben dem Programm an (**Vorgabe**, so dass ein unbedachtes Enter nichts beschädigt) |
| **Cancel** | Eudora beendet sich, ohne irgendetwas anzufassen |

**Bitte „No" drücken.**

*Danach prüfen:* Eudora läuft mit einem leeren eigenen Postfach, und
`Eudora72-1.0.113-release\Mailverzeichnis\Eudora.ini` hat **noch denselben
Zeitstempel wie vorher**.

*Wenn gar kein Fenster kommt und Eudora einfach startet, bitte melden* — dann
greift die Rückfrage nicht. In dem Fall hilft die Zeile aus dem Protokoll:

```
grep "E-132" "%USERPROFILE%\Eudora72-1.0.117-release\Mailverzeichnis\eudora.log"
```

Dort muss `E-132 Startverzeichnis: … fremd=1` stehen. Steht da `fremd=0`,
hat Eudora das Verzeichnis als sein eigenes angesehen — auch das bitte melden,
mit der ganzen Zeile.

*Voraussetzung:* keine. Geht offline, dauert zwei Minuten.

**Was dieser Test NICHT prüft:** ob eine daneben installierte **Hermes 7.1**
danach wieder startet. Dafür fehlt uns Hermes; der Melder aus Issue #102 ist
ausdrücklich darum gebeten worden.

**Bei uns schon gemessen** (20.10.2026, Prüfstand, nicht bei dir): *No* →
eigenes Verzeichnis, fremde `Eudora.ini` unverändert. *Yes* → fremdes
Verzeichnis, dessen `Eudora.ini` ändert sich nach fünfzehn Sekunden. *Cancel* →
Programm endet, nichts angefasst.

### <a id="c7"></a>C7 · Paket 1.0.112 — was am 20.10.2026 schon bestätigt wurde

Testverzeichnis `%USERPROFILE%\Eudora72-1.0.112-release`, starten mit
`Eudora starten.cmd`. Das Mailverzeichnis im Paket ist **leer** — deine
Postfächer liegen in `%USERPROFILE%\Eudora72-Postfaecher-gesichert` und
müssen bei **geschlossenem** Eudora hineinkopiert werden.
Unter *Help → About Eudora* muss **7.2.0.112** stehen.

**Schritt 1 — eine Nachricht als Datei speichern.** **Erledigt:** am 20.10.2026 an 1.0.110 von dir bestätigt (*„habe die .txt nach .html umbenannt und im chrome geöffnet. wird korrekt dargestellt."*).
Eine empfangene HTML-Nachricht mit Umlauten und `€` über *File → Save As*
sichern, die Datei danach in Thunderbird oder im Browser öffnen.
*So ist es richtig:* die Zeichen stimmen. Hat die Nachricht einen **Anhang**,
ist der in der gespeicherten Datei noch ein Anhang.
*Wenn stattdessen ein Block aus `--grenze`, Kopfzeilen und wirrem Text
dasteht, bitte melden:* dann ist der Anhang aus der Datei nicht mehr zu holen.
*Voraussetzung:* keine. Geht offline.

**Wichtig zur Endung.** Eudora bietet im Dialog nur `.txt` an und hängt `.txt`
an, **auch wenn der Inhalt HTML ist** — der Dateityp ändert kein einziges Byte
(gemessen, siehe [E-101](BEFUNDE.md#e-101): `.eml` und `.txt` sind
byte-identisch). Zum Prüfen die Datei also in `.html` umbenennen und im Browser
öffnen, oder in `.eml` umbenennen und in Thunderbird. Dass der Anwender darauf
keinen Hinweis bekommt, ist als [E-128](BEFUNDE.md#e-128) aufgenommen —
**kein neuer Fehler, nicht noch einmal melden.**

**Schritt 2 — Beenden, während noch etwas hochgeladen wird.** **Erledigt:** am 20.10.2026 an **1.0.111** auf beiden Wegen von dir bestätigt (2a: 6015 ms, 2b: 4015 ms, Warteschlange danach leer).
**Voraussetzung: der IMAP-Server muss erreichbar sein.** Ist er es nicht,
entsteht aus dem Verschieben nie ein Hochladen, und Eudora schließt sofort —
das ist **richtig so** und kein Fehler (*offline kein Warten*, seit
7.2.0.103). Am 20.10.2026 hat ein Testlauf gegen einen nicht auflösbaren
`imap.gmx.net` genau das gezeigt; im Protokoll stand `uebertragungen=0`.

**Zweimal durchführen — die Herkunft der Nachrichten macht den Unterschied:**

**2a — aus einem lokalen Postfach.** Mehrere Nachrichten aus `In` in einen
IMAP-Ordner verschieben und **sofort** *File → Exit*.

**2b — innerhalb des IMAP-Kontos.** Mehrere Nachrichten aus `Inbox
(<Dominant>)` in einen anderen IMAP-Ordner verschieben und **sofort**
*File → Exit*. Dieser Weg lief bis 7.2.0.110 an der Wache **vorbei**: gezählt
wurden nur Übertragungen aus einem **lokalen** Postfach. Gregors Lauf vom
20.10.2026 zeigte `eintraege=1` bei `uebertragungen=0` — ein Eintrag in der
Warteschlange, gezählt als null. Behoben in 7.2.0.113.

*So ist es richtig (beide Male):* das Fenster verschwindet **nicht**, solange die
Übertragung läuft. Dauert es länger als fünf Minuten, steht
*„Quit cancelled: …"* in der Statuszeile und Eudora bleibt offen.
Danach **noch einmal** *File → Exit*: es wartet wieder.
*Wenn das Fenster verschwindet, der Prozess aber weiterläuft, bitte melden.*
*Was sonst passieren kann:* eine halb übertragene Nachricht verliert ihre
eingebetteten Bilder.

### Nicht von Gregor zu testen: die Meldungsflut beim Filtern

[E-69](BEFUNDE.md#e-69) stand bis zum 20.10.2026 als Schritt 1 in diesem Plan,
mit der Anweisung *„ein IMAP-Postfach filtern, während der Server nicht
erreichbar ist"*. **Die Anweisung ist falsch.** Scheitert schon der
Verbindungsaufbau, zeigt Eudora **einen** Dialog (*„The IMAP command has
failed … host not found (11001)"*) und kommt nie bis zu den einzelnen
Nachrichten — [E-69](BEFUNDE.md#e-69) greift aber erst dort. Gemessen am
20.10.2026 an Gregors Lauf: **null** [`E-69`](BEFUNDE.md#e-69)-Spurmarken im Protokoll, *Task
Errors* leer. Er hat zweimal richtig gemessen und zweimal nichts gefunden,
weil der Handgriff nicht zum Befund passte.

Der nachgestellte Weg ist ein anderer: `In` öffnen, alles auswählen, `In.mbx`
von außen sperren (wie ein Virenscanner) und *Special → Filter Messages* —
`tools/messen-e69.ps1`, so am 17.10.2026 an 7.2.0.106 gemessen.
**Das stelle ich am Prüfstand selbst nach, bevor es wieder in diese Liste
kommt** ([erst-nachstellen-dann-ausliefern](../Arbeitsweise/erst-nachstellen-dann-ausliefern.md)).
Dasselbe gilt für die Gegenprobe zu [R1](../Befunde/PRUEFER-38.md), die ohne
einen ersten Filterlauf gar nichts aussagt.
### Was bekannt ist — bitte nicht als neuen Fehler melden

Steht an **einer** Stelle: in der [README unter „Bekannte Fehler“](../README.md#bekannte-fehler).
Bis zum 26.10.2026 stand hier eine eigene Liste; sie nannte drei Fehler als
bekannt, die im Testpaket 7.2.0.123 behoben sind (LEKTOR-70, L-70.1).

### Wie dein Urteil zählt

Mit der **Paketnummer** — der des Pakets, das du wirklich gestartet hast:
*„Starttest an `<Paketnummer>` in Ordnung"* oder *„Starttest an
`<Paketnummer>` gescheitert, es kam keine Rückfrage"*. Ohne die Nummer
ist das Urteil wertlos — einmal stand „behoben“ einen Tag lang da, während
das ausgelieferte Paket den Fehler noch hatte.

Eigene Tests dieser Fassung: siehe [Releases/PRUEFBERICHT.md](../Releases/PRUEFBERICHT.md) — dort je Test mit Bau und Zeit; die Zahl steht nur dort. Die Zahl stand hier bis zum 25.10.2026 von Hand und war vier Mal veraltet ([L-51.16](../Befunde/LEKTOR-51.md)); sie gehört aus `tools/pruefbericht.pl` erzeugt, nicht von Hand gepflegt.

---

## Buchführung — was wann an welchem Paket bestätigt wurde

**Stand 23.10.2026: an 1.0.122 [E-125](BEFUNDE.md#e-125) bestätigt** (Ablehnung; die Gegenprobe am Prüfstand, [Testbericht](TESTBERICHT-E125.md)). [C8](#c8) wird als [M1](#m1-e132) geführt. **Stand 21.10.2026, nachmittags. [C9](#c9) ist durch: Gregor hat 1.0.119 getestet und [E-134](BEFUNDE.md#e-134) bestätigt** (*„ja, e-134 eintragen"*) — sein Bildschirmfoto zeigt drei Kurznamen mit Adressen im Baum. **[C10](#c10) ist ebenfalls durch: Gregor hat 1.0.120 getestet und [E-135](BEFUNDE.md#e-135) bestätigt** (*„beim cursor up/down bleibt die größe der box gleich. klasse!"*) — die Vervollständigungsbox im `To:`-Feld behält ihre Größe. **Offen zu testen bleibt [C8](#c8)** (der Starttest). Das Paket 1.0.119 liegt seit dem 21.10.2026 um 13:07 in `%USERPROFILE%\Eudora72-1.0.119-release`; diese Zeile unverändert. Geschnürt und bei Gregor stehen 1.0.115 bis 1.0.118 (1.0.116 ist von ihm getestet, 1.0.117 und 1.0.118 nicht); 1.0.114 war bei ihm und ist an seinem eigenen Fund gescheitert. Veröffentlicht ist 1.0.120 als `v1.0.120` (21.10.2026, 19:07:37 UTC) — es trägt 1.0.118, 1.0.119 und 1.0.120; davor 1.0.117 als `v1.0.117` (07:56:56 UTC); an 1.0.117 selbst hat Gregor nichts am laufenden Programm gemessen, davor an 1.0.113 ebenfalls nichts. Davor Paket 1.0.112** (veröffentlicht als `v1.0.112`; an **1.0.110** bestätigt: eine gespeicherte Nachricht wird in Chrome richtig dargestellt — an **1.0.111** bestätigt: der Beenden-Weg auf beiden Wegen, 6015 ms aus dem lokalen Postfach und 4015 ms innerhalb des IMAP-Kontos — an **1.0.112** selbst ist **nichts am laufenden Programm gemessen**, es nimmt nur den Hochladezähler aus [PRÜFER-39](../Befunde/PRUEFER-39.md) N1 zurück). Davor: (Teil A, C1, C2, [E-83](BEFUNDE.md#e-83), [E-85](BEFUNDE.md#e-85), [E-93](BEFUNDE.md#e-93) erledigt; [E-101](BEFUNDE.md#e-101) durchgefallen; [E-95](BEFUNDE.md#e-95)/[E-96](BEFUNDE.md#e-96) am 14.10. an 1.0.87 bestätigt; [C4](#c4) erledigt: [E-112](BEFUNDE.md#e-112), [E-103](BEFUNDE.md#e-103), [E-115](BEFUNDE.md#e-115) an 1.0.86, [E-117](BEFUNDE.md#e-117) an 1.0.87 bestätigt); 1.0.85 bis 1.0.87 liegen bei Gregor, 1.0.87 ist als `v1.0.87` veröffentlicht; getestet wurde an 1.0.84, 1.0.86 und 1.0.87; **Paket 1.0.111 ([E-69](BEFUNDE.md#e-69) Meldungsflut und die Prüfpunkte am Beenden-Weg zu [E-123](BEFUNDE.md#e-123); Prüfschritte in [C6](#c6); dazu [E-101](BEFUNDE.md#e-101) dritter Teil — F1, F3 und F4 aus [PRÜFER-37](../Befunde/PRUEFER-37.md) behoben, die Regression gegenüber 1.0.106 ist weg) — 1.0.107, 1.0.108 und 1.0.109 wurden übersetzt, aber NIE GESCHNÜRT, ihr Inhalt steckt in 1.0.110;** davor **Paket 1.0.106 ([E-69](BEFUNDE.md#e-69) und [E-123](BEFUNDE.md#e-123)) bei Gregor, nicht getestet;** davor Paket 1.0.104 ([E-123](BEFUNDE.md#e-123) Beenden wartet), **ersetzt durch 1.0.106, nie getestet;** davor **Paket 1.0.101 (gesendete Post nach IMAP, von Gregor bestätigt, veröffentlicht als `v1.0.101`);** davor **Paket 1.0.100 ([PRÜFER-31](../Befunde/PRUEFER-31.md) F1: zwei gesendete Mails auf einmal nach IMAP) von Gregor am 16.10.2026 getestet (eine gesendete und zwei Mails aus `In` hochgeladen, sauber beendet; zwei gesendete auf einmal nicht geprüft), kein Release wegen [PRÜFER-32](../Befunde/PRUEFER-32.md);** davor **Paket 1.0.99 (Neubau von 1.0.98, [E-124](BEFUNDE.md#e-124); [E-121](BEFUNDE.md#e-121) gesendete Post wieder hochgeladen und nur noch die verschobene Nachricht entfernt, [E-83](BEFUNDE.md#e-83) zweite Ursache) von Gregor am 16.10.2026 bestätigt; 1.0.97 und 1.0.98 nicht testen;** Paket 1.0.96 ([E-121](BEFUNDE.md#e-121) Kollision Kennung/Server-UID, an 1.0.95 gefunden) an 1.0.96 bestätigt; [E-118](BEFUNDE.md#e-118) Teil 1 an 1.0.89, Teil 2 an 1.0.90 bestätigt; offen: [C5](#c5) zum Testverzeichnis 1.0.89 ([E-105](BEFUNDE.md#e-105))**

Was hier steht, ist aus dem Baum gemessen, nicht erinnert: die Maskenbits aus
`QCUtils/public/inc/debug.h`, die vorhandenen Spurmarken aus den Quelltexten
(`git ls-files … | grep '"E-nn'`), die Urteilszeilen aus `BEFUNDE.md`.

**Wichtig vorweg:** für **[E-49](BEFUNDE.md#e-49) bis [E-63](BEFUNDE.md#e-63)** gibt es **keine** Spurmarken im
Protokoll. Nachgezählt: Marken existieren zu [E-27](BEFUNDE.md#e-27), [E-33](BEFUNDE.md#e-33), [E-34](BEFUNDE.md#e-34), [E-35](BEFUNDE.md#e-35), [E-37](BEFUNDE.md#e-37),
[E-40](BEFUNDE.md#e-40) bis [E-46](BEFUNDE.md#e-46), [E-64](BEFUNDE.md#e-64), [E-66](BEFUNDE.md#e-66), [E-68](BEFUNDE.md#e-68) bis [E-70](BEFUNDE.md#e-70), [E-72](BEFUNDE.md#e-72), [E-73](BEFUNDE.md#e-73), [E-76](BEFUNDE.md#e-76), [E-78](BEFUNDE.md#e-78) bis [E-80](BEFUNDE.md#e-80),
[E-83](BEFUNDE.md#e-83), [E-86](BEFUNDE.md#e-86) bis [E-89](BEFUNDE.md#e-89), [E-95](BEFUNDE.md#e-95), [E-97](BEFUNDE.md#e-97), [E-101](BEFUNDE.md#e-101), [E-103](BEFUNDE.md#e-103), [E-104](BEFUNDE.md#e-104), [E-106](BEFUNDE.md#e-106), [E-110](BEFUNDE.md#e-110) — **zu
keinem der vierzehn**. Teil A ist also reine Augenprüfung. Das Protokoll hilft
nur bei Teil B und C.

---

## 0. Vorbereitung

In die `Eudora.ini` deines Testverzeichnisses, Gruppe **`[Debug]`** —
**nicht** `[Settings]`. Eudora ordnet jeden Schlüssel allein nach seiner
Nummer zu (`rs.cpp:89`, `GetSectionID`); `LogLevel` ist 10802 und liegt damit
zwischen 10800 und 10900.

```ini
[Debug]
LogLevel=124063
```

| Wert | was dazukommt |
|---|---|
| `25759` | die Vorgabe |
| `58527` | **+ 32768** = `DEBUG_MASK_MISC` — **alle `E-nn`-Marken** |
| `124063` | **+ 65536** = `DEBUG_MASK_ATTACH` — die **`ANHANG`**-Marken ([AN-1](BEFUNDE.md#an-1)) |
| `128159` | **+ 4096** = `DEBUG_MASK_PLIST` — der Werbeweg; seit dem 13.10.2026 **nicht mehr nötig** (siehe C2) |

Geschrieben wird nach **`eudora.log`** im Eudora-Verzeichnis. Die Einstellung
wirkt beim **nächsten Start**.

**Welche Eingabeaufforderung.** Alle `grep`-Zeilen unten setzen **Git Bash**
voraus. In `cmd` heißt es `findstr`, in der PowerShell `Select-String`:

| Git Bash | cmd | PowerShell |
|---|---|---|
| `grep ANHANG eudora.log` | `findstr ANHANG eudora.log` | `Select-String ANHANG eudora.log` |
| `grep "E-78\|E-70" eudora.log` | `findstr "E-78 E-70" eudora.log` | `Select-String "E-78\|E-70" eudora.log` |
| `ls attach` | `dir attach` | `Get-ChildItem attach` |

`perl` gibt es nur dort, wo es im Pfad steht — in `cmd` meist nicht, in Git
Bash schon.

**Vorher wegsichern:** `copy eudora.log eudora.log.vorher` — dann ist später
klar, welche Zeilen aus diesem Durchgang stammen.

---

## Teil A — Die vierzehn aus 7.2.0.26 bis 7.2.0.30 (Augenprüfung)

**Alle vierzehn sind seit dem 13.10.2026 von Gregor an 1.0.84 bestätigt** —
die Urteile mit Zitat stehen in `BEFUNDE.md`. Bis dahin standen sie dort als
„von Gregor noch nicht bestätigt"; der Plan bleibt als Anleitung für einen
späteren Rückfalltest stehen.
Acht davon siehst du sofort, sechs merkst du nur, wenn etwas hängt.

### Sichtbar — hier entscheidet dein Auge

| | Befund | Handgriff | richtig ist |
|---|---|---|---|
| ✅ | [**E-49**](BEFUNDE.md#e-49) (A-4) | Maus auf die Kante zwischen linkem Bereich und Nachrichtenliste | Zeiger wird zum **Größenzeiger** |
| ✅ | [**E-49**](BEFUNDE.md#e-49) | nach rechts ziehen | linker Bereich wird **breiter**, Nachrichtenbereich gibt nach |
| ✅ | [**E-49**](BEFUNDE.md#e-49) | weiter als 180 Pixel ziehen | geht — das war deine eigentliche Bitte |
| ✅ | [**E-49**](BEFUNDE.md#e-49) | Eudora beenden und neu starten | die Breite ist **noch da** (landet im `[ToolBar…]`-Abschnitt der `Eudora.ini`) |
| ✅ | [**E-52**](BEFUNDE.md#e-52) | nach dem Verbreitern noch einmal am Balken ziehen | Balken ist **weiter greifbar**, Karten stehen **nicht doppelt** |
| ✅ | [**E-54**](BEFUNDE.md#e-54) | beim Ziehen **nach rechts** hinsehen | der **Ziehrahmen ist sichtbar** — man zieht nicht ins Blinde |
| ✅ | [**E-55**](BEFUNDE.md#e-55) | unter die Werkzeugleiste sehen | **kein** acht Pixel hoher leerer Streifen |
| ✅ | [**E-50**](BEFUNDE.md#e-50) (1) | ein Fenster öffnen, in ein anderes wechseln | die Karte des **verlassenen** Fensters ist **nicht mehr eingedrückt** |
| ✅ | [**E-50**](BEFUNDE.md#e-50) (2) | Hauptfenster in der Größe ziehen | der Kartenstreifen wird **richtig** gezeichnet |
| ✅ | [**E-50**](BEFUNDE.md#e-50) (3) | Fenster öffnen und schließen | die Karten sind **nicht weg** |
| ✅ | [**E-53**](BEFUNDE.md#e-53) | ein Fenster schließen | an der Stelle der Karte bleibt **kein Strich** stehen |
| ✅ | [**E-58**](BEFUNDE.md#e-58) | in den **rechten Rand** des Kartenstreifens klicken, wo nichts steht | es öffnet sich **kein Browser** |
| ✅ | [**E-63**](BEFUNDE.md#e-63) | mit der Maus über die **letzte** Registerkarte fahren | ein **Kurzhinweis** erscheint, wie bei den anderen |
| ✅ | [**E-56**](BEFUNDE.md#e-56) | *Show MDI task bar* **abschalten** | der Kartenstreifen **verschwindet** |

### Nicht sichtbar — nur „ist etwas passiert?"

Diese sechs sind PRÜFER-Funde im selben Code. Du kannst sie nicht gezielt
auslösen; sie gelten als durchgelaufen, wenn beim Obigen **nichts** abstürzt
und **nichts** hängenbleibt.

| | Befund | was es war |
|---|---|---|
| ✅ | [**E-57**](BEFUNDE.md#e-57) | `IsTabLabelTruncated` legte bei **jeder Mausbewegung** eine `CPaintDC` an |
| ✅ | [**E-59**](BEFUNDE.md#e-59) | `m_cxTab` wurde **nur in `OnPaint`** gesetzt |
| ✅ | [**E-60**](BEFUNDE.md#e-60) | ein Trennbalken konnte **während des Ziehens gelöscht** werden |
| ✅ | [**E-61**](BEFUNDE.md#e-61) | `Splitter::Track` **verschluckte `WM_QUIT`** |
| ✅ | [**E-62**](BEFUNDE.md#e-62) | **sieben** Nachrichtenschleifen verschluckten `WM_QUIT`, zwei mit Hängegefahr |

**Die Probe auf [E-61](BEFUNDE.md#e-61)/[E-62](BEFUNDE.md#e-62):** nach dem Ziehen **Alt+F4** drücken. Eudora muss
sich beenden. Bleibt es stehen, ist einer der beiden wieder da.

---

## Teil B — Was das Protokoll beisteuern kann

Zu den vierzehn selbst: **nichts**. Aber im selben Bereich liegen Marken, die
den Rahmen belegen:

```
grep "E-78\|E-70\|E-66\|E-76\|E-44\|E-43" eudora.log
```

| Marke | sagt |
|---|---|
| [`E-78`](BEFUNDE.md#e-78) | je Leiste Kennung, Andockseite, Sichtbarkeit und Stil — **vor und nach** `SetDockState` |
| [`E-70`](BEFUNDE.md#e-70) | `gesichert:` und `geladen:` je Leiste mit `cx`/`cy` **vorher und nachher**. Damit ist nachweisbar, ob deine gezogene Breite wirklich in die INI geht und zurückkommt |
| [`E-44`](BEFUNDE.md#e-44) | *„für N Leiste(n) war keine Lage gespeichert"* — erscheint, wenn der `[ToolBar…]`-Abschnitt fehlt |
| [`E-43`](BEFUNDE.md#e-43) | `SaveCustomInfo` mit dem INI-Abschnitt, in den geschrieben wird |
| [`E-66`](BEFUNDE.md#e-66) | Ziehen am Greifrand: Zeigerwechsel, Streifenlage, Bewegung, `Anwenden` mit Maßen |
| [`E-76`](BEFUNDE.md#e-76) | Größenänderung einer schwebenden Leiste mit Maßen vorher/nachher |

**Zahlen statt Augenmaß** für die Breite aus Schritt 3:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\leisten-messen.ps1 -Pfadfilter '%USERPROFILE%\Eudora72-1.0.84-release'
```

Einmal **vor** dem Ziehen, einmal **danach**. Der `-Pfadfilter` ist Pflicht,
sonst misst das Werkzeug auch dein echtes Eudora.

---

## Teil C — Die frischen Behebungen

### C1 · AN-1 — Anhangnamen (`LogLevel=124063`)

```
perl tools\anhang-pruefdaten.pl --pop
```

Konto in `[Settings]`: `POPAccount=pruef@127.0.0.1`, `LoginName=pruef`,
`POPPort=11110`, `SSLReceiveUse=0`, Kennwort beliebig. Abrufen, dann:

```
grep ANHANG eudora.log
dir attach
```

| | muss sein |
|---|---|
| ✅ | **alle sechs** Dateien mit **vollem Namen und `.pdf`** |
| ✅ | im Log je Nachricht eine Zeile `ANHANG Datei: WIRD GESCHRIEBEN ALS` |

**Schon an 7.2.0.84 gemessen, 12.10.2026:** Fälle 00–05 in `C:\Temp\E94-nachher` unverändert heil, alle sechs mit vollem Namen und `.pdf` (CHANGELOG 7.2.0.84). Für dich nur eine Gegenprobe, kein offener Punkt.

### C2 · AN-2 — kein JavaScript mehr in der Anzeige

**Erledigt am 13.10.2026:** von Gregor an 1.0.84 bestätigt. Bis dahin stand
hier, eine **frische** `Eudora.ini` bringe das Werbefenster zurück — das ist
**widerlegt**: dieser Bau startet mit `Mode=2` (Pro, ohne Werbung), und auch
mit `Mode=0` kam an 1.0.84 kein Abruf ([AN-2](BEFUNDE.md#an-2),
[L-27.4](../Befunde/LEKTOR-27.md#l-27.4)). Geprüft wird nur noch der Newsletter.

| | muss sein |
|---|---|
| — | **entfällt** (Gregor 13.10.2026): das Werbefenster kommt in diesem Bau nicht mehr, siehe [AN-2](BEFUNDE.md#an-2) |
| ✅ | dasselbe bei einem HTML-Newsletter: **kein** CSS im Nachrichtentext |

*(Der Werbeweg ist an diesem Bau nicht auslösbar; die frühere Zeile zu
`LogLevel=128159` und `grep "PLIST\|E-7"` entfällt mit ihm.)*

### C3 · Die sechs, die auf dein Urteil warteten — alle beurteilt

**Stand 13.10.2026:** [E-85](BEFUNDE.md#e-85) und [E-93](BEFUNDE.md#e-93) bestätigt, [E-83](BEFUNDE.md#e-83) nachgemessen,
[E-101](BEFUNDE.md#e-101) durchgefallen (wieder offen). **[E-95](BEFUNDE.md#e-95) und [E-96](BEFUNDE.md#e-96) am 14.10.2026 an 1.0.87 bestätigt.**

**Berichtigt am 12.10.2026 (LEKTOR, [L-18.5](../Befunde/LEKTOR-26.md#l-18.5)):** hier standen *fünf*. `BEFUNDE.md` führt
**fünfzehn** Behebungen als „von Gregor noch nicht bestätigt" — vierzehn davon
in Teil A, und eine, die in keinem Teil dieses Plans vorkam: [**E-101**](BEFUNDE.md#e-101), die
unbrauchbare gespeicherte Datei. Ausgerechnet die aus der Datenverlustklasse.

| | Befund | Handgriff |
|---|---|---|
| ❌ | [**E-101**](BEFUNDE.md#e-101) | eine **weitergeleitete** Nachricht über *File → Save As* sichern und die `.eml` in einem anderen Programm öffnen — sie muss lesbar sein (`Content-Type`, `MIME-Version`, kein `<x-html>`) |
| ✅ | [**E-85**](BEFUNDE.md#e-85) | eine Nachricht mit Umlauten **über IMAP** abrufen — Umlaute richtig? |
| ✅ | [**E-83**](BEFUNDE.md#e-83) | Eudora normal beenden — es endet wirklich, kein Prozess bleibt |
| ✅ | [**E-93**](BEFUNDE.md#e-93) | eine **bereits weitergeleitete** Nachricht noch einmal weiterleiten — Inhalt vollständig? |
| ✅ | [**E-95**](BEFUNDE.md#e-95) | die **Mail-A**- und die **Mail-B**-Nachricht je beantworten und weiterleiten — kein Bild abgeschnitten oder gequetscht, Text frei ([L-33.4](../Befunde/LEKTOR-33.md#l-33.4)) — **bestätigt 14.10.2026 an 1.0.87** |
| ✅ | [**E-96**](BEFUNDE.md#e-96) | dasselbe mit mehreren Bildern hintereinander — **bestätigt 14.10.2026 an 1.0.87** |

**[E-97](BEFUNDE.md#e-97) und [E-99](BEFUNDE.md#e-99) gehören nicht hierher** — die hast du am 17.09.2026 schon
bestätigt (*„gespeichert. funktioniert."* / *„ja, kein datenverlust!"*).

### <a id="c4"></a>C4 · Die Pakete 1.0.85 bis 1.0.87 — alle bestätigt

**Stand 14.10.2026 ([LEKTOR-32](../Befunde/LEKTOR-32.md#lektor-32)).** 1.0.85, 1.0.86 und 1.0.87 liegen als
Testverzeichnis bei dir; alle vier Befunde sind bestätigt, [E-117](BEFUNDE.md#e-117) am 14.10.2026 an 1.0.87.
1.0.87 ist am 14.10.2026 als `v1.0.87` veröffentlicht.

| | Befund | Paket | Handgriff |
|---|---|---|---|
| ✅ | [**E-112**](BEFUNDE.md#e-112) | 1.0.86 | die Kleinanzeigen-Nachricht weiterleiten — das Logo steht **über** „Deine Anzeige wird weniger gesehen“, nicht darauf, und in der angegebenen Größe (*„paßt dagegen“*) |
| ✅ | [**E-103**](BEFUNDE.md#e-103) | 1.0.86 | dieselbe Prüfung — kein Bild auf dem Text |
| ✅ | [**E-115**](BEFUNDE.md#e-115) | 1.0.86 | ein IMAP-Postfach öffnen, dann Ctrl+F — keine Meldung „Encountered an improper argument“ (*„tritt bisher nicht mehr auf“*; vorläufig, der Fehler war sporadisch) |
| ✅ | [**E-117**](BEFUNDE.md#e-117) | 1.0.87 | die eBay-Nachricht (Synology, „Der Countdown läuft!“) weiterleiten oder beantworten — unter der Überschrift steht das **Foto**, keine leere Fläche (bestätigt 14.10.2026, Bildschirmfoto, *„so?“*). Mit `LogLevel=58527` (wie bei dir eingestellt) nennt die Spurmarke `E-110 Laden: src=…` die Adresse mit `&`, nicht mit `&amp;` |

### <a id="c5"></a>C5 · Paket 1.0.89 — E-118 und E-105

**Stand 14.10.2026 ([LEKTOR-34](../Befunde/LEKTOR-34.md#lektor-34)).** Testverzeichnis
`%USERPROFILE%\Eudora72-1.0.89-release`, die Anleitung liegt dort als `TESTEN.txt`.
1.0.88 wurde nicht ausgeliefert (*„nein, 0.88 teste ich nicht zusätzlich, deine tests
sollten reichen“*); [E-105](BEFUNDE.md#e-105) wird deshalb an 1.0.89 geprüft.
**Vorher:** das Mailverzeichnis aus 1.0.87 hineinkopieren, Eudora dabei geschlossen —
das Mailverzeichnis im Paket ist leer.

| | Befund | Paket | Handgriff |
|---|---|---|---|
| ✅ | [**E-118**](BEFUNDE.md#e-118) | 1.0.89 | eine HTML-Mail (etwa einen Newsletter) aus „In“ in einen IMAP-Ordner verschieben, den Ordner öffnen, die Mail anklicken — sie erscheint normal (Bilder, Formatierung, Umlaute richtig), **kein** `<head>… <body …>` als Text. Mails, die schon **vor** 1.0.89 verschoben wurden, bleiben auf dem Server falsch und erscheinen auch in 1.0.89 als Quelltext — **bestätigt 14.10.2026 an 1.0.89** (Newsletter-Mail). **Nicht bestanden** bei der Rundbrief-Mail: die eingebetteten Bilder fehlten (*„hier fehlt der inhalt“*) – das ist [E-118](BEFUNDE.md#e-118) Teil 2, zu prüfen an 1.0.90 |
| ☑ | [**E-105**](BEFUNDE.md#e-105) | 1.0.120 | einen freenet-Newsletter beantworten oder weiterleiten — jedes Bild und jeder Absatz genau einmal, keine Zeile `? ? ? ?` über dem Inhalt |

Bekannt und nicht behoben, also kein neuer Fehler: [E-119](BEFUNDE.md#e-119) (`data:`-Bilder als
grauer Kasten), [E-113](BEFUNDE.md#e-113) (Bilder breiter als das Fenster), [E-116](BEFUNDE.md#e-116)
(`width="35px"` mit Einheit).

---

### <a id="c6"></a>C6 · Paket 1.0.110 — E-69, der Beenden-Weg und eine bekannte Regression

**Stand 20.10.2026 ([LEKTOR-44](../Befunde/LEKTOR-44.md#lektor-44)).** Quellstand
**7.2.0.114**, Zweig `e-132-fremdes-mailverzeichnis`, **241 Tests / 241
bestanden** — **noch nicht als Paket geschnürt.** Veröffentlicht ist
**1.0.113** (`v1.0.113`, 20.10.2026, 13:01:36 UTC); davor am selben Tag
`v1.0.112`. Bis zum 20.10.2026 stand hier *„Quellstand 7.2.0.110, Zweig
`e-69-meldungsflut`, 229 Tests"* — vier Fassungen alt, und die Zeile darüber
sagte trotzdem *Stand 20.10.2026*.

**1.0.107, 1.0.108 und 1.0.109 gibt es nicht als Paket** — sie wurden
übersetzt und wieder verworfen; ihr Inhalt steckt vollständig in 1.0.110. Du
hast am 19.10.2026 alle alten Testverzeichnisse gelöscht (*„alles weg!"*) —
**1.0.110 ist das erste Paket, das du danach bekommst.** Wenn dir jemand
1.0.107, 1.0.108 oder 1.0.109 zum Testen nennt, ist das falsch.

| | Schritt | wird geprüft |
|---|---|---|
| ☐ | **Schritt 1** — Nachricht als Datei speichern | [E-101](BEFUNDE.md#e-101), dritter Teil ([F1](../Befunde/PRUEFER-37.md), F3, F4) |
| ☐ | **Schritt 2** — beenden während einer Übertragung (**Server muss erreichbar sein**) | [E-123](BEFUNDE.md#e-123), der Beenden-Weg und [R4](../Befunde/PRUEFER-38.md) |
| — | ~~filtern bei totem Server~~ — **zurückgezogen am 20.10.2026**, der Handgriff trifft [E-69](BEFUNDE.md#e-69) nicht | steht oben unter *Nicht von Gregor zu testen* |

**Was jeder Schritt im Einzelnen verlangt und woran man sieht, dass er
geglückt ist, steht ganz oben in diesem Dokument** — dort im Klartext, ohne
Befundnummern. Hier stehen nur die Haken und die Zuordnung zu den Befunden.
**[E-123](BEFUNDE.md#e-123) selbst bleibt offen.** Was hier geprüft wird, sind
die Prüfpunkte am Beenden-Weg. Nach einem Absturz, einem Eingriff von Defender,
einem Stromausfall oder einem erzwungenen Herunterfahren können eingebettete
Bilder weiter fehlen.

**Die Regression aus [PRÜFER-37](../Befunde/PRUEFER-37.md) ist behoben** (Nachtrag
19.10.2026, auf Gregors Wort *„f1 und f3/f4 erst beheben, dann 0.111 releasen"*):
F1, F3 und F4 stecken ebenfalls in 1.0.110. Eine Nachricht in `windows-1251`,
`koi8-r` oder `iso-8859-2` behält beim Speichern ihre richtige Angabe, und eine
echte mehrteilige Nachricht wird nicht mehr zu `text/plain` gemacht. Der
Handgriff dazu steht oben in der Tabelle.

---

## Teil M — Manuelle Fälle, die **vor dem Release 7.2.1** zu fahren sind

**Einmal vor 7.2.1, nicht vor jedem Release.** Gregor am 23.10.2026: *„handtest für 7.2.1, ist nicht so kritisch, um sie jedes mal auszuführen."* Bis dahin stand hier *„vor jedem Release"* ([L-53.21](../Befunde/LEKTOR-53.md#l-53.21)).

Diese Fälle gehören zu **kritischen** Befunden (Stufe `kritisch` in
[BEFUNDE.md](BEFUNDE.md)), lassen sich aber nicht automatisch fahren. Der
automatische Satz läuft über `tools/pruefstand-lauf.ps1`; was hier steht,
bleibt von Hand.

Gregor am 22.10.2026: *„manche muß man wohl manuell testen, diese werden dann
als solche markiert und vor 7.2.1.0 release ausgeführt."*

### <a id="m1-e132"></a>M1 — E-132: Eudora darf kein fremdes Mailverzeichnis stillschweigend übernehmen

**Warum manuell.** Am 22.10.2026 in den automatischen Satz aufgenommen und
wieder herausgenommen: der Weg lässt sich nur mit `-OhneArgument` erreichen
(nur dann sucht Eudora sich das Verzeichnis selbst), und dann steht die
Rückfrage als **Dialog** und wartet. Ohne Antwort kommt kein Hauptfenster
zustande — `testlauf.ps1` meldete *„Kein Hauptfenster innerhalb von 25 s.
ABER: musste abgeschossen werden."* — und ohne gewähltes Verzeichnis wird
auch kein Protokoll geschrieben. Ein dauerhaft roter Fall, den alle
ignorieren lernen, ist schlimmer als keiner.

**Vorbereitung.** Zwei Verzeichnisse: das zu prüfende Paket, und daneben eine
zweite Installation mit **eigener** `Eudora.ini` im Mailverzeichnis (bei mir
`C:\Temp\E132` und `C:\Temp\E131`). Die zweite einmal starten und beenden,
damit sie in der Registry unter
`HKCU\Software\Qualcomm\Eudora\CommandLine\Current` steht.

| Schritt | Was zu tun ist | Was herauskommen muss |
|---|---|---|
| 1 | **`Eudora.exe` doppelklicken** — nicht `Eudora starten.cmd`, denn das übergibt das Verzeichnis und schneidet den Weg ab | Eine Rückfrage erscheint: *„Eudora found an existing mail folder that belongs to another installation"* mit drei Knöpfen **Yes**, **No**, **Cancel** |
| 2 | Die Vorauswahl ansehen, **ohne** zu klicken | **No** ist vorgewählt (= eigenes Verzeichnis anlegen). Ein unbedachtes Enter darf nichts an der fremden Installation ändern |
| 3 | **Cancel** wählen | Das Programm endet. Die fremde `Eudora.ini` ist **unverändert** (SHA256 vorher/nachher vergleichen) |
| 4 | Wieder **`Eudora.exe` doppelklicken**, diesmal **No** wählen | Eudora startet mit einem eigenen Mailverzeichnis neben dem Programm. Im Protokoll stehen `E-132 Startverzeichnis: … fremd=1` und danach `E-132 Startverzeichnis: eigenes gewaehlt="…"`. Die fremde `Eudora.ini` ist **unverändert** |

**Hier endet der Handtest (Gregor, 25.10.2026: *„ich teste nur bis schritt 4. schritt 5 geht nicht."*).** Den früheren Schritt 5 (*Yes* wählen) gibt es so nicht: Schritt 4 **merkt sich** die Antwort — Eudora schreibt `E132Abgelehnt=<Verzeichnis>` in die `DEudora.ini` neben dem Programm (`eudora.cpp`, `StartEudoraWithDefaultLocation`), und jeder weitere Start liest sie und fragt **nicht** mehr (dieselbe Funktion, Protokoll: `E-132 Startverzeichnis: gemerkte Antwort Nein`). Der Weg *Yes* und das Wiederholen der Rückfrage werden ein **automatischer Prüfstandsfall**, der die gemerkte Antwort zwischen den Schritten zurücksetzt (Zweig `RC1_vorbereiten`). Die alte Gegenprobe mit `Eudora starten.cmd` (keine Rückfrage) prüft jeder gewöhnliche Prüfstandslauf ohnehin bei jedem Start.

**Wenn Schritt 2 oder 3 anders ausgeht, ist der Schaden aus
[Issue #102](https://github.com/HansWurst81675/Eudora7.2/issues/102) zurück**
— dort hat genau dieser Weg die vorhandene Installation eines Fremden
unbrauchbar gemacht.

### <a id="m2-e14"></a>M2 — E-14: der Suchindex darf nicht bei jedem Start neu angelegt werden

> **Deaktiviert am 23.10.2026, nicht gelöscht.** Gregor: *„suchindex test: wenn es nicht mehr aufgetreten ist, dann kann man es deaktivieren, den test aber nicht löschen."* Der Fehler ([E-14](BEFUNDE.md#e-14)) ist gemessen und erledigt und seither nicht mehr aufgetreten. Dieser Fall wird vor 7.2.1 **nicht** gefahren; die Schritte bleiben stehen, damit er wieder eingeschaltet werden kann, falls der Suchindex erneut bei jedem Start neu angelegt wird.

**Warum manuell.** Am 22.10.2026 stand dieser Fall kurz im automatischen
Satz und war **Vakuum-Grün**: PRÜFER hat nachgemessen, dass im Protokoll des
Laufs keine einzige Zeile mit der Maske `16384` (`DEBUG_MASK_SEARCH`,
`Eudora71/QCUtils/public/inc/debug.h:34`) steht. Das Suchsystem lief in dem
Lauf überhaupt nicht — die erwartete Meldung konnte also nie erscheinen, und
„sie fehlt" wurde als Bestanden gelesen. Dazu kommt, was der Befund selbst
sagt: er *„lässt sich nur am **zweiten** Start eines gewachsenen
Mailverzeichnisses messen"*, und der Prüfstand macht einen Start.

**Vorbereitung.** Ein Mailverzeichnis, in dem schon Post liegt und in dem
die Suche einmal benutzt wurde (damit ein X1-Index existiert). In der
`Eudora.ini` muss `LogLevel` die Maske **16384** enthalten, sonst schreibt
das Suchsystem gar nichts ins Protokoll.

| Schritt | Was zu tun ist | Was herauskommen muss |
|---|---|---|
| 1 | Eudora starten, eine Nachrichtensuche ausführen, beenden | Im `eudora.log` stehen Zeilen mit der Maske `16384` — **wenn nicht, ist die Messung ungültig**, dann stimmt `LogLevel` nicht |
| 2 | Eudora **ein zweites Mal** starten | Im Protokoll des **zweiten** Starts steht **kein** `Erasing X1 indices` |
| 3 | Suche erneut ausführen | Die Treffer sind sofort da, ohne dass der Index neu aufgebaut wird |
| 4 | **Positivprobe:** Index-Dateien von Hand löschen, starten | Jetzt **muss** `Erasing X1 indices` erscheinen — sonst misst Schritt 2 wieder nichts |

**Schritt 4 ist der wichtigere.** Ohne ihn weiß niemand, ob Schritt 2 grün
war, weil alles stimmt, oder weil die Stelle gar nicht erreicht wurde.

### <a id="m3-e125"></a>M3 — E-125: Ziehen nach `Out` muss abgelehnt werden

**Warum manuell.** Das Ziehen selbst — mit der Maus zwischen zwei
Postfachfenstern — kann der Prüfstand nicht auslösen. Er nimmt das Menü
*Transfer*, und das landet in derselben Prüfung (`CTocDoc::Xfer`,
`tocdoc.cpp:2753`). Seit dem 23.10.2026 fährt `tools/messen-e125.ps1` beide
Richtungen in einem Lauf (Regressionsfälle `E-125a` bis `c` in
`tools/pruefstand-faelle.txt`); gegen 7.2.0.120 werden `E-125b` und `E-125c` rot; die Gegenprobe `E-125a` bleibt dort grün, denn das Verschieben eines Entwurfs ging auch vorher. Am Quelltext
prüfen die Testfälle in `Eudora71/Tests/TestE125.cpp` die Stelle und die
Ressource (gegengetestet: gegen den alten Stand fallen beide um, bei einer zu
weiten Bedingung `if (ToOut)` fällt der erste mit der Begründung *„trifft
jetzt AUCH verfasste Nachrichten"*). Von Hand bleibt der Fall, weil nur du
das echte Ziehen mit der Maus machst.

**Vorbereitung.** Ein Konto mit Post im Eingang und ein `Out`-Postfach.
In der `Eudora.ini` muss `LogLevel` die Maske **32768** (`DEBUG_MASK_MISC`)
enthalten, sonst fehlt die Spurmarke.

| Schritt | Was zu tun ist | Was herauskommen muss |
|---|---|---|
| 1 | Eine **empfangene** Nachricht aus `In` (oder einem IMAP-Ordner) nach `Out` ziehen | Der Hinweis *„Messages can't be transferred to the Out mailbox. To send this message again, open it and choose Message > Send Again."* mit **einem** Knopf (OK). **Kein** *„Transfer anyway?"* |
| 2 | OK drücken, dann `Out` ansehen | `Out` enthält **keine** neue Nachricht. Es erscheint **kein** *„No messages were transferred!"* |
| 3 | Ins `eudora.log` sehen | Eine Zeile `E-125 Xfer nach Out abgelehnt: quelle=… ziel=Out kopie=0 einzeln=…` |
| 4a | **Gegenprobe vorbereiten.** *Message → New Message*, im Feld *To:* deine eigene Adresse, Betreff `E-125 Gegenprobe`. Dann *File → Save* und das Fenster schließen | Der Entwurf steht in `Out` |
| 4b | Den Entwurf aus `Out` in das **lokale** Postfach `Trash` ziehen — das oberste in der Liste, **nicht** das `Trash` unter deinem IMAP-Konto | Der Entwurf steht in `Trash`, `Out` ist ihn los |
| 4c | **Gegenprobe:** den Entwurf aus `Trash` zurück nach `Out` ziehen | Das muss **gehen**: kein Hinweis, der Entwurf steht wieder in `Out`, und im `eudora.log` kommt **keine** neue `E-125`-Zeile dazu |
| 4d | Den Entwurf in `Out` löschen | damit er beim nächsten Senden nicht hinausgeht |

**Schritt 4 ist der wichtigere.** Ohne ihn ist nicht zu unterscheiden, ob die
Ablehnung den richtigen Fall trifft oder einfach jedes Ziehen nach `Out`
abwürgt — und damit das Senden kaputtmacht. Bis zum 23.10.2026 stand er hier
als ein einziger Satz, *„eine selbst verfasste, noch nicht gesendete Nachricht
(Entwurf) nach `Out` ziehen"* — ohne zu sagen, dass so ein Entwurf immer in
`Out` liegt und erst herausgeschoben werden muss. Gregor hat ihn deshalb als
nicht durchführbar abgelehnt.

**Was nicht ins Paket gehört, aber hierher:** ein Entwurf aus einem
**IMAP**-Ordner nach `Out` ergibt dort eine **leere** Nachricht und die
Meldung *„No messages were transferred!"* ([E-142](BEFUNDE.md#e-142), von
Gregor am 23.10.2026 genau so gesehen). Deshalb in 4b das **lokale** `Trash`. Seit 7.2.0.123 fragt Eudora bei diesem Weg vorher nach (Teil 2, N3).

## Teil D — Wie dein Urteil ins Repo kommt

Ein Urteil zählt nur mit **Paketnummer**. Ohne sie ist es wertlos — das ist
die Lehre aus [**E-85**](BEFUNDE.md#e-85): dort stand „behoben" einen Tag lang da, während das
damals ausgelieferte Paket den Fehler noch hatte. Welches das war, steht in
`BEFUNDE.md` unter [E-85](BEFUNDE.md#e-85); hier steht die Nummer bewusst nicht, damit dieser
Satz nicht eines Tages als Standangabe gelesen wird.

Es genügt eine Zeile je Befund, etwa:

```
1.0.84: E-49 ja (auch ueber 180 und nach Neustart), E-50 ja, E-52 nein -
        Balken wieder weg nach dem zweiten Ziehen
```

Daraus trage ich die Urteilszeilen in `BEFUNDE.md` nach und ziehe die
Überschriften in `AUFGABEN.md`, `WEITERMACHEN.md` und `CHANGELOG.md` mit.

**Ein „nein" ist genauso wertvoll wie ein „ja"** — es ist der einzige Weg,
wie ein Rückfall überhaupt auffällt.
