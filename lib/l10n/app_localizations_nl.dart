// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get library => 'Bibliotheek';

  @override
  String get settings => 'Instellingen';

  @override
  String appVersion(String version) {
    return 'Versie $version';
  }

  @override
  String get preferredSpoken => 'Voorkeurstalen voor gesproken audio';

  @override
  String get preferredSubtitle => 'Voorkeurstalen voor ondertiteling';

  @override
  String loadError(Object error) {
    return 'Kan voorkeuren niet laden: $error';
  }

  @override
  String get selectLanguage => 'Selecteer een taal';

  @override
  String error(Object error) {
    return 'Fout: $error';
  }

  @override
  String get searchHint => 'Zoek naar een taal...';

  @override
  String get noLanguageFound => 'Geen taal gevonden!';

  @override
  String get addLanguage => 'Taal toevoegen';

  @override
  String get languagePriorityHintSpoken =>
      'De eerste taal in deze lijst met een beschikbaar spoor wordt gekozen. Is er geen match, dan speelt het standaardspoor van het bestand.';

  @override
  String get languagePriorityHintSubtitle =>
      'De eerste taal in deze lijst met een beschikbaar spoor wordt gekozen. Is er geen match, dan blijven ondertitels uit.';

  @override
  String get noSpokenPreference =>
      'Nog geen voorkeur — het standaard audiospoor speelt.';

  @override
  String get noSubtitlePreference =>
      'Nog geen voorkeur — ondertitels blijven uit.';

  @override
  String languageAppliesToServer(Object server) {
    return 'Opgeslagen op $server bij je account, dus dezelfde voorkeuren gelden op elk apparaat.';
  }

  @override
  String languageRemoved(Object language) {
    return '$language verwijderd';
  }

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get moveUp => 'Omhoog';

  @override
  String get moveDown => 'Omlaag';

  @override
  String get removeLanguage => 'Verwijderen';

  @override
  String get showAllLanguages => 'Alle ISO 639-3-talen tonen';

  @override
  String get suggestedLanguages => 'Voorgesteld';

  @override
  String get allLanguages => 'Alle talen';

  @override
  String get languageSettingsSubtitle =>
      'Voorkeurstalen voor audio en ondertiteling';

  @override
  String get hideSubtitlesMatchingAudio =>
      'Geen ondertiteling in de gesproken taal';

  @override
  String get hideSubtitlesMatchingAudioDescription =>
      'Is de ondertiteltaal die gekozen zou worden dezelfde als wat je al hoort, dan blijft ondertiteling uit. Een taal die er hoger in staat wordt wel gebruikt.';

  @override
  String get languageSaveFailed => 'Kan je taalvoorkeuren niet opslaan';

  @override
  String get refreshPage => 'Vernieuw pagina';

  @override
  String get management => 'Beheer';

  @override
  String get usersAndAccess => 'Gebruikers & toegang';

  @override
  String get libraryVisibility => 'Bibliotheek-zichtbaarheid';

  @override
  String get visibleToEveryone => 'Voor iedereen zichtbaar';

  @override
  String get restrictedLibrarySubtitle =>
      'Beperkt — alleen toegewezen gebruikers';

  @override
  String get adminLabel => 'Admin';

  @override
  String get noUsersYet =>
      'Nog geen gebruikers — een gebruiker verschijnt hier na de eerste login.';

  @override
  String get adminRoleNote =>
      'Admins zien altijd alle bibliotheken. De adminrol zelf wordt toegekend in de identity provider (bijv. Keycloak).';

  @override
  String get changeNotSaved => 'Wijziging kon niet worden opgeslagen';

  @override
  String taskStarted(String task) {
    return 'Gestart: $task';
  }

  @override
  String taskFailed(String task) {
    return 'Mislukt: $task';
  }

  @override
  String get goToShow => 'Ga naar show';

  @override
  String get goToArtist => 'Ga naar artiest';

  @override
  String get goToAuthor => 'Ga naar auteur';

  @override
  String get listen => 'Luisteren';

  @override
  String get read => 'Lezen';

  @override
  String get readAloud => 'Meelezen';

  @override
  String get howDoYouWantToRead => 'Hoe wil je dit lezen?';

  @override
  String get startReading => 'Start met lezen';

  @override
  String get continueReading => 'Ga verder met lezen';

  @override
  String get chapters => 'Hoofdstukken';

  @override
  String get chapter => 'Hoofdstuk';

  @override
  String get episodes => 'Afleveringen';

  @override
  String get addPodcast => 'Podcast toevoegen';

  @override
  String get addPodcastHint => 'Zoek, of plak een feed-URL';

  @override
  String get subscribeFailed => 'Abonneren op deze feed is mislukt';

  @override
  String get unsubscribe => 'Abonnement opzeggen';

  @override
  String get download => 'Downloaden';

  @override
  String get watchNext => 'Blijf kijken';

  @override
  String season(int number) {
    return 'Seizoen $number';
  }

  @override
  String episode(int number) {
    return 'Aflevering $number';
  }

  @override
  String episodePrefix(int number) {
    return 'A$number';
  }

  @override
  String combinedFileWith(String others) {
    return 'Gecombineerd bestand met $others';
  }

  @override
  String get serverUnreachable => 'Server niet bereikbaar';

  @override
  String get backToServerOverview => 'Terug naar serveroverzicht';

  @override
  String get close => 'Sluiten';

  @override
  String get json => 'JSON';

  @override
  String get rawData => 'Raw data';

  @override
  String get nodes => 'Nodes';

  @override
  String get server => 'Server';

  @override
  String get serverSettingsSubtitle => 'Nodes, activiteit en wachtrij';

  @override
  String get languageSettings => 'Taalinstellingen';

  @override
  String loginButton(Object serverName) {
    return 'Aanmelden bij $serverName';
  }

  @override
  String get playbackSettings => 'Afspeelinstellingen';

  @override
  String get directPlay => 'Direct afspelen';

  @override
  String get directPlayDescription =>
      'Origineel bestand streamen zonder transcodering';

  @override
  String get autoSkipIntro => 'Intro\'s automatisch overslaan';

  @override
  String get autoSkipIntroDescription =>
      'Spring voorbij gedetecteerde intro\'s wanneer je doorkijkt naar de volgende aflevering';

  @override
  String get skipIntro => 'Intro overslaan';

  @override
  String skipIntroCountdown(int seconds) {
    return 'Intro overslaan ($seconds)';
  }

  @override
  String get nextEpisode => 'Volgende aflevering';

  @override
  String get queueEndedTitle => 'Afgelopen';

  @override
  String get watchAgain => 'Opnieuw kijken';

  @override
  String get playAgain => 'Opnieuw afspelen';

  @override
  String get backToShow => 'Terug naar de serie';

  @override
  String get backToLibrary => 'Terug naar de bibliotheek';

  @override
  String get youMightAlsoLike => 'Misschien ook iets voor jou';

  @override
  String moreFromArtist(String artist) {
    return 'Meer van $artist';
  }

  @override
  String get nextInSeries => 'Volgende in de reeks';

  @override
  String get nextUnplayedEpisode => 'Volgende onbeluisterde aflevering';

  @override
  String get servers => 'Servers';

  @override
  String get noRecentItems => 'Geen recente items';

  @override
  String get noSeason => 'Geen seizoen';

  @override
  String get noSeasonsFound => 'Geen seizoenen gevonden';

  @override
  String get trackAuto => 'Auto';

  @override
  String get trackNone => 'Geen';

  @override
  String get noShowFound => 'Geen show gevonden';

  @override
  String get deviceFlowInstructions =>
      'Ga naar de onderstaande URL op een ander apparaat en voer de code in:';

  @override
  String get transcode => 'Transcoderen';

  @override
  String get transcodeDescription =>
      'Stream server-side hercoderen (altijd aan voor web)';

  @override
  String get maxQuality => 'Maximale kwaliteit';

  @override
  String get maxQualityDescription =>
      'Hoogste kwaliteit die de server voor je klaarzet';

  @override
  String get qualityAuto => 'Automatisch';

  @override
  String get play => 'Afspelen';

  @override
  String get shuffle => 'Shuffle';

  @override
  String get songs => 'Nummers';

  @override
  String get albums => 'Albums';

  @override
  String get books => 'Boeken';

  @override
  String get newestFirst => 'Nieuwste eerst';

  @override
  String get oldestFirst => 'Oudste eerst';

  @override
  String get sortOrderFailed => 'Kon de sorteervolgorde niet wijzigen';

  @override
  String get sortByName => 'Naam';

  @override
  String get sortByDateAdded => 'Toegevoegd';

  @override
  String get sortByReleaseYear => 'Releasejaar';

  @override
  String get artists => 'Artiesten';

  @override
  String get switchLibrary => 'Bibliotheek wisselen';

  @override
  String get description => 'Beschrijving';

  @override
  String get previousTracks => 'TERUG NAAR';

  @override
  String get upNext => 'HIERNA';

  @override
  String get noPreviousTracks => 'Geen vorige nummers';

  @override
  String get noNextTracks => 'Geen volgende nummers';

  @override
  String get cast => 'Cast';

  @override
  String get relatedShows => 'Gerelateerde series';

  @override
  String get rate => 'Beoordelen';

  @override
  String ratingValue(int value) {
    return '$value/10';
  }

  @override
  String get ratingFailed => 'Kon je beoordeling niet opslaan';

  @override
  String get appearsIn => 'Verschijnt in';

  @override
  String get appearsOn => 'Verschijnt op';

  @override
  String get personNotFound => 'Persoon niet gevonden';

  @override
  String get readMore => 'Lees meer';

  @override
  String get mostPlayedTracks => 'Meest afgespeeld';

  @override
  String get recentlyPlayedTracks => 'Laatst afgespeeld';

  @override
  String get highestRatedTracks => 'Hoogst beoordeeld';

  @override
  String get viewDiscover => 'Ontdekken';

  @override
  String get goToAlbum => 'Ga naar album';

  @override
  String get browseKindAlbums => 'Albums';

  @override
  String get browseKindArtists => 'Artiesten';

  @override
  String get browseKindTracks => 'Nummers';

  @override
  String get browseKindShows => 'Series';

  @override
  String get browseKindEpisodes => 'Afleveringen';

  @override
  String get viewAsGrid => 'Rasterweergave';

  @override
  String get viewAsList => 'Lijstweergave';

  @override
  String get sortByAirDate => 'Uitzenddatum';

  @override
  String get viewBrowse => 'Bladeren';

  @override
  String get projectWebsite => 'Website';

  @override
  String get projectSourceCode => 'Broncode op GitHub';

  @override
  String get showAll => 'Toon alles';

  @override
  String get allAlbums => 'Alle albums';

  @override
  String get allBooks => 'Alle boeken';

  @override
  String get allPodcasts => 'Alle podcasts';

  @override
  String get recentlyAdded => 'Recent toegevoegd';

  @override
  String get recentlyPlayed => 'Laatst afgespeeld';

  @override
  String get mostPlayed => 'Meest afgespeeld';

  @override
  String get highestRated => 'Hoogst beoordeeld';

  @override
  String get recentlyRead => 'Recent gelezen';

  @override
  String playCountTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer afgespeeld',
      one: '1 keer afgespeeld',
    );
    return '$_temp0';
  }

  @override
  String get showMore => 'Toon meer';

  @override
  String get playedJustNow => 'Zojuist';

  @override
  String get playbackHistory => 'Afspeelgeschiedenis';

  @override
  String get markPlayedNow => 'Markeren als zojuist afgespeeld';

  @override
  String get playbackHistoryEmpty => 'Nog niet afgespeeld';

  @override
  String get playbackHistoryDeleteBookHint =>
      'Verwijderen wist je leesvoortgang.';

  @override
  String get deleteHistoryEntry => 'Regel verwijderen';

  @override
  String hoursAgoShort(int count) {
    return '$count uur geleden';
  }

  @override
  String daysAgoShort(int count) {
    return '$count d geleden';
  }

  @override
  String weeksAgoShort(int count) {
    return '$count wk geleden';
  }

  @override
  String monthsAgoShort(int count) {
    return '$count mnd geleden';
  }

  @override
  String yearsAgoShort(int count) {
    return '$count jr geleden';
  }

  @override
  String get showLess => 'Toon minder';

  @override
  String discHeader(int number) {
    return 'Cd $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nummers',
      one: '1 nummer',
    );
    return '$_temp0';
  }

  @override
  String albumStats(String tracks, String duration) {
    return '$tracks • $duration';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afleveringen',
      one: '1 aflevering',
    );
    return '$_temp0';
  }

  @override
  String albumCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albums',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count boeken',
      one: '1 boek',
    );
    return '$_temp0';
  }

  @override
  String movieCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count films',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String showCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String get search => 'Zoeken';

  @override
  String get noResults => 'Geen resultaten';

  @override
  String get movie => 'Film';

  @override
  String get show => 'Serie';

  @override
  String get artist => 'Artiest';

  @override
  String get typeEpisode => 'Aflevering';

  @override
  String get typePerson => 'Persoon';

  @override
  String get typeAlbum => 'Album';

  @override
  String get typeTrack => 'Nummer';

  @override
  String get searchInDescription => 'In beschrijving';

  @override
  String get searchAllLibraries => 'Alle bibliotheken';

  @override
  String get addToQueue => 'Aan wachtrij toevoegen';

  @override
  String get removeFromQueue => 'Uit wachtrij verwijderen';

  @override
  String get shufflePlay => 'Shuffle afspelen';

  @override
  String get trackNotPlayable =>
      'Dit nummer kan nog niet worden afgespeeld — het is niet geanalyseerd';

  @override
  String skippedTrackNoFile(String title) {
    return '‘$title’ overgeslagen — nog niet geanalyseerd';
  }

  @override
  String skippedTrackPlaybackFailed(String title) {
    return '‘$title’ overgeslagen — kon niet worden afgespeeld';
  }

  @override
  String get nowPlaying => 'Speelt nu';

  @override
  String get noActiveSessions => 'Geen actieve afspeelsessies';

  @override
  String queueDepth(int depth) {
    return 'Diepte $depth';
  }

  @override
  String consumers(int count) {
    return '$count consumers';
  }

  @override
  String get recentFailures => 'Recente fouten';

  @override
  String get noRecentFailures => 'Geen recente fouten';

  @override
  String processedCount(int count) {
    return '$count verwerkt';
  }

  @override
  String failedCount(int count) {
    return '$count mislukt';
  }

  @override
  String get idle => 'Inactief';

  @override
  String get busyNow => 'Nu bezig met';

  @override
  String get queuedWork => 'Wachtrij';

  @override
  String get allQueuesEmpty => 'Alle wachtrijen zijn leeg';

  @override
  String get queueDetails => 'Wachtrijdetails';

  @override
  String get serverIdle => 'De server is inactief';

  @override
  String get serverIdleSubtitle =>
      'Er wordt niets verwerkt en er staat geen werk in de wachtrij.';

  @override
  String lastSeenAgo(String time) {
    return 'Laatst gezien $time';
  }

  @override
  String get backgroundTag => 'achtergrond';

  @override
  String get transcodesTag => 'Transcoderen';

  @override
  String get activityKindAnalyzeFile => 'Mediabestand analyseren';

  @override
  String get activityKindScan => 'Zoeken naar nieuwe bestanden';

  @override
  String get activityKindAnalyzeLibrary => 'Metadata vernieuwen';

  @override
  String get activityKindMetadata => 'Metadata ophalen';

  @override
  String get activityKindImportFiles => 'Bestanden importeren';

  @override
  String get activityKindArtwork => 'Afbeeldingen verwerken';

  @override
  String get activityKindTranscode => 'Transcoderen';

  @override
  String get activityKindPodcast => 'Podcasts bijwerken';

  @override
  String get activityKindContinueWatching => 'Verder kijken bijwerken';

  @override
  String get activityKindSegments => 'Intro\'s en outro\'s detecteren';

  @override
  String get activityKindSearchIndex => 'Zoekindex bijwerken';

  @override
  String get activityKindOther => 'Bezig';

  @override
  String activityQueuedAnalyzeFile(int count) {
    return 'Nog $count bestanden analyseren';
  }

  @override
  String activityQueuedScan(int count) {
    return '$count scantaken in de wachtrij';
  }

  @override
  String activityQueuedMetadata(int count) {
    return '$count items wachten op metadata';
  }

  @override
  String activityQueuedArtwork(int count) {
    return 'Nog $count afbeeldingen verwerken';
  }

  @override
  String activityQueuedTranscode(int count) {
    return '$count transcodeertaken in de wachtrij';
  }

  @override
  String activityQueuedSegments(int count) {
    return 'Nog $count seizoenen controleren op intro\'s';
  }

  @override
  String activityQueuedGeneric(int count, String label) {
    return '$count in de wachtrij — $label';
  }

  @override
  String get activityStepProbe => 'Streams lezen';

  @override
  String get activityStepCrop => 'Zwarte balken detecteren';

  @override
  String get activityStepSubtitles => 'Ondertitels uitpakken';

  @override
  String get activityStepBoundaries => 'Afleveringsgrenzen bepalen';

  @override
  String get activityStepStill => 'Achtergrondafbeelding maken';

  @override
  String get activityStepFingerprint => 'Audio fingerprinten';

  @override
  String get activityStepMatch => 'Intro\'s en outro\'s vergelijken';

  @override
  String get activityStepTranscode => 'Transcoderen';

  @override
  String relativeSecondsAgo(int count) {
    return '${count}s geleden';
  }

  @override
  String relativeMinutesAgo(int count) {
    return '$count min geleden';
  }

  @override
  String relativeHoursAgo(int count) {
    return '$count uur geleden';
  }

  @override
  String relativeDaysAgo(int count) {
    return '$count dagen geleden';
  }

  @override
  String get statePlaying => 'Speelt af';

  @override
  String get statePaused => 'Gepauzeerd';

  @override
  String get activityPlayingChip => 'Speelt';

  @override
  String get activityReadingChip => 'Leest';

  @override
  String get liveUpdatesUnavailable =>
      'Live updates onderbroken — opnieuw verbinden';

  @override
  String get sessionEnded => 'Sessie beëindigd';

  @override
  String get addToSession => 'Toevoegen aan sessie';

  @override
  String get chooseSession => 'Kies een sessie';

  @override
  String get playNext => 'Hierna afspelen';

  @override
  String get addToEndOfQueue => 'Achteraan toevoegen';

  @override
  String get addedToSession => 'Toegevoegd aan sessie';

  @override
  String get addToSessionFailed => 'Toevoegen aan sessie mislukt';

  @override
  String get remotePlay => 'Hervat via afstandsbediening';

  @override
  String get remotePause => 'Gepauzeerd via afstandsbediening';

  @override
  String get remoteNext => 'Volgende via afstandsbediening';

  @override
  String get remotePrevious => 'Vorige via afstandsbediening';

  @override
  String get remoteSeek => 'Positie gewijzigd via afstandsbediening';

  @override
  String get remoteSkipToItem => 'Ander item gekozen via afstandsbediening';

  @override
  String get remoteQueueChanged => 'Wachtrij bijgewerkt via afstandsbediening';

  @override
  String get remoteStop => 'Afspelen gestopt via afstandsbediening';

  @override
  String get stopPlayback => 'Afspelen stoppen';

  @override
  String get repeat => 'Herhalen';

  @override
  String get clearSearch => 'Wissen';

  @override
  String get removeCondition => 'Voorwaarde verwijderen';

  @override
  String get decrease => 'Verlagen';

  @override
  String get increase => 'Verhogen';

  @override
  String get changeFolder => 'Map wijzigen';

  @override
  String get moreOptions => 'Meer opties';

  @override
  String get showQueue => 'Wachtrij tonen';

  @override
  String get tableOfContents => 'Inhoud';

  @override
  String get readerSettings => 'Leesinstellingen';

  @override
  String get fontSize => 'Lettergrootte';

  @override
  String get readerTheme => 'Thema';

  @override
  String get readerThemeLight => 'Licht';

  @override
  String get readerThemeSepia => 'Sepia';

  @override
  String get readerThemeDark => 'Donker';

  @override
  String get lineHeight => 'Regelafstand';

  @override
  String get pageMargins => 'Marges';

  @override
  String get readerFont => 'Lettertype';

  @override
  String get readerFontStandard => 'Boekstandaard';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get enterFullscreen => 'Volledig scherm';

  @override
  String get exitFullscreen => 'Volledig scherm verlaten';

  @override
  String get couldNotLoadBook => 'Het boek kon niet worden geladen';

  @override
  String get noReadAloudForChapter => 'Dit hoofdstuk heeft geen voorleesaudio';

  @override
  String get bookMayNotDisplayCorrectly =>
      'Dit boek heeft een vaste opmaak en wordt mogelijk niet goed weergegeven';

  @override
  String get previousChapter => 'Vorig hoofdstuk';

  @override
  String get nextChapter => 'Volgend hoofdstuk';

  @override
  String get couldNotLoadComic => 'Kon de strip niet laden';

  @override
  String pageOfPages(int current, int total) {
    return 'Pagina $current van $total';
  }

  @override
  String get readingDirectionRtl => 'Van rechts naar links lezen (manga)';

  @override
  String pageRangeOfPages(int from, int to, int total) {
    return 'Pagina $from-$to van $total';
  }

  @override
  String get goToSeries => 'Ga naar serie';

  @override
  String get volumes => 'Delen';

  @override
  String get fitWidth => 'Breedte passend';

  @override
  String get fitPage => 'Pagina passend';

  @override
  String get pageOverview => 'Pagina\'s';

  @override
  String get spreadModeAuto => 'Pagina\'s per weergave: automatisch';

  @override
  String get spreadModeSingle => 'Pagina\'s per weergave: één';

  @override
  String get spreadModeDouble => 'Pagina\'s per weergave: twee';

  @override
  String get nextVolume => 'Volgend deel';

  @override
  String get readingDirection => 'Leesrichting';

  @override
  String readingDirectionDefault(String direction) {
    return 'Standaard ($direction)';
  }

  @override
  String get readingDirectionLtr => 'Links naar rechts';

  @override
  String get readingDirectionRtlShort => 'Rechts naar links';

  @override
  String get couldNotSaveReadingDirection => 'Kon de leesrichting niet opslaan';

  @override
  String sourceAttribution(String sources) {
    return 'Bron: $sources';
  }

  @override
  String get aboutAttributions => 'Over & bronvermelding';

  @override
  String get attributionsIntro =>
      'Metadata en afbeeldingen op deze server zijn afkomstig van de volgende externe bronnen:';

  @override
  String attributionLicense(String license) {
    return 'Licentie: $license';
  }

  @override
  String get attributionsUnavailable =>
      'De server meldt zijn bronnen nog niet.';

  @override
  String get openSourceLicenses => 'Open-source licenties';

  @override
  String get sharingSettings => 'Delen & privacy';

  @override
  String get sharingSettingsSubtitle => 'Wie ziet en bedient wat je afspeelt';

  @override
  String get nowPlayingVisibility => 'Nu speelt';

  @override
  String get nowPlayingVisibilityDescription =>
      'Wie kan zien wat je nu afspeelt';

  @override
  String get remoteControlSharing => 'Afstandsbediening';

  @override
  String get remoteControlSharingDescription =>
      'Wie jouw afspelen kan bedienen vanaf hun apparaat';

  @override
  String get sharingScopeEveryone => 'Iedereen';

  @override
  String get sharingScopePrivate => 'Alleen ik';

  @override
  String get sharingScopeAllowlist => 'Bepaalde mensen';

  @override
  String get sharingScopeSameAsNowPlaying => 'Zelfde als nu speelt';

  @override
  String get sharingChoosePeople => 'Kies mensen';

  @override
  String get sharingNoOtherUsers =>
      'Er zijn nog geen andere gebruikers om mee te delen.';

  @override
  String get sharingCouldNotLoad => 'Kon de deelinstellingen niet laden.';

  @override
  String get sharingCouldNotSave => 'Kon de deelinstellingen niet opslaan';

  @override
  String get sessionSharingTitle => 'Wie mag deze sessie bedienen';

  @override
  String get sessionSharingUseDefault => 'Mijn standaard gebruiken';

  @override
  String get shareThisSession => 'Deze sessie delen';

  @override
  String get sleepTimer => 'Slaaptimer';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String sleepTimerRemaining(String time) {
    return '$time resterend';
  }

  @override
  String get sleepTimerCancel => 'Timer annuleren';

  @override
  String get sleepTimerExtend => '+15 min';

  @override
  String get sleepTimerCustom => 'Aangepast…';

  @override
  String get sleepTimerCustomDuration => 'Aangepaste duur';

  @override
  String get sleepTimerMinutesLabel => 'Minuten';

  @override
  String get sleepTimerAuto => 'Automatische slaaptimer';

  @override
  String get sleepTimerAutoDescription =>
      'Start de slaaptimer automatisch wanneer het afspelen tussen deze tijden begint';

  @override
  String get sleepTimerFrom => 'Vanaf';

  @override
  String get sleepTimerUntil => 'Tot';

  @override
  String get sleepTimerDefault => 'Standaardtimer';

  @override
  String sleepTimerItemsPreset(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerDeviceOnly => 'Geldt alleen voor dit apparaat';

  @override
  String get tvModeTitle => 'Tv-/controllermodus';

  @override
  String get tvModeSubtitle =>
      'Navigeren met een afstandsbediening of gamecontroller; op SteamOS automatisch gedetecteerd';

  @override
  String get tvModeRestartNote =>
      'Volledig van kracht na het herstarten van de app';

  @override
  String sleepTimerStartedMessage(int minutes) {
    return 'Slaaptimer gestart: afspelen pauzeert over $minutes min';
  }

  @override
  String get sleepTimerExpiredMessage =>
      'Slaaptimer afgelopen: afspelen gepauzeerd';

  @override
  String get sleepTimerAfterDuration => 'Na een tijd';

  @override
  String get sleepTimerAfterItems => 'Na een aantal items';

  @override
  String sleepTimerItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: 'Dit item',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerItemsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count items',
      one: 'Nog 1 item',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerItemsShort(int count) {
    return '$count×';
  }

  @override
  String get sleepTimerItemsCount => 'Aantal items';

  @override
  String sleepTimerItemsStartedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slaaptimer gestart: afspelen pauzeert na $count items',
      one: 'Slaaptimer gestart: afspelen pauzeert na dit item',
    );
    return '$_temp0';
  }

  @override
  String get customFilter => 'Aangepast filter';

  @override
  String get filterMatchAll => 'Overeenkomen met al het volgende';

  @override
  String get filterMatchAny => 'Overeenkomen met een van de volgende';

  @override
  String get filterAddCondition => 'Voorwaarde toevoegen';

  @override
  String get filterAddSubgroup => 'Subgroep toevoegen';

  @override
  String get filterClear => 'Filter wissen';

  @override
  String get filterApply => 'Toepassen';

  @override
  String get filterSaveAsView => 'Opslaan als view';

  @override
  String get filterLimitTo => 'Limiteer tot';

  @override
  String filterActiveChip(int count) {
    return 'Filter ($count)';
  }

  @override
  String get filterViewNameLabel => 'Naam';

  @override
  String get filterSavedViews => 'Views';

  @override
  String get filterDeleteView => 'View verwijderen';

  @override
  String get filterValueHint => 'Waarde';

  @override
  String get filterDateHint => 'JJJJ-MM-DD';

  @override
  String get filterValueTrue => 'Ja';

  @override
  String get filterValueFalse => 'Nee';

  @override
  String get filterPlayResults => 'Resultaten afspelen';

  @override
  String get filterViewSaveFailed => 'View opslaan mislukt';

  @override
  String get filterSaveAsPlaylist => 'Opslaan als afspeellijst';

  @override
  String filterPlaylistCreated(String name) {
    return 'Afspeellijst \"$name\" aangemaakt';
  }

  @override
  String get filterPlaylistOpen => 'Openen';

  @override
  String get filterPlaylistSaveFailed => 'Afspeellijst aanmaken mislukt';

  @override
  String get filterFieldTitle => 'Titel';

  @override
  String get filterFieldArtistName => 'Artiest';

  @override
  String get filterFieldAlbumName => 'Album';

  @override
  String get filterFieldReleaseYear => 'Jaar';

  @override
  String get filterFieldBirthYear => 'Geboortejaar';

  @override
  String get filterFieldGenre => 'Genre';

  @override
  String get filterFieldRating => 'Beoordeling';

  @override
  String get filterFieldPlayCount => 'Aantal keer gespeeld';

  @override
  String get filterFieldLastPlayedAt => 'Laatst gespeeld';

  @override
  String get filterFieldDuration => 'Duur (minuten)';

  @override
  String get filterFieldWatched => 'Gezien';

  @override
  String get filterFieldDateAdded => 'Datum toegevoegd';

  @override
  String get filterOpContains => 'bevat';

  @override
  String get filterOpNotContains => 'bevat niet';

  @override
  String get filterOpEquals => 'is';

  @override
  String get filterOpNotEquals => 'is niet';

  @override
  String get filterOpLessThan => 'kleiner dan';

  @override
  String get filterOpGreaterThan => 'groter dan';

  @override
  String get filterOpBefore => 'voor';

  @override
  String get filterOpAfter => 'na';

  @override
  String get filterOpInLastDays => 'in de laatste (dagen)';

  @override
  String get filterOpIsSet => 'is ingevuld';

  @override
  String get filterOpIsNotSet => 'is niet ingevuld';

  @override
  String get followListenAlong => 'Luister mee';

  @override
  String get listenTogetherTitle => 'Samen luisteren';

  @override
  String get watchTogetherTitle => 'Samen kijken';

  @override
  String get followWatchAlong => 'Kijk mee';

  @override
  String get watchingBadge => 'Kijkt mee';

  @override
  String get stopWatchingAlong => 'Stop met meekijken';

  @override
  String get followingBadge => 'Luistert mee';

  @override
  String get followControlDenied => 'Je kunt deze sessie niet bedienen';

  @override
  String get followQueueUnavailable =>
      'Kan niet meeluisteren — deze sessie is niet meer beschikbaar';

  @override
  String get followNoLibraryAccess =>
      'Kan niet meeluisteren — je hebt geen toegang tot de bibliotheek van deze wachtrij';

  @override
  String followTrackNotAvailable(String title) {
    return '\'$title\' is voor jou niet beschikbaar — wacht op het volgende nummer';
  }

  @override
  String get followLeaderStopped =>
      'Meeluisteren gestopt — de sessie is beëindigd';

  @override
  String followersListening(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apparaten luisteren mee',
      one: '1 apparaat luistert mee',
    );
    return '$_temp0';
  }

  @override
  String get followersNone => 'Er luistert nu niemand mee';

  @override
  String get followersCouldNotLoad => 'Kon de meeluisteraars niet laden';

  @override
  String get followerUnknownUser => 'Onbekende gebruiker';

  @override
  String get followerUnknownDevice => 'Onbekend apparaat';

  @override
  String get followerRemove => 'Verwijderen';

  @override
  String get followerRemoveUser => 'Al hun apparaten verwijderen';

  @override
  String followerRemoveConfirm(String name) {
    return '$name laten stoppen met meeluisteren?';
  }

  @override
  String followerRemoved(String name) {
    return '$name luistert niet meer mee';
  }

  @override
  String get followerRemoveFailed => 'Kon deze meeluisteraar niet verwijderen';

  @override
  String get followerRemovedByOwner =>
      'De eigenaar van de sessie heeft je meeluisteren beëindigd';

  @override
  String get stopListeningAlong => 'Stop met meeluisteren';

  @override
  String get tightSyncToggle => 'Synchroon in dezelfde kamer';

  @override
  String outputLatencySlider(int ms) {
    return 'Geluidsvertraging van dit apparaat: $ms ms';
  }

  @override
  String get playlists => 'Afspeellijsten';

  @override
  String get newPlaylist => 'Nieuwe afspeellijst';

  @override
  String get editPlaylist => 'Afspeellijst bewerken';

  @override
  String get deletePlaylist => 'Afspeellijst verwijderen';

  @override
  String deletePlaylistConfirm(String name) {
    return 'Afspeellijst \'$name\' verwijderen? Wat nu speelt, speelt gewoon door.';
  }

  @override
  String get playlistName => 'Naam';

  @override
  String get smartPlaylist => 'Slimme afspeellijst';

  @override
  String get smartPlaylistDescription =>
      'De inhoud volgt een filter dat je zelf instelt';

  @override
  String get manualPlaylist => 'Afspeellijst';

  @override
  String get manualPlaylistDescription => 'Je kiest zelf de items';

  @override
  String get addToPlaylist => 'Toevoegen aan afspeellijst';

  @override
  String get addedToPlaylist => 'Toegevoegd aan afspeellijst';

  @override
  String get addToPlaylistFailed =>
      'Toevoegen aan de afspeellijst is niet gelukt';

  @override
  String get noPlaylistsYet => 'Nog geen afspeellijsten';

  @override
  String get playlistEmpty =>
      'Deze afspeellijst is leeg. Voeg items toe via hun contextmenu.';

  @override
  String playlistItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get removeFromPlaylist => 'Uit afspeellijst verwijderen';

  @override
  String get editFilter => 'Filter bewerken';

  @override
  String get devicesTitle => 'Apparaten';

  @override
  String get devicesSubtitle =>
      'Je apparaten, afspelen op of overdragen naar een ander apparaat';

  @override
  String get deviceThisDevice => 'Dit apparaat';

  @override
  String get deviceOnlineNow => 'Online';

  @override
  String get deviceLastSeenUnknown => 'Laatst online: onbekend';

  @override
  String deviceLastSeenMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten',
      one: '1 minuut',
    );
    return 'Laatst online $_temp0 geleden';
  }

  @override
  String deviceLastSeenHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur',
      one: '1 uur',
    );
    return 'Laatst online $_temp0 geleden';
  }

  @override
  String deviceLastSeenDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '1 dag',
    );
    return 'Laatst online $_temp0 geleden';
  }

  @override
  String deviceNowPlaying(String title) {
    return 'Speelt nu: $title';
  }

  @override
  String get deviceRename => 'Hernoemen';

  @override
  String get deviceRemove => 'Verwijderen';

  @override
  String deviceRemoveConfirm(String name) {
    return 'Apparaat \'$name\' verwijderen?';
  }

  @override
  String deviceRemoveThisDeviceConfirm(String name) {
    return 'Dit apparaat (\'$name\') verwijderen? Het registreert zichzelf opnieuw bij de volgende start van de app.';
  }

  @override
  String get deviceCouldNotLoad =>
      'Kan apparaten niet laden. Mogelijk ondersteunt de server ze nog niet.';

  @override
  String get deviceCouldNotSave => 'Kan de wijziging niet opslaan.';

  @override
  String get deviceNoDevices => 'Nog geen apparaten geregistreerd.';

  @override
  String get devicePlayOn => 'Afspelen op apparaat…';

  @override
  String get deviceMoveQueue => 'Afspelen verplaatsen naar apparaat…';

  @override
  String get deviceListenAlongOn => 'Meeluisteren op apparaat…';

  @override
  String get devicePickerNoDevicesOnline =>
      'Geen van je andere apparaten is online.';

  @override
  String deviceCommandSent(String name) {
    return 'Verstuurd naar $name';
  }

  @override
  String get deviceCommandFailed =>
      'Het apparaat accepteerde de opdracht niet. Mogelijk is het net offline gegaan.';

  @override
  String get devicePullQueueHere => 'Op dit apparaat afspelen';

  @override
  String get devicePullRequested =>
      'Afspelen wordt naar dit apparaat verplaatst…';

  @override
  String get playbackStartFailed =>
      'Afspelen kon niet worden gestart. Controleer de verbinding en probeer het opnieuw.';

  @override
  String get mediaNotReady =>
      'Dit item kan nog niet worden afgespeeld — het mediabestand wordt nog verwerkt.';

  @override
  String get pause => 'Pauzeren';

  @override
  String get skipNext => 'Volgende';

  @override
  String get skipPrevious => 'Vorige';

  @override
  String get audioAndSubtitles => 'Audio en ondertiteling';

  @override
  String get audioTrackLabel => 'Audio';

  @override
  String get subtitlesTrackLabel => 'Ondertitels';

  @override
  String get mute => 'Dempen';

  @override
  String get unmute => 'Dempen opheffen';

  @override
  String get subtitlesUnsupportedImageBased =>
      'Ondertitels niet ondersteund (beeldgebaseerd)';

  @override
  String get subtitlesBitmapLoadFailed =>
      'Deze ondertitels konden niet worden geladen';

  @override
  String get zoomToFill => 'Scherm vullen';

  @override
  String get zoomToFit => 'Passend weergeven';

  @override
  String get fetchToServerStarted =>
      'Download gestart — de aflevering verschijnt zo';

  @override
  String get fetchToServerFailed => 'Downloadverzoek mislukt';

  @override
  String get fetchToServer => 'Ophalen naar server';

  @override
  String get downloads => 'Downloads';

  @override
  String get downloadsSubtitle => 'Media opgeslagen op dit apparaat';

  @override
  String get downloadSettings => 'Downloadinstellingen';

  @override
  String get downloadAlbum => 'Album downloaden';

  @override
  String get downloadAudiobook => 'Luisterboek downloaden';

  @override
  String get downloadNextUnwatched => 'Volgende onbekeken downloaden…';

  @override
  String get downloadNextUnlistened => 'Volgende onbeluisterde downloaden…';

  @override
  String get downloadNextDialogTitle => 'De volgende afleveringen downloaden';

  @override
  String get downloadNextDialogHint => 'Aantal afleveringen';

  @override
  String downloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items in de downloadwachtrij',
      one: '1 item in de downloadwachtrij',
    );
    return '$_temp0';
  }

  @override
  String get downloadNothingToDownload => 'Niets om te downloaden';

  @override
  String get cancelDownload => 'Download annuleren';

  @override
  String get removeDownload => 'Download verwijderen';

  @override
  String get retryDownload => 'Download opnieuw proberen';

  @override
  String downloadFailedLocal(String error) {
    return 'Download mislukt: $error';
  }

  @override
  String get downloadNoSpace => 'Niet genoeg opslagruimte';

  @override
  String get downloadStatusQueued => 'In wachtrij';

  @override
  String get downloadStatusDownloading => 'Bezig met downloaden';

  @override
  String get pauseAllDownloads => 'Downloads pauzeren';

  @override
  String get resumeAllDownloads => 'Downloads hervatten';

  @override
  String get clearAllDownloads => 'Alle downloads verwijderen';

  @override
  String get clearAllDownloadsConfirm =>
      'Alle downloads van deze server op dit apparaat verwijderen?';

  @override
  String storageUsed(String size) {
    return '$size in gebruik';
  }

  @override
  String downloadItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get noDownloadsYet => 'Nog geen downloads';

  @override
  String get noDownloadsHint =>
      'Gebruik \"Download\" in het menu van een film, aflevering, nummer, album, podcastaflevering of luisterboek.';

  @override
  String get videoDownloadQuality => 'Videokwaliteit bij downloaden';

  @override
  String get videoDownloadQualityDescription =>
      'Origineel kopieert het bestand; bij 720p/480p codeert de server eerst om (trager, kleiner)';

  @override
  String get audioDownloadQuality => 'Audiokwaliteit bij downloaden';

  @override
  String get qualityOriginal => 'Origineel';

  @override
  String get qualityCompact => 'Compact (192 kbit/s)';

  @override
  String get downloadSubtitles => 'Ondertitels downloaden';

  @override
  String get downloadNetworkPolicy => 'Downloaden via';

  @override
  String get downloadNetworkPolicySubtitle =>
      'Geldt voor dit apparaat, voor alle servers';

  @override
  String get downloadNetworkPolicyAny => 'Elke verbinding';

  @override
  String get downloadNetworkPolicyAutomatic =>
      'Automatische downloads alleen zonder datalimiet';

  @override
  String get downloadNetworkPolicyAll =>
      'Alleen verbindingen zonder datalimiet';

  @override
  String get downloadsWaitingForNetwork =>
      'Wacht op een verbinding zonder datalimiet';

  @override
  String get downloadsKeepAppOpen => 'Houd Ister open tijdens het downloaden';

  @override
  String get downloadsKeepAppOpenHint =>
      'iOS stopt downloads zodra de app wordt afgesloten. Het scherm blijft aan zolang ze lopen.';

  @override
  String get concurrentDownloads => 'Gelijktijdige downloads';

  @override
  String get defaultNextCount =>
      'Standaard voor \"volgende afleveringen downloaden\"';

  @override
  String get autoNextTitle => 'Volgende afleveringen gedownload houden';

  @override
  String get autoNextDescription =>
      'Zodra je een aflevering hebt bekeken wordt die download verwijderd en wordt de volgende onbekeken aflevering opgehaald, zodat je er altijd een paar klaar hebt staan.';

  @override
  String get autoNextOff => 'Uit';

  @override
  String get autoNextDisabled => 'Automatisch downloaden uitgezet';

  @override
  String autoNextEnabled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De volgende $count afleveringen worden automatisch gedownload',
      one: 'De volgende aflevering wordt automatisch gedownload',
    );
    return '$_temp0';
  }

  @override
  String get autoNextFailed =>
      'Server niet bereikbaar; deze serie wordt later bijgewerkt';

  @override
  String autoNextFollowing(int count) {
    return 'Automatisch · $count vooruit';
  }

  @override
  String get openDownloads => 'Downloads openen';

  @override
  String get playOffline => 'Afspelen';

  @override
  String get cancel => 'Annuleren';

  @override
  String get syncOfflineProgress => 'Offline voortgang synchroniseren';

  @override
  String offlineProgressSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afspeelbeurten gesynchroniseerd',
      one: '1 afspeelbeurt gesynchroniseerd',
      zero: 'Niets te synchroniseren',
    );
    return '$_temp0';
  }

  @override
  String get musicCache => 'Muziekcache';

  @override
  String get musicCacheEnabled =>
      'Recent afgespeelde muziek op dit apparaat bewaren';

  @override
  String get musicCacheDescription =>
      'De recentst afgespeelde nummers worden automatisch gedownload en de oudste verwijderd zodra een limiet is bereikt. Handmatige downloads worden nooit verwijderd.';

  @override
  String get musicCacheMaxTracks => 'Maximaal aantal nummers';

  @override
  String get musicCacheMaxSize => 'Maximale grootte';

  @override
  String get musicCacheQuality => 'Cachekwaliteit';

  @override
  String get fillCacheNow => 'Cache nu vullen';

  @override
  String get clearMusicCache => 'Gecachte muziek verwijderen';

  @override
  String get musicCacheDisableKeep => 'Bestanden bewaren';

  @override
  String get musicCacheDisableRemove => 'Bestanden verwijderen';

  @override
  String get musicCacheDisableTitle => 'Gecachte muziek bewaren?';

  @override
  String get musicCacheDisableBody =>
      'De cache wordt niet meer gevuld. De nummers die al op dit apparaat staan kunnen blijven of nu verwijderd worden.';

  @override
  String get downloadNotificationTitle => 'Bezig met downloaden';

  @override
  String downloadNotificationText(int count, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads · $percent%',
      one: '1 download · $percent%',
    );
    return '$_temp0';
  }

  @override
  String get downloadEpub => 'Boek downloaden (EPUB)';

  @override
  String get downloadComic => 'Strip downloaden';

  @override
  String get readAloudEdition => 'voorleeseditie';

  @override
  String musicCacheFillQueued(int queued, int evicted) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued nummers in de downloadwachtrij',
      one: '1 nummer in de downloadwachtrij',
      zero: 'Niets nieuws om te downloaden',
    );
    String _temp1 = intl.Intl.pluralLogic(
      evicted,
      locale: localeName,
      other: ', $evicted verwijderd',
      one: ', 1 verwijderd',
      zero: '',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get musicCacheNoHistory =>
      'Nog geen afspeelhistorie — de cache vult zich met nummers die je minstens 30 seconden afspeelt';

  @override
  String get musicCacheUpToDate => 'De muziekcache is bijgewerkt';

  @override
  String get musicCacheFillBusy => 'De cache wordt al bijgewerkt';

  @override
  String get downloadRetryLater =>
      'Netwerkprobleem — wordt automatisch opnieuw geprobeerd';

  @override
  String downloadResumeAt(String position) {
    return 'hervatten bij $position';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'Seizoen $season · Aflevering $episode';
  }

  @override
  String get welcomeTitle => 'Welkom bij Ister';

  @override
  String get welcomeBody =>
      'Voeg je eigen Ister-mediaserver toe om te kijken, luisteren en lezen.';

  @override
  String get addServerTitle => 'Server toevoegen';

  @override
  String get serverAddressLabel => 'Serveradres';

  @override
  String get serverAddressExamples =>
      'Bijvoorbeeld media.example.com of 192.168.1.10:8080/api';

  @override
  String get serverAddressInvalid => 'Voer een serveradres zonder spaties in';

  @override
  String get connect => 'Verbinden';

  @override
  String connecting(Object server) {
    return 'Verbinden met $server…';
  }

  @override
  String get serverFound => 'Server gevonden';

  @override
  String get addAndSignIn => 'Toevoegen en aanmelden';

  @override
  String get notAnIsterServer =>
      'Op dit adres is geen Ister-server gevonden. Controleer het adres — meestal is het hetzelfde als in de browser.';

  @override
  String serverUnreachableHint(Object server) {
    return '$server is niet bereikbaar. Controleer het adres en je netwerkverbinding.';
  }

  @override
  String get serverAlreadyAdded => 'Deze server staat al in je lijst.';

  @override
  String get open => 'Openen';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get removeServer => 'Verwijderen';

  @override
  String removeServerTitle(Object server) {
    return '$server verwijderen?';
  }

  @override
  String get removeServerBody =>
      'De server wordt van dit apparaat verwijderd, samen met je aanmelding. Je gegevens op de server blijven staan.';

  @override
  String get statusConnected => 'Verbonden';

  @override
  String get statusUnreachable => 'Niet bereikbaar';

  @override
  String get statusOfflineAvailable => 'Offline beschikbaar';

  @override
  String get chooseAnotherServer => 'Andere server kiezen';

  @override
  String get loginExplanation =>
      'Je gaat naar de aanmeldpagina van deze server en komt daarna automatisch terug in de app.';

  @override
  String get waitingForLogin => 'Wachten op aanmelding…';

  @override
  String get addServerMenu => 'Server toevoegen…';

  @override
  String get serverUnreachableBody =>
      'De app kan deze server niet bereiken. Controleer je netwerkverbinding, of open wat je eerder hebt gedownload.';

  @override
  String get noAccessTitle => 'Geen toegang op deze server';

  @override
  String noAccessDescription(Object server) {
    return 'Je account is ingelogd, maar heeft geen toegang tot $server. Vraag de beheerder om de rol \'user\' en log daarna opnieuw in.';
  }

  @override
  String get loginAgain => 'Uitloggen en opnieuw inloggen';

  @override
  String connectingTo(Object server) {
    return 'Verbinden met $server…';
  }

  @override
  String get saveErrorLog => 'Foutenlog opslaan';

  @override
  String get saveErrorLogSubtitle =>
      'Sla het app-log op als bestand voor probleemonderzoek';

  @override
  String get errorLogSaved => 'Log opgeslagen';

  @override
  String errorLogSaveFailed(Object error) {
    return 'Log opslaan mislukt: $error';
  }

  @override
  String get errorLogEmpty => 'Er is nog geen log om op te slaan';

  @override
  String get settingsSectionPlayback => 'Afspelen';

  @override
  String get settingsSectionThisDevice => 'Dit apparaat';

  @override
  String get settingsSectionSharing => 'Delen & apparaten';

  @override
  String get settingsSectionServer => 'Server';

  @override
  String get settingsSectionApp => 'App';

  @override
  String get serverStatusAndMaintenance => 'Status & onderhoud';

  @override
  String get playbackSettingsSubtitle =>
      'Direct afspelen, transcoderen en kwaliteit';

  @override
  String get nowPlayingSubtitle => 'Wat er nu op deze server speelt';

  @override
  String get usersAndAccessSubtitle => 'Wie mag inloggen en waar ze bij kunnen';

  @override
  String get libraryVisibilitySubtitle =>
      'Welke bibliotheken voor iedereen zichtbaar zijn';

  @override
  String get aboutAttributionsSubtitle => 'Bronnen, licenties en app-versie';

  @override
  String get playbackSectionStreaming => 'Streamen';

  @override
  String get playbackSectionDuringPlayback => 'Tijdens afspelen';

  @override
  String get downloadSettingsSection => 'Downloads';

  @override
  String get playbackIntro =>
      'Deze voorkeuren staan op de server bij je account, dus ze gelden op elk apparaat waarop je inlogt.';

  @override
  String get playbackHintStreaming => 'Hoe de server media naar je toe stuurt.';

  @override
  String get playbackHintDuringPlayback =>
      'Wat de speler uit zichzelf doet terwijl er iets speelt.';

  @override
  String get playbackSectionSound => 'Geluid';

  @override
  String get playbackHintSound =>
      'Alleen voor deze computer, vanaf welke server je ook afspeelt.';

  @override
  String get audioPassthrough => 'Surroundgeluid doorgeven';

  @override
  String get audioPassthroughDescription =>
      'Geef Dolby- en DTS-geluid door aan een receiver of soundbar zoals het in het bestand zit, met Dolby Atmos en DTS:X. Zet de formaten die je receiver decodeert aan voor de uitvoer in de geluidsinstellingen van je systeem; de receiver regelt dan het volume.';

  @override
  String get volumeSetByReceiver =>
      'Je receiver regelt het volume zolang surroundgeluid wordt doorgegeven';

  @override
  String get sleepTimerIntro =>
      'De slaaptimer stopt het afspelen na een tijd of na een aantal items. Hij wordt alleen op dit apparaat bewaard.';

  @override
  String get downloadSettingsIntro =>
      'Downloads en de muziekcache staan op dit apparaat. Ze worden niet gedeeld met de andere apparaten waarop je inlogt.';

  @override
  String get downloadsIntro =>
      'Alles hier speelt ook zonder verbinding met de server.';

  @override
  String get sharingIntro =>
      'Bepaal wie mag zien wat je afspeelt en wie de bediening mag overnemen. Geldt voor je account op deze server.';

  @override
  String get devicesIntro =>
      'Elk apparaat waarop je inlogt meldt zich hier aan. Vanaf deze lijst start je het afspelen op een ander apparaat of draag je de huidige sessie over.';

  @override
  String get nowPlayingIntro =>
      'Alles wat er nu op deze server speelt — dat van jou, en van anderen waar zij dat toestaan.';

  @override
  String get serverStatusIntro =>
      'Hoe je server ervoor staat: de nodes waarop hij draait, waar die mee bezig zijn en wat er nog in de wachtrij staat.';

  @override
  String get userAccessIntro =>
      'Kies bij welke bibliotheken deze gebruiker kan. Een bibliotheek die voor iedereen zichtbaar is staat altijd aan; beperk hem eerst om hem per gebruiker toe te kennen.';

  @override
  String get aboutSectionSources => 'Bronnen';

  @override
  String get aboutSectionProject => 'De app';

  @override
  String get audioDiagnostics => 'Audiodiagnose';

  @override
  String get audioDiagnosticsSubtitle => 'Status vergrendelscherm en CarPlay';

  @override
  String get audioDiagnosticsHint =>
      'Start eerst het afspelen en open dit daarna om de actuele audiosessie-status te zien.';

  @override
  String get noLibrariesYet =>
      'Nog geen bibliotheken — voeg er eerst een toe op de server.';

  @override
  String get couldNotLoad => 'Kan deze pagina niet laden';

  @override
  String get errorDetails => 'Technische details';

  @override
  String get sharingVisibleTo => 'Zichtbaar voor';

  @override
  String get sharingControlledBy => 'Bediend kan worden door';

  @override
  String get trailer => 'Trailer';

  @override
  String partOfCollection(String collection) {
    return 'Onderdeel van $collection';
  }

  @override
  String get trailerOpenFailed => 'Kon de trailer niet openen';

  @override
  String runtimeHoursMinutes(int hours, int minutes) {
    return '${hours}u ${minutes}m';
  }

  @override
  String runtimeMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get managementHint =>
      'Onderhoudsacties voor deze server. Ze draaien op de achtergrond; de voortgang staat hierboven.';

  @override
  String get scanLibraries => 'Zoeken naar nieuwe bestanden';

  @override
  String get scanLibrariesSubtitle =>
      'Zoekt naar nieuw toegevoegde bestanden in alle bibliotheken. Snel en veilig.';

  @override
  String get fetchMissingMetadata => 'Ontbrekende metadata ophalen';

  @override
  String get fetchMissingMetadataSubtitle =>
      'Downloadt alleen metadata en afbeeldingen waar ze ontbreken. Altijd veilig uit te voeren.';

  @override
  String get rebuildLibraryMetadata => 'Bibliotheekmetadata opnieuw opbouwen';

  @override
  String get rebuildLibraryMetadataSubtitle =>
      'Verwijdert en downloadt alle metadata en afbeeldingen van één bibliotheek opnieuw. Zwaar; kan lang duren.';

  @override
  String get rebuildLibraryConfirmTitle => 'Metadata opnieuw opbouwen?';

  @override
  String rebuildLibraryConfirmBody(String library) {
    return 'Dit verwijdert alle opgeslagen metadata en afbeeldingen van \"$library\" en downloadt alles opnieuw van de metadatadiensten. Dit kan lang duren.';
  }

  @override
  String get rebuildSearchIndex => 'Zoekindex opnieuw opbouwen';

  @override
  String get rebuildSearchIndexSubtitle =>
      'Bouwt de zoekindex opnieuw op vanuit de database. Zoeken blijft beschikbaar tijdens het opbouwen.';

  @override
  String get refreshMetadataItem => 'Metadata vernieuwen';

  @override
  String get activityKindSubtitles => 'Ondertitels uitpakken';

  @override
  String activityQueuedSubtitles(int count) {
    return '$count ondertitelstromen uit te pakken';
  }

  @override
  String get activityStepUpload => 'Resultaat uploaden naar de eigenaar-node';

  @override
  String activityOnNode(String node) {
    return 'op $node';
  }

  @override
  String get nodeDetailsHint => 'Tik op een node voor de schijven en details.';

  @override
  String get nodeStatus => 'Status';

  @override
  String get nodeOnline => 'Online';

  @override
  String get nodeOffline => 'Niets van gehoord';

  @override
  String nodeUpFor(String duration) {
    return 'Draait sinds $duration';
  }

  @override
  String get nodeHost => 'Host';

  @override
  String get nodeAddress => 'Adres';

  @override
  String get nodeVersion => 'Versie';

  @override
  String get nodeJava => 'Java';

  @override
  String nodeCpus(int count) {
    return '$count CPU\'s';
  }

  @override
  String get nodeHeapLimit => 'Heap-limiet';

  @override
  String get nodeDisks => 'Schijven';

  @override
  String get nodeCacheDisk => 'Cache';

  @override
  String get nodeNotMounted => 'Niet gekoppeld';

  @override
  String nodeFreeOf(String free, String total) {
    return '$free vrij van $total';
  }

  @override
  String get nodeHelperDisks => 'Helpt andere nodes met';

  @override
  String get nodeOffloadJobs => 'Besteedt uit aan helpers';

  @override
  String get nodeNoDisks => 'Deze node meldt geen schijven.';

  @override
  String get nodeIdle => 'Er draait niets op deze node.';

  @override
  String get nodeInfoUnavailable =>
      'Deze node draait een oudere serverversie en meldt zijn details nog niet.';

  @override
  String get nodeNoActivityYet =>
      'Nog geen activiteit van deze node ontvangen.';

  @override
  String get videoLoadPreparing => 'Afspelen voorbereiden…';

  @override
  String get videoLoadConnecting => 'Verbinden met de server…';

  @override
  String get videoLoadBuffering => 'Video laden…';

  @override
  String get videoLoadSlow =>
      'Dit duurt langer dan normaal. De server maakt de video mogelijk nog klaar — even geduld.';

  @override
  String get videoLoadFailedTitle => 'Deze video kon niet worden afgespeeld';

  @override
  String get videoLoadFailedBody =>
      'De server heeft de video niet geleverd. Controleer de verbinding en probeer het opnieuw.';

  @override
  String videoLoadRetrying(int attempt) {
    return 'Speelt nog niet — nieuwe poging ($attempt)…';
  }

  @override
  String queueItemRemoved(String title) {
    return '‘$title’ uit de wachtrij verwijderd';
  }

  @override
  String get uploadMedia => 'Media uploaden';

  @override
  String get uploadMediaSubtitle =>
      'Series, albums, boeken of games aan een library toevoegen';

  @override
  String get uploadIntro =>
      'Kies waar de media heen gaat en welke map je uploadt. Voordat er iets verstuurd wordt, zie je hoe de library elk bestand gaat herkennen.';

  @override
  String get uploadNotSupportedHere =>
      'Uploaden kan op dit apparaat nog niet. Gebruik de desktop-app of de webplayer.';

  @override
  String get uploadLibrary => 'Library';

  @override
  String uploadDirectoryFree(String free, String node) {
    return '$free vrij · $node';
  }

  @override
  String get uploadDirectoryNotWritable => 'Niet schrijfbaar voor de server';

  @override
  String get uploadNoDirectories =>
      'Deze server heeft geen library-directory om naar te uploaden';

  @override
  String get uploadTargetParent => 'In map (optioneel)';

  @override
  String get uploadTargetParentHint =>
      'Bijvoorbeeld de artiestmap waar een album onder hoort. Leeg = de root van de directory.';

  @override
  String get uploadPickFolder => 'Map kiezen…';

  @override
  String uploadPickedFolder(String name, int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '1 bestand',
    );
    return '$name · $_temp0 · $size';
  }

  @override
  String get uploadKeepFolder => 'Als één map uploaden';

  @override
  String get uploadKeepFolderSubtitle =>
      'Uit: de mappen erin komen rechtstreeks in het doel, voor een map vol artiesten of series';

  @override
  String get uploadFolderName => 'Mapnaam op de server';

  @override
  String get uploadOverwrite => 'Bestaande bestanden overschrijven';

  @override
  String get uploadOverwriteSubtitle =>
      'Vervangen bestanden worden opnieuw geanalyseerd; wie er nu een afspeelt wordt onderbroken';

  @override
  String get uploadPreviewTitle => 'Preview';

  @override
  String uploadPreviewSummary(int files, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files bestanden',
      one: '1 bestand',
    );
    return '$_temp0 te uploaden · $size';
  }

  @override
  String uploadRootLevel(String name, String level) {
    return '$name — herkend als $level';
  }

  @override
  String uploadRootLevelNone(String name) {
    return '$name — niet herkend als library-map';
  }

  @override
  String get uploadStatusRecognised => 'Herkend';

  @override
  String get uploadStatusIgnored => 'Genegeerd';

  @override
  String get uploadStatusExists => 'Bestaat al';

  @override
  String get uploadStatusWillOverwrite => 'Wordt overschreven';

  @override
  String get uploadStatusBusy => 'Wordt elders geüpload';

  @override
  String get uploadStatusInvalid => 'Ongeldige naam';

  @override
  String get uploadStatusDuplicate => 'Dubbel';

  @override
  String get uploadIgnoredUnsupported =>
      'Geen bestand dat deze library gebruikt';

  @override
  String uploadIgnoredFolder(String folder) {
    return 'De scan kijkt niet in \"$folder\"';
  }

  @override
  String get uploadShowOnlyProblems =>
      'Alleen bestanden tonen die niet geüpload worden';

  @override
  String get uploadStart => 'Upload starten';

  @override
  String get uploadNothingToUpload =>
      'Geen van deze bestanden zou door de library opgepikt worden';

  @override
  String uploadProgress(String sent, String total) {
    return '$sent van $total';
  }

  @override
  String uploadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String uploadTimeLeft(String time) {
    return 'nog ongeveer $time';
  }

  @override
  String get uploadTimeLeftUnknown => 'resterende tijd bepalen…';

  @override
  String uploadElapsed(String time) {
    return '$time bezig';
  }

  @override
  String uploadFilesDone(int done, int total) {
    return '$done van $total bestanden klaar';
  }

  @override
  String get uploadPaused => 'Gepauzeerd';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours u $minutes min';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get uploadResume => 'Doorgaan';

  @override
  String get uploadCancelUpload => 'Upload annuleren';

  @override
  String get uploadCancelConfirm =>
      'Deze upload annuleren? Bestanden die al compleet zijn blijven in de library; de rest wordt van de server verwijderd.';

  @override
  String uploadRetryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mislukte bestanden opnieuw proberen',
      one: '1 mislukt bestand opnieuw proberen',
    );
    return '$_temp0';
  }

  @override
  String get uploadFinished =>
      'Upload klaar. De bestanden worden aan de library toegevoegd.';

  @override
  String uploadFinishedWithFailures(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Klaar, $count bestanden mislukt',
      one: 'Klaar, 1 bestand mislukt',
    );
    return '$_temp0';
  }

  @override
  String get uploadAnother => 'Iets anders uploaden';

  @override
  String get uploadUnfinishedTitle => 'Een upload is niet afgerond';

  @override
  String get uploadUnfinishedBody =>
      'Kies dezelfde map opnieuw om verder te gaan waar hij gebleven was.';

  @override
  String get uploadPhaseQueued => 'Wacht';

  @override
  String get uploadPhaseCompleting => 'Afronden…';

  @override
  String get uploadPhaseDone => 'Klaar';

  @override
  String get uploadPhaseSkipped => 'Overgeslagen, bestaat al';

  @override
  String get uploadPhaseFailed => 'Mislukt';

  @override
  String uploadRetrying(String error) {
    return 'Opnieuw proberen: $error';
  }

  @override
  String get nodeReadOnly => 'Alleen-lezen';

  @override
  String get videoVersionLabel => 'Versie';

  @override
  String get videoVersionPickTitle => 'Kies een versie';

  @override
  String get videoVersionOtherCutTitle => 'Deze versie heeft een andere lengte';

  @override
  String get videoVersionOtherCutBody =>
      'Het kan een andere montage zijn, dus hetzelfde tijdstip kan een andere scène zijn.';

  @override
  String get videoVersionFromStart => 'Vanaf het begin';

  @override
  String get videoVersionSameTime => 'Zelfde tijdstip';

  @override
  String get videoVersionAuto => 'Automatisch';

  @override
  String videoVersionChip(String label) {
    return 'Versie: $label';
  }

  @override
  String get videoVersionOtherCutRestart =>
      'Deze versie heeft een andere lengte en begint daarom bij het begin.';

  @override
  String get games => 'Games';

  @override
  String get gameFormRom => 'ROM';

  @override
  String get gameFormPs3Folder => 'PS3-game';

  @override
  String get gameFormPcZip => 'Windows-game';

  @override
  String get gameFormLinuxInstaller => 'Linux-installer';

  @override
  String get gameFormLinuxPortable => 'Linux-game';

  @override
  String get gameFormSteam => 'Steam-game';

  @override
  String gameSizeOnServer(String size) {
    return '$size op de server';
  }

  @override
  String gameFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '1 bestand',
    );
    return '$_temp0';
  }

  @override
  String gamePlayTime(String time) {
    return 'Speeltijd: $time';
  }

  @override
  String get gamePlayTimeUnderMinute => 'minder dan een minuut';

  @override
  String gamePlayTimeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String gamePlayTimeHours(int hours, int minutes) {
    return '$hours u $minutes min';
  }

  @override
  String gameLastPlayed(String date) {
    return 'Laatst gespeeld $date';
  }

  @override
  String get gameNeverPlayed => 'Nog niet gespeeld';

  @override
  String get gameSaves => 'Savegames';

  @override
  String get gameNoSaves =>
      'Nog geen saves op de server. Speel één keer; bij afsluiten wordt de save geüpload.';

  @override
  String gameSaveVersion(int version) {
    return 'Versie $version';
  }

  @override
  String gameSaveFrom(String device, String date) {
    return '$device · $date';
  }

  @override
  String get gameSaveRestore => 'Terugzetten';

  @override
  String get gameSaveDelete => 'Verwijderen';

  @override
  String gameSaveRestored(int version) {
    return 'Teruggezet als versie $version';
  }

  @override
  String get gameSaveDeleted => 'Save verwijderd';

  @override
  String get gameSaveActionFailed => 'Save bijwerken is niet gelukt';

  @override
  String get gameAchievements => 'Prestaties';

  @override
  String gameAchievementsProgress(int unlocked, int total) {
    return '$unlocked van $total behaald';
  }

  @override
  String get gameAchievementHidden => 'Verborgen prestatie';

  @override
  String get gameAchievementsNone =>
      'Prestaties verschijnen hier na een speelsessie in de desktop-app.';

  @override
  String get gameSavePaths => 'Save-locaties';

  @override
  String get gameSavePathSourceAdmin => 'Ingesteld door een beheerder';

  @override
  String get gameSavePathSourceManifest => 'Uit het Ludusavi-manifest';

  @override
  String get gameSavePathSourceNone =>
      'Onbekend: saves worden voor deze game pas gesynchroniseerd als een beheerder de locaties instelt.';

  @override
  String get gameSteamCloudNote =>
      'Deze game synchroniseert zijn saves ook via Steam Cloud.';

  @override
  String get gameSteamOwnershipNote =>
      'Steam-games starten via Steam en moeten in je eigen Steam-account zitten.';

  @override
  String get gameDesktopOnly =>
      'Games speel je vanuit de desktop-app op Linux of Windows.';

  @override
  String gameLauncherRetroArch(String core) {
    return 'RetroArch ($core)';
  }

  @override
  String get gameLauncherRpcs3 => 'RPCS3';

  @override
  String get gameLauncherNative => 'Start direct';

  @override
  String get gameLauncherSteam => 'Steam';

  @override
  String get gameNoDescription => 'Geen beschrijving beschikbaar.';

  @override
  String get gamePlay => 'Spelen';

  @override
  String get gameRunning => 'Game draait…';

  @override
  String get gameFinishedPlaying => 'Ik ben klaar met spelen';

  @override
  String gameInstall(String size) {
    return 'Installeren ($size)';
  }

  @override
  String get gameInstallIntoSteam => 'In Steam installeren';

  @override
  String get gameUninstall => 'Van dit apparaat verwijderen';

  @override
  String get gameUninstallConfirm =>
      'De gamebestanden op dit apparaat worden verwijderd. Je saves blijven op de server staan.';

  @override
  String gameInstallFailed(String error) {
    return 'Installeren mislukt: $error';
  }

  @override
  String gameLaunchFailed(String error) {
    return 'Game starten is niet gelukt: $error';
  }

  @override
  String gameEmulatorMissing(String name) {
    return '$name is niet gevonden op deze computer. Installeer het, of kies de locatie bij Instellingen › Games.';
  }

  @override
  String gameCoreMissing(String core) {
    return 'RetroArch heeft geen \"$core\"-core. Voeg die toe via RetroArch › Online Updater › Core Downloader.';
  }

  @override
  String get gameEntryMissing =>
      'De gamebestanden zijn onvolledig; verwijder de game en installeer opnieuw.';

  @override
  String get gamePs3FirmwareMissing =>
      'RPCS3 heeft nog geen PS3-firmware. Installeer die eerst in RPCS3 (File › Install Firmware).';

  @override
  String get gameSteamLaunched =>
      'Steam start de game. Je saves worden gesynchroniseerd zodra je stopt; gebeurt dat niet, druk dan op \"Ik ben klaar met spelen\".';

  @override
  String get gameSteamRestartHint =>
      'Geïnstalleerd. Herstart Steam als de game nog niet als geïnstalleerd verschijnt; Steam controleert de bestanden bij de eerste start.';

  @override
  String get gamePickSteamLibrary => 'Kies de Steam-bibliotheekmap';

  @override
  String gameSessionLength(String time) {
    return '$time gespeeld';
  }

  @override
  String gameSaveUploaded(int version) {
    return 'Save geüpload als versie $version';
  }

  @override
  String gameNewAchievements(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieuwe prestaties',
      one: '1 nieuwe prestatie',
    );
    return '$_temp0';
  }

  @override
  String get gameSaveConflictTitle => 'Nieuwere save op de server';

  @override
  String get gameSettings => 'Games';

  @override
  String get gameSettingsSubtitle =>
      'Installatiemap, emulators, save-synchronisatie';

  @override
  String get gameSettingsStorage => 'Opslag';

  @override
  String get gameSettingsRoot => 'Gamesmap';

  @override
  String get gameSettingsResetDefault => 'Standaard';

  @override
  String get gameSettingsEmulators => 'Emulators en launchers';

  @override
  String get gameSettingsEmulatorsHint =>
      'Automatisch gevonden op deze computer; kies een programma als de detectie het mist.';

  @override
  String get gameSettingsRedetect => 'Opnieuw zoeken';

  @override
  String get gameSettingsNotFound => 'Niet gevonden';

  @override
  String gameSettingsDetected(String command) {
    return 'Gevonden: $command';
  }

  @override
  String gameSettingsManual(String command) {
    return 'Gekozen: $command';
  }

  @override
  String get gameSettingsPickExecutable => 'Kies programma';

  @override
  String get gameSettingsSync => 'Synchronisatie';

  @override
  String get gameSettingsSaveSync => 'Savegames synchroniseren';

  @override
  String get gameSettingsSaveSyncSubtitle =>
      'Haal de nieuwste save op vóór het spelen en upload de jouwe erna.';

  @override
  String get gameSettingsAchievementSync => 'Prestaties melden';

  @override
  String get gameSettingsAchievementSyncSubtitle =>
      'Lees PS3-trofeeën en Steam-prestaties van deze computer uit na een sessie.';

  @override
  String get gameInstallCancelled =>
      'Installatie geannuleerd. Het gedownloade deel blijft bewaard; Installeren gaat verder waar het stopte.';

  @override
  String get gameInstallRetry => 'Opnieuw proberen';

  @override
  String get gameRemovePartial => 'Gedownloade bestanden verwijderen';

  @override
  String get gameUninstallConfirmSteam =>
      'De game wordt hier vergeten. Steam houdt de bestanden; verwijder hem in Steam om ruimte vrij te maken.';

  @override
  String get gameUninstalled => 'Verwijderd van dit apparaat';

  @override
  String gameUninstallFailed(String error) {
    return 'Kon de game niet verwijderen: $error';
  }

  @override
  String get gameUninstallWhilePlaying => 'Rond eerst de lopende sessie af.';

  @override
  String gameSaveDeleteConfirm(int version, String device, String date) {
    return 'Save versie $version van $device ($date) verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get gameOpenSettings => 'Game-instellingen openen';

  @override
  String get gameErrorNoSpace => 'Niet genoeg vrije ruimte in de gamesmap.';

  @override
  String get gameErrorUnreachable =>
      'De server is niet bereikbaar. De installatie gaat verder als je het opnieuw probeert.';

  @override
  String get gameErrorGone => 'Deze game staat niet meer op de server.';

  @override
  String get gamePhasePreparingSaves => 'Je nieuwste save ophalen…';

  @override
  String get gamePhaseLaunching => 'Starten…';

  @override
  String get gamePhaseRunning => 'Spelen';

  @override
  String get gamePhaseUploadingSaves => 'Je save uploaden…';

  @override
  String get gamePhaseReadingAchievements => 'Prestaties lezen…';

  @override
  String get gamePhaseRecording => 'Speeltijd vastleggen…';

  @override
  String gameInstallQueued(int position) {
    return 'Wacht op downloaden ($position in de rij)';
  }

  @override
  String get gameInstallPause => 'Pauzeren';

  @override
  String get gameInstallResume => 'Hervatten';

  @override
  String gameInstallPaused(String done, String total) {
    return 'Gepauzeerd · $done van $total';
  }

  @override
  String gameDownloadingDetail(
    String done,
    String total,
    int filesDone,
    int filesTotal,
    String speed,
    String left,
  ) {
    return '$done van $total · $filesDone van $filesTotal bestanden · $speed/s · $left';
  }

  @override
  String gameTimeLeft(String time) {
    return 'nog ongeveer $time';
  }

  @override
  String get gameTimeLeftUnknown => 'resterende tijd schatten…';

  @override
  String get gameExtractingNoCancel =>
      'Uitpakken… (deze stap kan niet onderbroken worden)';

  @override
  String gameInstallsStorage(String size) {
    return 'Games op dit apparaat: $size';
  }

  @override
  String get gameInstallStatusInstalled => 'Geïnstalleerd';

  @override
  String gameInstallStatusCancelled(String done) {
    return 'Geannuleerd, $done bewaard';
  }

  @override
  String get gameInstallStatusUnpacking => 'Uitpakken';

  @override
  String get gameOpenPage => 'Game openen';

  @override
  String get gameSettingsRootChangedHint =>
      'Een andere map verbergt de games die in de vorige staan; verplaats ze handmatig of installeer ze opnieuw.';

  @override
  String gameUpdateAvailable(String size) {
    return 'Update beschikbaar ($size)';
  }

  @override
  String get gameUpdate => 'Bijwerken';

  @override
  String get gameUpdateSteam => 'Steam houdt deze game zelf bij.';

  @override
  String gameUpdatedOn(String date) {
    return 'Bijgewerkt $date';
  }

  @override
  String gameSessionUnsynced(String date) {
    return 'Een sessie gestart op $date is nog niet gesynchroniseerd.';
  }

  @override
  String get gameSessionSyncNow => 'Nu synchroniseren';

  @override
  String get gameSessionDiscard => 'Negeren';

  @override
  String get gameSaveConflictServer => 'Op de server';

  @override
  String get gameSaveConflictLocal => 'Op deze computer';

  @override
  String gameSaveConflictServerLine(int version, String device, String date) {
    return 'Versie $version · $device · $date';
  }

  @override
  String gameSaveConflictLocalLine(int version, String date) {
    return 'Gewijzigd na versie $version · laatste wijziging $date';
  }

  @override
  String gameSaveConflictLocalLineUnknown(int version) {
    return 'Gewijzigd na versie $version';
  }

  @override
  String get gameSaveConflictHistoryNote =>
      'De andere versie blijft in de geschiedenis op de server.';

  @override
  String get gameContinue => 'Doorgaan';

  @override
  String get gameSaveUnchanged => 'Save ongewijzigd, niets geüpload';

  @override
  String get gameSaveNotFound =>
      'Geen savebestanden gevonden: het spel slaat ergens anders op dan waar deze app kijkt, of heeft niet opgeslagen';

  @override
  String get gameSessionRetrySync => 'Synchronisatie opnieuw';

  @override
  String gameSessionDoneSnack(String time) {
    return 'Gespeeld: $time';
  }

  @override
  String gameSessionDoneSnackSaved(String time, int version) {
    return 'Gespeeld: $time · save geüpload als versie $version';
  }

  @override
  String get gameSteamLibraryPickerHint =>
      'De game wordt teruggezet in de map steamapps van deze bibliotheek.';

  @override
  String get gameSessionSummary => 'Laatste sessie';

  @override
  String get uploadGamePlatform => 'Platform';

  @override
  String uploadGamePlatformHintRom(String extensions) {
    return 'Een ROM-bestand ($extensions); een .cue heeft zijn .bin-bestanden ernaast nodig.';
  }

  @override
  String get uploadGamePlatformHintPs3 =>
      'De gamemap zoals RPCS3 hem verwacht: hij moet PS3_GAME/PARAM.SFO bevatten.';

  @override
  String get uploadGamePlatformHintSteam =>
      'Steams appmanifest_<appid>.acf naast de map steamapps/common/<installdir> van de game.';

  @override
  String get uploadGamePlatformHintWindows =>
      'Eén kant-en-klare .zip van de game; die wordt op de speler uitgepakt.';

  @override
  String get uploadGamePlatformHintLinux =>
      'Een GOG .sh-installer of een .tar-archief van de game.';

  @override
  String get uploadGameTitle => 'Titel van de game';

  @override
  String get uploadGameYear => 'Jaar (optioneel)';

  @override
  String get uploadGameYearInvalid => 'Vier cijfers, 1950–2100';

  @override
  String get uploadGameTitleRequired =>
      'Vul de titel van de game in; die bepaalt de mapnaam waaronder de game gescand wordt.';

  @override
  String uploadGameFolderPreview(String platform, String folder) {
    return 'Wordt geüpload als $platform/$folder/';
  }

  @override
  String uploadIgnoredGameIncomplete(String detail) {
    return 'Niet geüpload: $detail. De hele gamemap, inclusief het markeerbestand, moet in één keer worden geüpload.';
  }

  @override
  String uploadRootNotGame(String name) {
    return '$name is geen gamemap: verwacht wordt platform/Titel (jaar)/… met de bestanden van de game erin';
  }

  @override
  String uploadRootPlatformFolder(String name) {
    return '$name is een platformmap: kies het platform hierboven en upload de gamemap zelf';
  }

  @override
  String uploadRootGame(String name) {
    return '$name — gezien als game';
  }

  @override
  String get uploadGameLookingUp =>
      'Wachten tot de bibliotheek de game oppikt…';

  @override
  String get uploadGameNotYetFound =>
      'De scan heeft de game nog niet opgenomen; kijk over een minuut in de bibliotheek.';

  @override
  String uploadGameFound(String title, String platform) {
    return 'Gevonden in de bibliotheek: $title ($platform)';
  }

  @override
  String get uploadGameSavesKnown =>
      'Save-locaties bekend (Ludusavi): saves worden tussen apparaten gesynchroniseerd.';

  @override
  String get uploadGameSavesAdmin =>
      'Save-locaties ingesteld door een beheerder.';

  @override
  String get uploadGameSavesUnknown =>
      'Nog geen save-locaties bekend: saves worden niet gesynchroniseerd tot een beheerder ze op de gamepagina instelt.';

  @override
  String get uploadGamesScanTitle => 'Games op deze computer zoeken';

  @override
  String get uploadGamesScanSubtitle =>
      'Kijkt in je gamemappen en Steam-libraries';

  @override
  String get uploadGamesCandidatesTitle => 'Games op deze computer';

  @override
  String get uploadGamesScanning => 'Games zoeken…';

  @override
  String uploadGamesNoneFound(String folders) {
    return 'Geen games gevonden in $folders. Voeg de mappen met je games toe onder Game-instellingen.';
  }

  @override
  String get uploadGamesNoFolders =>
      'Nog geen gamemappen op deze computer: voeg er een toe onder Game-instellingen.';

  @override
  String get uploadGamesInLibrary => 'Al in de bibliotheek';

  @override
  String get uploadGamesNoYear => 'Geen jaar';

  @override
  String uploadGamesConflict(String title) {
    return 'Zelfde map als $title';
  }

  @override
  String get uploadGamesSelectAll => 'Alles selecteren';

  @override
  String get uploadGamesSelectNone => 'Niets selecteren';

  @override
  String uploadGamesUpload(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count games',
      one: '1 game',
    );
    return '$_temp0 uploaden$size';
  }

  @override
  String get uploadGamesRescan => 'Opnieuw zoeken';

  @override
  String get uploadGamesOtherFolder => 'Andere map kiezen…';

  @override
  String get uploadGamesSettings => 'Gamemappen…';

  @override
  String get uploadGamesEditTitle => 'Titel en jaar';

  @override
  String get uploadGamesSizeUnknown => 'grootte bekend na het inlezen';

  @override
  String uploadGamesSteamApp(int appId) {
    return 'Steam-app $appId';
  }

  @override
  String uploadGamesSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count games geselecteerd',
      one: '1 game geselecteerd',
    );
    return '$_temp0 · $size';
  }

  @override
  String get uploadGamesChange => 'Selectie wijzigen';

  @override
  String uploadGamesBatchProgress(int done, int total) {
    return '$done van $total games geüpload';
  }

  @override
  String uploadGamesBatchFinished(int done, String rest) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done games geüpload',
      one: '1 game geüpload',
    );
    return '$_temp0$rest';
  }

  @override
  String uploadGamesSkippedN(int count) {
    return '$count overgeslagen';
  }

  @override
  String uploadGamesFailedN(int count) {
    return '$count mislukt';
  }

  @override
  String get uploadGamesPhaseQueued => 'Wacht';

  @override
  String get uploadGamesPhasePreparing => 'Bestanden inlezen…';

  @override
  String get uploadGamesPhaseDone => 'Geüpload';

  @override
  String get uploadGamesPhaseSkipped => 'Staat al op de server';

  @override
  String get uploadGamesPhaseFailed => 'Mislukt';

  @override
  String get uploadGamesPhaseCancelled => 'Geannuleerd';

  @override
  String get uploadGamesWaitingServer =>
      'De server is bezet; zo opnieuw proberen';

  @override
  String uploadGamesFoundCount(int found, int count) {
    return '$found van $count in de bibliotheek';
  }

  @override
  String get uploadGamesLookingUp => 'Wachten tot de scan de games toont…';

  @override
  String get uploadGamesNotListed => 'Nog niet door de scan gevonden';

  @override
  String get uploadGamesUploadMore => 'Meer games uploaden';

  @override
  String get uploadGamesResumeTitle => 'Een game-batch is onderbroken';

  @override
  String uploadGamesResumeBody(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nog $count games',
      one: 'nog 1 game',
      zero: 'geen andere',
    );
    return '$title en $_temp0 moeten nog omhoog. Verdergaan waar het stopte?';
  }

  @override
  String get uploadResumeNow => 'Verdergaan';

  @override
  String get gameSettingsSources => 'Gamemappen op deze computer';

  @override
  String get gameSettingsSourcesHint =>
      'Waar de uploadpagina naar games zoekt. Steam-libraries worden vanzelf gevonden.';

  @override
  String get gameSettingsSourceDefault => 'Standaard';

  @override
  String get gameSettingsAddSource => 'Map toevoegen…';

  @override
  String get gameSettingsSourceMissing => 'Map niet gevonden';

  @override
  String gameSettingsSteamLibraries(String paths) {
    return 'Steam-libraries: $paths';
  }

  @override
  String get gameSettingsSteamNone => 'Geen Steam-installatie gevonden';

  @override
  String get uploadGamesSave => 'Opslaan';

  @override
  String get uploadGamesAllPlatforms => 'Alle platforms';

  @override
  String get uploadGamesFromRpcs3 => 'RPCS3';

  @override
  String gameAdoptedSteam(String path) {
    return 'Speelt je Steam-kopie in $path; er is niets gedownload.';
  }

  @override
  String gameAdoptedRpcs3(String path) {
    return 'Speelt je RPCS3-kopie in $path; er is niets gedownload.';
  }

  @override
  String get gameAdoptedTile => 'eigen kopie, niet door Ister gedownload';

  @override
  String get gameForgetCopy => 'Vergeten op dit apparaat';

  @override
  String get gameForgetCopyConfirm =>
      'De game geldt hier niet meer als geïnstalleerd. Je kopie en de saves blijven staan waar ze staan.';

  @override
  String get gameAdoptedUpdateHint =>
      'Bijwerken vervangt je eigen kopie door de bestanden van de server.';

  @override
  String get changeArtwork => 'Afbeeldingen wijzigen';

  @override
  String get artworkCover => 'Cover';

  @override
  String get artworkBackground => 'Achtergrond';

  @override
  String get artworkCurrent => 'Nu getoond';

  @override
  String get artworkSelectedByAdmin => 'Gekozen door een beheerder';

  @override
  String get artworkAutomatic => 'Automatisch gekozen';

  @override
  String get artworkOnServer => 'Op de server';

  @override
  String artworkFromProvider(String source) {
    return 'Van $source';
  }

  @override
  String get artworkNoRemote =>
      'Geen alternatieven van een metadatabron voor dit item.';

  @override
  String get artworkEmpty => 'Nog geen afbeeldingen';

  @override
  String get artworkUpload => 'Afbeelding uploaden…';

  @override
  String get artworkFromVideo => 'Frame uit video…';

  @override
  String artworkFrameAt(String time) {
    return 'Frame op $time';
  }

  @override
  String get artworkFrameHint =>
      'De server pakt dit frame uit de video en gebruikt het als afbeelding.';

  @override
  String get artworkUseFrame => 'Gebruik dit frame';

  @override
  String get artworkResetAuto => 'Terug naar automatisch';

  @override
  String get artworkAlreadyOnServer => 'Al op de server';

  @override
  String get artworkDelete => 'Afbeelding verwijderen';

  @override
  String get artworkDeleteConfirm =>
      'De geüploade afbeelding wordt van de server verwijderd. Gescande en provider-afbeeldingen kunnen niet verwijderd worden.';

  @override
  String get artworkSourceLocal => 'Lokaal bestand of gegenereerd frame';

  @override
  String get artworkSourceFrame => 'Frame uit de video';

  @override
  String get artworkSourceUpload => 'Geüpload';

  @override
  String get artworkChanged => 'Afbeelding bijgewerkt';

  @override
  String artworkFailed(String error) {
    return 'Afbeelding wijzigen mislukt: $error';
  }

  @override
  String get artworkServerTooOld =>
      'Deze server ondersteunt het wijzigen van afbeeldingen nog niet.';

  @override
  String get artworkMenuTooltip => 'Afbeeldingen';

  @override
  String get artworkSetFrameAsBackground => 'Gebruik dit beeld als achtergrond';

  @override
  String get artworkSetFrameAsCover => 'Gebruik dit beeld als cover';

  @override
  String uploadUnfinishedHomeBody(String title) {
    return '$title is gestopt voordat het klaar was. Verdergaan waar het bleef?';
  }

  @override
  String get uploadUnfinishedHomeBodyUnnamed =>
      'Hij is gestopt voordat het klaar was. Verdergaan waar het bleef?';

  @override
  String get photosTabTimeline => 'Tijdlijn';

  @override
  String get photosTabAlbums => 'Albums';

  @override
  String get photosTabFolders => 'Mappen';

  @override
  String get photosTabPlaces => 'Plaatsen';

  @override
  String get photosFavorites => 'Favorieten';

  @override
  String get photosTrash => 'Prullenbak';

  @override
  String get photosSharedLibrary => 'Gedeeld met iedereen';

  @override
  String get photosMine => 'Mijn foto\'s';

  @override
  String get photosEmptyTimeline => 'Nog geen foto\'s';

  @override
  String get photosEmptyTimelineHint =>
      'Foto\'s die je toevoegt of vanaf je telefoon back-upt verschijnen hier.';

  @override
  String get photosEmptyList => 'Hier staat niets';

  @override
  String photosSelectedCount(int count) {
    return '$count geselecteerd';
  }

  @override
  String get photosAddToAlbum => 'Toevoegen aan album';

  @override
  String get photosRemoveFromAlbum => 'Uit album halen';

  @override
  String get photosMoveToTrash => 'Naar prullenbak';

  @override
  String photosMoveToTrashConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto\'s naar de prullenbak verplaatsen?',
      one: 'Deze foto naar de prullenbak verplaatsen?',
    );
    return '$_temp0';
  }

  @override
  String photosTrashRetentionNote(int days) {
    return 'Foto\'s in de prullenbak worden na $days dagen definitief verwijderd.';
  }

  @override
  String get photosRestore => 'Terugzetten';

  @override
  String get photosDeleteForever => 'Definitief verwijderen';

  @override
  String photosDeleteForeverConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count foto\'s definitief verwijderen? Dit kan niet ongedaan worden gemaakt.',
      one: 'Deze foto definitief verwijderen? Dit kan niet ongedaan worden gemaakt.',
    );
    return '$_temp0';
  }

  @override
  String get photosEmptyTrash => 'Prullenbak legen';

  @override
  String get photosEmptyTrashConfirm =>
      'Alles in de prullenbak wordt definitief verwijderd. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get photosTrashIsEmpty => 'De prullenbak is leeg';

  @override
  String get photosFavorite => 'Favoriet';

  @override
  String get photosUnfavorite => 'Uit favorieten halen';

  @override
  String get photosInfo => 'Info';

  @override
  String get photosDownloadOriginal => 'Origineel opslaan';

  @override
  String photosSavedTo(String path) {
    return 'Opgeslagen in $path';
  }

  @override
  String get photosSlideshow => 'Diashow';

  @override
  String get photosJumpToDate => 'Naar datum';

  @override
  String get photosNewAlbum => 'Nieuw album';

  @override
  String get photosAlbumName => 'Naam van het album';

  @override
  String get photosCreate => 'Aanmaken';

  @override
  String photosPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto\'s',
      one: '1 foto',
      zero: 'Geen foto\'s',
    );
    return '$_temp0';
  }

  @override
  String get photosNoAlbums => 'Nog geen albums';

  @override
  String get photosNoAlbumsHint =>
      'Verzamel foto\'s in een album en deel het met anderen.';

  @override
  String get photosShareAlbum => 'Album delen';

  @override
  String get photosAlbumMembers => 'Gedeeld met';

  @override
  String get photosAlbumNotShared => 'Alleen jij kunt dit album zien.';

  @override
  String get photosAddMember => 'Iemand toevoegen';

  @override
  String get photosRoleViewer => 'Kan bekijken';

  @override
  String get photosRoleContributor => 'Kan foto\'s toevoegen';

  @override
  String get photosRoleManager => 'Kan beheren';

  @override
  String get photosRemoveMember => 'Toegang intrekken';

  @override
  String get photosAlbumOwner => 'Eigenaar';

  @override
  String get photosRenameAlbum => 'Album hernoemen';

  @override
  String get photosDeleteAlbum => 'Album verwijderen';

  @override
  String get photosDeleteAlbumConfirm =>
      'Foto\'s die naar dit album zijn geüpload gaan naar de prullenbak. Foto\'s die uit een library zijn toegevoegd blijven waar ze zijn.';

  @override
  String get photosLeaveAlbum => 'Album verlaten';

  @override
  String get photosLeaveAlbumConfirm =>
      'Je ziet dit album en de foto\'s erin daarna niet meer.';

  @override
  String get photosSetAsCover => 'Als albumcover gebruiken';

  @override
  String photosSharedBy(String name) {
    return 'Gedeeld door $name';
  }

  @override
  String get photosAddPhotos => 'Foto\'s toevoegen';

  @override
  String photosUploadProgress(int done, int total) {
    return 'Uploaden: $done van $total';
  }

  @override
  String photosUploadDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto\'s toegevoegd',
      one: '1 foto toegevoegd',
    );
    return '$_temp0';
  }

  @override
  String photosUploadDuplicates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stonden er al',
      one: '1 stond er al',
    );
    return '$_temp0';
  }

  @override
  String photosUploadFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count konden niet worden geüpload',
      one: '1 kon niet worden geüpload',
    );
    return '$_temp0';
  }

  @override
  String get photosUploadUnavailable =>
      'Deze server accepteert geen foto-uploads.';

  @override
  String get photosNoFolders => 'Geen mappen';

  @override
  String get photosNoPlaces => 'Nog geen plaatsen';

  @override
  String get photosNoPlacesHint =>
      'Foto\'s die met locatie aan zijn gemaakt verschijnen hier.';

  @override
  String get photosMap => 'Kaart';

  @override
  String get photosLive => 'Live';

  @override
  String get photosNoPreview => 'Geen voorbeeld';

  @override
  String get photosDetailTaken => 'Gemaakt';

  @override
  String get photosDetailFile => 'Bestand';

  @override
  String get photosDetailCamera => 'Camera';

  @override
  String get photosDetailPlace => 'Plaats';

  @override
  String get photosDetailFolder => 'Map';

  @override
  String get photosDetailAlbums => 'Albums';

  @override
  String get photosDetailUploadedBy => 'Geüpload door';

  @override
  String get photosBackup => 'Telefoon-backup';

  @override
  String get photosBackupEnable => 'Foto\'s van dit apparaat back-uppen';

  @override
  String get photosBackupEnableHint =>
      'Nieuwe foto\'s en video\'s worden gekopieerd naar je eigen foto\'s op deze server.';

  @override
  String get photosBackupWifiOnly => 'Alleen via wifi';

  @override
  String get photosBackupCharging => 'Op de achtergrond alleen tijdens opladen';

  @override
  String get photosBackupAlbums => 'Albums om te back-uppen';

  @override
  String get photosBackupAllAlbums => 'Alle foto\'s';

  @override
  String get photosBackupNow => 'Nu back-uppen';

  @override
  String get photosBackupUpToDate => 'Alles is geback-upt';

  @override
  String photosBackupRunning(int done, int total) {
    return 'Back-uppen: $done van $total';
  }

  @override
  String get photosBackupChecking => 'Zoeken naar nieuwe foto\'s…';

  @override
  String get photosBackupWaitingWifi => 'Wacht op wifi';

  @override
  String photosBackupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto\'s wachten',
      one: '1 foto wacht',
    );
    return '$_temp0';
  }

  @override
  String photosBackupLastRun(String when) {
    return 'Laatste backup: $when';
  }

  @override
  String get photosBackupNever => 'Nog niet geback-upt';

  @override
  String photosBackupErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mislukt; worden de volgende keer opnieuw geprobeerd',
      one: '1 mislukt; wordt de volgende keer opnieuw geprobeerd',
    );
    return '$_temp0';
  }

  @override
  String get photosBackupPermission =>
      'Ister heeft toegang tot je foto\'s nodig om ze te back-uppen.';

  @override
  String get photosBackupGrant => 'Toegang geven';

  @override
  String get photosBackupIosNote =>
      'iOS bepaalt wanneer een backup op de achtergrond mag draaien, meestal terwijl de telefoon via wifi aan de lader ligt. Open de app om meteen te back-uppen.';

  @override
  String photosBackupOtherServer(String server) {
    return 'Dit apparaat back-upt naar $server. Zet het daar eerst uit.';
  }

  @override
  String get photosFreeUpSpace => 'Ruimte vrijmaken';

  @override
  String photosFreeUpSpaceBody(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count foto\'s ($size) staan veilig op de server en kunnen van dit apparaat worden verwijderd.',
      one:
          '1 foto ($size) staat veilig op de server en kan van dit apparaat worden verwijderd.',
    );
    return '$_temp0';
  }

  @override
  String get photosFreeUpSpaceNone =>
      'Niets om vrij te maken. Alleen foto\'s waarvan de server heeft bevestigd dat hij ze heeft, worden aangeboden.';

  @override
  String get photosFreeUpSpaceConfirm => 'Van apparaat verwijderen';

  @override
  String photosFreeUpSpaceDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto\'s van dit apparaat verwijderd',
      one: '1 foto van dit apparaat verwijderd',
    );
    return '$_temp0';
  }

  @override
  String get photosRootsTitle => 'Fotomappen';

  @override
  String get photosRootsIntro =>
      'Alleen de eigenaar ziet de foto\'s in een map. Geef elke map aan degene van wie hij is, of deel hem met iedereen.';

  @override
  String get photosRootUnassigned => 'Niemand';

  @override
  String get photosRootEveryone => 'Iedereen';

  @override
  String photosRootAlbum(String name) {
    return 'Album: $name';
  }

  @override
  String get photosRootLoose => 'Bestanden los in de library';

  @override
  String get photosRootsEmpty => 'Nog geen mappen. Scan eerst de fotolibrary.';

  @override
  String get photosOfflineSave => 'Offline bewaren';

  @override
  String photosOfflineSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto\'s offline bewaard',
      one: '1 foto offline bewaard',
    );
    return '$_temp0';
  }

  @override
  String get photosOfflineTitle => 'Offline foto\'s';

  @override
  String get photosActionFailed => 'Dat is niet gelukt. Probeer het opnieuw.';

  @override
  String get photosRecent => 'Recente foto\'s';

  @override
  String get photosRootsSubtitle => 'Van wie elke fotomap is';

  @override
  String get backgroundSettings => 'Achtergrond en opstarten';

  @override
  String get backgroundSettingsSubtitle =>
      'Houd deze computer beschikbaar als afspeelapparaat';

  @override
  String get backgroundIntro =>
      'Met Ister in de achtergrond blijft deze computer in de apparatenlijst staan, zodat je hier iets kunt starten vanaf je telefoon of een andere computer. Deze instellingen gelden alleen voor deze computer.';

  @override
  String get backgroundKeepRunning => 'In de achtergrond blijven draaien';

  @override
  String get backgroundKeepRunningDescription =>
      'Het venster sluiten verbergt Ister achter het systeemvakpictogram in plaats van af te sluiten';

  @override
  String get backgroundAutostart => 'Starten bij het opstarten van de computer';

  @override
  String get backgroundAutostartDescription =>
      'Start in de achtergrond, zonder een venster te openen';

  @override
  String get backgroundAutostartUnsupported =>
      'Niet beschikbaar op deze versie van het besturingssysteem';

  @override
  String get backgroundAutostartFailed =>
      'Het systeem stond niet toe dat Ister automatisch start.';

  @override
  String get backgroundNoTrayHint =>
      'Dit bureaublad toont geen systeemvakpictogrammen. Start Ister opnieuw vanuit het programmaoverzicht om het venster terug te halen.';

  @override
  String get backgroundQuit => 'Ister afsluiten';

  @override
  String get backgroundQuitDescription =>
      'Stopt het afspelen en sluit de app helemaal af';

  @override
  String get trayOpen => 'Ister openen';

  @override
  String get trayPlayPause => 'Afspelen / pauzeren';

  @override
  String get trayQuit => 'Afsluiten';
}
