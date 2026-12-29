# Einstellungen und Überraschungen

> **Geprüft gegen Quellstand 7.2.0.68 / Paket 1.0.68.** Der Quellstand ist
> inzwischen **7.2.1.128**; **gegen ihn ist diese Datei als Ganzes nicht erneut
> geprüft.** Neu nachgesehen am 29.10.2026 ist nur der Abschnitt
> [Was hier anders eingestellt ist](#abweichungen) (Werte gegen
> `tools/DEudora.ini`, `EudoraRes.rc` und den ersten Commit). Nachgesehen wurde am 18.09.2026 nur, ob die Änderungen seither sie
> falsch gemacht haben: [**E-104**](BEFUNDE.md#e-104) hat das Lesen der INI-Schalter umgebaut
> (`E104SchalterLesen` zieht verdorbene Werte auf 0 zurück und schreibt sie
> weg), betroffen sind `IncludeHeaders` und `GuessParagraphs` — **beide kommen
> in dieser Datei nicht vor**, gemessen. Der Text ist also nicht falsch
> geworden, nur älter (LEKTOR, [L-15.14](../Befunde/LEKTOR-15.md#l-15.14)).

Diese Datei ist für den, der Eudora **einrichtet und betreibt** — nicht für
den, der es baut. Sie beantwortet eine einzige Frage:

> *Was muss ich wissen, das nicht in der Oberfläche steht?*

Gesammelt ist hier, was während der Portierung Zeit gekostet hat: Schalter
ohne Menüpunkt, Regeln, nach denen Eudora eine `Eudora.ini` liest, und
Verhalten, das niemand erwartet und das sich **nicht von selbst meldet**.

**Jeder Eintrag ist belegt** — mit Datei und Zeilennummer im Quelltext oder
mit der Datei, in der die Messung steht. Was sich nicht belegen ließ, steht
nicht hier.

**Diese Datei schreibt nichts doppelt.** Wo `README.md`, `FILTER.md` oder
`ABRUF-PRUEFEN.md` eine Sache schon vollständig erklären, steht hier der
Verweis und nicht die Abschrift — zwei Fassungen derselben Angabe laufen
immer auseinander.

| Wozu | wohin |
|---|---|
| die Abweichungen dieser Portierung vom Original | hier, [Abschnitt 3, *Was hier anders eingestellt ist als im Original*](#abweichungen) |
| Suchreihenfolge des Mailverzeichnisses, `LogLevel` | [ANWENDER.md](../Doku/ANWENDER.md), Abschnitte *Einstellungen, die es nur hier gibt* bis *Mehr ins Protokoll schreiben lassen* |
| alle Schlüssel zu Filtern und Junk, mit Vorgabe und Fundstelle | [FILTER.md](FILTER.md), Abschnitt *Die Einstellungen in der `Eudora.ini`* |
| Konto einrichten, TLS, Ports, Fehlermeldungen beim Abruf | [ABRUF-PRUEFEN.md](ABRUF-PRUEFEN.md) |
| was neben der `Eudora.exe` liegen muss | [STARTUMGEBUNG.md](STARTUMGEBUNG.md) |
| die Befunde selbst, mit Messung | [BEFUNDE.md](BEFUNDE.md), [CHANGELOG.md](../CHANGELOG.md) |

---

## 1. Fünf Regeln, die für jeden Schlüssel gelten

Wer diese fünf kennt, spart sich die meisten Runden.

**1.1 Der Abschnitt ergibt sich aus der Nummer, nicht aus dem Namen.**
`GetSectionID` (`Eudora71/Eudora/rs.cpp:89-97`) teilt vier Bereiche ein:
bis 10800 `[Settings]`, 10801–10900 `[Debug]`, 10901–11100
`[Window Position]`, ab 11101 wieder `[Settings]`. **Ein Eintrag im falschen
Abschnitt wirkt nicht — ohne jede Meldung** (Ausnahme: im Abschnitt des gerade
aktiven Kontos, siehe Regel 1.3). Das ausgearbeitete Beispiel —
der Protokollschalter mit der Nummer 10802 — steht in
[ANWENDER.md](../Doku/ANWENDER.md), Abschnitt *Mehr ins Protokoll schreiben lassen*.
Der früher hier genannte Abschnitt *Wo ein Schlüssel stehen muss* ist am
14.09.2026 aus `README.md` entfernt worden (`beecdb55`); die Bereiche stehen
seither nur hier. Wohin ein einzelner Schlüssel gehört, sagt:

```
perl tools/pruefe-ini-abschnitte.pl --was LogLevel
perl tools/pruefe-ini-abschnitte.pl --tabelle
```

**1.2 Gesucht wird in vier Stufen**, und die erste, die etwas liefert,
gewinnt: Abschnitt der aktiven Persönlichkeit → `Eudora.ini` →
`DEudora.ini` → eingebauter Wert aus `EudoraRes.rc`
(`GetIniString`, `rs.cpp:334-346`). Ausgeführt, mit allen Abschnitten und
den Schlüsseln, die ein Konto eigens haben kann:
[FUNKTIONEN.md, Abschnitt 6](../Doku/FUNKTIONEN.md#6-die-abschnitte-der-eudoraini).

**1.3 Der Abschnitt des Hauptkontos heißt wörtlich `[Settings]`** — immer,
unabhängig von der Zahl der Persönlichkeiten (`persona.cpp:903-938`). Ein
dorthin verirrter `[Debug]`- oder `[Window Position]`-Schlüssel wird deshalb
über Stufe 1 gefunden und **scheint zu wirken**, solange das Hauptkonto
aktiv ist — bis eine zweite Persönlichkeit aktiv wird. Wer so etwas prüft, prüft auf dem gefährlichsten Untergrund.

**1.4 Eudora schreibt Werte selbst zurück**, und zwar in den Abschnitt, der
zur Nummer gehört (`FlushINIFile`, `rs.cpp:1189`, Abschnitt `:1203`,
geschrieben `:1250` und `:1257`). Eine Zeile, die man an der falschen Stelle
einträgt, wird dadurch nicht berichtigt — sie bleibt stehen und wird
ignoriert, während daneben der richtige Eintrag entsteht.

**1.5 Ein Tippfehler im Schlüsselnamen ist von einem fehlenden Eintrag nicht
zu unterscheiden.** Eudora sucht den Namen und nimmt bei Misserfolg die
eingebaute Vorgabe (`rs.cpp:342-346`) — es gibt keine Liste erlaubter Namen,
keine Warnung und keinen Protokolleintrag. Die maßgeblichen Schreibweisen
stehen in `Eudora71/Eudora/EudoraRes.rc` im Format
`IDS_INI_XXX "Name\nVorgabe"`.

---

## 2. Beim Einrichten und beim Umsteigen auf eine neue Fassung

Hier liegt der meiste verlorene Aufwand — nicht in den Schaltern, sondern im
Kopieren.

**2.1 Das *ganze* Mailverzeichnis übernehmen, nicht nur die `*.mbx`.**
Anhänge stehen bei Eudora **nicht** in der `.mbx`; dort steht nur eine Zeile
`Attachment Converted: "<pfad>"`. Die Dateien selbst liegen in `attach`,
eingebettete Bilder in `Embedded`. Wer nur die Postfächer kopiert, kopiert
leere Hüllen. Beleg und fertiges Werkzeug:
`tools/mailverzeichnis-uebernehmen.ps1` (Kopf der Datei, Zeilen 10–30); es
kopiert alle Unterverzeichnisse ohne Auswahl und **zählt am Ende Quelle gegen
Ziel nach**.

**2.2 IMAP-Konten liegen in eigenen Unterverzeichnissen — wer nur die oberste
Ebene kopiert, verliert sie.** Jedes IMAP-Konto bekommt unter dem
Mailverzeichnis ein eigenes Verzeichnis
(`CImapAccountMgr::AddAccountFromPersonality`,
`Eudora71/EuImap/src/ImapAccountMgr.cpp:543-558`, angelegt in
`CImapAccount::InitializeDir`, `Eudora71/EuImap/src/ImapAccount.cpp:892-911`).
**Den Namen merkt sich die `Eudora.ini`** unter dem Schlüssel `AccountDir`
(`Eudora71/Eudora/EudoraRes.rc:10463`), geschrieben in den Abschnitt der
**Persönlichkeit** — nicht in den, der zur Nummer gehört
(`QCImapMailboxDirector.cpp:214-236`, `WriteProfileString` auf `:227`). Daraus
folgt die Tücke: die `Eudora.ini` allein sieht vollständig aus und nennt ein
Verzeichnis, das es nicht gibt. IMAP tut dann gar nichts.

**2.3 Das Paket bringt eine eigene `Mailverzeichnis\Eudora.ini` mit.** Sie ist
nicht leer, aber sie kennt **keine Konten**: nachgemessen am Paket
**1.0.48** enthält sie 128 Zeilen — `[Settings]` mit `NC=1`
und `Code=NC`, dazu `[Mappings]` mit den 124 Dateizuordnungen von QUALCOMM
(Original: `InstallersForEudora/Eudora7.1/Data/INIfiles/eudora.ini`). Wer ein
Paket **über** eine bestehende Installation auspackt, ersetzt damit seine
Konten, Persönlichkeiten und offenen Fenster durch diese Vorlage.

> **Die sichere Richtung ist die andere:** Paket in ein **neues, leeres**
> Verzeichnis auspacken und das alte `Mailverzeichnis` dorthin kopieren — so
> steht es auch in [ANWENDER.md](../Doku/ANWENDER.md) unter *Herunterladen und starten*.

**2.4 Erst ab Paket 1.0.46 bringt das ZIP eine eigene Wurzelebene mit.**
Gemessen an den abgelegten Paketen: **1.0.40** und **1.0.44** legen
`Eudora.exe`, `Mailverzeichnis\` und rund 150 weitere Einträge **direkt**
auf die oberste Ebene, **1.0.46** und alles danach in ein eigenes
Verzeichnis `Eudora72-1.0.<n>-release\`. Genau daran ist am 10.09.2026
eine `Eudora.ini` verlorengegangen
([Arbeitsweise/anwenderdatei-nicht-erschlagen.md](../Arbeitsweise/anwenderdatei-nicht-erschlagen.md),
Nachtrag). Wer ein **älteres** Paket auspackt, prüft vorher die oberste Ebene:

```
unzip -l <paket>.zip | awk '{print $4}' | cut -d/ -f1 | sort -u | head
```

**2.5 `DEudora.ini` wirkt nur auf Konten, die *neu entstehen*.** Sie liegt
neben der `Eudora.exe` und wird in `GetDefaultIniSetting` (`rs.cpp:357-385`)
gelesen — an einem bestehenden Konto ändert sie nichts mehr, weil dessen Wert
schon in der `Eudora.ini` steht. Was diese Portierung dort vorgibt und warum,
steht kommentiert in `tools/DEudora.ini` und in den Tabellen
[*Was hier anders eingestellt ist als im Original*](#abweichungen) weiter unten.

---

## 3. Schalter ohne Menüpunkt

Nur das, was anderswo **nicht** schon vollständig steht. Die Spalte *Vorgabe*
ist der eingebaute Wert aus `Eudora71/Eudora/EudoraRes.rc`.

| Schlüssel | Abschnitt | Vorgabe | Fundstelle | wozu |
|---|---|---|---|---|
| `LogFileName` | `[Debug]` | `eudora.log` | `EudoraRes.rc:8464` | Name der Protokolldatei im Mailverzeichnis |
| `LogLevel` | `[Debug]` | `25759` | `EudoraRes.rc:8465` | **keine Stufe, sondern eine Summe von Schaltern.** Die einzelnen Bits und der Wert `58527` für die Spurmarken stehen in [ANWENDER.md](../Doku/ANWENDER.md), Abschnitt *Mehr ins Protokoll schreiben lassen* |
| `LogFileSize` | `[Debug]` | `10000` | `EudoraRes.rc:8466` | ab welcher Größe das Protokoll umgebrochen wird |
| `ShowAllHeaders` | `[Settings]` | `0` | `EudoraRes.rc:8691` | Anfangszustand des Knopfes *Blah Blah Blah* beim Öffnen einer Nachricht (`ReadMessageFrame.cpp:497-498`) |
| `MaxConcurrentTasks` | `[Settings]` | `10` | `EudoraRes.rc:8658` | wie viele Aufgaben gleichzeitig laufen dürfen (`QCTaskManager.cpp:93`). Sind so viele aktiv, wartet die nächste in der Warteschlange (`:376`); `0` heißt *ohne Grenze* |
| `MessageStyleSheet` | `[Settings]` | siehe `EudoraRes.rc:8153` | `EudoraRes.rc:8153` | Stylesheet der Nachrichtenansicht. **Liegt eine `read.css` im Eudora-Verzeichnis, ersetzt sie das Stylesheet vollständig** (`TridentView.cpp:1300`, Rückfall auf die INI erst `:1323`) — die hier ergänzte Regel für die Kopfzeilen entfällt dann, siehe [README.md](../README.md) |
| `TabooHeaders` | `[Settings]` | Liste, `EudoraRes.rc:10019` | `EudoraRes.rc:10019` | welche Kopfzeilen *Blah Blah Blah* versteckt. **Ein Eintrag in der `Eudora.ini` ersetzt die Liste vollständig, er ergänzt sie nicht** — wer etwas hinzufügen will, schreibt die ganze Liste hin. Was diese Portierung ergänzt hat, steht in [README.md](../README.md); nachrechnen lässt es sich mit `perl tools/taboo-rechnen.pl` |
| `FloatCx<id>`, `FloatCy<id>` | `[ToolBar-ToolBarManager]` | *kein Eintrag* | `OTShim_Werkzeugleiste.cpp:4449` (schreiben), `:4495` (lesen) | **gibt es im Original nicht.** Merken sich Breite und Höhe eines **losgerissenen** Fensters, je Leisten-Kennung, damit sie den Neustart überlebt ([**E-84**](BEFUNDE.md#e-84)). Ohne Eintrag gilt die Anfangsgröße. `<id>` ist die Kennung der Leiste, dieselbe wie bei `DockVertCx` und `DockHorzCy` daneben. **Der Abschnittsname ist gemessen, nicht geraten:** `mainfrm.cpp:4456` übergibt `ToolBar`, und `SECToolBarManager::SaveState` setzt daraus `%s-ToolBarManager` (`OTShim_Werkzeugleiste.cpp:4336`) — in Gregors `Eudora.ini` steht der Eintrag unter `[ToolBar-ToolBarManager]`. **Keine Ressourcennummer** — der Schlüssel wird unmittelbar über `WriteProfileInt` geschrieben, die Nummernregel aus Abschnitt 1 gilt für ihn also nicht. Wer eine Größe loswerden will, löscht die Zeile; sie wird beim nächsten Beenden neu geschrieben |
| `FilterMayDeleteFromServer` | `[Settings]` | `0` | `filtersd.cpp:1155` | **gibt es im Original nicht.** Erst mit `1` darf eine Filteraktion Post auf dem Server löschen (Befund [**E-73**](BEFUNDE.md#e-73)). Der Abschnitt steht hier fest im Quelltext, nicht in der Nummernregel |
| `KeepHTMLInResponses` | `[Settings]` | `1` | `EudoraRes.rc:7685`, wirksam in `summary.cpp:1135` | **gibt es im Original nicht.** Sorgt dafür, dass **Antworten und Weiterleiten die HTML-Auszeichnung der Ursprungsnachricht behalten** (Befund [**E-87**](BEFUNDE.md#e-87)). Vorher entschied allein das `MSF_XRICH`-Flag des Übersichtseintrags darüber; fehlte es — wie bei Nachrichten, deren Eintrag älter ist als die Kennzeichnung — wurde ein erkanntermassen HTML-haltiger Rumpf als reiner Text zitiert (`QuoteText`, `msgutils.cpp:126-220`). Mit `1` zählt die Messung am Rumpf selbst (`IsFancy`, `utils.cpp:588`). **Mit `0` gilt wieder das alte Verhalten.** Was der Schalter **nicht** leistet, steht in Abschnitt 4 |
| `ForwardOriginalHTML` | `[Settings]` | `1` | `EudoraRes.rc:7686`, wirksam in `PgMsgView.cpp:407` | **gibt es im Original nicht.** Hebt beim **Antworten, Weiterleiten und Umleiten** den Rumpf, wie er war, auf und setzt ihn beim Senden wieder ein — der Empfänger bekommt dann Kästen, Hintergründe und Bildgrößen, die der Verfassen-Editor nicht kennt (Befund [**E-88**](BEFUNDE.md#e-88)). **Das Verfassenfenster wird dadurch nicht schöner** — es zeigt weiterhin die schlichte Paige-Fassung; nur die versandte Nachricht ändert sich. Seit 7.2.0.57 bekommen dort allerdings die Bilder eine brauchbare Größe, damit sie nicht mehr über dem Text liegen (Befund [**E-89**](BEFUNDE.md#e-89), Abschnitt 4.8); das betrifft **nur die Anzeige**. Eingesetzt wird nur, wenn sich belegen lässt, dass im Zitat nichts geändert wurde — sonst gilt weiter die Editor-Fassung. Was der Schalter **nicht** leistet, steht in Abschnitt 4.8. **Mit `0` gilt wieder das Verhalten von 7.2.0.55.** Jede Entscheidung steht im Protokoll, siehe [Befunde/SPURMARKEN.md](../Befunde/SPURMARKEN.md) |
| `MDNSendAddress` | `[Settings]` | `0` | neuer Schlüssel (Dezember 2026, Zweig `20261228g_fix_crash`; Beleg in [FUNKTIONEN.md](../Doku/FUNKTIONEN.md)) | **gibt es im Original nicht.** Mit `1` geht die Empfangsbestätigung (MDN) mit der Kontoadresse als Absender auf dem Transportweg hinaus (`MAIL FROM:<adresse>`); mit der Vorgabe `0` ist der Absender leer (`MAIL FROM:<>`), und manche Server — etwa GMX — lehnen die Zustellung mit `550` ab. Für `1` bestätigt am 28.12.2026 (keine `550`, Zustellung abgeschlossen) |
| `PrintBackground` | `[Settings]` | `0` | `EudoraRes.rc:7696`, wirksam in `TridentView.cpp:2417` (setzen) und `:2457` (zurück) | **gibt es im Original nicht.** Mit `1` druckt Eudora bei HTML-Mails auch die **Hintergründe** — farbig hinterlegte Knöpfe und Flächen (`bgcolor`, `background-color`) und Bilder, die als Hintergrund eingebaut sind (`background`, `background-image`); das gilt für *File → Print* und *File → Print Preview*. Der Druck läuft über den Internet Explorer, und der druckt Hintergründe nur, wenn in der Registry `HKCU\Software\Microsoft\Internet Explorer\PageSetup` der Wert `Print_Background` auf `yes` steht; ab Werk fehlt er (gemessen, Befund [**E-169**](BEFUNDE.md#e-169)). Eudora setzt ihn **nur während des Aufrufs** von *Print* bzw. *Print Preview* und stellt ihn gleich danach so her, wie er war — auch „nicht vorhanden“; ein Wert, der sich nicht lesen lässt, bleibt unangetastet. Gemessen: schon während die Vorschau offen ist, steht der Wert wieder wie vorher, und die Vorschau zeigt die Hintergründe trotzdem (Fälle `E-169b`, `E-169s`); für den Druck auf Papier ist das noch nicht gemessen. Mit `0` (Vorgabe, Gregor am 05.11.2026: *„schaltbar mit default = OFF“*) bleibt alles wie im Original: Text, Textfarben und normale Bilder, keine Hintergründe. Paige-Fenster (Verfassen) sind nicht betroffen |

Schon vollständig anderswo, deshalb hier nur der Zeiger:

* **Filter und Junk** — rund 40 Schlüssel mit Vorgabe, Abschnitt und
  Fundstelle, darunter `UseMyFilterWindowPosition`, `CtrlJMapping`,
  `DeleteFetchedJunk` und `MinScoreToJunk`: [FILTER.md](FILTER.md).
* **`SSLSendUse` / `SSLReceiveUse`**, die Bedeutung der Werte 0–3 und die
  zugehörigen Ports: [ABRUF-PRUEFEN.md](ABRUF-PRUEFEN.md).
* **Die Abweichungen dieser Portierung vom Original** — die beiden Tabellen
  direkt hierunter.

### <a id="abweichungen"></a>Was hier anders eingestellt ist als im Original — und warum

Die **eingebauten** Vorgaben in `EudoraRes.rc` sind dieselben wie im
Original 7.1 (verglichen am 29.10.2026 mit dem ersten Commit des Repos,
`567a5d87`) — **außer** `TabooHeaders` und `MessageStyleSheet`, die diese
Portierung dort geändert hat, und den neuen Schlüsseln `KeepHTMLInResponses`,
`ForwardOriginalHTML`, `PrintBackground` und `MDNSendAddress`; alle stehen
unten unter *Im Programm selbst*.
Abweichungen entstehen also an zwei Stellen:

* **`DEudora.ini` im Paket** (Vorlage `tools/DEudora.ini`): gilt für jedes
  **neu angelegte** Mailverzeichnis. Ein schon bestehendes behält seine
  Werte — wer umsteigt, sieht diese Vorgaben nur, wo seine `Eudora.ini`
  nichts einträgt.
* **Neue Schlüssel und geändertes Verhalten im Programm selbst.**

Jede Zeile lässt sich zurückdrehen: den Wert in die eigene `Eudora.ini`
schreiben (Abschnitt beachten, siehe Abschnitt 1).

**Für neu angelegte Mailverzeichnisse** (aus der `DEudora.ini` im Paket):

| Schlüssel | Abschnitt | hier | Original | warum |
|---|---|---|---|---|
| `LeaveMailOnServer` | `[Settings]` | **1** | 0 | Abgeholte Post bleibt auf dem Server. Mit 0 löscht Eudora jede Nachricht auf dem Server, sobald sie abgeholt ist; Gregor verlangte, dass neue Konten das nicht tun ([A-1](BEFUNDE.md#a-1)) |
| `DeleteFetchedJunk` | `[Settings]` | **0** | 1 | Als Junk Eingestuftes wurde auf dem **Server** gelöscht; Gregors Postfach war danach leer ([E-74](BEFUNDE.md#e-74), Gregor am 10.09.2026: *„DeleteFetchedJunk=0“*) |
| `SSLReceiveUse` | `[Settings]` | **2** | 1 | TLS ab der ersten Sekunde auf eigenem Port (POP3 995). Mit 1 fällt Eudora auf Klartext zurück, wenn der Server kein STARTTLS anbietet; heutige Server verlangen TLS. Gemessen am 06.09.2026 ([ABRUF-PRUEFEN.md](ABRUF-PRUEFEN.md)) |
| `SSLSendUse` | `[Settings]` | **2** | 1 | dasselbe für den Versand (SMTP 465) |
| `UseMyFilterWindowPosition` | `[Window Position]` | **1** | 0 | Mit 0 zog Eudora die linke Spalte des Filterfensters nach jedem Neustart wieder breiter; Gregor am 11.09.2026: *„die breite der linken spalte beim filter wird nicht über den neustart gespeichert“* |
| `LogLevel` | `[Debug]` | **58527** | 25759 | 58527 = 25759 + 32768: schaltet die **Spurmarken dieser Portierung** ein, damit ein Protokoll die Messpunkte enthält ([ANWENDER.md](../Doku/ANWENDER.md#mehr-ins-protokoll-schreiben-lassen)). Der Schalter 32 (Kennwort im Klartext) bleibt aus |

**Im Programm selbst** (gilt für jedes Mailverzeichnis):

| Schlüssel | Abschnitt | hier | Original | warum |
|---|---|---|---|---|
| `CtrlJMapping` | `[Settings]` | eingebaut 0; beim ersten Start **ohne** Filter **2** (*Filter Messages*) | eingebaut 0; in derselben Lage 1 (*Junk*) | Strg+J soll filtern, nicht Post nach *Junk* verschieben (`CMainFrame::InitJunkMenus` in `mainfrm.cpp`, [E-75](BEFUNDE.md#e-75), [FILTER.md](FILTER.md#das-tastenkürzel-ist-nicht-fest)) |
| `FilterMayDeleteFromServer` | `[Settings]` | **0** | *gibt es nicht* | Eine Filteraktion durfte Post auf dem Server löschen; jetzt erst mit 1 (`filtersd.cpp:1155`, [E-73](BEFUNDE.md#e-73)) |
| `KeepHTMLInResponses` | `[Settings]` | **1** | *gibt es nicht* | Antworten und Weiterleiten behalten die HTML-Auszeichnung der Ursprungsnachricht (`EudoraRes.rc:7685`, [E-87](BEFUNDE.md#e-87)) |
| `ForwardOriginalHTML` | `[Settings]` | **1** | *gibt es nicht* | Beim Antworten und Weiterleiten wird das Original-HTML übernommen (`EudoraRes.rc:7686`, [E-88](BEFUNDE.md#e-88)) |
| `PrintBackground` | `[Settings]` | **0** | *gibt es nicht* | Mit 1 druckt Eudora bei HTML-Mails auch Hintergrundfarben und -bilder; die Vorgabe 0 lässt den Druck wie im Original (`EudoraRes.rc:7696`, [E-169](BEFUNDE.md#e-169)) |
| `MDNSendAddress` | `[Settings]` | **0** | *gibt es nicht* | Absenderadresse der Empfangsbestätigung (MDN): mit 1 geht sie mit der Kontoadresse hinaus, mit der Vorgabe 0 ist der Absender leer und manche Server lehnen mit `550` ab (neuer Schlüssel, Dezember 2026, Zweig `20261228g_fix_crash`; [FUNKTIONEN.md](../Doku/FUNKTIONEN.md), bestätigt am 28.12.2026) |
| `FloatCx<id>`, `FloatCy<id>` | `[ToolBar-ToolBarManager]` | gespeichert | *gibt es nicht* | Die Größe eines losgerissenen Fensters überlebt den Neustart (`OTShim_Werkzeugleiste.cpp:4449`, [E-84](BEFUNDE.md#e-84)) |
| `TabooHeaders` | `[Settings]` | **44** Einträge | 28 | *Blah Blah Blah* versteckt auch heutige Kopfzeilen (`X-`, `DKIM-`, `ARC-`, `Authentication-Results`, `List-`, `Autocrypt` u. a., 16 neue); sonst stünden sie bei jeder Mail sichtbar über dem Text ([E-80](BEFUNDE.md#e-80)) |
| `MessageStyleSheet` | `[Settings]` | mit zusätzlicher Regel für die Kopfzeilen (`SPAN.EUDORAHEADER`) | ohne | Bei Mails mit dunklem Hintergrund standen die Kopfzeilen schwarz auf schwarz (`EudoraRes.rc:8153`, [E-81](BEFUNDE.md#e-81)) |

*Nachgesehen am 29.10.2026:* Werte „hier“ in `tools/DEudora.ini` und
`Eudora71/Eudora/EudoraRes.rc`, Werte „Original“ im ersten Commit
`567a5d87`. Diese Aufstellung stand bis zum 14.09.2026 in der README und ging
beim Umzug verloren (Gregor: *„nur in einstellungen, nicht in readme“*);
seit dem 29.10.2026 steht sie hier und **nur** hier.

---

## 4. Überraschungen

Verhalten, das belegt ist und trotzdem niemand erwartet. Keines davon meldet
sich von selbst.

**4.1 Die Junk-Punktzahl bleibt bei jeder eingehenden Nachricht `0`** — sofern
`MFC71.DLL` und `MSVCP71.dll` nicht schon auf dem Rechner liegen
([FILTER.md](FILTER.md#warum-die-junk-bewertung-hier-nicht-arbeitet)). Die
Bewertung kommt nicht von Eudora, sondern von Zusatzmodulen; ist keines
geladen, kehrt `CallJunkTranslators` sofort zurück
(`Trnslate.cpp:4952-4957`), und ein fehlgeschlagenes Modul meldet sich nicht
(`Trnslate.cpp:3150-3157`). Damit ist jede Regel *„Junk Score is greater than
N"* wirkungslos — und, gefährlicher, *„Junk Score is less than N"* trifft für
jedes N ≥ 1 **jede** Nachricht. Ausführlich, mit allen Folgen:
[FILTER.md](FILTER.md), Abschnitt *Junk: die Werte, die Schwelle, und was hier
davon übrig ist*.

**4.2 Vor dem Stöbern im Filterfenster `Filters.pce` sichern.** Eine Regel
*„Junk Score is less than N"* wird durch **bloßes Ansehen** unbrauchbar und
verwandelt sich in *„matches regexp N"* (Befund [**E-67**](BEFUNDE.md#e-67), offen, belegt an
`filtersv.cpp:1210` und `:1222`). Die Datei liegt im Mailverzeichnis.

**4.3 Beim Start wird nach dem IMAP-Kennwort gefragt**, wenn beim Beenden ein
IMAP-Postfachfenster offen stand — auch dann, wenn *Check mail* abgewählt ist.
Eudora stellt die Fenster aus dem Abschnitt `[Open Windows]` wieder her, und
ein IMAP-Postfach zu öffnen heißt, sich anzumelden. Was hilft und warum
*Check mail* nichts daran ändert: [ANWENDER.md](../Doku/ANWENDER.md), Abschnitt *Beim
Start wird nach dem IMAP-Kennwort gefragt*.

**4.4 Auch ein Filterlauf auf einem IMAP-Postfach fragt nach dem Kennwort**,
selbst wenn nur lokal sortiert werden soll. Das ist Verhalten des Originals;
der Autor hat die Stelle selbst als unfertig gekennzeichnet
(`EuImap/src/ImapMailbox.cpp:5388`). Siehe [FILTER.md](FILTER.md), Abschnitt
*Was überrascht*.

**4.5 Die Kurznamen-/Verzeichnisdienst-Leiste meldet beim Öffnen einen
Fehler** — *„Directory Services unavailable during this session due to
unsuccessful initialization"*. Ursache ist keine Einstellung: die fünf
Fremd-DLLs brauchen `MFC71.DLL` und `MSVCP71.dll`, die Microsoft nie als
Redistributable veröffentlicht hat (Befund [**E-47**](BEFUNDE.md#e-47), offen). Die Leiste bleibt
damit unbenutzbar; alles andere läuft weiter.

**4.6 IMAP-Postfachnamen mit Umlauten werden roh angezeigt** — `Entw&APw-rfe`
statt *Entwürfe*. Modifiziertes UTF-7 nach RFC 3501, 5.1.3, das Eudora nicht
dekodiert (Befund [**E-77**](BEFUNDE.md#e-77), offen, [CHANGELOG.md](../CHANGELOG.md) unter *Noch
offen*).

**4.7 Eine IMAP-Aufgabe kann in der Warteschlange stehenbleiben** — *„Waiting
in the task queue to be started …"*, und beim Beenden warnt Eudora dann
*„You currently have 1 task(s) running"*. Nebenbefund ohne Nummer, am
11.09.2026 an Paket 1.0.48 gemeldet; drei Ursachen sind bereits ausgeschlossen
([CHANGELOG.md](../CHANGELOG.md) unter *Noch offen*). `MaxConcurrentTasks` ist
**nicht** die Ursache, aber der Schalter, der bestimmt, wie viele Aufgaben
überhaupt gleichzeitig laufen dürfen.

**4.8 Der Verfassen-Editor kann kein CSS — das Verfassenfenster sieht
deshalb immer schlichter aus als die gelesene Nachricht.** Gelesen wird
eine Nachricht mit MSHTML (`TridentReadMessageView.cpp`), also mit einem
vollwertigen Browser: Rahmen, Hintergründe und Abstände erscheinen so, wie
der Absender sie gemeint hat. **Verfasst** wird dagegen mit Paige
(`PgCompMsgView.cpp:177-179`), und dessen HTML-Leser kennt nur die
Namensliste in `Eudora71/Eudora/PGHTMDEF.C:20-48`. `div` steht darin, aber
ausgewertet wird davon **allein `align`** (`PGHTMIMP.CPP:1193-1201`);
`class` dient nur dazu, einen Zeilenumbruch zu unterdrücken
(`PGHTMIMP.CPP:1155-1190`). **Kein `span`, keine einzige CSS-Eigenschaft** —
weder `background-color` noch `border`, `padding` oder `margin`. **Daran
ändert kein Schalter etwas**, und keiner der hier genannten versucht es.

**Was der Schalter `ForwardOriginalHTML` ändert, ist nicht die Anzeige,
sondern das, was hinausgeht.** Bis 7.2.0.55 schrieb
`PgMsgView::ExportMessage` (`PgMsgView.cpp:345-412`) den Paige-Inhalt mit
`pDoc->SetText()` über den Nachrichtentext, und **genau dieser Text ging
hinaus** (`sendmail.cpp:3368`) — ein moderner Newsletter kam beim
Empfänger also schlichter an, als er gelesen wurde. Seit 7.2.0.56 hebt
Eudora beim Antworten, Weiterleiten und Umleiten den Rumpf, wie er war,
auf und setzt ihn an dieser Stelle wieder ein (Befund [**E-88**](BEFUNDE.md#e-88)).

**Drei Dinge, die dieser Schalter nicht leistet:**

* **Das Verfassenfenster bleibt schlicht** — Kästen, Rahmen und
  Hintergründe erscheinen dort nicht. Was dort fehlt, fehlt beim
  Empfänger trotzdem nicht; sehen kann man das vor dem Absenden nur im
  Protokoll. **Seit 7.2.0.57 gilt das nicht mehr für die Bildgrößen**,
  siehe den Absatz unter dieser Aufzählung.
* **Wer im zitierten Teil etwas ändert, bekommt wieder die alte
  Fassung.** Eingesetzt wird das Original nur, wenn es sich im Text des
  Editors unverändert als ein Stück wiederfindet. Sonst zählt, was im
  Fenster steht — sonst ginge die Änderung verloren.
* **Der eigene Zusatz geht als reiner Text hinaus**, nicht mit seiner
  Auszeichnung. Fett Geschriebenes im Kommentar über einem
  weitergeleiteten Newsletter kommt also unformatiert an.

**Bilder im Verfassenfenster** ([E-89](BEFUNDE.md#e-89)) — das ist **keine
Einstellung**, sondern eine Programmänderung; was sich wann geändert hat,
steht im [CHANGELOG](../CHANGELOG.md) (7.2.0.57 war ein Versuch, der nicht
wirkte; behoben in 7.2.0.58). Hier ist nur eines wichtig: die Bildgrößen
werden nur in der Fassung angepasst, die im Editor angezeigt wird; die
Originalfassung geht unverändert hinaus. **Steht `ForwardOriginalHTML` auf
`0`, geht die Editor-Fassung selbst hinaus** — dann unterbleibt die
Anpassung, damit der Empfänger nichts bekommt, was Eudora sich ausgedacht
hat.

Einen Befehl `Weiterleiten als Anhang` gibt es in Eudora nicht — gesucht
wurde danach in `resource.h` und `EudoraRes.rc`, gefunden nur
`ID_MESSAGE_ATTACHFILE` (eine **Datei** anhaengen). Wer eine Nachricht
buchstäblich unverändert weitergeben will, muss sie also weiterhin erst als
Datei sichern und diese anhaengen.

---

## Wenn hier etwas fehlt

Dann fehlt es, weil kein Beleg dafür gefunden wurde — nicht, weil es
unwichtig wäre. Wer einen Schalter oder eine Überraschung nachweisen kann,
trägt sie mit Fundstelle hier ein. Ohne Beleg gehört nichts in diese Datei;
eine Angabe, der man nicht trauen kann, ist schlimmer als keine.

Die Abschnittsangaben in dieser Datei prüft
`perl tools/pruefe-ini-abschnitte.pl` bei jedem Commit gegen `resource.h` —
eine falsche Zeile hier fällt damit auf, bevor sie jemand liest.
