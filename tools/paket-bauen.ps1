# Stellt ein Auslieferungspaket zusammen - reproduzierbar, aus dem Quellbaum.
#
#   powershell -ExecutionPolicy Bypass -File tools\paket-bauen.ps1 `
#              -Ziel "C:\Pfad\zum\Paketverzeichnis" [-Zip "C:\...\Eudora72-1.0.3-vorabfassung.zip"]
#
#   -Grundlage <zip>   nimmt ein bestehendes Paket-ZIP als Ausgangspunkt
#                      (Standard: Releases\Eudora72-1.0.2-lauffaehig.zip)
#
# Das Werkzeug VEROEFFENTLICHT nichts. Es legt ein Verzeichnis an und, wenn
# -Zip angegeben ist, ein ZIP daneben. Ob das ausgeliefert wird, entscheidet
# ein Mensch.
#
# WAS ES GEGENUEBER 1.0.2 AENDERT - und warum
#
#   1. msvcr71.dll  <- Eudora71\Bin\Release\msvcr71.dll (VC71Bruecke)
#      Ersetzt die unsignierte Fremddatei von dll-files.com durch die selbst
#      gebaute Weiterleitungs-DLL. Sie haengt nur an KERNEL32 und leitet 1429
#      Exporte an C:\Windows\SysWOW64\msvcrt.dll weiter (Befund B-1).
#
#   2. Paige32d.dll <- Kopie von Eudora71\Bin\Release\Paige32.dll
#      Im Paket 1.0.2 lag die DEBUG-Fassung von Paige. Die braucht MSVCR71D.dll,
#      und deshalb lag auch die her. Beide Fassungen sind ABI-gleich - vier
#      Belege in Eudora71\VC71Bruecke\BEFUND.md, Abschnitt 3, entscheidend
#      _pgAllocateNewRef@20 in beiden. Eudora.exe importiert den DATEINAMEN
#      Paige32d.dll, deshalb wird kopiert und umbenannt statt ersetzt.
#
#   3. msvcr71d.dll und msvcp71d.dll FALLEN WEG.
#      Nach 2. braucht sie niemand mehr. Beide stammten von dll-files.com.
#
#   4. Plugins\*.dll <- Eudora71\Bin\Release\Plugins
#      Im Paket 1.0.2 lagen dort die DEBUG-Fassungen (gemessen: sie importieren
#      MFC71D.DLL und MSVCP71D.dll). Beide Fassungen sind gleichermassen nicht
#      ladbar, weil MFC71 fehlt - aber die Release-Fassungen passen wenigstens
#      zum Rest des Pakets und sparen 12 MB Symboldateien.
#
#   5. laufzeit-holen.ps1 und paket-pruefen.ps1 kommen MIT ins Paket.
#      Ohne die vier VS2022-Debug-Laufzeiten scheitert der Start mit
#      0xc000007b. Das ist am 31.08.2026 genau so passiert.

#   -AusBauverzeichnis   uebernimmt zusaetzlich JEDE EXE und DLL aus
#                        Eudora71\Bin\Debug in das Paket. Nur benutzen, wenn
#                        die Solution VOLLSTAENDIG in Debug|Win32 gebaut wurde -
#                        sonst mischt man frische und alte Stuecke, und
#                        Eudora.exe passt womoeglich nicht mehr zu
#                        EudoraRes.dll. Ohne den Schalter behaelt das Paket die
#                        Binaerdateien der Grundlage; die Aenderungen 1. bis 5.
#                        oben werden immer angewandt.

param(
  [Parameter(Mandatory=$true)][string]$Ziel,
  [string]$Zip,
  [string]$Grundlage,
  [switch]$AusBauverzeichnis,
  [ValidateSet('Debug','Release')][string]$Bauart = 'Debug',
  # Baut auch, wenn ein bekannter Datenverlustweg offen ist. Braucht eine
  # Begruendung, die ins Protokoll geht. Siehe die Schranke unten.
  [string]$TrotzDatenverlust = '',
  # Baut auch, wenn rollen-faellig.pl eine Rolle als ueberfaellig meldet.
  # Braucht ebenfalls eine Begruendung. Der Fall, fuer den es gedacht ist:
  # alle drei Rollen sind gelaufen und melden sich nur deshalb wieder
  # faellig, weil die COMMITS DER ANDEREN in ihren Bereich fallen. Aus
  # dieser Schleife gibt es sonst keinen Ausgang.
    [string]$RollenSindGelaufen = '',
    # Baut auch, wenn ein Agentenauftrag noch offen steht. Braucht eine
    # Begruendung, die ins Protokoll geht. Gedacht fuer den Fall, dass ein
    # Agent ABSICHTLICH weiterlaeuft und seine Arbeit nicht in dieses Paket
    # gehoert - am 14.09.2026 hat Gregor den Bau ausdruecklich angewiesen
    # ("bau 1.0.53"), waehrend PRUEFER an einem anderen Befund arbeitete.
    [string]$AgentLaeuftAbsichtlich = '',
    # Baut auch, wenn der Pruefbericht nicht BESTANDEN meldet (ein Test rot,
    # ein Pruefstandsfall an einem anderen Bau oder nie gelaufen). Braucht
    # eine Begruendung, die ins Protokoll geht.
    [string]$OhnePruefbericht = '',
    # E-248 (07.11.2026): ein eigener Bau aus einem Klon - fuer sich selbst
    # oder einen Fork. Ueberspringt die Schranken der ARBEITSWEISE dieses
    # Projekts (Datenverlust-Liste in BEFUNDE, Spurmarken, Doku-Takt samt
    # Testplan-Voraussetzungen, Rollen und Abgleich VERSION/Version.h,
    # Standzeilen, Befundurteile, Verweise, laufende Agenten) und baut
    # trotz nicht BESTANDENEM Pruefbericht (der Bericht laeuft trotzdem und
    # kommt ins Paket). Die technischen Schritte bleiben: jede ausfuehrbare
    # Datei aus dem Release-Bau, keine Debug-Laufzeit. Gemessen an einer
    # Klonprobe: ohne den Schalter weisen diese Schranken nacheinander ab
    # (Rollen, CHANGELOG-Abschnitt, lueckenlose Nummer, Standzeile).
    [string]$EigenerBau = ''
)
if ($EigenerBau) {
  if ($EigenerBau.Trim().Length -lt 5) { Write-Host '  -EigenerBau braucht eine Begruendung (mindestens 5 Zeichen).'; exit 2 }
  # PRUEFER-108 K1: Vorgabe ist -Bauart Debug - ohne Release entstuende still
  # ein Debug-Paket (Schritt 7 und 8 entfallen dann).
  if ($Bauart -ne 'Release') { Write-Host '  -EigenerBau nur mit -Bauart Release (sonst entstuende ein Debug-Paket ohne die Pruefung auf Debug-Laufzeit).'; exit 2 }
  Write-Host ''
  Write-Host ('  EIGENER BAU: Schranken der Projekt-Arbeitsweise uebersprungen - ' + $EigenerBau.Trim())
  Write-Host ''
  if (-not $OhnePruefbericht) { $OhnePruefbericht = 'eigener Bau: ' + $EigenerBau.Trim() }
}

