---
description: Stel je taal-, afspeel-, download- en privacyvoorkeuren voor Ister in — wat op je zelfgehoste mediaserver staat, reist mee tussen apparaten.
---

# Instellingen

Elke server heeft een eigen tabblad **Instellingen**, gegroepeerd naar hoe ver een instelling reikt: wat met je meereist tussen apparaten, wat alleen hier geldt, wie je afspelen mag zien of sturen, de server zelf, en de app. Elke pagina opent met een regel die zegt waar hij over gaat en waar de instelling geldt.

![Het instellingenoverzicht](../images/nl/settings.png)

## Afspelen

Deze staan op de server, per gebruiker — stel ze één keer in en elk apparaat waarop je inlogt gebruikt ze.

### Taal & ondertiteling

Kies je voorkeurstaal voor **gesproken audio** en voor **ondertiteling**. Biedt een film of aflevering meerdere audiosporen of ondertitels, dan kiest de speler automatisch jouw voorkeuren; per video kun je ze via de spelerknoppen alsnog aanpassen. **Geen ondertiteling in de gesproken taal** onderdrukt ondertitels die je toch niet nodig hebt.

![De pagina met taalvoorkeuren](../images/nl/settings-languages.png)

### Afspelen

Bepaal hoe media naar je wordt gestreamd:

- **Direct afspelen** — speel bestanden ongewijzigd af als je apparaat het formaat aankan, voor de beste kwaliteit en de minste serverbelasting.
- **Transcoderen** — laat de server media waar nodig ter plekke omzetten.
- **Maximale kwaliteit** — begrens de resolutie (bijvoorbeeld op een trage of gebundelde verbinding).
- **Intro's automatisch overslaan** — spring zonder vragen over een herkende intro heen.

![De pagina met afspeelinstellingen](../images/nl/settings-playback.png)

Op Linux heeft de pagina nog een schakelaar, die op deze computer wordt bewaard en niet bij je account: **Surroundgeluid doorgeven**. Normaal decodeert de speler Dolby- en DTS-geluid zelf en speelt het af over zoveel luidsprekers als de uitvoer van je systeem is ingesteld. Met de schakelaar aan geeft hij dat geluid door zoals het in het bestand zit, zodat een receiver of soundbar het decodeert: Dolby Digital, Dolby Digital Plus, Dolby TrueHD, DTS en DTS-HD, met de Dolby Atmos en DTS:X die erin zitten. Hij staat standaard uit.

- De geluidsserver laat alleen de formaten door die voor de uitvoer zijn aangezet. In `pavucontrol` staat dat onder Uitvoerapparaten → Geavanceerd: vink aan wat je receiver decodeert. Wat de uitvoer niet aanneemt, decodeert de speler alsnog zelf; lossless DTS wordt eerst nog als gewone DTS geprobeerd, wat oudere receivers en optische uitgangen wel aannemen.
- Zolang geluid wordt doorgegeven regelt de receiver het volume en staat de volumeschuif uit. Dempen werkt nog wel: de speler decodeert het geluid dan zelf zolang het gedempt is, en dat doet hij ook bij meeluisteren met iemand anders.
- Met **Transcoderen** aan houdt de omgezette video ook het geluid van het bestand (daarvoor is een server nodig die de optie kent; een oudere stuurt stereo).

## Dit apparaat

Anders dan hierboven worden deze instellingen alleen op dit apparaat bewaard; ze reizen niet mee met je account.

### Downloads

Bewaar media op het apparaat om offline af te spelen. De instellingen bepalen **wanneer** er gedownload wordt (elke verbinding, of alleen zonder databundel), in **welke** kwaliteit voor video en audio, of ondertitels meekomen, en hoeveel downloads tegelijk lopen. De **muziekcache** houdt daarnaast recent gespeelde nummers vast binnen een eigen opslagbudget, zonder aan je handmatige downloads te komen.

![De pagina met downloadinstellingen](../images/nl/settings-downloads.png)

### Slaaptimer

Stop het afspelen na een tijd of na een aantal items. Staat de **automatische slaaptimer** aan, dan schakelt de timer zichzelf in tussen de uren die je instelt — handig om jezelf in slaap te luisteren.

![De pagina met de slaaptimer](../images/nl/settings-sleep-timer.png)

### Achtergrond en opstarten

