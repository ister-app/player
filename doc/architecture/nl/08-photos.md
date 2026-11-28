---
description: Hoe de player fotobibliotheken implementeert — de tijdlijn in buckets en haar controller, de viewer, de upload-client, de backup-engine voor de camerarol met het achtergrond-startpunt, en offline foto's.
---

# Foto's

Code: `lib/utils/photos/` (geen widgets), `lib/components/photos/` (schermen). Een
PHOTO-bibliotheek vervangt de hele bladerinhoud van `ShowHomePage` door `PhotoLibraryView`; de
onderliggende pagina's (album, plaats, prullenbak, viewer) worden als gewone routes gepusht, omdat
ze toestand dragen die een URL niet kan herbouwen.

## Gegevensstroom

`PhotoService` omhult de GraphQL-operaties en haalt alles op met **`noCache`**: een maand van de
tijdlijn is duizenden rijen, en die in de genormaliseerde, op schijf bewaarde GraphQL-cache
schrijven zou per schrijfactie een diepe vergelijking van elke bekeken query kosten, voor
entiteiten die geen andere pagina leest. Via de `revision`-notifier horen lijsten dat er elders
iets is veranderd (een upload is klaar, een foto is weggegooid); de server pusht niets.

## Tijdlijn

De server beantwoordt twee vragen: een aantal per maand (`photoTimelineBuckets`) en de foto's van
één maand (`photoTimeline`). `PhotoTimelineController` houdt de buckets en de tot nu toe geladen
maanden bij; `PhotoTimelineView` tekent per maand een sliver-grid waarvan het aantal kinderen het
aantal van de bucket is. Daardoor is de scrollhoogte exact voordat er één foto is geladen, kan de
schuifbalk overal heen worden gesleept en kan `PhotoGridLayout` (puur) van "maart 2019" een offset
maken. Een maand wordt opgevraagd wanneer een van zijn plaatshouders voor het eerst wordt gebouwd
— met een korte vertraging, en alleen de laatste drie, zodat slepen over tien jaar alleen ophaalt
waar het stopt.

Laadacties dragen een generatie: een antwoord dat na een verversing binnenkomt, hoort bij een lijst
die niet meer bestaat.

`PhotoBrowser` voegt selectie en de acties rond één tijdlijn toe; dezelfde widget toont de
bibliotheek, een map, een album, een plaats, de favorieten en de prullenbak, die alleen verschillen
in hun `PhotoFilterInput` en `PhotoViewerContext`.

## Tegels en aanwijzers

`TvFocusable` vertaalt alleen de toetsen van de afstandsbediening — een tegel moet aanraking zelf
afhandelen. `PhotoTile` doet dat met een `GestureDetector` (tik, lang indrukken, en een
secundaire klik die op de desktop selecteert).

## Viewer

`PhotoViewerPage` bladert door een `PhotoSequence` — de tijdlijn-controller zelf, die de
aangrenzende maand laadt wanneer de viewer het eind van een maand nadert. Een pagina wordt in
stappen opgebouwd: blur-hash, de thumbnail van het raster (al in de cache), de preview; inzoomen
voegt `/photo/{id}/full` toe. Een video of het filmpje van een live photo speelt op een eigen
`Player` (`PhotoVideoPlayer`), niet via `MediaPlayerHandler`: het is geen wachtrij-item en mag de
minispeler en de mediabediening van het besturingssysteem niet overnemen.

Thumbnails lopen via `ArtworkImage`; `ArtworkSizing.sizedUrl` herkent `/photo/{id}/thumb` en voegt
dezelfde breedte-buckets toe als bij artwork.

## Uploads

`PhotoUploadApi` is de client van `/photo-upload`: `upload()` hasht de bron, maakt de upload aan,
stuurt chunks vanaf het punt waar de server zegt te zijn (een 409 noemt de offset), probeert
tijdelijke fouten opnieuw en rondt af. Een `PhotoUploadSource` hoeft alleen een bytebereik te
kunnen openen, dus een gekozen bestand (`pickAndUploadPhotos`, elk platform) en een item uit de
camerarol zijn er hetzelfde voor.

## Telefoon-backup

Alleen Android en iOS (`PhotoBackupService.supported`).

- `PhotoBackupEngine` is één doorgang: wat de `PhotoBackupIndex` niet kent wordt gehasht, de
  server wordt gevraagd wat hij daarvan al heeft (`check`), de rest wordt geüpload en genoteerd.
  De engine weet niets van widgets, rechten of planning, en wordt getest tegen een server in het
  geheugen.
- `DevicePhotoLibrary` verbergt `photo_manager`; een live photo levert twee bronnen op, waarbij
  het filmpje de naam van de foto krijgt zodat de server ze koppelt.
- `PhotoBackupService` draait de engine terwijl de app open is (login-token) en plant
  `photoBackupDispatcher` in via `workmanager` — een periodieke WorkManager-taak op Android, een
  BGProcessingTask op iOS (geregistreerd in `AppDelegate`, vermeld in `Info.plist`). De
  achtergrond-isolate heeft geen login; hij gebruikt het **backup-token** van het apparaat, dat
  wordt opgehaald wanneer de backup wordt aangezet en alleen de upload-endpoints opent.
- **Ruimte vrijmaken** vraagt de server (`verify`) vlak voor het verwijderen naar elke kandidaat;
  de lokale index beperkt alleen waarnaar wordt gevraagd. Een item dat na de backup is bewerkt
  heeft een nieuwe wijzigingstijd en is geen kandidaat.

## Offline

`PhotoOfflineStore` bewaart de preview van gekozen foto's met een klein manifest per server —
bewust geen `DownloadEntry` per foto, omdat het downloadmanifest bij elke wijziging in zijn geheel
wordt herschreven.