# --- Schranke: kein Paket bei offenem Datenverlustweg ----------------------
#
# Am 10.09.2026 ist Gregors Postfach auf dem Server geleert worden. Ich hatte
# den Weg dorthin am selben Vormittag gefunden und beschrieben - und dann ein
# Paket ausgeliefert, das nur EINEN von zwei Wegen sperrt, mit der
# Aufforderung zu testen. Das Testen hat den Verlust ausgeloest.
#
# Der Fehler war nicht die Analyse, sondern die Auslieferung.
$pruefer = Join-Path (Split-Path -Parent $PSCommandPath) 'pruefe-datenverlust.pl'
if (-not $EigenerBau -and (Test-Path -LiteralPath $pruefer)) {

  # perl wird GESUCHT, nicht vorausgesetzt. Beim ersten Lauf am 10.09.2026
  # stand es im Kindprozess nicht im Suchpfad; der Aufruf schlug fehl, und
  # die Schranke wies ab - richtig herum, aber aus dem falschen Grund. Eine
  # Schranke, die aus Versehen abweist, wird abgeschaltet.
  $perl = (Get-Command perl -ErrorAction Ignore).Source
  if (-not $perl) {
    foreach ($k in @(
        'C:\Program Files\Git\usr\bin\perl.exe',
        'C:\Program Files (x86)\Git\usr\bin\perl.exe',
        'C:\Strawberry\perl\bin\perl.exe')) {
      if (Test-Path -LiteralPath $k) { $perl = $k; break }
    }
  }

  if (-not $perl) {
    # FAIL CLOSED: ohne Pruefung kein Paket. Der ganze Zweck ist, nicht
    # blind auszuliefern - "Werkzeug fehlt" ist kein Freibrief.
    Write-Host ''
    Write-Host '  KEIN PAKET: perl nicht gefunden, die Datenverlust-Pruefung'
    Write-Host '  konnte nicht laufen. Ohne sie wird nicht ausgeliefert.'
    Write-Host ''
    exit 1
  }

  & $perl $pruefer
  if ($LASTEXITCODE -ne 0) {
    if ($TrotzDatenverlust.Trim().Length -lt 10) {
      Write-Host ''
      Write-Host '  KEIN PAKET. Erst den Weg schliessen, dann ausliefern.'
      Write-Host '  Wer es trotzdem muss:  -TrotzDatenverlust "<Begruendung>"'
      Write-Host ''
      exit 1
    }
    Write-Host ('  TROTZDEM GEBAUT, Begruendung: ' + $TrotzDatenverlust)
  }
}

# --- Schranke: kein Paket mit einer nie ausgewerteten Spurmarke ------------
#
# Die Spurmarken zu E-70 lagen seit Paket 1.0.37 im Bau. Ausgewertet wurden
# sie zum ersten Mal an 1.0.40 - dazwischen sind 1.0.38, 1.0.39 und 1.0.40
# gebaut und ausgeliefert worden, jedes mit der Bitte an Gregor, etwas
# ANDERES zu pruefen. Als das Protokoll endlich gelesen wurde, sagte es in
# zwei Zeilen alles: 40 mal "E-70 gesichert", 0 mal "E-70 geladen".
#
# Eine eingebaute Messung, die niemand ausliest, ist keine Messung. Der
# Moment, an dem sie ausgelesen gehoert, ist das naechste Paket - also hier.
$spurpruefer = Join-Path (Split-Path -Parent $PSCommandPath) 'spuren-auswerten.pl'
if (-not $EigenerBau -and (Test-Path -LiteralPath $spurpruefer)) {

  # perl wird auch hier GESUCHT, nicht vorausgesetzt - und wenn es fehlt,
  # wird nicht gebaut. Dieselbe Begruendung wie bei der Schranke darueber:
  # "Werkzeug fehlt" ist kein Freibrief.
  $perlS = (Get-Command perl -ErrorAction Ignore).Source
  if (-not $perlS) {
    foreach ($k in @(
        'C:\Program Files\Git\usr\bin\perl.exe',
        'C:\Program Files (x86)\Git\usr\bin\perl.exe',
        'C:\Strawberry\perl\bin\perl.exe')) {
      if (Test-Path -LiteralPath $k) { $perlS = $k; break }
    }
  }

  if (-not $perlS) {
    Write-Host ''
    Write-Host '  KEIN PAKET: perl nicht gefunden, die Spurmarken-Pruefung'
    Write-Host '  konnte nicht laufen. Ohne sie wird nicht ausgeliefert.'
    Write-Host ''
    exit 1
  }

  & $perlS $spurpruefer
  if ($LASTEXITCODE -ne 0) {
    Write-Host ''
    Write-Host '  KEIN PAKET. Erst das Protokoll der letzten Fassung auf diese'
    Write-Host '  Marke hin lesen und das Ergebnis in Befunde\SPURMARKEN.md'
    Write-Host '  eintragen - oder die Marke ausbauen. Soll sie bewusst ohne'
    Write-Host '  Auswertung weiterlaufen, gehoert in die Spalte "ausgewertet":'
    Write-Host '      entfaellt: <Begruendung>'
    Write-Host ''
    exit 1
  }
}