*Linux, Windows en macOS.* Laat Ister doordraaien nadat je het venster sluit, zodat deze computer in de lijst onder [Apparaten](#apparaten) blijft staan en je er vanaf je telefoon of een andere computer iets op kunt starten.

- **In de achtergrond blijven draaien** — het venster sluiten verbergt Ister achter een pictogram in het systeemvak (de menubalk op macOS) in plaats van af te sluiten. Via het menu van dat pictogram open je het venster weer, speel je af of pauzeer je, en sluit je af. Muziek speelt door; een video pauzeert als het venster verdwijnt, en een film die je vanaf een ander apparaat start haalt het venster terug.
- **Starten bij het opstarten van de computer** — start Ister in de achtergrond wanneer je inlogt, zonder een venster te openen.

Echt afsluiten doe je met **Afsluiten** in het menu van het pictogram, met **Ister afsluiten** op deze pagina, of met `Ctrl+Q`.

Sommige bureaubladen tonen geen systeemvakpictogrammen — GNOME heeft daarvoor de extensie *AppIndicator* nodig. Ister draait daar wel gewoon door in de achtergrond: start het opnieuw vanuit het programmaoverzicht om het venster terug te halen.

## Delen & apparaten

### Delen & privacy

Bepaal wie je afspelen mag zien en sturen — de andere kant van [Feestmodus](06-party-mode.md):

- **Nu speelt** — wie mag zien wat je op dit moment afspeelt: iedereen, alleen jij, of bepaalde mensen.
- **Afstandsbediening** — wie je afspelen vanaf hun apparaat mag bedienen: iedereen, alleen jij, bepaalde mensen, of hetzelfde publiek als bij *Nu speelt*.

Zet je het op *alleen ik*, dan blijven je sessies privé en kan niemand ze zien of sturen. Je kunt nog steeds een uitzondering maken voor één sessie vanuit de speler (**Deze sessie delen**).

![De pagina met instellingen voor delen en privacy](../images/nl/settings-sharing.png)

### Apparaten

Elk apparaat waarop je inlogt meldt zich hier aan, met of het nu online is en wat het afspeelt. Vanaf deze pagina start je het afspelen op een ander apparaat of draag je de huidige sessie over, en hernoem of verwijder je apparaten die je niet meer gebruikt.

![De apparatenpagina](../images/nl/settings-devices.png)

### Speelt nu

Een live lijst van alles wat er op dit moment op deze server speelt — dat van jou en, waar mensen dat toestaan, sessies van andere gebruikers. Het is het startpunt om met iemand mee te luisteren.

![De pagina Speelt nu](../images/nl/now-playing.png)

## Server

### Status & onderhoud

De serverpagina geeft het complete beeld van je Ister-server op één plek: om welke server het gaat, op welke nodes hij draait — met hun versie, adres en of ze zich nog melden — waar die nodes op dit moment mee bezig zijn, wat er nog in de wachtrij staat en welke fouten er recent optraden. Handig voor een snelle check of alles draait, en om een scan of transcodering te volgen.

**Nu bezig met** groepeert het werk op waar het bij hoort: één kop per serie, film, album, boek of podcast (met de bibliotheek en de schijf waar het op staat), en daaronder een regel per bestand en stap — zo zie je in één oogopslag dat van *Seinfeld* het bestand *s06e22.mkv* op de ene node zijn ondertitels uitgepakt krijgt terwijl de volgende aflevering op een andere node geanalyseerd wordt. Werk dat nergens specifiek bij hoort (een bibliotheekscan, het herbouwen van de zoekindex) krijgt een kop van zijn eigen soort.

Beheerders vinden onderaan deze pagina ook de onderhoudsacties — zie [Beheer](09-admin.md).

![De serverpagina](../images/nl/settings-cluster.png)

Tik op een node om zijn eigen pagina te openen: of hij online is en hoe lang al, de host waarop hij draait, en zijn **schijven** — elke map die de node bedient, met de bibliotheek waar hij bij hoort, het pad en hoeveel ruimte er nog vrij is (een bijna volle schijf kleurt rood; een pad dat niet gekoppeld is zegt dat). Nodes die andere nodes helpen met zwaar werk, of hun eigen werk uitbesteden, staan dat hier ook, gevolgd door het werk dat op dit moment op deze node draait.

![De pagina van een node](../images/nl/settings-node.png)

### Gebruikers & toegang, Bibliotheek-zichtbaarheid

Beheerders krijgen hier twee extra ingangen om te regelen wie mag inloggen en welke bibliotheken ze bereiken — zie [Beheer](09-admin.md).

## App

**Foutenlog opslaan** schrijft het log van de app naar een bestand; dat is wat je meestuurt bij het melden van een probleem.

De pagina **Over & bronvermelding** vermeldt de externe bronnen — zoals leveranciers van metadata en afbeeldingen — waar de beschrijvingen en covers op deze server vandaan komen, met hun licenties waar de server die doorgeeft. Ook staan er de **open-source licenties** van de app. De app-versie, met de build-commit, staat helemaal onderaan de instellingenlijst.

![De pagina over en bronvermelding](../images/nl/settings-about.png)

## Verder lezen

- Wat deze instellingen doen in de speler: [Afspelen](04-playback.md)
- Gebruikers en bibliotheken beheren (beheerders): [Beheer](09-admin.md)
- Platformspecifieke bijzonderheden: [Platforms](08-platforms.md)
- Games spelen uit een gamebibliotheek: [Games](10-games.md)
- Je foto's, de telefoon-backup en gedeelde albums: [Foto's](11-photos.md)
