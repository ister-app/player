// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get library => 'Library';

  @override
  String get settings => 'Settings';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String get preferredSpoken => 'Preferred spoken languages';

  @override
  String get preferredSubtitle => 'Preferred subtitle languages';

  @override
  String loadError(Object error) {
    return 'Failed to load preferences: $error';
  }

  @override
  String get selectLanguage => 'Select a Language';

  @override
  String error(Object error) {
    return 'Error: $error';
  }

  @override
  String get searchHint => 'Search for a language...';

  @override
  String get noLanguageFound => 'No Language Found!';

  @override
  String get addLanguage => 'Add language';

  @override
  String get languagePriorityHintSpoken =>
      'The first language in this list that has a matching track is used. When nothing matches, the file\'s default audio track plays.';

  @override
  String get languagePriorityHintSubtitle =>
      'The first language in this list that has a matching track is used. When nothing matches, subtitles stay off.';

  @override
  String get noSpokenPreference =>
      'No preference yet — the default audio track plays.';

  @override
  String get noSubtitlePreference => 'No preference yet — subtitles stay off.';

  @override
  String languageAppliesToServer(Object server) {
    return 'Saved on $server for your account, so the same preferences apply on every device.';
  }

  @override
  String languageRemoved(Object language) {
    return '$language removed';
  }

  @override
  String get undo => 'Undo';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get removeLanguage => 'Remove';

  @override
  String get showAllLanguages => 'Show all ISO 639-3 languages';

  @override
  String get suggestedLanguages => 'Suggested';

  @override
  String get allLanguages => 'All languages';

  @override
  String get languageSettingsSubtitle =>
      'Preferred languages for audio and subtitles';

  @override
  String get hideSubtitlesMatchingAudio =>
      'No subtitles in the spoken language';

  @override
  String get hideSubtitlesMatchingAudioDescription =>
      'When the subtitle language that would be chosen is the one you are already hearing, subtitles stay off. A language ranked above it is still used.';

  @override
  String get languageSaveFailed => 'Could not save your language preferences';

  @override
  String get refreshPage => 'Refresh page';

  @override
  String get management => 'Management';

  @override
  String get usersAndAccess => 'Users & access';

  @override
  String get libraryVisibility => 'Library visibility';

  @override
  String get visibleToEveryone => 'Visible to everyone';

  @override
  String get restrictedLibrarySubtitle => 'Restricted — only granted users';

  @override
  String get adminLabel => 'Admin';

  @override
  String get noUsersYet =>
      'No users yet — a user appears here after their first login.';

  @override
  String get adminRoleNote =>
      'Admins always see every library. The admin role itself is assigned in the identity provider (e.g. Keycloak).';

  @override
  String get changeNotSaved => 'Could not save the change';

  @override
  String taskStarted(String task) {
    return 'Started: $task';
  }

  @override
  String taskFailed(String task) {
    return 'Failed: $task';
  }

  @override
  String get goToShow => 'Go to show';

  @override
  String get goToArtist => 'Go to artist';

  @override
  String get goToAuthor => 'Go to author';

  @override
  String get listen => 'Listen';

  @override
  String get read => 'Read';

  @override
  String get readAloud => 'Read aloud';

  @override
  String get howDoYouWantToRead => 'How do you want to read this?';

  @override
  String get startReading => 'Start reading';

  @override
  String get continueReading => 'Continue reading';

  @override
  String get chapters => 'Chapters';

  @override
  String get chapter => 'Chapter';

  @override
  String get episodes => 'Episodes';

  @override
  String get addPodcast => 'Add podcast';

  @override
  String get addPodcastHint => 'Search, or paste a feed URL';

  @override
  String get subscribeFailed => 'Could not subscribe to this feed';

  @override
  String get unsubscribe => 'Unsubscribe';

  @override
  String get download => 'Download';

  @override
  String get watchNext => 'Continue watching';

  @override
  String season(int number) {
    return 'Season $number';
  }

  @override
  String episode(int number) {
    return 'Episode $number';
  }

  @override
  String episodePrefix(int number) {
    return 'E$number';
  }

  @override
  String combinedFileWith(String others) {
    return 'Combined file with $others';
  }

  @override
  String get serverUnreachable => 'Server unreachable';

  @override
  String get backToServerOverview => 'Back to server overview';

  @override
  String get close => 'Close';

  @override
  String get json => 'JSON';

  @override
  String get rawData => 'Raw data';

  @override
  String get nodes => 'Nodes';

  @override
  String get server => 'Server';

  @override
  String get serverSettingsSubtitle => 'Nodes, activity and queued work';

  @override
  String get languageSettings => 'Language settings';

  @override
  String loginButton(Object serverName) {
    return 'Sign in with $serverName';
  }

  @override
  String get playbackSettings => 'Playback settings';

  @override
  String get directPlay => 'Direct play';

  @override
  String get directPlayDescription =>
      'Stream the original file without transcoding';

  @override
  String get autoSkipIntro => 'Skip intros automatically';

  @override
  String get autoSkipIntroDescription =>
      'Jump past detected intros when you carry on with the next episode';

  @override
  String get skipIntro => 'Skip intro';

  @override
  String skipIntroCountdown(int seconds) {
    return 'Skip intro ($seconds)';
  }

  @override
  String get nextEpisode => 'Next episode';

  @override
  String get queueEndedTitle => 'Finished';

  @override
  String get watchAgain => 'Watch again';

  @override
  String get playAgain => 'Play again';

  @override
  String get backToShow => 'Back to the show';

  @override
  String get backToLibrary => 'Back to the library';

  @override
  String get youMightAlsoLike => 'You might also like';

  @override
  String moreFromArtist(String artist) {
    return 'More from $artist';
  }

  @override
  String get nextInSeries => 'Next in the series';

  @override
  String get nextUnplayedEpisode => 'Next unplayed episode';

  @override
  String get servers => 'Servers';

  @override
  String get noRecentItems => 'No recent items';

  @override
  String get noSeason => 'No season';

  @override
  String get noSeasonsFound => 'No seasons found';

  @override
  String get trackAuto => 'Auto';

  @override
  String get trackNone => 'None';

  @override
  String get noShowFound => 'No show found';

  @override
  String get deviceFlowInstructions =>
      'Go to the URL below on another device and enter the code:';

  @override
  String get transcode => 'Transcode';

  @override
  String get transcodeDescription =>
      'Re-encode the stream server-side (always on for web)';

  @override
  String get maxQuality => 'Maximum quality';

  @override
  String get maxQualityDescription =>
      'Highest quality the server prepares for you';

  @override
  String get qualityAuto => 'Automatic';

  @override
  String get play => 'Play';

  @override
  String get shuffle => 'Shuffle';

  @override
  String get songs => 'Songs';

  @override
  String get albums => 'Albums';

  @override
  String get books => 'Books';

  @override
  String get newestFirst => 'Newest first';

  @override
  String get oldestFirst => 'Oldest first';

  @override
  String get sortOrderFailed => 'Could not change the sort order';

  @override
  String get sortByName => 'Name';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get sortByReleaseYear => 'Release year';

  @override
  String get artists => 'Artists';

  @override
  String get switchLibrary => 'Switch library';

  @override
  String get description => 'Description';

  @override
  String get previousTracks => 'BACK TO';

  @override
  String get upNext => 'UP NEXT';

  @override
  String get noPreviousTracks => 'No previous tracks';

  @override
  String get noNextTracks => 'No upcoming tracks';

  @override
  String get cast => 'Cast';

  @override
  String get relatedShows => 'Related shows';

  @override
  String get rate => 'Rate';

  @override
  String ratingValue(int value) {
    return '$value/10';
  }

  @override
  String get ratingFailed => 'Could not save your rating';

  @override
  String get appearsIn => 'Appears in';

  @override
  String get appearsOn => 'Appears on';

  @override
  String get personNotFound => 'Person not found';

  @override
  String get readMore => 'Read more';

  @override
  String get mostPlayedTracks => 'Most played';

  @override
  String get recentlyPlayedTracks => 'Last played';

  @override
  String get highestRatedTracks => 'Highest rated';

  @override
  String get viewDiscover => 'Discover';

  @override
  String get goToAlbum => 'Go to album';

  @override
  String get browseKindAlbums => 'Albums';

  @override
  String get browseKindArtists => 'Artists';

  @override
  String get browseKindTracks => 'Tracks';

  @override
  String get browseKindShows => 'Shows';

  @override
  String get browseKindEpisodes => 'Episodes';

  @override
  String get viewAsGrid => 'Grid view';

  @override
  String get viewAsList => 'List view';

  @override
  String get sortByAirDate => 'Air date';

  @override
  String get viewBrowse => 'Browse';

  @override
  String get projectWebsite => 'Website';

  @override
  String get projectSourceCode => 'Source code on GitHub';

  @override
  String get showAll => 'Show all';

  @override
  String get allAlbums => 'All albums';

  @override
  String get allBooks => 'All books';

  @override
  String get allPodcasts => 'All podcasts';

  @override
  String get recentlyAdded => 'Recently added';

  @override
  String get recentlyPlayed => 'Last played';

  @override
  String get mostPlayed => 'Most played';

  @override
  String get highestRated => 'Highest rated';

  @override
  String get recentlyRead => 'Recently read';

  @override
  String playCountTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Played $count times',
      one: 'Played once',
    );
    return '$_temp0';
  }

  @override
  String get showMore => 'Show more';

  @override
  String get playedJustNow => 'Just now';

  @override
  String get playbackHistory => 'Playback history';

  @override
  String get markPlayedNow => 'Mark as played just now';

  @override
  String get playbackHistoryEmpty => 'Not played yet';

  @override
  String get playbackHistoryDeleteBookHint =>
      'Deleting removes your reading progress.';

  @override
  String get deleteHistoryEntry => 'Delete entry';

  @override
  String hoursAgoShort(int count) {
    return '$count hr ago';
  }

  @override
  String daysAgoShort(int count) {
    return '$count d ago';
  }

  @override
  String weeksAgoShort(int count) {
    return '$count wk ago';
  }

  @override
  String monthsAgoShort(int count) {
    return '$count mo ago';
  }

  @override
  String yearsAgoShort(int count) {
    return '$count yr ago';
  }

  @override
  String get showLess => 'Show less';

  @override
  String discHeader(int number) {
    return 'Disc $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs',
      one: '1 song',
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
      other: '$count episodes',
      one: '1 episode',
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
      other: '$count books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String movieCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movies',
      one: '1 movie',
    );
    return '$_temp0';
  }

  @override
  String showCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shows',
      one: '1 show',
    );
    return '$_temp0';
  }

  @override
  String get search => 'Search';

  @override
  String get noResults => 'No results';

  @override
  String get movie => 'Movie';

  @override
  String get show => 'Show';

  @override
  String get artist => 'Artist';

  @override
  String get typeEpisode => 'Episode';

  @override
  String get typePerson => 'Person';

  @override
  String get typeAlbum => 'Album';

  @override
  String get typeTrack => 'Track';

  @override
  String get searchInDescription => 'In description';

  @override
  String get searchAllLibraries => 'All libraries';

  @override
  String get addToQueue => 'Add to queue';

  @override
  String get removeFromQueue => 'Remove from queue';

  @override
  String get shufflePlay => 'Shuffle play';

  @override
  String get trackNotPlayable =>
      'This track can\'t be played yet — it hasn\'t been analysed';

  @override
  String skippedTrackNoFile(String title) {
    return 'Skipped ‘$title’ — not analysed yet';
  }

  @override
  String skippedTrackPlaybackFailed(String title) {
    return 'Skipped ‘$title’ — could not be played';
  }

  @override
  String get nowPlaying => 'Now playing';

  @override
  String get noActiveSessions => 'No active playback sessions';

  @override
  String queueDepth(int depth) {
    return 'Depth $depth';
  }

  @override
  String consumers(int count) {
    return '$count consumers';
  }

  @override
  String get recentFailures => 'Recent failures';

  @override
  String get noRecentFailures => 'No recent failures';

  @override
  String processedCount(int count) {
    return '$count processed';
  }

  @override
  String failedCount(int count) {
    return '$count failed';
  }

  @override
  String get idle => 'Idle';

  @override
  String get busyNow => 'Working on now';

  @override
  String get queuedWork => 'Queued work';

  @override
  String get allQueuesEmpty => 'All queues are empty';

  @override
  String get queueDetails => 'Queue details';

  @override
  String get serverIdle => 'The server is idle';

  @override
  String get serverIdleSubtitle =>
      'Nothing is being processed and no work is queued.';

  @override
  String lastSeenAgo(String time) {
    return 'Last seen $time';
  }

  @override
  String get backgroundTag => 'background';

  @override
  String get transcodesTag => 'Transcoding';

  @override
  String get activityKindAnalyzeFile => 'Analyzing media file';

  @override
  String get activityKindScan => 'Scanning for new files';

  @override
  String get activityKindAnalyzeLibrary => 'Refreshing metadata';

  @override
  String get activityKindMetadata => 'Fetching metadata';

  @override
  String get activityKindImportFiles => 'Importing files';

  @override
  String get activityKindArtwork => 'Processing artwork';

  @override
  String get activityKindTranscode => 'Transcoding';

  @override
  String get activityKindPodcast => 'Updating podcasts';

  @override
  String get activityKindContinueWatching => 'Updating continue watching';

  @override
  String get activityKindSegments => 'Detecting intros and outros';

  @override
  String get activityKindSearchIndex => 'Updating search index';

  @override
  String get activityKindOther => 'Working';

  @override
  String activityQueuedAnalyzeFile(int count) {
    return '$count files to analyze';
  }

  @override
  String activityQueuedScan(int count) {
    return '$count scan jobs waiting';
  }

  @override
  String activityQueuedMetadata(int count) {
    return '$count items awaiting metadata';
  }

  @override
  String activityQueuedArtwork(int count) {
    return '$count images to process';
  }

  @override
  String activityQueuedTranscode(int count) {
    return '$count transcode jobs waiting';
  }

  @override
  String activityQueuedSegments(int count) {
    return '$count seasons to check for intros';
  }

  @override
  String activityQueuedGeneric(int count, String label) {
    return '$count waiting — $label';
  }

  @override
  String get activityStepProbe => 'Reading streams';

  @override
  String get activityStepCrop => 'Detecting black bars';

  @override
  String get activityStepSubtitles => 'Extracting subtitles';

  @override
  String get activityStepBoundaries => 'Finding episode boundaries';

  @override
  String get activityStepStill => 'Creating background still';

  @override
  String get activityStepFingerprint => 'Fingerprinting audio';

  @override
  String get activityStepMatch => 'Matching intros and outros';

  @override
  String get activityStepTranscode => 'Transcoding';

  @override
  String relativeSecondsAgo(int count) {
    return '${count}s ago';
  }

  @override
  String relativeMinutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String relativeHoursAgo(int count) {
    return '$count hr ago';
  }

  @override
  String relativeDaysAgo(int count) {
    return '$count days ago';
  }

  @override
  String get statePlaying => 'Playing';

  @override
  String get statePaused => 'Paused';

  @override
  String get activityPlayingChip => 'Playing';

  @override
  String get activityReadingChip => 'Reading';

  @override
  String get liveUpdatesUnavailable =>
      'Live updates interrupted — reconnecting';

  @override
  String get sessionEnded => 'Session ended';

  @override
  String get addToSession => 'Add to session';

  @override
  String get chooseSession => 'Choose a session';

  @override
  String get playNext => 'Play next';

  @override
  String get addToEndOfQueue => 'Add to end of queue';

  @override
  String get addedToSession => 'Added to session';

  @override
  String get addToSessionFailed => 'Adding to session failed';

  @override
  String get remotePlay => 'Resumed via remote control';

  @override
  String get remotePause => 'Paused via remote control';

  @override
  String get remoteNext => 'Next via remote control';

  @override
  String get remotePrevious => 'Previous via remote control';

  @override
  String get remoteSeek => 'Position changed via remote control';

  @override
  String get remoteSkipToItem => 'Queue item selected via remote control';

  @override
  String get remoteQueueChanged => 'Queue updated via remote control';

  @override
  String get remoteStop => 'Playback stopped via remote control';

  @override
  String get stopPlayback => 'Stop playback';

  @override
  String get repeat => 'Repeat';

  @override
  String get clearSearch => 'Clear';

  @override
  String get removeCondition => 'Remove condition';

  @override
  String get decrease => 'Decrease';

  @override
  String get increase => 'Increase';

  @override
  String get changeFolder => 'Change folder';

  @override
  String get moreOptions => 'More options';

  @override
  String get showQueue => 'Show queue';

  @override
  String get tableOfContents => 'Contents';

  @override
  String get readerSettings => 'Reading settings';

  @override
  String get fontSize => 'Font size';

  @override
  String get readerTheme => 'Theme';

  @override
  String get readerThemeLight => 'Light';

  @override
  String get readerThemeSepia => 'Sepia';

  @override
  String get readerThemeDark => 'Dark';

  @override
  String get lineHeight => 'Line spacing';

  @override
  String get pageMargins => 'Margins';

  @override
  String get readerFont => 'Font';

  @override
  String get readerFontStandard => 'Book default';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get enterFullscreen => 'Fullscreen';

  @override
  String get exitFullscreen => 'Exit fullscreen';

  @override
  String get couldNotLoadBook => 'Could not load the book';

  @override
  String get noReadAloudForChapter => 'This chapter has no read-aloud audio';

  @override
  String get bookMayNotDisplayCorrectly =>
      'This book has a fixed layout and may not display correctly';

  @override
  String get previousChapter => 'Previous chapter';

  @override
  String get nextChapter => 'Next chapter';

  @override
  String get couldNotLoadComic => 'Could not load the comic';

  @override
  String pageOfPages(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get readingDirectionRtl => 'Read right-to-left (manga)';

  @override
  String pageRangeOfPages(int from, int to, int total) {
    return 'Page $from-$to of $total';
  }

  @override
  String get goToSeries => 'Go to series';

  @override
  String get volumes => 'Volumes';

  @override
  String get fitWidth => 'Fit width';

  @override
  String get fitPage => 'Fit page';

  @override
  String get pageOverview => 'Pages';

  @override
  String get spreadModeAuto => 'Pages per view: automatic';

  @override
  String get spreadModeSingle => 'Pages per view: single';

  @override
  String get spreadModeDouble => 'Pages per view: double';

  @override
  String get nextVolume => 'Next volume';

  @override
  String get readingDirection => 'Reading direction';

  @override
  String readingDirectionDefault(String direction) {
    return 'Default ($direction)';
  }

  @override
  String get readingDirectionLtr => 'Left-to-right';

  @override
  String get readingDirectionRtlShort => 'Right-to-left';

  @override
  String get couldNotSaveReadingDirection =>
      'Could not save the reading direction';

  @override
  String sourceAttribution(String sources) {
    return 'Source: $sources';
  }

  @override
  String get aboutAttributions => 'About & data sources';

  @override
  String get attributionsIntro =>
      'Metadata and artwork on this server are provided by the following external sources:';

  @override
  String attributionLicense(String license) {
    return 'License: $license';
  }

  @override
  String get attributionsUnavailable =>
      'The server does not report its data sources yet.';

  @override
  String get openSourceLicenses => 'Open-source licenses';

  @override
  String get sharingSettings => 'Sharing & privacy';

  @override
  String get sharingSettingsSubtitle => 'Who can see and control what you play';

  @override
  String get nowPlayingVisibility => 'Now playing';

  @override
  String get nowPlayingVisibilityDescription =>
      'Who can see what you are currently playing';

  @override
  String get remoteControlSharing => 'Remote control';

  @override
  String get remoteControlSharingDescription =>
      'Who can control your playback from their device';

  @override
  String get sharingScopeEveryone => 'Everyone';

  @override
  String get sharingScopePrivate => 'Only me';

  @override
  String get sharingScopeAllowlist => 'Specific people';

  @override
  String get sharingScopeSameAsNowPlaying => 'Same as now playing';

  @override
  String get sharingChoosePeople => 'Choose people';

  @override
  String get sharingNoOtherUsers =>
      'There are no other users to share with yet.';

  @override
  String get sharingCouldNotLoad => 'Could not load sharing settings.';

  @override
  String get sharingCouldNotSave => 'Could not save sharing settings';

  @override
  String get sessionSharingTitle => 'Who can control this session';

  @override
  String get sessionSharingUseDefault => 'Use my default';

  @override
  String get shareThisSession => 'Share this session';

  @override
  String get sleepTimer => 'Sleep timer';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String sleepTimerRemaining(String time) {
    return '$time remaining';
  }

  @override
  String get sleepTimerCancel => 'Cancel timer';

  @override
  String get sleepTimerExtend => '+15 min';

  @override
  String get sleepTimerCustom => 'Custom…';

  @override
  String get sleepTimerCustomDuration => 'Custom duration';

  @override
  String get sleepTimerMinutesLabel => 'Minutes';

  @override
  String get sleepTimerAuto => 'Automatic sleep timer';

  @override
  String get sleepTimerAutoDescription =>
      'Start the sleep timer automatically when playback begins between these times';

  @override
  String get sleepTimerFrom => 'From';

  @override
  String get sleepTimerUntil => 'Until';

  @override
  String get sleepTimerDefault => 'Default timer';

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
  String get sleepTimerDeviceOnly => 'Applies to this device only';

  @override
  String get tvModeTitle => 'TV / controller mode';

  @override
  String get tvModeSubtitle =>
      'Navigate with a remote or game controller; detected automatically on SteamOS';

  @override
  String get tvModeRestartNote => 'Takes full effect after restarting the app';

  @override
  String sleepTimerStartedMessage(int minutes) {
    return 'Sleep timer started: playback pauses in $minutes min';
  }

  @override
  String get sleepTimerExpiredMessage => 'Sleep timer ended: playback paused';

  @override
  String get sleepTimerAfterDuration => 'After a while';

  @override
  String get sleepTimerAfterItems => 'After a number of items';

  @override
  String sleepTimerItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: 'This item',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerItemsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items left',
      one: '1 item left',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerItemsShort(int count) {
    return '$count×';
  }

  @override
  String get sleepTimerItemsCount => 'Number of items';

  @override
  String sleepTimerItemsStartedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sleep timer started: playback pauses after $count items',
      one: 'Sleep timer started: playback pauses after this item',
    );
    return '$_temp0';
  }

  @override
  String get customFilter => 'Custom filter';

  @override
  String get filterMatchAll => 'Match all of the following';

  @override
  String get filterMatchAny => 'Match any of the following';

  @override
  String get filterAddCondition => 'Add condition';

  @override
  String get filterAddSubgroup => 'Add subgroup';

  @override
  String get filterClear => 'Clear filter';

  @override
  String get filterApply => 'Apply';

  @override
  String get filterSaveAsView => 'Save as view';

  @override
  String get filterLimitTo => 'Limit to';

  @override
  String filterActiveChip(int count) {
    return 'Filter ($count)';
  }

  @override
  String get filterViewNameLabel => 'Name';

  @override
  String get filterSavedViews => 'Views';

  @override
  String get filterDeleteView => 'Delete view';

  @override
  String get filterValueHint => 'Value';

  @override
  String get filterDateHint => 'YYYY-MM-DD';

  @override
  String get filterValueTrue => 'Yes';

  @override
  String get filterValueFalse => 'No';

  @override
  String get filterPlayResults => 'Play results';

  @override
  String get filterViewSaveFailed => 'Saving the view failed';

  @override
  String get filterSaveAsPlaylist => 'Save as playlist';

  @override
  String filterPlaylistCreated(String name) {
    return 'Playlist \"$name\" created';
  }

  @override
  String get filterPlaylistOpen => 'Open';

  @override
  String get filterPlaylistSaveFailed => 'Creating the playlist failed';

  @override
  String get filterFieldTitle => 'Title';

  @override
  String get filterFieldArtistName => 'Artist';

  @override
  String get filterFieldAlbumName => 'Album';

  @override
  String get filterFieldReleaseYear => 'Year';

  @override
  String get filterFieldBirthYear => 'Birth year';

  @override
  String get filterFieldGenre => 'Genre';

  @override
  String get filterFieldRating => 'Rating';

  @override
  String get filterFieldPlayCount => 'Play count';

  @override
  String get filterFieldLastPlayedAt => 'Last played';

  @override
  String get filterFieldDuration => 'Duration (minutes)';

  @override
  String get filterFieldWatched => 'Watched';

  @override
  String get filterFieldDateAdded => 'Date added';

  @override
  String get filterOpContains => 'contains';

  @override
  String get filterOpNotContains => 'does not contain';

  @override
  String get filterOpEquals => 'is';

  @override
  String get filterOpNotEquals => 'is not';

  @override
  String get filterOpLessThan => 'less than';

  @override
  String get filterOpGreaterThan => 'greater than';

  @override
  String get filterOpBefore => 'before';

  @override
  String get filterOpAfter => 'after';

  @override
  String get filterOpInLastDays => 'in the last (days)';

  @override
  String get filterOpIsSet => 'is set';

  @override
  String get filterOpIsNotSet => 'is not set';

  @override
  String get followListenAlong => 'Listen along';

  @override
  String get listenTogetherTitle => 'Listen together';

  @override
  String get watchTogetherTitle => 'Watch together';

  @override
  String get followWatchAlong => 'Watch along';

  @override
  String get watchingBadge => 'Watching along';

  @override
  String get stopWatchingAlong => 'Stop watching along';

  @override
  String get followingBadge => 'Listening along';

  @override
  String get followControlDenied => 'You can\'t control this session';

  @override
  String get followQueueUnavailable =>
      'Can\'t listen along — this session is no longer available';

  @override
  String get followNoLibraryAccess =>
      'Can\'t listen along — you don\'t have access to this queue\'s library';

  @override
  String followTrackNotAvailable(String title) {
    return '\'$title\' isn\'t available for you — waiting for the next track';
  }

  @override
  String get followLeaderStopped =>
      'Listening along ended — the session stopped';

  @override
  String followersListening(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices listening along',
      one: '1 device listening along',
    );
    return '$_temp0';
  }

  @override
  String get followersNone => 'Nobody is listening along right now';

  @override
  String get followersCouldNotLoad => 'Could not load the listeners';

  @override
  String get followerUnknownUser => 'Unknown user';

  @override
  String get followerUnknownDevice => 'Unknown device';

  @override
  String get followerRemove => 'Remove';

  @override
  String get followerRemoveUser => 'Remove all their devices';

  @override
  String followerRemoveConfirm(String name) {
    return 'Stop $name from listening along?';
  }

  @override
  String followerRemoved(String name) {
    return '$name is no longer listening along';
  }

  @override
  String get followerRemoveFailed => 'Could not remove that listener';

  @override
  String get followerRemovedByOwner =>
      'The session owner ended your listening along';

  @override
  String get stopListeningAlong => 'Stop listening along';

  @override
  String get tightSyncToggle => 'In sync in the same room';

  @override
  String outputLatencySlider(int ms) {
    return 'Audio delay of this device: $ms ms';
  }

  @override
  String get playlists => 'Playlists';

  @override
  String get newPlaylist => 'New playlist';

  @override
  String get editPlaylist => 'Edit playlist';

  @override
  String get deletePlaylist => 'Delete playlist';

  @override
  String deletePlaylistConfirm(String name) {
    return 'Delete playlist \'$name\'? Anything currently playing keeps playing.';
  }

  @override
  String get playlistName => 'Name';

  @override
  String get smartPlaylist => 'Smart playlist';

  @override
  String get smartPlaylistDescription =>
      'The contents follow a filter you define';

  @override
  String get manualPlaylist => 'Playlist';

  @override
  String get manualPlaylistDescription => 'You pick the items yourself';

  @override
  String get addToPlaylist => 'Add to playlist';

  @override
  String get addedToPlaylist => 'Added to playlist';

  @override
  String get addToPlaylistFailed => 'Could not add to the playlist';

  @override
  String get noPlaylistsYet => 'No playlists yet';

  @override
  String get playlistEmpty =>
      'This playlist is empty. Add items from their context menu.';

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
  String get removeFromPlaylist => 'Remove from playlist';

  @override
  String get editFilter => 'Edit filter';

  @override
  String get devicesTitle => 'Devices';

  @override
  String get devicesSubtitle =>
      'Your devices, play on or hand off to another device';

  @override
  String get deviceThisDevice => 'This device';

  @override
  String get deviceOnlineNow => 'Online';

  @override
  String get deviceLastSeenUnknown => 'Last online: unknown';

  @override
  String deviceLastSeenMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return 'Last online $_temp0 ago';
  }

  @override
  String deviceLastSeenHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return 'Last online $_temp0 ago';
  }

  @override
  String deviceLastSeenDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return 'Last online $_temp0 ago';
  }

  @override
  String deviceNowPlaying(String title) {
    return 'Now playing: $title';
  }

  @override
  String get deviceRename => 'Rename';

  @override
  String get deviceRemove => 'Remove';

  @override
  String deviceRemoveConfirm(String name) {
    return 'Remove device \'$name\'?';
  }

  @override
  String deviceRemoveThisDeviceConfirm(String name) {
    return 'Remove this device (\'$name\')? It re-registers itself the next time the app starts.';
  }

  @override
  String get deviceCouldNotLoad =>
      'Could not load devices. The server may not support them yet.';

  @override
  String get deviceCouldNotSave => 'Could not save the change.';

  @override
  String get deviceNoDevices => 'No devices registered yet.';

  @override
  String get devicePlayOn => 'Play on device…';

  @override
  String get deviceMoveQueue => 'Move playback to device…';

  @override
  String get deviceListenAlongOn => 'Listen along on device…';

  @override
  String get devicePickerNoDevicesOnline =>
      'None of your other devices are online.';

  @override
  String deviceCommandSent(String name) {
    return 'Sent to $name';
  }

  @override
  String get deviceCommandFailed =>
      'The device did not accept the command. It may have just gone offline.';

  @override
  String get devicePullQueueHere => 'Play on this device';

  @override
  String get devicePullRequested => 'Moving playback to this device…';

  @override
  String get playbackStartFailed =>
      'Playback could not be started. Check the connection and try again.';

  @override
  String get mediaNotReady =>
      'This item cannot be played yet — the media file is still being processed.';

  @override
  String get pause => 'Pause';

  @override
  String get skipNext => 'Next';

  @override
  String get skipPrevious => 'Previous';

  @override
  String get audioAndSubtitles => 'Audio & subtitles';

  @override
  String get audioTrackLabel => 'Audio';

  @override
  String get subtitlesTrackLabel => 'Subtitles';

  @override
  String get mute => 'Mute';

  @override
  String get unmute => 'Unmute';

  @override
  String get subtitlesUnsupportedImageBased =>
      'Subtitles not supported (image-based)';

  @override
  String get subtitlesBitmapLoadFailed => 'Could not load these subtitles';

  @override
  String get zoomToFill => 'Fill screen';

  @override
  String get zoomToFit => 'Fit to screen';

  @override
  String get fetchToServerStarted =>
      'Download started — the episode appears shortly';

  @override
  String get fetchToServerFailed => 'Download request failed';

  @override
  String get fetchToServer => 'Fetch to server';

  @override
  String get downloads => 'Downloads';

  @override
  String get downloadsSubtitle => 'Media stored on this device';

  @override
  String get downloadSettings => 'Download settings';

  @override
  String get downloadAlbum => 'Download album';

  @override
  String get downloadAudiobook => 'Download audiobook';

  @override
  String get downloadNextUnwatched => 'Download next unwatched…';

  @override
  String get downloadNextUnlistened => 'Download next unlistened…';

  @override
  String get downloadNextDialogTitle => 'Download the next episodes';

  @override
  String get downloadNextDialogHint => 'Number of episodes';

  @override
  String downloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items queued for download',
      one: '1 item queued for download',
    );
    return '$_temp0';
  }

  @override
  String get downloadNothingToDownload => 'Nothing to download';

  @override
  String get cancelDownload => 'Cancel download';

  @override
  String get removeDownload => 'Remove download';

  @override
  String get retryDownload => 'Retry download';

  @override
  String downloadFailedLocal(String error) {
    return 'Download failed: $error';
  }

  @override
  String get downloadNoSpace => 'Not enough storage space';

  @override
  String get downloadStatusQueued => 'Queued';

  @override
  String get downloadStatusDownloading => 'Downloading';

  @override
  String get pauseAllDownloads => 'Pause downloads';

  @override
  String get resumeAllDownloads => 'Resume downloads';

  @override
  String get clearAllDownloads => 'Remove all downloads';

  @override
  String get clearAllDownloadsConfirm =>
      'Remove every download on this device for this server?';

  @override
  String storageUsed(String size) {
    return '$size used';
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
  String get noDownloadsYet => 'No downloads yet';

  @override
  String get noDownloadsHint =>
      'Use \"Download\" in the menu of a movie, episode, track, album, podcast episode or audiobook.';

  @override
  String get videoDownloadQuality => 'Video download quality';

  @override
  String get videoDownloadQualityDescription =>
      'Original copies the file as is; 720p/480p make the server re-encode it first (slower, smaller)';

  @override
  String get audioDownloadQuality => 'Audio download quality';

  @override
  String get qualityOriginal => 'Original';

  @override
  String get qualityCompact => 'Compact (192 kbit/s)';

  @override
  String get downloadSubtitles => 'Download subtitles';

  @override
  String get downloadNetworkPolicy => 'Download over';

  @override
  String get downloadNetworkPolicySubtitle =>
      'Applies to this device, for every server';

  @override
  String get downloadNetworkPolicyAny => 'Any connection';

  @override
  String get downloadNetworkPolicyAutomatic =>
      'Automatic downloads only without a data cap';

  @override
  String get downloadNetworkPolicyAll => 'Only connections without a data cap';

  @override
  String get downloadsWaitingForNetwork =>
      'Waiting for a connection without a data cap';

  @override
  String get downloadsKeepAppOpen => 'Keep Ister open while downloading';

  @override
  String get downloadsKeepAppOpenHint =>
      'iOS stops downloads when the app is closed. The screen is kept on while they run.';

  @override
  String get concurrentDownloads => 'Simultaneous downloads';

  @override
  String get defaultNextCount => 'Default for \"download next episodes\"';

  @override
  String get autoNextTitle => 'Keep the next episodes downloaded';

  @override
  String get autoNextDescription =>
      'Once you have watched an episode its download is removed and the next unwatched one is fetched, so you always have a few ready to go.';

  @override
  String get autoNextOff => 'Off';

  @override
  String get autoNextDisabled => 'Automatic downloading turned off';

  @override
  String autoNextEnabled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The next $count episodes are downloaded automatically',
      one: 'The next episode is downloaded automatically',
    );
    return '$_temp0';
  }

  @override
  String get autoNextFailed =>
      'Could not reach the server; this show is topped up later';

  @override
  String autoNextFollowing(int count) {
    return 'Automatic · $count ahead';
  }

  @override
  String get openDownloads => 'Open downloads';

  @override
  String get playOffline => 'Play';

  @override
  String get cancel => 'Cancel';

  @override
  String get syncOfflineProgress => 'Sync offline progress';

  @override
  String offlineProgressSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plays synced',
      one: '1 play synced',
      zero: 'Nothing to sync',
    );
    return '$_temp0';
  }

  @override
  String get musicCache => 'Music cache';

  @override
  String get musicCacheEnabled => 'Keep recently played music on this device';

  @override
  String get musicCacheDescription =>
      'The most recently played tracks are downloaded automatically and the oldest removed when a limit is reached. Manual downloads are never removed.';

  @override
  String get musicCacheMaxTracks => 'Maximum number of tracks';

  @override
  String get musicCacheMaxSize => 'Maximum size';

  @override
  String get musicCacheQuality => 'Cache quality';

  @override
  String get fillCacheNow => 'Fill cache now';

  @override
  String get clearMusicCache => 'Remove cached music';

  @override
  String get musicCacheDisableKeep => 'Keep files';

  @override
  String get musicCacheDisableRemove => 'Remove files';

  @override
  String get musicCacheDisableTitle => 'Keep the cached music?';

  @override
  String get musicCacheDisableBody =>
      'The cache will no longer be filled. The tracks already on this device can stay or be removed now.';

  @override
  String get downloadNotificationTitle => 'Downloading';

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
  String get downloadEpub => 'Download book (EPUB)';

  @override
  String get downloadComic => 'Download comic';

  @override
  String get readAloudEdition => 'read-aloud edition';

  @override
  String musicCacheFillQueued(int queued, int evicted) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued tracks queued for download',
      one: '1 track queued for download',
      zero: 'Nothing new to download',
    );
    String _temp1 = intl.Intl.pluralLogic(
      evicted,
      locale: localeName,
      other: ', $evicted removed',
      one: ', 1 removed',
      zero: '',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get musicCacheNoHistory =>
      'No play history yet — the cache fills with tracks you play for at least 30 seconds';

  @override
  String get musicCacheUpToDate => 'The music cache is up to date';

  @override
  String get musicCacheFillBusy => 'The cache is already being updated';

  @override
  String get downloadRetryLater => 'Network problem — retrying automatically';

  @override
  String downloadResumeAt(String position) {
    return 'resume at $position';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'Season $season · Episode $episode';
  }

  @override
  String get welcomeTitle => 'Welcome to Ister';

  @override
  String get welcomeBody =>
      'Add your self-hosted Ister media server to start watching, listening and reading.';

  @override
  String get addServerTitle => 'Add a server';

  @override
  String get serverAddressLabel => 'Server address';

  @override
  String get serverAddressExamples =>
      'For example media.example.com or 192.168.1.10:8080/api';

  @override
  String get serverAddressInvalid => 'Enter a server address without spaces';

  @override
  String get connect => 'Connect';

  @override
  String connecting(Object server) {
    return 'Connecting to $server…';
  }

  @override
  String get serverFound => 'Server found';

  @override
  String get addAndSignIn => 'Add and sign in';

  @override
  String get notAnIsterServer =>
      'No Ister server was found at this address. Check the address — it is usually the one you use in the browser.';

  @override
  String serverUnreachableHint(Object server) {
    return '$server could not be reached. Check the address and your network connection.';
  }

  @override
  String get serverAlreadyAdded => 'This server is already in your list.';

  @override
  String get open => 'Open';

  @override
  String get retry => 'Try again';

  @override
  String get removeServer => 'Remove';

  @override
  String removeServerTitle(Object server) {
    return 'Remove $server?';
  }

  @override
  String get removeServerBody =>
      'The server is removed from this device together with your sign-in. Your data on the server is untouched.';

  @override
  String get statusConnected => 'Connected';

  @override
  String get statusUnreachable => 'Unreachable';

  @override
  String get statusOfflineAvailable => 'Available offline';

  @override
  String get chooseAnotherServer => 'Choose another server';

  @override
  String get loginExplanation =>
      'You will be taken to this server\'s sign-in page and returned to the app automatically.';

  @override
  String get waitingForLogin => 'Waiting for sign-in…';

  @override
  String get addServerMenu => 'Add a server…';

  @override
  String get serverUnreachableBody =>
      'The app could not reach this server. Check your network connection, or open what you downloaded earlier.';

  @override
  String get noAccessTitle => 'No access on this server';

  @override
  String noAccessDescription(Object server) {
    return 'Your account is signed in, but it has no access to $server. Ask the administrator for the \'user\' role, then sign in again.';
  }

  @override
  String get loginAgain => 'Sign out and sign in again';

  @override
  String connectingTo(Object server) {
    return 'Connecting to $server…';
  }

  @override
  String get saveErrorLog => 'Save error log';

  @override
  String get saveErrorLogSubtitle =>
      'Save the app log to a file for troubleshooting';

  @override
  String get errorLogSaved => 'Log saved';

  @override
  String errorLogSaveFailed(Object error) {
    return 'Could not save the log: $error';
  }

  @override
  String get errorLogEmpty => 'There is no log to save yet';

  @override
  String get settingsSectionPlayback => 'Playback';

  @override
  String get settingsSectionThisDevice => 'This device';

  @override
  String get settingsSectionSharing => 'Sharing & devices';

  @override
  String get settingsSectionServer => 'Server';

  @override
  String get settingsSectionApp => 'App';

  @override
  String get serverStatusAndMaintenance => 'Status & maintenance';

  @override
  String get playbackSettingsSubtitle => 'Direct play, transcoding and quality';

  @override
  String get nowPlayingSubtitle => 'What is playing on this server right now';

  @override
  String get usersAndAccessSubtitle =>
      'Who may sign in and what they can reach';

  @override
  String get libraryVisibilitySubtitle => 'Which libraries everyone can see';

  @override
  String get aboutAttributionsSubtitle =>
      'Data sources, licenses and app version';

  @override
  String get playbackSectionStreaming => 'Streaming';

  @override
  String get playbackSectionDuringPlayback => 'During playback';

  @override
  String get downloadSettingsSection => 'Downloads';

  @override
  String get playbackIntro =>
      'These preferences are stored on the server for your account, so they apply on every device you sign in on.';

  @override
  String get playbackHintStreaming => 'How the server delivers media to you.';

  @override
  String get playbackHintDuringPlayback =>
      'What the player does on its own while something is playing.';

  @override
  String get playbackSectionSound => 'Sound';

  @override
  String get playbackHintSound =>
      'For this computer only, whichever server you play from.';

  @override
  String get audioPassthrough => 'Pass surround sound through';

  @override
  String get audioPassthroughDescription =>
      'Hand Dolby and DTS sound to a receiver or soundbar as it is in the file, with Dolby Atmos and DTS:X. Enable the formats your receiver decodes for the output in your system\'s sound settings; the receiver then sets the volume.';

  @override
  String get volumeSetByReceiver =>
      'Your receiver sets the volume while surround sound is passed through';

  @override
  String get sleepTimerIntro =>
      'The sleep timer stops playback after a while or after a number of items. It is stored on this device only.';

  @override
  String get downloadSettingsIntro =>
      'Downloads and the music cache live on this device. They are not shared with the other devices you sign in on.';

  @override
  String get downloadsIntro =>
      'Everything here plays without a connection to the server.';

  @override
  String get sharingIntro =>
      'Decide who may see what you are playing and who may take the controls. Applies to your account on this server.';

  @override
  String get devicesIntro =>
      'Every device you sign in on registers itself here. From this list you can start playback on another device or hand the current session over to it.';

  @override
  String get nowPlayingIntro =>
      'Everything playing on this server right now — yours, and other people\'s where they allow it.';

  @override
  String get serverStatusIntro =>
      'How your server is doing: the nodes it runs on, what they are working on and what is still queued.';

  @override
  String get userAccessIntro =>
      'Choose which libraries this user can reach. A library that is visible to everyone is always on; restrict it first to grant it per user.';

  @override
  String get aboutSectionSources => 'Data sources';

  @override
  String get aboutSectionProject => 'The app';

  @override
  String get audioDiagnostics => 'Audio diagnostics';

  @override
  String get audioDiagnosticsSubtitle => 'Lock screen and CarPlay status';

  @override
  String get audioDiagnosticsHint =>
      'Start playback first, then open this to see the live audio session state.';

  @override
  String get noLibrariesYet =>
      'No libraries yet — add one on the server first.';

  @override
  String get couldNotLoad => 'Could not load this page';

  @override
  String get errorDetails => 'Technical details';

  @override
  String get sharingVisibleTo => 'Visible to';

  @override
  String get sharingControlledBy => 'Can be controlled by';

  @override
  String get trailer => 'Trailer';

  @override
  String partOfCollection(String collection) {
    return 'Part of $collection';
  }

  @override
  String get trailerOpenFailed => 'Could not open the trailer';

  @override
  String runtimeHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String runtimeMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get managementHint =>
      'Maintenance actions for this server. They run in the background; progress shows above.';

  @override
  String get scanLibraries => 'Scan for new files';

  @override
  String get scanLibrariesSubtitle =>
      'Looks for newly added files in all libraries. Quick and safe.';

  @override
  String get fetchMissingMetadata => 'Fetch missing metadata';

  @override
  String get fetchMissingMetadataSubtitle =>
      'Downloads metadata and artwork only where they are missing. Safe to run anytime.';

  @override
  String get rebuildLibraryMetadata => 'Rebuild library metadata';

  @override
  String get rebuildLibraryMetadataSubtitle =>
      'Deletes and re-downloads all metadata and artwork for one library. Heavy; can take a long time.';

  @override
  String get rebuildLibraryConfirmTitle => 'Rebuild metadata?';

  @override
  String rebuildLibraryConfirmBody(String library) {
    return 'This deletes all stored metadata and artwork for \"$library\" and downloads everything again from the metadata services. This can take a long time.';
  }

  @override
  String get rebuildSearchIndex => 'Rebuild search index';

  @override
  String get rebuildSearchIndexSubtitle =>
      'Recreates the search index from the database. Search stays available while it runs.';

  @override
  String get refreshMetadataItem => 'Refresh metadata';

  @override
  String get activityKindSubtitles => 'Extracting subtitles';

  @override
  String activityQueuedSubtitles(int count) {
    return '$count subtitle streams to extract';
  }

  @override
  String get activityStepUpload => 'Uploading result to the owning node';

  @override
  String activityOnNode(String node) {
    return 'on $node';
  }

  @override
  String get nodeDetailsHint => 'Tap a node for its disks and details.';

  @override
  String get nodeStatus => 'Status';

  @override
  String get nodeOnline => 'Online';

  @override
  String get nodeOffline => 'Not heard from';

  @override
  String nodeUpFor(String duration) {
    return 'Up for $duration';
  }

  @override
  String get nodeHost => 'Host';

  @override
  String get nodeAddress => 'Address';

  @override
  String get nodeVersion => 'Version';

  @override
  String get nodeJava => 'Java';

  @override
  String nodeCpus(int count) {
    return '$count CPUs';
  }

  @override
  String get nodeHeapLimit => 'Heap limit';

  @override
  String get nodeDisks => 'Disks';

  @override
  String get nodeCacheDisk => 'Cache';

  @override
  String get nodeNotMounted => 'Not mounted';

  @override
  String nodeFreeOf(String free, String total) {
    return '$free free of $total';
  }

  @override
  String get nodeHelperDisks => 'Helps other nodes with';

  @override
  String get nodeOffloadJobs => 'Hands off to helpers';

  @override
  String get nodeNoDisks => 'This node reports no disks.';

  @override
  String get nodeIdle => 'Nothing is running on this node.';

  @override
  String get nodeInfoUnavailable =>
      'This node runs an older server version and does not report its details yet.';

  @override
  String get nodeNoActivityYet => 'No activity received from this node yet.';

  @override
  String get videoLoadPreparing => 'Preparing playback…';

  @override
  String get videoLoadConnecting => 'Connecting to the server…';

  @override
  String get videoLoadBuffering => 'Loading video…';

  @override
  String get videoLoadSlow =>
      'This is taking longer than usual. The server may still be preparing the video — hang on.';

  @override
  String get videoLoadFailedTitle => 'This video could not be played';

  @override
  String get videoLoadFailedBody =>
      'The server did not deliver the video. Check the connection and try again.';

  @override
  String videoLoadRetrying(int attempt) {
    return 'Still not playing — trying again (attempt $attempt)…';
  }

  @override
  String queueItemRemoved(String title) {
    return 'Removed ‘$title’ from the queue';
  }

  @override
  String get uploadMedia => 'Upload media';

  @override
  String get uploadMediaSubtitle =>
      'Add shows, albums, books or games to a library';

  @override
  String get uploadIntro =>
      'Pick where the media goes and the folder to upload. Before anything is sent you see how the library will recognise every file.';

  @override
  String get uploadNotSupportedHere =>
      'Uploading is not available on this device yet. Use the desktop app or the web player.';

  @override
  String get uploadLibrary => 'Library';

  @override
  String uploadDirectoryFree(String free, String node) {
    return '$free free · $node';
  }

  @override
  String get uploadDirectoryNotWritable => 'Not writable for the server';

  @override
  String get uploadNoDirectories =>
      'This server has no library directory to upload to';

  @override
  String get uploadTargetParent => 'Inside folder (optional)';

  @override
  String get uploadTargetParentHint =>
      'For example the artist folder an album belongs under. Empty = the root of the directory.';

  @override
  String get uploadPickFolder => 'Choose folder…';

  @override
  String uploadPickedFolder(String name, int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$name · $_temp0 · $size';
  }

  @override
  String get uploadKeepFolder => 'Upload as one folder';

  @override
  String get uploadKeepFolderSubtitle =>
      'Off: the folders inside it land directly in the target, for a folder full of artists or shows';

  @override
  String get uploadFolderName => 'Folder name on the server';

  @override
  String get uploadOverwrite => 'Overwrite existing files';

  @override
  String get uploadOverwriteSubtitle =>
      'Replaced files are analysed again; someone playing one right now is interrupted';

  @override
  String get uploadPreviewTitle => 'Preview';

  @override
  String uploadPreviewSummary(int files, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files files',
      one: '1 file',
    );
    return '$_temp0 to upload · $size';
  }

  @override
  String uploadRootLevel(String name, String level) {
    return '$name — seen as $level';
  }

  @override
  String uploadRootLevelNone(String name) {
    return '$name — not recognised as a library folder';
  }

  @override
  String get uploadStatusRecognised => 'Recognised';

  @override
  String get uploadStatusIgnored => 'Ignored';

  @override
  String get uploadStatusExists => 'Already there';

  @override
  String get uploadStatusWillOverwrite => 'Will be overwritten';

  @override
  String get uploadStatusBusy => 'Being uploaded elsewhere';

  @override
  String get uploadStatusInvalid => 'Invalid name';

  @override
  String get uploadStatusDuplicate => 'Duplicate';

  @override
  String get uploadIgnoredUnsupported => 'Not a file this library uses';

  @override
  String uploadIgnoredFolder(String folder) {
    return 'The scan does not look inside \"$folder\"';
  }

  @override
  String get uploadShowOnlyProblems =>
      'Only show files that will not be uploaded';

  @override
  String get uploadStart => 'Start upload';

  @override
  String get uploadNothingToUpload =>
      'None of these files would be picked up by the library';

  @override
  String uploadProgress(String sent, String total) {
    return '$sent of $total';
  }

  @override
  String uploadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String uploadTimeLeft(String time) {
    return 'about $time left';
  }

  @override
  String get uploadTimeLeftUnknown => 'estimating time left…';

  @override
  String uploadElapsed(String time) {
    return '$time so far';
  }

  @override
  String uploadFilesDone(int done, int total) {
    return '$done of $total files done';
  }

  @override
  String get uploadPaused => 'Paused';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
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
  String get uploadResume => 'Continue';

  @override
  String get uploadCancelUpload => 'Cancel upload';

  @override
  String get uploadCancelConfirm =>
      'Cancel this upload? Files that are already complete stay in the library; the rest is removed from the server.';

  @override
  String uploadRetryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Retry $count failed files',
      one: 'Retry 1 failed file',
    );
    return '$_temp0';
  }

  @override
  String get uploadFinished =>
      'Upload finished. The files are being added to the library.';

  @override
  String uploadFinishedWithFailures(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Finished, $count files failed',
      one: 'Finished, 1 file failed',
    );
    return '$_temp0';
  }

  @override
  String get uploadAnother => 'Upload something else';

  @override
  String get uploadUnfinishedTitle => 'An upload was not finished';

  @override
  String get uploadUnfinishedBody =>
      'Choose the same folder again to continue where it stopped.';

  @override
  String get uploadPhaseQueued => 'Waiting';

  @override
  String get uploadPhaseCompleting => 'Finishing…';

  @override
  String get uploadPhaseDone => 'Done';

  @override
  String get uploadPhaseSkipped => 'Skipped, already there';

  @override
  String get uploadPhaseFailed => 'Failed';

  @override
  String uploadRetrying(String error) {
    return 'Retrying: $error';
  }

  @override
  String get nodeReadOnly => 'Read-only';

  @override
  String get videoVersionLabel => 'Version';

  @override
  String get videoVersionPickTitle => 'Choose a version';

  @override
  String get videoVersionOtherCutTitle => 'This version has a different length';

  @override
  String get videoVersionOtherCutBody =>
      'It may be a different cut, so the same time can be a different scene.';

  @override
  String get videoVersionFromStart => 'From the start';

  @override
  String get videoVersionSameTime => 'Same time';

  @override
  String get videoVersionAuto => 'Automatic';

  @override
  String videoVersionChip(String label) {
    return 'Version: $label';
  }

  @override
  String get videoVersionOtherCutRestart =>
      'This version has a different length, so it starts from the beginning.';

  @override
  String get games => 'Games';

  @override
  String get gameFormRom => 'ROM';

  @override
  String get gameFormPs3Folder => 'PS3 game';

  @override
  String get gameFormPcZip => 'Windows game';

  @override
  String get gameFormLinuxInstaller => 'Linux installer';

  @override
  String get gameFormLinuxPortable => 'Linux game';

  @override
  String get gameFormSteam => 'Steam game';

  @override
  String gameSizeOnServer(String size) {
    return '$size on the server';
  }

  @override
  String gameFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String gamePlayTime(String time) {
    return 'Play time: $time';
  }

  @override
  String get gamePlayTimeUnderMinute => 'under a minute';

  @override
  String gamePlayTimeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String gamePlayTimeHours(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String gameLastPlayed(String date) {
    return 'Last played $date';
  }

  @override
  String get gameNeverPlayed => 'Not played yet';

  @override
  String get gameSaves => 'Save games';

  @override
  String get gameNoSaves =>
      'No saves on the server yet. Play once and the save is uploaded when you quit.';

  @override
  String gameSaveVersion(int version) {
    return 'Version $version';
  }

  @override
  String gameSaveFrom(String device, String date) {
    return '$device · $date';
  }

  @override
  String get gameSaveRestore => 'Restore';

  @override
  String get gameSaveDelete => 'Delete';

  @override
  String gameSaveRestored(int version) {
    return 'Restored as version $version';
  }

  @override
  String get gameSaveDeleted => 'Save deleted';

  @override
  String get gameSaveActionFailed => 'Could not update the save';

  @override
  String get gameAchievements => 'Achievements';

  @override
  String gameAchievementsProgress(int unlocked, int total) {
    return '$unlocked of $total unlocked';
  }

  @override
  String get gameAchievementHidden => 'Hidden achievement';

  @override
  String get gameAchievementsNone =>
      'Achievements appear here after a play session on the desktop app.';

  @override
  String get gameSavePaths => 'Save locations';

  @override
  String get gameSavePathSourceAdmin => 'Set by an administrator';

  @override
  String get gameSavePathSourceManifest => 'From the Ludusavi manifest';

  @override
  String get gameSavePathSourceNone =>
      'Unknown: saves are not synced for this game until an administrator sets the locations.';

  @override
  String get gameSteamCloudNote =>
      'This game also syncs its saves through Steam Cloud.';

  @override
  String get gameSteamOwnershipNote =>
      'Steam games start through Steam and must be owned by your Steam account.';

  @override
  String get gameDesktopOnly =>
      'Games are played from the desktop app on Linux or Windows.';

  @override
  String gameLauncherRetroArch(String core) {
    return 'RetroArch ($core)';
  }

  @override
  String get gameLauncherRpcs3 => 'RPCS3';

  @override
  String get gameLauncherNative => 'Runs directly';

  @override
  String get gameLauncherSteam => 'Steam';

  @override
  String get gameNoDescription => 'No description available.';

  @override
  String get gamePlay => 'Play';

  @override
  String get gameRunning => 'Game is running…';

  @override
  String get gameFinishedPlaying => 'I finished playing';

  @override
  String gameInstall(String size) {
    return 'Install ($size)';
  }

  @override
  String get gameInstallIntoSteam => 'Install into Steam';

  @override
  String get gameUninstall => 'Remove from this device';

  @override
  String get gameUninstallConfirm =>
      'The game files on this device are deleted. Your saves stay on the server.';

  @override
  String gameInstallFailed(String error) {
    return 'Install failed: $error';
  }

  @override
  String gameLaunchFailed(String error) {
    return 'Could not start the game: $error';
  }

  @override
  String gameEmulatorMissing(String name) {
    return '$name was not found on this computer. Install it, or pick its location in Settings › Games.';
  }

  @override
  String gameCoreMissing(String core) {
    return 'RetroArch has no \"$core\" core installed. Add it through RetroArch\'s Online Updater › Core Downloader.';
  }

  @override
  String get gameEntryMissing =>
      'The game\'s files are incomplete; remove and install it again.';

  @override
  String get gamePs3FirmwareMissing =>
      'RPCS3 has no PS3 firmware installed yet. Install it in RPCS3 (File › Install Firmware) first.';

  @override
  String get gameSteamLaunched =>
      'Steam is starting the game. Your saves are synced when you quit it; if that does not happen, press \"I finished playing\".';

  @override
  String get gameSteamRestartHint =>
      'Installed. Restart Steam if the game does not show up as installed yet; Steam verifies the files on first start.';

  @override
  String get gamePickSteamLibrary => 'Choose the Steam library folder';

  @override
  String gameSessionLength(String time) {
    return 'Played $time';
  }

  @override
  String gameSaveUploaded(int version) {
    return 'Save uploaded as version $version';
  }

  @override
  String gameNewAchievements(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new achievements',
      one: '1 new achievement',
    );
    return '$_temp0';
  }

  @override
  String get gameSaveConflictTitle => 'Newer save on the server';

  @override
  String get gameSettings => 'Games';

  @override
  String get gameSettingsSubtitle => 'Install folder, emulators, save sync';

  @override
  String get gameSettingsStorage => 'Storage';

  @override
  String get gameSettingsRoot => 'Games folder';

  @override
  String get gameSettingsResetDefault => 'Default';

  @override
  String get gameSettingsEmulators => 'Emulators and launchers';

  @override
  String get gameSettingsEmulatorsHint =>
      'Found automatically on this computer; pick an executable when detection misses it.';

  @override
  String get gameSettingsRedetect => 'Detect again';

  @override
  String get gameSettingsNotFound => 'Not found';

  @override
  String gameSettingsDetected(String command) {
    return 'Detected: $command';
  }

  @override
  String gameSettingsManual(String command) {
    return 'Chosen: $command';
  }

  @override
  String get gameSettingsPickExecutable => 'Choose executable';

  @override
  String get gameSettingsSync => 'Synchronisation';

  @override
  String get gameSettingsSaveSync => 'Sync save games';

  @override
  String get gameSettingsSaveSyncSubtitle =>
      'Download the latest save before playing and upload yours afterwards.';

  @override
  String get gameSettingsAchievementSync => 'Report achievements';

  @override
  String get gameSettingsAchievementSyncSubtitle =>
      'Read PS3 trophies and Steam achievements from this computer after a session.';

  @override
  String get gameInstallCancelled =>
      'Install cancelled. The downloaded part is kept; Install continues where it stopped.';

  @override
  String get gameInstallRetry => 'Try again';

  @override
  String get gameRemovePartial => 'Remove downloaded files';

  @override
  String get gameUninstallConfirmSteam =>
      'The game is forgotten here. Steam keeps the files; remove it in Steam to free the space.';

  @override
  String get gameUninstalled => 'Removed from this device';

  @override
  String gameUninstallFailed(String error) {
    return 'Could not remove the game: $error';
  }

  @override
  String get gameUninstallWhilePlaying => 'Finish the running session first.';

  @override
  String gameSaveDeleteConfirm(int version, String device, String date) {
    return 'Delete save version $version from $device ($date)? This cannot be undone.';
  }

  @override
  String get gameOpenSettings => 'Open game settings';

  @override
  String get gameErrorNoSpace => 'Not enough free space in the games folder.';

  @override
  String get gameErrorUnreachable =>
      'The server could not be reached. The install continues when you try again.';

  @override
  String get gameErrorGone => 'This game is no longer on the server.';

  @override
  String get gamePhasePreparingSaves => 'Fetching your latest save…';

  @override
  String get gamePhaseLaunching => 'Starting…';

  @override
  String get gamePhaseRunning => 'Playing';

  @override
  String get gamePhaseUploadingSaves => 'Uploading your save…';

  @override
  String get gamePhaseReadingAchievements => 'Reading achievements…';

  @override
  String get gamePhaseRecording => 'Recording play time…';

  @override
  String gameInstallQueued(int position) {
    return 'Waiting to download ($position in line)';
  }

  @override
  String get gameInstallPause => 'Pause';

  @override
  String get gameInstallResume => 'Resume';

  @override
  String gameInstallPaused(String done, String total) {
    return 'Paused · $done of $total';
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
    return '$done of $total · $filesDone of $filesTotal files · $speed/s · $left';
  }

  @override
  String gameTimeLeft(String time) {
    return 'about $time left';
  }

  @override
  String get gameTimeLeftUnknown => 'estimating time left…';

  @override
  String get gameExtractingNoCancel =>
      'Unpacking… (this step cannot be interrupted)';

  @override
  String gameInstallsStorage(String size) {
    return 'Games on this device: $size';
  }

  @override
  String get gameInstallStatusInstalled => 'Installed';

  @override
  String gameInstallStatusCancelled(String done) {
    return 'Cancelled, $done kept';
  }

  @override
  String get gameInstallStatusUnpacking => 'Unpacking';

  @override
  String get gameOpenPage => 'Open game';

  @override
  String get gameSettingsRootChangedHint =>
      'Changing the folder hides the games installed under the previous one; move them by hand or install them again.';

  @override
  String gameUpdateAvailable(String size) {
    return 'Update available ($size)';
  }

  @override
  String get gameUpdate => 'Update';

  @override
  String get gameUpdateSteam => 'Steam keeps this game up to date.';

  @override
  String gameUpdatedOn(String date) {
    return 'Updated $date';
  }

  @override
  String gameSessionUnsynced(String date) {
    return 'A session started $date was not synced yet.';
  }

  @override
  String get gameSessionSyncNow => 'Sync now';

  @override
  String get gameSessionDiscard => 'Discard';

  @override
  String get gameSaveConflictServer => 'On the server';

  @override
  String get gameSaveConflictLocal => 'On this computer';

  @override
  String gameSaveConflictServerLine(int version, String device, String date) {
    return 'Version $version · $device · $date';
  }

  @override
  String gameSaveConflictLocalLine(int version, String date) {
    return 'Changed after version $version · last change $date';
  }

  @override
  String gameSaveConflictLocalLineUnknown(int version) {
    return 'Changed after version $version';
  }

  @override
  String get gameSaveConflictHistoryNote =>
      'The other version stays in the server\'s history.';

  @override
  String get gameContinue => 'Continue';

  @override
  String get gameSaveUnchanged => 'Save unchanged, nothing uploaded';

  @override
  String get gameSaveNotFound =>
      'No save files found: the game saved somewhere this app does not look, or did not save';

  @override
  String get gameSessionRetrySync => 'Retry sync';

  @override
  String gameSessionDoneSnack(String time) {
    return 'Played $time';
  }

  @override
  String gameSessionDoneSnackSaved(String time, int version) {
    return 'Played $time · save uploaded as version $version';
  }

  @override
  String get gameSteamLibraryPickerHint =>
      'The game is restored into this library\'s steamapps folder.';

  @override
  String get gameSessionSummary => 'Last session';

  @override
  String get uploadGamePlatform => 'Platform';

  @override
  String uploadGamePlatformHintRom(String extensions) {
    return 'A ROM file ($extensions); a .cue needs its .bin files next to it.';
  }

  @override
  String get uploadGamePlatformHintPs3 =>
      'The game folder as RPCS3 expects it: it must contain PS3_GAME/PARAM.SFO.';

  @override
  String get uploadGamePlatformHintSteam =>
      'Steam\'s appmanifest_<appid>.acf next to the steamapps/common/<installdir> folder of the game.';

  @override
  String get uploadGamePlatformHintWindows =>
      'One ready-to-run .zip of the game; it is unpacked on the player.';

  @override
  String get uploadGamePlatformHintLinux =>
      'A GOG .sh installer or a .tar archive of the game.';

  @override
  String get uploadGameTitle => 'Game title';

  @override
  String get uploadGameYear => 'Year (optional)';

  @override
  String get uploadGameYearInvalid => 'Four digits, 1950–2100';

  @override
  String get uploadGameTitleRequired =>
      'Enter the game\'s title; it names the folder the game is scanned as.';

  @override
  String uploadGameFolderPreview(String platform, String folder) {
    return 'Uploads as $platform/$folder/';
  }

  @override
  String uploadIgnoredGameIncomplete(String detail) {
    return 'Not uploaded: $detail. The whole game folder, including its marker file, must be uploaded in one go.';
  }

  @override
  String uploadRootNotGame(String name) {
    return '$name is not a game folder: expected platform/Title (year)/… with the game\'s files inside';
  }

  @override
  String uploadRootPlatformFolder(String name) {
    return '$name is a platform folder: pick the platform above and upload the game folder itself';
  }

  @override
  String uploadRootGame(String name) {
    return '$name — seen as a game';
  }

  @override
  String get uploadGameLookingUp =>
      'Waiting for the library to pick the game up…';

  @override
  String get uploadGameNotYetFound =>
      'The scan has not listed the game yet; check the library in a minute.';

  @override
  String uploadGameFound(String title, String platform) {
    return 'Found in the library: $title ($platform)';
  }

  @override
  String get uploadGameSavesKnown =>
      'Save locations known (Ludusavi): saves sync between devices.';

  @override
  String get uploadGameSavesAdmin => 'Save locations set by an administrator.';

  @override
  String get uploadGameSavesUnknown =>
      'No save locations known yet: saves are not synced until an administrator sets them on the game page.';

  @override
  String get uploadGamesScanTitle => 'Find games on this computer';

  @override
  String get uploadGamesScanSubtitle =>
      'Looks in your game folders and Steam libraries';

  @override
  String get uploadGamesCandidatesTitle => 'Games on this computer';

  @override
  String get uploadGamesScanning => 'Looking for games…';

  @override
  String uploadGamesNoneFound(String folders) {
    return 'No games found in $folders. Add the folders your games are in under Game settings.';
  }

  @override
  String get uploadGamesNoFolders =>
      'No game folders on this computer yet: add one under Game settings.';

  @override
  String get uploadGamesInLibrary => 'Already in the library';

  @override
  String get uploadGamesNoYear => 'No year';

  @override
  String uploadGamesConflict(String title) {
    return 'Same folder as $title';
  }

  @override
  String get uploadGamesSelectAll => 'Select all';

  @override
  String get uploadGamesSelectNone => 'Select none';

  @override
  String uploadGamesUpload(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count games',
      one: '1 game',
    );
    return 'Upload $_temp0$size';
  }

  @override
  String get uploadGamesRescan => 'Scan again';

  @override
  String get uploadGamesOtherFolder => 'Choose another folder…';

  @override
  String get uploadGamesSettings => 'Game folders…';

  @override
  String get uploadGamesEditTitle => 'Title and year';

  @override
  String get uploadGamesSizeUnknown => 'size known when listed';

  @override
  String uploadGamesSteamApp(int appId) {
    return 'Steam app $appId';
  }

  @override
  String uploadGamesSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count games selected',
      one: '1 game selected',
    );
    return '$_temp0 · $size';
  }

  @override
  String get uploadGamesChange => 'Change selection';

  @override
  String uploadGamesBatchProgress(int done, int total) {
    return '$done of $total games up';
  }

  @override
  String uploadGamesBatchFinished(int done, String rest) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done games uploaded',
      one: '1 game uploaded',
    );
    return '$_temp0$rest';
  }

  @override
  String uploadGamesSkippedN(int count) {
    return '$count skipped';
  }

  @override
  String uploadGamesFailedN(int count) {
    return '$count failed';
  }

  @override
  String get uploadGamesPhaseQueued => 'Waiting';

  @override
  String get uploadGamesPhasePreparing => 'Listing files…';

  @override
  String get uploadGamesPhaseDone => 'Uploaded';

  @override
  String get uploadGamesPhaseSkipped => 'Already on the server';

  @override
  String get uploadGamesPhaseFailed => 'Failed';

  @override
  String get uploadGamesPhaseCancelled => 'Cancelled';

  @override
  String get uploadGamesWaitingServer =>
      'The server is busy; trying again shortly';

  @override
  String uploadGamesFoundCount(int found, int count) {
    return '$found of $count listed in the library';
  }

  @override
  String get uploadGamesLookingUp => 'Waiting for the scan to list the games…';

  @override
  String get uploadGamesNotListed => 'Not listed by the scan yet';

  @override
  String get uploadGamesUploadMore => 'Upload more games';

  @override
  String get uploadGamesResumeTitle => 'A game batch was interrupted';

  @override
  String uploadGamesResumeBody(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more games',
      one: '1 more game',
      zero: 'no others',
    );
    return '$title and $_temp0 are still to go up. Continue where it stopped?';
  }

  @override
  String get uploadResumeNow => 'Continue';

  @override
  String get gameSettingsSources => 'Game folders on this computer';

  @override
  String get gameSettingsSourcesHint =>
      'Where the upload page looks for games. Steam libraries are found on their own.';

  @override
  String get gameSettingsSourceDefault => 'Default';

  @override
  String get gameSettingsAddSource => 'Add folder…';

  @override
  String get gameSettingsSourceMissing => 'Folder not found';

  @override
  String gameSettingsSteamLibraries(String paths) {
    return 'Steam libraries: $paths';
  }

  @override
  String get gameSettingsSteamNone => 'No Steam installation found';

  @override
  String get uploadGamesSave => 'Save';

  @override
  String get uploadGamesAllPlatforms => 'All platforms';

  @override
  String get uploadGamesFromRpcs3 => 'RPCS3';

  @override
  String gameAdoptedSteam(String path) {
    return 'Plays your Steam copy in $path; nothing was downloaded.';
  }

  @override
  String gameAdoptedRpcs3(String path) {
    return 'Plays your RPCS3 copy in $path; nothing was downloaded.';
  }

  @override
  String get gameAdoptedTile => 'your own copy, not downloaded by Ister';

  @override
  String get gameForgetCopy => 'Forget on this device';

  @override
  String get gameForgetCopyConfirm =>
      'The game is no longer counted as installed here. Your copy and its saves stay where they are.';

  @override
  String get gameAdoptedUpdateHint =>
      'Update replaces your own copy with the server\'s files.';

  @override
  String get changeArtwork => 'Change artwork';

  @override
  String get artworkCover => 'Cover';

  @override
  String get artworkBackground => 'Background';

  @override
  String get artworkCurrent => 'Currently shown';

  @override
  String get artworkSelectedByAdmin => 'Chosen by an admin';

  @override
  String get artworkAutomatic => 'Picked automatically';

  @override
  String get artworkOnServer => 'On the server';

  @override
  String artworkFromProvider(String source) {
    return 'From $source';
  }

  @override
  String get artworkNoRemote =>
      'No alternatives from a metadata provider for this item.';

  @override
  String get artworkEmpty => 'No images yet';

  @override
  String get artworkUpload => 'Upload image…';

  @override
  String get artworkFromVideo => 'Frame from video…';

  @override
  String artworkFrameAt(String time) {
    return 'Frame at $time';
  }

  @override
  String get artworkFrameHint =>
      'The server grabs this frame from the video and uses it as the image.';

  @override
  String get artworkUseFrame => 'Use this frame';

  @override
  String get artworkResetAuto => 'Back to automatic';

  @override
  String get artworkAlreadyOnServer => 'Already on the server';

  @override
  String get artworkDelete => 'Delete image';

  @override
  String get artworkDeleteConfirm =>
      'The uploaded image is removed from the server. Scanned and provider images cannot be deleted.';

  @override
  String get artworkSourceLocal => 'Local file or generated frame';

  @override
  String get artworkSourceFrame => 'Frame from the video';

  @override
  String get artworkSourceUpload => 'Uploaded';

  @override
  String get artworkChanged => 'Artwork updated';

  @override
  String artworkFailed(String error) {
    return 'Could not change the artwork: $error';
  }

  @override
  String get artworkServerTooOld =>
      'This server does not support changing artwork yet.';

  @override
  String get artworkMenuTooltip => 'Artwork';

  @override
  String get artworkSetFrameAsBackground => 'Use this frame as background';

  @override
  String get artworkSetFrameAsCover => 'Use this frame as cover';

  @override
  String uploadUnfinishedHomeBody(String title) {
    return '$title stopped before it was done. Continue where it left off?';
  }

  @override
  String get uploadUnfinishedHomeBodyUnnamed =>
      'It stopped before it was done. Continue where it left off?';

  @override
  String get photosTabTimeline => 'Timeline';

  @override
  String get photosTabAlbums => 'Albums';

  @override
  String get photosTabFolders => 'Folders';

  @override
  String get photosTabPlaces => 'Places';

  @override
  String get photosFavorites => 'Favourites';

  @override
  String get photosTrash => 'Trash';

  @override
  String get photosSharedLibrary => 'Shared with everyone';

  @override
  String get photosMine => 'My photos';

  @override
  String get photosEmptyTimeline => 'No photos yet';

  @override
  String get photosEmptyTimelineHint =>
      'Photos you add or back up from your phone show up here.';

  @override
  String get photosEmptyList => 'Nothing here';

  @override
  String photosSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get photosAddToAlbum => 'Add to album';

  @override
  String get photosRemoveFromAlbum => 'Remove from album';

  @override
  String get photosMoveToTrash => 'Move to trash';

  @override
  String photosMoveToTrashConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Move $count photos to the trash?',
      one: 'Move this photo to the trash?',
    );
    return '$_temp0';
  }

  @override
  String photosTrashRetentionNote(int days) {
    return 'Photos in the trash are deleted for good after $days days.';
  }

  @override
  String get photosRestore => 'Restore';

  @override
  String get photosDeleteForever => 'Delete permanently';

  @override
  String photosDeleteForeverConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count photos permanently? This cannot be undone.',
      one: 'Delete this photo permanently? This cannot be undone.',
    );
    return '$_temp0';
  }

  @override
  String get photosEmptyTrash => 'Empty trash';

  @override
  String get photosEmptyTrashConfirm =>
      'Everything in the trash is deleted permanently. This cannot be undone.';

  @override
  String get photosTrashIsEmpty => 'The trash is empty';

  @override
  String get photosFavorite => 'Favourite';

  @override
  String get photosUnfavorite => 'Remove from favourites';

  @override
  String get photosInfo => 'Info';

  @override
  String get photosDownloadOriginal => 'Save original';

  @override
  String photosSavedTo(String path) {
    return 'Saved to $path';
  }

  @override
  String get photosSlideshow => 'Slideshow';

  @override
  String get photosJumpToDate => 'Jump to date';

  @override
  String get photosNewAlbum => 'New album';

  @override
  String get photosAlbumName => 'Album name';

  @override
  String get photosCreate => 'Create';

  @override
  String photosPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
      zero: 'No photos',
    );
    return '$_temp0';
  }

  @override
  String get photosNoAlbums => 'No albums yet';

  @override
  String get photosNoAlbumsHint =>
      'Collect photos in an album and share it with others.';

  @override
  String get photosShareAlbum => 'Share album';

  @override
  String get photosAlbumMembers => 'Shared with';

  @override
  String get photosAlbumNotShared => 'Only you can see this album.';

  @override
  String get photosAddMember => 'Add someone';

  @override
  String get photosRoleViewer => 'Can view';

  @override
  String get photosRoleContributor => 'Can add photos';

  @override
  String get photosRoleManager => 'Can manage';

  @override
  String get photosRemoveMember => 'Remove access';

  @override
  String get photosAlbumOwner => 'Owner';

  @override
  String get photosRenameAlbum => 'Rename album';

  @override
  String get photosDeleteAlbum => 'Delete album';

  @override
  String get photosDeleteAlbumConfirm =>
      'Photos that were uploaded into this album go to the trash. Photos that were added from a library stay where they are.';

  @override
  String get photosLeaveAlbum => 'Leave album';

  @override
  String get photosLeaveAlbumConfirm =>
      'You will no longer see this album or its photos.';

  @override
  String get photosSetAsCover => 'Use as album cover';

  @override
  String photosSharedBy(String name) {
    return 'Shared by $name';
  }

  @override
  String get photosAddPhotos => 'Add photos';

  @override
  String photosUploadProgress(int done, int total) {
    return 'Uploading $done of $total';
  }

  @override
  String photosUploadDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos added',
      one: '1 photo added',
    );
    return '$_temp0';
  }

  @override
  String photosUploadDuplicates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count were already there',
      one: '1 was already there',
    );
    return '$_temp0';
  }

  @override
  String photosUploadFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count could not be uploaded',
      one: '1 could not be uploaded',
    );
    return '$_temp0';
  }

  @override
  String get photosUploadUnavailable =>
      'This server does not accept photo uploads.';

  @override
  String get photosNoFolders => 'No folders';

  @override
  String get photosNoPlaces => 'No places yet';

  @override
  String get photosNoPlacesHint =>
      'Photos taken with location turned on show up here.';

  @override
  String get photosMap => 'Map';

  @override
  String get photosLive => 'Live';

  @override
  String get photosNoPreview => 'No preview';

  @override
  String get photosDetailTaken => 'Taken';

  @override
  String get photosDetailFile => 'File';

  @override
  String get photosDetailCamera => 'Camera';

  @override
  String get photosDetailPlace => 'Place';

  @override
  String get photosDetailFolder => 'Folder';

  @override
  String get photosDetailAlbums => 'Albums';

  @override
  String get photosDetailUploadedBy => 'Uploaded by';

  @override
  String get photosBackup => 'Phone backup';

  @override
  String get photosBackupEnable => 'Back up photos from this device';

  @override
  String get photosBackupEnableHint =>
      'New photos and videos are copied to your own photos on this server.';

  @override
  String get photosBackupWifiOnly => 'Only on Wi-Fi';

  @override
  String get photosBackupCharging => 'In the background only while charging';

  @override
  String get photosBackupAlbums => 'Albums to back up';

  @override
  String get photosBackupAllAlbums => 'All photos';

  @override
  String get photosBackupNow => 'Back up now';

  @override
  String get photosBackupUpToDate => 'Everything is backed up';

  @override
  String photosBackupRunning(int done, int total) {
    return 'Backing up $done of $total';
  }

  @override
  String get photosBackupChecking => 'Checking for new photos…';

  @override
  String get photosBackupWaitingWifi => 'Waiting for Wi-Fi';

  @override
  String photosBackupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos waiting',
      one: '1 photo waiting',
    );
    return '$_temp0';
  }

  @override
  String photosBackupLastRun(String when) {
    return 'Last backup: $when';
  }

  @override
  String get photosBackupNever => 'Not backed up yet';

  @override
  String photosBackupErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count failed and are retried next time',
      one: '1 failed and is retried next time',
    );
    return '$_temp0';
  }

  @override
  String get photosBackupPermission =>
      'Ister needs access to your photos to back them up.';

  @override
  String get photosBackupGrant => 'Allow access';

  @override
  String get photosBackupIosNote =>
      'iOS decides when a background backup may run, usually while the phone is charging on Wi-Fi. Open the app to back up right away.';

  @override
  String photosBackupOtherServer(String server) {
    return 'This device backs up to $server. Turn it off there first.';
  }

  @override
  String get photosFreeUpSpace => 'Free up space';

  @override
  String photosFreeUpSpaceBody(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count photos ($size) are safely on the server and can be removed from this device.',
      one:
          '1 photo ($size) is safely on the server and can be removed from this device.',
    );
    return '$_temp0';
  }

  @override
  String get photosFreeUpSpaceNone =>
      'Nothing to free up. Only photos the server has confirmed it holds are offered.';

  @override
  String get photosFreeUpSpaceConfirm => 'Remove from device';

  @override
  String photosFreeUpSpaceDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos removed from this device',
      one: '1 photo removed from this device',
    );
    return '$_temp0';
  }

  @override
  String get photosRootsTitle => 'Photo folders';

  @override
  String get photosRootsIntro =>
      'Only the owner sees the photos in a folder. Give each folder to the person it belongs to, or share it with everyone.';

  @override
  String get photosRootUnassigned => 'Nobody';

  @override
  String get photosRootEveryone => 'Everyone';

  @override
  String photosRootAlbum(String name) {
    return 'Album: $name';
  }

  @override
  String get photosRootLoose => 'Files in the library root';

  @override
  String get photosRootsEmpty =>
      'No folders yet. Scan the photo library first.';

  @override
  String get photosOfflineSave => 'Keep offline';

  @override
  String photosOfflineSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos kept offline',
      one: '1 photo kept offline',
    );
    return '$_temp0';
  }

  @override
  String get photosOfflineTitle => 'Offline photos';

  @override
  String get photosActionFailed => 'That did not work. Try again.';

  @override
  String get photosRecent => 'Recent photos';

  @override
  String get photosRootsSubtitle => 'Who each photo folder belongs to';

  @override
  String get backgroundSettings => 'Background & startup';

  @override
  String get backgroundSettingsSubtitle =>
      'Keep this computer available as a playback device';

  @override
  String get backgroundIntro =>
      'With Ister in the background this computer stays in the device list, so you can start playback here from your phone or another computer. These settings apply to this computer only.';

  @override
  String get backgroundKeepRunning => 'Keep running in the background';

  @override
  String get backgroundKeepRunningDescription =>
      'Closing the window hides Ister behind its tray icon instead of quitting';

  @override
  String get backgroundAutostart => 'Start when the computer starts';

  @override
  String get backgroundAutostartDescription =>
      'Starts in the background, without opening a window';

  @override
  String get backgroundAutostartUnsupported =>
      'Not available on this version of the operating system';

  @override
  String get backgroundAutostartFailed =>
      'The system did not let Ister start automatically.';

  @override
  String get backgroundNoTrayHint =>
      'This desktop does not show tray icons. To bring the window back, start Ister again from the app launcher.';

  @override
  String get backgroundQuit => 'Quit Ister';

  @override
  String get backgroundQuitDescription =>
      'Stops playback and closes the app completely';

  @override
  String get trayOpen => 'Open Ister';

  @override
  String get trayPlayPause => 'Play / pause';

  @override
  String get trayQuit => 'Quit';
}