# --- Schranke: kein Paket ohne beschriebene Fassung ------------------------
#
# Gregor am 11.09.2026, nachdem Release v1.0.47 gebaut, gemergt und
# veroeffentlicht war und er DANACH nach dem Lektor fragen musste:
#
#   "nein, lektor sollte vor dem commit und merge fertig sein, nicht
#    hinterher laufen - vor allem nicht auf meine nachfrage!"
#
# und kurz darauf: "jedes mal das gleiche chaos bei dir."
#
# Die Ursache ist ein fehlender AUSLOESER, keine Nachlaessigkeit im
# Einzelfall. Lektor, Pruefer und Chronist liefen, weil Gregor fragte. Der
# Moment, an dem die Doku stehen muss, ist das Paket - also hier, an
# derselben Stelle wie die Spurmarken-Schranke darueber.
$dokupruefer = Join-Path (Split-Path -Parent $PSCommandPath) 'pruefe-doku-takt.pl'
if (-not $EigenerBau -and (Test-Path -LiteralPath $dokupruefer)) {

  $perlD = (Get-Command perl -ErrorAction Ignore).Source
  if (-not $perlD) {
    foreach ($k in @(
        'C:\Program Files\Git\usr\bin\perl.exe',
        'C:\Program Files (x86)\Git\usr\bin\perl.exe',
        'C:\Strawberry\perl\bin\perl.exe')) {
      if (Test-Path -LiteralPath $k) { $perlD = $k; break }
    }
  }

  if (-not $perlD) {
    Write-Host ''
    Write-Host '  KEIN PAKET: perl nicht gefunden, die Doku-Pruefung konnte'
    Write-Host '  nicht laufen. Ohne sie wird nicht ausgeliefert.'
    Write-Host ''
    exit 1
  }

  & $perlD $dokupruefer
  if ($LASTEXITCODE -ne 0) {
    Write-Host ''
    Write-Host '  KEIN PAKET. Erst den CHANGELOG-Abschnitt fuer diese Fassung'
    Write-Host '  schreiben und den Abschnitt "Noch offen" nachziehen -'
    Write-Host '  VOR dem Paket, nicht auf Nachfrage danach.'
    Write-Host ''
    exit 1
  }

  # --- Schranke: kein Paket mit einem Handtest, dem eine Voraussetzung fehlt -
  #
  # Gregor am 06.11.2026 (Testplan 7.2.2.136, Schritt 2/3, E-239: das
  # Messskript setzt Alert=1 selbst, der Schritt fuer Gregor nannte es nicht,
  # bei ihm stand Alert=0): "deine anweisungen waren und sind immer noch
  # unvollstaendig ... dummerweise hast du es wieder nicht geprueft, sondern
  # mich testen lassen." Die Lehre stand seit dem 31.08.2026 da, ohne Schranke.
  # Der Testplan wird VOR dem Bau geschrieben, also wird er hier gelesen.
  $voraussetzungspruefer = Join-Path (Split-Path -Parent $PSCommandPath) 'testplan-voraussetzungen.pl'
  & $perlD $voraussetzungspruefer
  if ($LASTEXITCODE -ne 0) {
    Write-Host ''
    Write-Host '  KEIN PAKET. Ein Schritt im Testplan verlangt eine Einstellung, die'
    Write-Host '  das Messskript am Pruefstand selbst stellt, nennt sie aber nicht.'
    Write-Host '  Erst den Testschritt ergaenzen. Vor der Anleitung an Gregor zusaetzlich:'
    Write-Host '      perl tools/testplan-voraussetzungen.pl --ini <sein Mailverzeichnis.zip>'
    Write-Host ''
    exit 1
  }


  # --- Schranke: kein Paket, solange eine Rolle ueberfaellig ist ----------
  #
  # rollen-faellig.pl gibt es seit dem 08.09.2026 und es meldet richtig -
  # es war nur nie angeschlossen. In der Lehre stand dazu "noch nicht
  # verdrahtet, weil sie heute abweist - Entscheidung liegt bei Gregor".
  # Am 11.09.2026 hat er entschieden: "du behaeltst den ueberblick, nicht
  # ich." Eine fertige Schranke, die nicht angeschlossen ist, wirkt so
  # wenig wie eine Lehre, die nur Text ist.
  #
  # Wer eine Rolle gerade beauftragt hat, meldet das mit
  #   perl tools/rollen-faellig.pl --laufend LEKTOR
  $rollenpruefer = Join-Path (Split-Path -Parent $PSCommandPath) 'rollen-faellig.pl'
  if (Test-Path -LiteralPath $rollenpruefer) {
    & $perlD $rollenpruefer
    if (($LASTEXITCODE -ne 0) -and ($RollenSindGelaufen.Trim().Length -ge 10)) {
      Write-Host ''
      Write-Host '  Die Rollen-Schranke ist bewusst uebergangen worden:'
      Write-Host ("    " + $RollenSindGelaufen.Trim())
      Write-Host ''
    }
    elseif ($LASTEXITCODE -ne 0) {
      Write-Host ''
      Write-Host '  KEIN PAKET, solange eine Rolle ueberfaellig ist. Lektor,'
      Write-Host '  Pruefer und Chronist gehoeren VOR die Auslieferung -'
      Write-Host '  nicht auf Gregors Nachfrage danach.'
      Write-Host ''
      Write-Host '  Laeuft eine Rolle schon? Dann melden mit:'
      Write-Host '      perl tools/rollen-faellig.pl --laufend LEKTOR'
      Write-Host ''
      exit 1
    }
  }
}


# --- Schranke: keine Datei, die einen Stand behauptet, den sie nicht hat --
#
# Gregor am 11.09.2026, auf Intern/LEKTORAT.md zeigend: "ich fragte, ob alles
# aktualisiert ist, du sagst, ja. war es der letzte 'Siebter Durchgang -
# 07.09.2026'? danach nichts mehr?" - Meine Antwort war falsch: gemessen
# hatte ich 21 von 47 MDs.
$standpruefer = Join-Path (Split-Path -Parent $PSCommandPath) 'pruefe-stand-md.pl'
if (-not $EigenerBau -and (Test-Path -LiteralPath $standpruefer)) {

  $perlM = (Get-Command perl -ErrorAction Ignore).Source
  if (-not $perlM) {
    foreach ($k in @(
        'C:\Program Files\Git\usr\bin\perl.exe',
        'C:\Program Files (x86)\Git\usr\bin\perl.exe',
        'C:\Strawberry\perl\bin\perl.exe')) {
      if (Test-Path -LiteralPath $k) { $perlM = $k; break }
    }
  }

  if (-not $perlM) {
    Write-Host ''
    Write-Host '  KEIN PAKET: perl nicht gefunden, die Stand-Pruefung konnte'
    Write-Host '  nicht laufen. Ohne sie wird nicht ausgeliefert.'
    Write-Host ''
    exit 1
  }

  & $perlM $standpruefer
  if ($LASTEXITCODE -ne 0) {
    Write-Host ''
    Write-Host '  KEIN PAKET. Erst die Standangaben nachziehen und die'
    Write-Host '  Rollenhistorien fortschreiben - VOR dem Merge, nicht'
    Write-Host '  auf Nachfrage danach.'
    Write-Host ''
    exit 1
  }
}


# --- Schranke: kein Dokument darf einen offenen Befund fuer erledigt -------
#     erklaeren (Fehlerklasse E-109: Schranken, die in keinem Haken hingen)
#
# Am 12.10.2026 gemessen: pruefe-befundurteile.pl hing in KEINEM Haken und
# war auf main rot. Drei Widersprueche standen dort - E-112 galt in README
# und ZIEL als behoben, waehrend Intern/BEFUNDE.md ihn seit dem 18.09.2026 als
# WIEDER OFFEN fuehrt, von Gregor mit Bildschirmfoto widerlegt. Eine
# Schranke, die niemand aufruft, ist keine.
$urteilspruefer = Join-Path (Split-Path -Parent $PSCommandPath) 'pruefe-befundurteile.pl'
if (-not $EigenerBau -and (Test-Path -LiteralPath $urteilspruefer)) {

  $perlU = (Get-Command perl -ErrorAction Ignore).Source
  if (-not $perlU) {
    foreach ($k in @(
        'C:\Program Files\Git\usr\bin\perl.exe',
        'C:\Program Files (x86)\Git\usr\bin\perl.exe',
        'C:\Strawberry\perl\bin\perl.exe')) {
      if (Test-Path -LiteralPath $k) { $perlU = $k; break }
    }
  }

  if (-not $perlU) {
    Write-Host ''
    Write-Host '  KEIN PAKET: perl nicht gefunden, die Urteilspruefung konnte'
    Write-Host '  nicht laufen. Ohne sie wird nicht ausgeliefert.'
    Write-Host ''
    exit 1
  }

  # FindBin im Git-Perl versteht keinen Backslash-Pfad und suchte die
  # Hilfsdatei im Arbeitsverzeichnis (13.10.2026, Paket 1.0.85 abgewiesen
  # mit "Can't locate .../Eudora7.2/verweise-filtern.pl").
  & $perlU ($urteilspruefer -replace '\\', '/')
  if ($LASTEXITCODE -ne 0) {
    Write-Host ''
    Write-Host '  KEIN PAKET. Ein Dokument erklaert einen Befund fuer erledigt,'
    Write-Host '  den Intern/BEFUNDE.md offen fuehrt. Erst die Stelle berichtigen.'
    Write-Host ''
    exit 1
  }
}


# --- Schranke: jede genannte Kennung ist ein Link auf ihre Urteilszeile ----
#
# Gregor am 12.10.2026: "mein anliegen ist, dass man sich schneller zurecht
# findet, nicht die uebersicht verliert und die infos nicht ueberall
# verteilt sind, wo man sie muehsam erst zusammen suchen muss." Ohne diese
# Schranke verfaellt das mit der ersten neu geschriebenen Zeile wieder.
$verweispruefer = Join-Path (Split-Path -Parent $PSCommandPath) 'befunde-verlinken.pl'
if (-not $EigenerBau -and (Test-Path -LiteralPath $verweispruefer)) {

  $perlV = (Get-Command perl -ErrorAction Ignore).Source
  if (-not $perlV) {
    foreach ($k in @(
        'C:\Program Files\Git\usr\bin\perl.exe',
        'C:\Program Files (x86)\Git\usr\bin\perl.exe',
        'C:\Strawberry\perl\bin\perl.exe')) {
      if (Test-Path -LiteralPath $k) { $perlV = $k; break }
    }
  }

  if (-not $perlV) {
    Write-Host ''
    Write-Host '  KEIN PAKET: perl nicht gefunden, die Verweispruefung konnte'
    Write-Host '  nicht laufen. Ohne sie wird nicht ausgeliefert.'
    Write-Host ''
    exit 1
  }

  & $perlV $verweispruefer
  if ($LASTEXITCODE -ne 0) {
    Write-Host ''
    Write-Host '  KEIN PAKET. Eine genannte Kennung ist kein Link, oder ein Link'
    Write-Host '  zeigt ins Leere. Nachziehen mit:'
    Write-Host '    perl tools/befunde-verlinken.pl --anker --verlinken'
    Write-Host ''
    exit 1
  }
}

# --- Schranke: kein Paket, solange ein Agentenauftrag offen ist -----------
#
# Gregor am 13.09.2026, mit der Auswertung von 474 Nachrichten: Platz 1 der
# Fehlerliste ist "Zwischenstand nicht gesichert, Wissen geht verloren" mit
# 45 Fundstellen. Sein Satz: "das habe ich mir als deine aussage notiert,
# aber 1 passiert trotzdem!"
#
# Am 11.09.2026 sind zwei Agentenauftraege restlos verlorengegangen: beide
# liefen noch, als die Sitzung endete, und hatten nichts committet. Ein
# Agent ist ein Prozess OHNE SPUR IM REPO, bis er selbst schreibt.
$agentenpruefer = Join-Path (Split-Path -Parent $PSCommandPath) 'agenten-laufen.pl'
if (-not $EigenerBau -and (Test-Path -LiteralPath $agentenpruefer)) {

  $perlA = (Get-Command perl -ErrorAction Ignore).Source
  if (-not $perlA) {
    foreach ($k in @(
        'C:\Program Files\Git\usr\bin\perl.exe',
        'C:\Program Files (x86)\Git\usr\bin\perl.exe',
        'C:\Strawberry\perl\bin\perl.exe')) {
      if (Test-Path -LiteralPath $k) { $perlA = $k; break }
    }
  }

  if ($perlA) {
    & $perlA $agentenpruefer
      if (($LASTEXITCODE -ne 0) -and ($AgentLaeuftAbsichtlich.Trim().Length -ge 10)) {
        Write-Host ''
        Write-Host '  Die Agenten-Schranke ist bewusst uebergangen worden:'
        Write-Host ("    " + $AgentLaeuftAbsichtlich.Trim())
        Write-Host ''
        $global:LASTEXITCODE = 0
      }
      if ($LASTEXITCODE -ne 0) {
        Write-Host ''
        Write-Host '  KEIN PAKET, solange ein Agentenauftrag offen ist.'
        Write-Host '  Hat er geliefert, austragen mit:'
        Write-Host '      perl tools/agenten-laufen.pl --fertig <ROLLE>'
        Write-Host ''
        Write-Host '  Laeuft er ABSICHTLICH weiter und gehoert seine Arbeit nicht in'
        Write-Host '  dieses Paket, dann mit Begruendung:'
        Write-Host '      -AgentLaeuftAbsichtlich "<warum>"'
        Write-Host '  Die Begruendung geht ins Protokoll.'
        Write-Host ''
        exit 1
      }
  }
}

# --- Schranke: kein Paket ohne Pruefbericht ---------------------------------
#
# Gregor am 24.10.2026 an Releases/PRUEFBERICHT.md: "version 0.121? wo ist der
# inhalt? wo sehe ich die tests? warum nicht schon 0.122?" - der Bericht wurde
# von keinem Werkzeug aufgerufen, das Paket 1.0.122 kam ohne ihn heraus
# (LEKTOR-56, L-56.7). Jetzt erzeugt jeder Paketbau ihn neu: Unit-Tests und
# Schranken werden gefahren, die Pruefstandsfaelle aus dem Ergebnisbuch
# gelesen. Meldet er nicht BESTANDEN, gibt es kein Paket - ausser mit
# -OhnePruefbericht "<Begruendung>". Der Bericht kommt mit ins Paket.
$berichtWerkzeug = Join-Path $PSScriptRoot 'pruefbericht.pl'
$perlP = (Get-Command perl -ErrorAction Ignore).Source
if (-not $perlP) {
  foreach ($k in @('C:\Program Files\Git\usr\bin\perl.exe', 'C:\Program Files (x86)\Git\usr\bin\perl.exe', 'C:\Strawberry\perl\bin\perl.exe')) {
    if (Test-Path -LiteralPath $k) { $perlP = $k; break }
  }
}
if (-not $perlP) { Write-Host ''; Write-Host '  KEIN PAKET: perl nicht gefunden, der Pruefbericht konnte nicht entstehen.'; Write-Host ''; exit 1 }
# pruefbericht.pl ruft seinerseits `perl tools/pruefe-tests-gruen.pl` und die
# Schranken-Gegenprobe beim NAMEN auf. Aus PowerShell steht perl nicht im
# Suchpfad; am 02.11.2026 meldete der Bericht deshalb im Paketbau "Bau der
# Testsammlung gescheitert" und "0 von 19 Proben", waehrend derselbe Aufruf
# aus der Bash BESTANDEN (362/19/53) schrieb. Das Verzeichnis von perl kommt
# deshalb HINTEN an den Suchpfad - hinten, damit Windows-Werkzeuge gleichen
# Namens (find, sort) weiter vor denen aus Git\usr\bin stehen.
$perlVerz = Split-Path -Parent $perlP
if (-not (($env:PATH -split ';') -contains $perlVerz)) { $env:PATH = $env:PATH + ';' + $perlVerz }
Push-Location (Split-Path -Parent $PSScriptRoot)
& $perlP ($berichtWerkzeug -replace '\\', '/')
$berichtRc = $LASTEXITCODE
Pop-Location
if ($berichtRc -ne 0) {
  if ($OhnePruefbericht) {
    Write-Host "  Pruefbericht meldet nicht BESTANDEN - trotzdem gebaut: $OhnePruefbericht"
  } else {
    Write-Host ''
    Write-Host '  KEIN PAKET. Der Pruefbericht meldet nicht BESTANDEN - siehe'
    Write-Host '  Releases\PRUEFBERICHT.md. Meist fehlt ein voller Pruefstandslauf am'
    Write-Host '  aktuellen Bau: tools\pruefstaende-auffrischen.ps1, dann'
    Write-Host '  tools\pruefstand-lauf.ps1. Bewusst ohne: -OhnePruefbericht "<warum>"'
    Write-Host ''
    exit 1
  }
}

$ErrorActionPreference = 'Stop'

$wurzel = Split-Path -Parent $PSScriptRoot
$binRel = Join-Path $wurzel 'Eudora71\Bin\Release'
if (-not $Grundlage) { $Grundlage = Join-Path $wurzel 'Releases\Eudora72-1.0.2-lauffaehig.zip' }

if (-not (Test-Path -LiteralPath $Grundlage)) { throw "Grundlage nicht gefunden: $Grundlage" }

Add-Type -AssemblyName System.IO.Compression.FileSystem

if (Test-Path -LiteralPath $Ziel) { Remove-Item -Recurse -Force -LiteralPath $Ziel }
New-Item -ItemType Directory -Force -Path $Ziel | Out-Null
$Ziel = (Resolve-Path -LiteralPath $Ziel).Path

Write-Host "Grundlage auspacken: $Grundlage"
[System.IO.Compression.ZipFile]::ExtractToDirectory($Grundlage, $Ziel)

function Nimm([string]$quelle, [string]$zielname) {
  if (-not (Test-Path -LiteralPath $quelle)) { throw "fehlt: $quelle" }
  $z = Join-Path $Ziel $zielname
  New-Item -ItemType Directory -Force -Path (Split-Path -Parent $z) | Out-Null
  Copy-Item -LiteralPath $quelle -Destination $z -Force
  Write-Host ("  {0,-28} <- {1}" -f $zielname, $quelle)
}
function Weg([string]$name) {
  $z = Join-Path $Ziel $name
  if (Test-Path -LiteralPath $z) { Remove-Item -Force -LiteralPath $z; Write-Host ("  {0,-28} entfernt" -f $name) }
}

# BEFUND E-148 (24.10.2026): die Grundlage traegt rootcerts.p7b vom 30.08.2026
# mit vier eMudhra-Wurzeln, unter denen am 20.10.2026 acht kompromittierte
# Zwischenzertifikate bekannt wurden. QCSSL prueft keine Sperrlisten; die
# Datei aus Releases\1.0 (erzeugt von rootcerts-erzeugen.ps1 mit
# Ausschlussliste) wird deshalb IMMER darueber gelegt - unabhaengig davon,
# ob aus dem Bauverzeichnis gepackt wird. Bewacht von TestE148.cpp.
Write-Host ''
Write-Host 'Wurzelzertifikate (E-148)'
Nimm (Join-Path $wurzel 'Releases\1.0\rootcerts.p7b') 'rootcerts.p7b'

Write-Host ''
Write-Host 'Pruefbericht dieses Stands (Gregor: "wo sehe ich die tests?")'
Nimm (Join-Path $wurzel 'Releases\PRUEFBERICHT.md') 'PRUEFBERICHT.md'

if ($AusBauverzeichnis) {
  $binBau = Join-Path $wurzel ('Eudora71\Bin\' + $Bauart)
  if (-not (Test-Path -LiteralPath $binBau)) { throw "kein Bauverzeichnis: $binBau" }
  Write-Host ''
  Write-Host "0. Frische Bauergebnisse aus $binBau"
  # NUR diese Liste, und zwar mit Absicht.
  #
  # In Bin\Debug liegen NICHT nur eigene Bauergebnisse, sondern auch die
  # vorgebauten Fremd-DLLs von 2006 in ihrer DEBUG-Fassung: DirServ, EudoraBk,
  # EuMemMgr, ISock, Ldap, Ph, Paige32d. Die verlangen MSVCR71D.dll und
  # MFC71D.DLL - beides nicht verteilbar. Wer das ganze Verzeichnis
  # uebernimmt, baut sich genau den Fehler zurueck, an dem Paket 1.0.1
  # gescheitert ist (Befund S-1). Gemessen: paket-pruefen.ps1 meldet dann
  # "MSVCR71D.dll fehlt und wird beim Start gebraucht - von: EuMemMgr.dll".
  #
  # QCSSL.dll steht im DEBUG-Bau bewusst NICHT in der Liste: die Fassung in
  # der Grundlage ist 2.920.960 B, die aus Bin\Debug 4.645.376 B. Das sind
  # verschiedene Bauarten, und welche ausgeliefert gehoert, ist UNGEPRUEFT.
  #
  # Im RELEASE-Bau gilt das nicht: dort ist die DLL 2.921.472 B, also 512
  # Byte groesser als die Grundlage - dieselbe Bauart. Sie MUSS dann mit,
  # sonst geht jede Aenderung an QCSSL ins Leere. Gemessen am 11.09.2026:
  # der Zertifikats-Patch aendert ausschliesslich qccertificate.cpp, der Bau
  # erzeugte eine frische QCSSL.dll - und im Paket lag die alte vom 30.08.
  # Aufgefallen nur am Zeitstempel; paket-pruefen.ps1 kennt die Datei nicht.
  $eigene = @(
    'Eudora.exe', 'EudoraRes.dll', 'EuLang.dll', 'Imap.dll',
    'QCSocket.dll', 'QCUtils.dll', 'plstclnt.dll'
  )
  if ($Bauart -eq 'Release') { $eigene += 'QCSSL.dll' }
  $n = 0
  foreach ($d in $eigene) {
    $q = Join-Path $binBau $d
    if (Test-Path -LiteralPath $q) {
      Copy-Item -LiteralPath $q -Destination (Join-Path $Ziel $d) -Force
      Write-Host ("  {0,-28} uebernommen" -f $d)
      $n++
    } else {
      Write-Host ("  {0,-28} NICHT gebaut - die Fassung der Grundlage bleibt stehen" -f $d) -ForegroundColor Yellow
    }
  }
  Write-Host ("  {0} von {1} uebernommen" -f $n, $eigene.Count)
  Write-Host '  ACHTUNG: Eudora.exe und EudoraRes.dll gehoeren zusammen. Wenn nur'
  Write-Host '  eine von beiden frisch ist, koennen Ressourcennummern auseinanderlaufen.'
}

Write-Host ''
Write-Host '1. Laufzeitbruecke statt Fremddatei'
Nimm (Join-Path $binRel 'msvcr71.dll') 'msvcr71.dll'

Write-Host ''
Write-Host '2. Paige'
# Der Debug-Bau importiert den DATEINAMEN Paige32d.dll, der Release-Bau
# Paige32.dll (Eudora.vcxproj:94 bzw. :144, Paige32d.lib gegen Paige32.lib).
# Beide Fassungen sind ABI-gleich - vier Belege in
# Eudora71\VC71Bruecke\BEFUND.md, Abschnitt 3. Deshalb dieselbe Datei,
# einmal unter jedem Namen; welcher gebraucht wird, haengt an der Bauart.
Nimm (Join-Path $binRel 'Paige32.dll') 'Paige32d.dll'
if ($Bauart -eq 'Release') { Nimm (Join-Path $binRel 'Paige32.dll') 'Paige32.dll' }

Write-Host ''
Write-Host '3. Fremddateien von dll-files.com entfernen'
Weg 'msvcr71d.dll'
Weg 'msvcp71d.dll'

Write-Host ''
Write-Host '4. Plugins: Release-Fassungen, ohne Symboldateien'
# EudoraUnicodeFix ist ein Zusatz von rjsdotorg, BSD-3-Clause, NICHT unser
# Code. Er repariert Nachrichten, die mit kaputten Umlauten im Postfach
# liegen - die Luecke, die unsere eigenen Behebungen offen lassen: sie
# verhindern neuen Schaden beim Abrufen, heilen aber nichts Gespeichertes.
#
# Er geht MIT WARNUNG hinaus. Gregor am 22.10.2026: "wir koennen das plug-in
# bei uns als add-on aufnehmen mit der warnung, dass es beim speichern evtl.
# inhalte verfaelscht." Der Grund dafuer liegt bei UNS (Befund E-136): nach
# der Reparatur zeigt Eudora Zeichen an, die es sonst streicht, und verliert
# sie beim Schreiben ins Postfach. Die Warnung steht in
# EudoraUnicodeFix-LIESMICH.txt und MUSS mitgehen - deshalb steht sie hier
# in derselben Liste wie die DLL und nicht irgendwo daneben.
foreach ($p in @('SMIME.dll','SpamHeaders.dll','SpamWatch.dll',
                 'EudoraUnicodeFix.dll',
                 'EudoraUnicodeFix-LIESMICH.txt',
                 'EudoraUnicodeFix-LIZENZ.txt')) {
  Nimm (Join-Path $binRel "Plugins\$p") "Plugins\$p"
}
Get-ChildItem -LiteralPath (Join-Path $Ziel 'Plugins') -Filter *.pdb -ErrorAction Ignore |
  ForEach-Object { Remove-Item -Force -LiteralPath $_.FullName; Write-Host ("  Plugins\{0,-19} entfernt" -f $_.Name) }

Write-Host ''
Write-Host '5. Werkzeuge ins Paket'
Nimm (Join-Path $PSScriptRoot 'laufzeit-holen.ps1') 'laufzeit-holen.ps1'
Nimm (Join-Path $PSScriptRoot 'paket-pruefen.ps1')  'paket-pruefen.ps1'
# Der Starter MUSS mit. Ohne ihn bekommt Eudora beim ersten Start das
# Mailverzeichnis nicht uebergeben und legt eine leere Einrichtung an
# (Befund E-6). Im Paket 1.0.13 hat er zuerst gefehlt, weil das
# Grundlagen-ZIP ihn nicht enthaelt und hier niemand ihn nachgereicht hat -
# paket-pruefen.ps1 hat es gemeldet und damit seinen Zweck erfuellt. Damit es
# nicht wiederkommt, kommt er jetzt aus tools\ statt aus der Grundlage.
Nimm (Join-Path $PSScriptRoot 'Eudora starten.cmd') 'Eudora starten.cmd'
# Vorgaben fuer NEUE Konten. Eudora liest DEudora.ini aus dem Verzeichnis der
# EXE (SetupINIFilename, Eudora71\Eudora\rs.cpp:1359-1368) und nimmt die Werte
# dort VOR den eingebauten Vorgaben aus EudoraRes.rc (GetDefaultIniSetting,
# rs.cpp:357-385). Ohne diese Datei legt der Kontoassistent jedes Konto mit
# "If Available, STARTTLS" an und OHNE "Leave mail on server" - dann loescht
# Eudora die abgeholten Nachrichten auf dem Server. Gregor am 07.09.2026: "zum
# testen ist es wichtig, sonst werden die mails abgerufen und geloescht, wenn
# ich nicht dran denke."
Nimm (Join-Path $PSScriptRoot 'DEudora.ini') 'DEudora.ini'

# Hilfeseiten fuer das Menue Help (Keyboard Shortcuts, Settings Reference).
# Gregor am 02.11.2026: "das dann einfach als HTML im default browser
# anzeigen". Eudora sucht sie in Hilfe\ neben Eudora.exe
# (CMainFrame::HilfeSeiteOeffnen, mainfrm.cpp) und meldet, wenn eine fehlt.
# Sie werden bei JEDEM Paket frisch aus Doku\FUNKTIONEN.md erzeugt
# (tools\hilfe-html.pl). Ohne perl oder bei einem Fehler des Erzeugers
# bricht der Bau ab - ein Paket, dessen Menueeintrag nur eine
# Fehlermeldung zeigt, soll nicht still entstehen.
Write-Host ''
Write-Host '5b. Hilfeseiten (Help -> Keyboard Shortcuts / Settings Reference)'
$perlH = (Get-Command perl -ErrorAction Ignore).Source
if (-not $perlH) {
  foreach ($k in @(
      'C:\Program Files\Git\usr\bin\perl.exe',
      'C:\Program Files (x86)\Git\usr\bin\perl.exe',
      'C:\Strawberry\perl\bin\perl.exe')) {
    if (Test-Path -LiteralPath $k) { $perlH = $k; break }
  }
}
if (-not $perlH) {
  Write-Host ''
  Write-Host '  KEIN PAKET: perl nicht gefunden, die Hilfeseiten (Hilfe\*.html)'
  Write-Host '  konnten nicht erzeugt werden. Ohne sie zeigt Help -> Keyboard'
  Write-Host '  Shortcuts / Settings Reference nur eine Fehlermeldung.'
  Write-Host ''
  exit 1
}
$hilfeZiel = Join-Path $Ziel 'Hilfe'
# --fassung setzt die Nummer im Seitenkopf. Die Verweise auf oeffentliche
# Doku zeigen auf den Commit der Quelle, nicht auf die Marke v<VERSION> -
# die gibt es beim Paketbau noch nicht (PRUEFER-84 N2, LEKTOR-130 L-130.9).
$hilfeArgs = @(((Join-Path $PSScriptRoot 'hilfe-html.pl') -replace '\\', '/'), ($hilfeZiel -replace '\\', '/'))
$versionDatei = Join-Path $wurzel 'VERSION'
if (Test-Path -LiteralPath $versionDatei) {
  $hilfeFassung = ([IO.File]::ReadAllText($versionDatei)).Trim()
  if ($hilfeFassung -match '^\d+(\.\d+){1,3}$') { $hilfeArgs += @('--fassung', $hilfeFassung) }
}
& $perlH @hilfeArgs
if ($LASTEXITCODE -ne 0) {
  Write-Host ''
  Write-Host ("  KEIN PAKET: tools\hilfe-html.pl meldete Rueckgabe {0} - die" -f $LASTEXITCODE)
  Write-Host '  Hilfeseiten fehlen. Meldung oben lesen; meist fehlt ein Abschnitt'
  Write-Host '  in Doku\FUNKTIONEN.md oder die Ueberschrift wurde umbenannt.'
  Write-Host ''
  exit 1
}
foreach ($h in @('Tastenkuerzel.html', 'Einstellungen.html')) {
  $hp = Join-Path $hilfeZiel $h
  if (-not (Test-Path -LiteralPath $hp) -or (Get-Item -LiteralPath $hp).Length -lt 2000) {
    Write-Host ''
    Write-Host ("  KEIN PAKET: Hilfe\{0} fehlt oder ist zu klein, obwohl der Erzeuger" -f $h)
    Write-Host '  Rueckgabe 0 meldete.'
    Write-Host ''
    exit 1
  }
  Write-Host ("  Hilfe\{0,-23} {1} B" -f $h, (Get-Item -LiteralPath $hp).Length)
}

#
# BEFUND E-108: der Protokollschalter gehoert INS PAKET.
#
# Die Mailverzeichnis\Eudora.ini stammt aus dem Grundlagen-ZIP und kennt
# LogLevel nicht. Gregors erstes Absturzprotokoll zu 1.0.71 war deshalb
# leer - die Marken zu E-95, E-101, E-103 und E-106 haengen alle an
# DEBUG_MASK_MISC (0x8000), und der ist in der Vorgabe aus. Er musste die
# Zeile von Hand eintragen, bevor ueberhaupt etwas zu sehen war. Der
# PRUEFER hat denselben Mangel als P-43 gemeldet.
#
# 58527 = 0xE49F und enthaelt 0x8000. Der Abschnitt ist [Debug], nicht
# [Settings] - massgeblich ist GetSectionID (Eudora71\Eudora\rs.cpp:89-97),
# und tools\pruefe-ini-abschnitte.pl hat den ersten Anlauf abgewiesen.
#
$paketIni = Join-Path $Ziel 'Mailverzeichnis\Eudora.ini'
if (Test-Path -LiteralPath $paketIni) {
  $iniText = [System.IO.File]::ReadAllText($paketIni, [System.Text.Encoding]::GetEncoding(28591))
  if ($iniText -notmatch '(?m)^\s*LogLevel\s*=') {
    if ($iniText -notmatch '(?m)^\[Debug\]') {
      if ($iniText -notmatch "`r`n$") { $iniText += "`r`n" }
      $iniText += "`r`n[Debug]`r`n"
    }
    $iniText = $iniText -replace '(?m)^\[Debug\]\r?\n', "[Debug]`r`nLogLevel=58527`r`n"
    [System.IO.File]::WriteAllText($paketIni, $iniText, [System.Text.Encoding]::GetEncoding(28591))
    Write-Host '  Eudora.ini                   LogLevel=58527 in [Debug] ergaenzt (E-108)'
  } else {
    Write-Host '  Eudora.ini                   LogLevel stand schon drin'
  }
}

#
# Header-Anzeige (29.12.2026): read.css = das Stylesheet der Anzeigedateien
#
# CTridentView::WriteTempFile (TridentView.cpp:1315-1341) oeffnet ZUERST
# EudoraDir+"read.css" und nimmt den Inhalt als Format-String (drei %s:
# MessageFont, FixedFont, ExcerptBars); erst wenn die Datei fehlt, greift
# der Rueckgriff auf GetIniString(10087) (INI bzw. Resource). Der Kommentar
# im Code (Zeile 1358) sagt es aus: "a read.css in the Eudora directory
# replaces that resource entirely" - das ist der von Eudora vorgesehene
# Override-Weg, kein Workaround.
#
# WARUM ZWINGEND: Das Stylesheet traegt die SPAN.EUDORAHEADER-Regel mit
# line-height:normal. Die GMX-Sicherheitsmail bringt ein zweites <body> mit
# line-height:0 in den Body des Anzeigedokuments (E-86 loggt
# BODY-Elemente=1, Hintergrund=#fdfefc); alles ohne eigenes line-height
# kollabiert auf Hoehe null, die Kopfzeilen werden unsichtbar. Der
# Rueckgriffsweg 10087 ist in diesem Build zur Laufzeit nicht verlaesslich
# (Session 00:06: String 558 Z in der DLL, INI sauber, Block trotzdem leer;
# 10083 ging ueber dasselbe GetIniString und lief) - read.css umgeht das
# und ist der robuste Pfad.
#
# ZIELORT: EudoraDir ist zur Laufzeit das Mailverzeichnis (verifiziert am
# 29.12.2026 im Test), NICHT der Ordner der EXE. Deshalb hier und nicht in
# Schritt 0. Schritt 8 faehrt das Mailverzeichnis aus, die Datei ueberlebt
# die Pruefung auf Debug-Laufzeit.
#
# Quelle: Eudora71\read.css, im Repository eingecheckt. Nimm() bricht ab,
# wenn die Datei fehlt - das Stylesheet ist zwingend, nicht optional.

Write-Host ''
Write-Host 'read.css (Stylesheet der Anzeigedateien, EudoraDir = Mailverzeichnis)'
Nimm (Join-Path $wurzel 'Eudora71\read.css') 'Mailverzeichnis\read.css'

$liesmich = Join-Path $wurzel 'Releases\1.0.3\LIESMICH.txt'
if (Test-Path -LiteralPath $liesmich) {
  Write-Host ''
  Write-Host '6. LIESMICH.txt der Fassung 1.0.3'
  Nimm $liesmich 'LIESMICH.txt'
}

# E-248 (07.11.2026): was Schritt 7 aus dem Redist-Ordner von Visual Studio
# legt, gibt es nach einem frischen Klon im Bauverzeichnis nicht - Schritt 8
# sucht es dort deshalb nicht (vorher Abbruch "mfc140.dll ... kein
# Gegenstueck"; im Hauptordner lagen nur alte, nicht versionierte Kopien).
$ausRedist = @()
if ($Bauart -eq 'Release') {
  $ausRedist = @('mfc140.dll', 'msvcp140.dll', 'vcruntime140.dll')
  Write-Host ''
  Write-Host '7. Verteilbare Laufzeit von Visual C++ 2022 (nur bei -Bauart Release)'
  # Diese drei DUERFEN weiterverteilt werden - anders als die Debug-Fassungen
  # mfc140d.dll / msvcp140d.dll / vcruntime140d.dll / ucrtbased.dll, die bei
  # Visual Studio im Ordner "debug_nonredist" liegen. Genau daran ist Paket
  # 1.0.2 mit 0xc000007b gescheitert (Befund F-1).
  #
  # ucrtbase.dll wird NICHT beigelegt: die liegt Windows 10 selbst bei.
  $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
  if (-not (Test-Path -LiteralPath $vswhere)) { throw "vswhere.exe nicht gefunden: $vswhere" }
  $vsPfad = & $vswhere -latest -property installationPath
  if (-not $vsPfad) { throw 'keine Visual-Studio-Installation gefunden' }
  $redist = Join-Path $vsPfad 'VC\Redist\MSVC'
  $ver = Get-ChildItem -LiteralPath $redist -Directory |
         Where-Object { $_.Name -match '^\d+\.' } |
         Sort-Object { [version]$_.Name } -Descending | Select-Object -First 1
  if (-not $ver) { throw "keine Redist-Fassung unter $redist" }
  Write-Host ("  Redist-Fassung {0}" -f $ver.Name)
  Nimm (Join-Path $ver.FullName 'x86\Microsoft.VC143.MFC\mfc140.dll')       'mfc140.dll'
  Nimm (Join-Path $ver.FullName 'x86\Microsoft.VC143.CRT\msvcp140.dll')     'msvcp140.dll'
  Nimm (Join-Path $ver.FullName 'x86\Microsoft.VC143.CRT\vcruntime140.dll') 'vcruntime140.dll'
  Write-Host ''
  Write-Host '   laufzeit-holen.ps1 wird nicht gebraucht - entfernt'
  Weg 'laufzeit-holen.ps1'
}

# 8. JEDE ausfuehrbare Datei aus dem Release-Bau ----------------------------
#
# Gregor am 26.10.2026: "warum haben wir eine mischung aus debug und release?
# darf nicht vorkommen!" - Anlass: Paket 1.0.123 stuerzte bei ihm um 10:05
# in ucrtbased.dll ab. Sechs Dateien kamen seit August unveraendert aus der
# Grundlage vom 30.08.2026 und waren DEBUG-Fassungen: NSImport.eif,
# OEImport.eif, OLImport.eif (laden die Debug-Laufzeit), EuShlExt.dll,
# EudoraNS.dll, swEudora.exe (Debug-Laufzeit statisch eingebaut). Der Schritt
# 0 oben nimmt nur eine feste Liste von EXE/DLL, alles andere blieb stehen.
#
# Jetzt gilt: jede Datei im Paket, die am Dateikopf (MZ) als ausfuehrbar zu
# erkennen ist - gleich welche Endung -, wird aus Eudora71\Bin\Release
# genommen. Gibt es dort kein Gegenstueck, bricht der Bau ab, statt die alte
# Fassung stehen zu lassen. Paige32d.dll ist die umbenannte Paige32.dll
# (Schritt 2). Das Mailverzeichnis gehoert dem Anwender und wird nicht
# angefasst. Danach darf keine Datei mehr eine Debug-Laufzeit enthalten.
if ($Bauart -eq 'Release') {
  Write-Host ''
  Write-Host '8. Jede ausfuehrbare Datei aus dem Release-Bau (Gregor 26.10.2026)'
  $debugMuster = '(?i)ucrtbased\.dll|[a-z]+140u?d\.dll|msvc[rp]\d+d\.dll|mfc\d+u?d\.dll|_CrtDbgReport|dbgheap\.c'
  $mailVz = Join-Path $Ziel 'Mailverzeichnis'
  $ersetzt = 0; $gleich = 0
  foreach ($f in @(Get-ChildItem -LiteralPath $Ziel -Recurse -File | Where-Object { -not $_.FullName.StartsWith($mailVz + '\', [System.StringComparison]::OrdinalIgnoreCase) })) {
    $kopf = New-Object byte[] 2
    $fs = [IO.File]::OpenRead($f.FullName); [void]$fs.Read($kopf, 0, 2); $fs.Close()
    if ($kopf[0] -ne 0x4D -or $kopf[1] -ne 0x5A) { continue }
    $rel = $f.FullName.Substring($Ziel.TrimEnd('\').Length + 1)
    if ($ausRedist -contains $rel) { $gleich++; continue }   # E-248: kommt aus Schritt 7
    $quelle = if ($rel -ieq 'Paige32d.dll') { Join-Path $binRel 'Paige32.dll' } else { Join-Path $binRel $rel }
    if (-not (Test-Path -LiteralPath $quelle)) {
      throw ("ABBRUCH: {0} ist ausfuehrbar, hat aber kein Gegenstueck in {1} - die alte Fassung bleibt nicht stehen" -f $rel, $binRel)
    }
    if ((Get-FileHash -LiteralPath $quelle).Hash -ne (Get-FileHash -LiteralPath $f.FullName).Hash) {
      Copy-Item -LiteralPath $quelle -Destination $f.FullName -Force
      Write-Host ("  {0,-28} aus dem Release-Bau ersetzt" -f $rel)
      $ersetzt++
    } else { $gleich++ }
    $inhalt = [Text.Encoding]::ASCII.GetString([IO.File]::ReadAllBytes($f.FullName))
    $treffer = @([regex]::Matches($inhalt, $debugMuster) | ForEach-Object { $_.Value } | Sort-Object -Unique)
    if ($treffer.Count -gt 0) {
      throw ("ABBRUCH: {0} enthaelt Debug-Laufzeit ({1}) - auch die Fassung im Release-Bau" -f $rel, ($treffer -join ', '))
    }
  }
  Write-Host ("  {0} ersetzt, {1} schon gleich, keine Debug-Laufzeit" -f $ersetzt, $gleich)
}

Write-Host ''
Write-Host "Paketverzeichnis steht: $Ziel"

if ($Zip) {
  if (Test-Path -LiteralPath $Zip) { Remove-Item -Force -LiteralPath $Zip }
  [System.IO.Compression.ZipFile]::CreateFromDirectory($Ziel, $Zip)
  $h = (Get-FileHash -LiteralPath $Zip -Algorithm SHA256).Hash.ToLowerInvariant()
  $len = (Get-Item -LiteralPath $Zip).Length
  Write-Host ''
  Write-Host ("ZIP:    {0}" -f $Zip)
  Write-Host ("Groesse {0} B" -f $len)
  Write-Host ("SHA256  {0}" -f $h)
}

Write-Host ''
Write-Host 'Jetzt pruefen:'
Write-Host ("  powershell -ExecutionPolicy Bypass -File tools\paket-pruefen.ps1 -Paket ""{0}""" -f $Ziel)
