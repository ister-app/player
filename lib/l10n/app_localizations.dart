import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_nl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('nl'),
  ];

  /// Home as in start page
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Library of shows/films/music
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// Title of the settings page
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// App version shown in settings
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String appVersion(String version);

  /// Section heading above the ordered list of preferred audio languages
  ///
  /// In en, this message translates to:
  /// **'Preferred spoken languages'**
  String get preferredSpoken;

  /// Section heading above the ordered list of preferred subtitle languages
  ///
  /// In en, this message translates to:
  /// **'Preferred subtitle languages'**
  String get preferredSubtitle;

  /// Error message shown when the preferences cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Failed to load preferences: {error}'**
  String loadError(Object error);

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select a Language'**
  String get selectLanguage;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String error(Object error);

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a language...'**
  String get searchHint;

  /// No description provided for @noLanguageFound.
  ///
  /// In en, this message translates to:
  /// **'No Language Found!'**
  String get noLanguageFound;

  /// Button that opens the language picker to append a language to a preference list
  ///
  /// In en, this message translates to:
  /// **'Add language'**
  String get addLanguage;

  /// Explains that the order of the spoken-language list is the priority
  ///
  /// In en, this message translates to:
  /// **'The first language in this list that has a matching track is used. When nothing matches, the file\'s default audio track plays.'**
  String get languagePriorityHintSpoken;

  /// Explains that the order of the subtitle-language list is the priority
  ///
  /// In en, this message translates to:
  /// **'The first language in this list that has a matching track is used. When nothing matches, subtitles stay off.'**
  String get languagePriorityHintSubtitle;

  /// Empty state of the preferred spoken languages list
  ///
  /// In en, this message translates to:
  /// **'No preference yet — the default audio track plays.'**
  String get noSpokenPreference;

  /// Empty state of the preferred subtitle languages list
  ///
  /// In en, this message translates to:
  /// **'No preference yet — subtitles stay off.'**
  String get noSubtitlePreference;

  /// Tells the user language preferences are per server and per user
  ///
  /// In en, this message translates to:
  /// **'Saved on {server} for your account, so the same preferences apply on every device.'**
  String languageAppliesToServer(Object server);

  /// Snackbar shown after removing a language from a preference list
  ///
  /// In en, this message translates to:
  /// **'{language} removed'**
  String languageRemoved(Object language);

  /// Snackbar action that reverts the last change
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Menu action that moves a language one position up the list
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUp;

  /// Menu action that moves a language one position down the list
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDown;

  /// Menu action that removes a language from a preference list
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeLanguage;

  /// Toggle in the language picker that lifts the filter on languages media files can actually carry
  ///
  /// In en, this message translates to:
  /// **'Show all ISO 639-3 languages'**
  String get showAllLanguages;

  /// Heading above the device and common languages at the top of the language picker
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get suggestedLanguages;

  /// Heading above the full language list in the language picker
  ///
  /// In en, this message translates to:
  /// **'All languages'**
  String get allLanguages;

  /// Subtitle of the language settings row on the settings hub
  ///
  /// In en, this message translates to:
  /// **'Preferred languages for audio and subtitles'**
  String get languageSettingsSubtitle;

  /// Toggle that drops the subtitle track when it is the language already being spoken
  ///
  /// In en, this message translates to:
  /// **'No subtitles in the spoken language'**
  String get hideSubtitlesMatchingAudio;

  /// Explains the no-subtitles-in-the-spoken-language toggle
  ///
  /// In en, this message translates to:
  /// **'When the subtitle language that would be chosen is the one you are already hearing, subtitles stay off. A language ranked above it is still used.'**
  String get hideSubtitlesMatchingAudioDescription;

  /// Snackbar shown when the server rejects a language preference change
  ///
  /// In en, this message translates to:
  /// **'Could not save your language preferences'**
  String get languageSaveFailed;

  /// Refresh data of this page.
  ///
  /// In en, this message translates to:
  /// **'Refresh page'**
  String get refreshPage;

  /// Section header for administrative server actions (scan, analyze, reindex).
  ///
  /// In en, this message translates to:
  /// **'Management'**
  String get management;

  /// Settings tile and page title for the admin page that manages users and their library access.
  ///
  /// In en, this message translates to:
  /// **'Users & access'**
  String get usersAndAccess;

  /// Settings tile and page title for the admin page that manages which libraries everyone can see.
  ///
  /// In en, this message translates to:
  /// **'Library visibility'**
  String get libraryVisibility;

  /// Switch label/subtitle for a library every user may see.
  ///
  /// In en, this message translates to:
  /// **'Visible to everyone'**
  String get visibleToEveryone;

  /// Subtitle for a library only visible to explicitly granted users (and admins).
  ///
  /// In en, this message translates to:
  /// **'Restricted — only granted users'**
  String get restrictedLibrarySubtitle;

  /// Badge on a user row marking that user as an administrator.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get adminLabel;

  /// Empty state of the admin users list.
  ///
  /// In en, this message translates to:
  /// **'No users yet — a user appears here after their first login.'**
  String get noUsersYet;

  /// Footnote on the admin pages explaining where the admin role is managed.
  ///
  /// In en, this message translates to:
  /// **'Admins always see every library. The admin role itself is assigned in the identity provider (e.g. Keycloak).'**
  String get adminRoleNote;

  /// Toast shown when toggling library access or visibility failed on the server.
  ///
  /// In en, this message translates to:
  /// **'Could not save the change'**
  String get changeNotSaved;

  /// Confirmation toast shown when a management task was triggered on the server.
  ///
  /// In en, this message translates to:
  /// **'Started: {task}'**
  String taskStarted(String task);

  /// Toast shown when a management task could not be triggered on the server.
  ///
  /// In en, this message translates to:
  /// **'Failed: {task}'**
  String taskFailed(String task);

  /// In menu archor an item when clicked go to show of that item.
  ///
  /// In en, this message translates to:
  /// **'Go to show'**
  String get goToShow;

  /// In context menu an item when clicked navigates to the artist page.
  ///
  /// In en, this message translates to:
  /// **'Go to artist'**
  String get goToArtist;

  /// In context menu of a book, navigates to the author page.
  ///
  /// In en, this message translates to:
  /// **'Go to author'**
  String get goToAuthor;

  /// Button on the book page that starts audiobook playback.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get listen;

  /// Button on the book page that opens the epub reader.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get read;

  /// Button on the book page that opens the reader with read-aloud audio.
  ///
  /// In en, this message translates to:
  /// **'Read aloud'**
  String get readAloud;

  /// Title of the sheet asking whether to listen, read or read along.
  ///
  /// In en, this message translates to:
  /// **'How do you want to read this?'**
  String get howDoYouWantToRead;

  /// Button on the book page for a book that hasn't been started yet.
  ///
  /// In en, this message translates to:
  /// **'Start reading'**
  String get startReading;

  /// Button on the book page for a book that is already in progress.
  ///
  /// In en, this message translates to:
  /// **'Continue reading'**
  String get continueReading;

  /// Heading above the audiobook chapter list.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chapters;

  /// Fallback chapter title prefix, e.g. 'Chapter 5'.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// Heading above the podcast episode list.
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get episodes;

  /// Title of the add-podcast sheet and its toolbar action.
  ///
  /// In en, this message translates to:
  /// **'Add podcast'**
  String get addPodcast;

  /// Hint text in the add-podcast input field.
  ///
  /// In en, this message translates to:
  /// **'Search, or paste a feed URL'**
  String get addPodcastHint;

  /// Snackbar when the subscribe mutation failed.
  ///
  /// In en, this message translates to:
  /// **'Could not subscribe to this feed'**
  String get subscribeFailed;

  /// Menu item on the podcast page.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribe'**
  String get unsubscribe;

  /// Tooltip on the episode download button.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// Text above recently watched media
  ///
  /// In en, this message translates to:
  /// **'Continue watching'**
  String get watchNext;

  /// Season with a number of the season after
  ///
  /// In en, this message translates to:
  /// **'Season {number}'**
  String season(int number);

  /// Episode with a number of the episode after
  ///
  /// In en, this message translates to:
  /// **'Episode {number}'**
  String episode(int number);

  /// The firtst letter of the word episode. After this is the episode number.
  ///
  /// In en, this message translates to:
  /// **'E{number}'**
  String episodePrefix(int number);

  /// Shown on the episode page when the episode shares one media file with other episodes, e.g. 'Combined file with E7'.
  ///
  /// In en, this message translates to:
  /// **'Combined file with {others}'**
  String combinedFileWith(String others);

  /// Title shown when the server cannot be reached
  ///
  /// In en, this message translates to:
  /// **'Server unreachable'**
  String get serverUnreachable;

  /// Button label to navigate back to the server list
  ///
  /// In en, this message translates to:
  /// **'Back to server overview'**
  String get backToServerOverview;

  /// Close a dialog
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @json.
  ///
  /// In en, this message translates to:
  /// **'JSON'**
  String get json;

  /// No description provided for @rawData.
  ///
  /// In en, this message translates to:
  /// **'Raw data'**
  String get rawData;

  /// No description provided for @nodes.
  ///
  /// In en, this message translates to:
  /// **'Nodes'**
  String get nodes;

  /// No description provided for @server.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get server;

  /// Subtitle of the Server entry in the settings list
  ///
  /// In en, this message translates to:
  /// **'Nodes, activity and queued work'**
  String get serverSettingsSubtitle;

  /// No description provided for @languageSettings.
  ///
  /// In en, this message translates to:
  /// **'Language settings'**
  String get languageSettings;

  /// Label on the login button
  ///
  /// In en, this message translates to:
  /// **'Sign in with {serverName}'**
  String loginButton(Object serverName);

  /// Title of the playback settings subpage
  ///
  /// In en, this message translates to:
  /// **'Playback settings'**
  String get playbackSettings;

  /// Label for the direct play toggle
  ///
  /// In en, this message translates to:
  /// **'Direct play'**
  String get directPlay;

  /// Subtitle for the direct play toggle
  ///
  /// In en, this message translates to:
  /// **'Stream the original file without transcoding'**
  String get directPlayDescription;

  /// Label for the auto-skip-intro toggle
  ///
  /// In en, this message translates to:
  /// **'Skip intros automatically'**
  String get autoSkipIntro;

  /// Subtitle for the auto-skip-intro toggle
  ///
  /// In en, this message translates to:
  /// **'Jump past detected intros when you carry on with the next episode'**
  String get autoSkipIntroDescription;

  /// Overlay button shown during a detected intro
  ///
  /// In en, this message translates to:
  /// **'Skip intro'**
  String get skipIntro;

  /// Skip-intro button while auto-skip counts down
  ///
  /// In en, this message translates to:
  /// **'Skip intro ({seconds})'**
  String skipIntroCountdown(int seconds);

  /// Overlay button shown during the closing credits
  ///
  /// In en, this message translates to:
  /// **'Next episode'**
  String get nextEpisode;

  /// Heading of the ended state shown when a play queue has played out
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get queueEndedTitle;

  /// Button on the video ended state: replay the episode/movie from the start
  ///
  /// In en, this message translates to:
  /// **'Watch again'**
  String get watchAgain;

  /// Button on the audio ended state: replay the album/book/podcast queue from the start
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get playAgain;

  /// Button on the video ended state of an episode: leave the ended state, the page shows its cover again
  ///
  /// In en, this message translates to:
  /// **'Back to the show'**
  String get backToShow;

  /// Button on the video ended state of a movie: leave the ended state, the page shows its cover again
  ///
  /// In en, this message translates to:
  /// **'Back to the library'**
  String get backToLibrary;

  /// Header above the suggestions on the ended state
  ///
  /// In en, this message translates to:
  /// **'You might also like'**
  String get youMightAlsoLike;

  /// Header above other albums by the artist whose album just finished
  ///
  /// In en, this message translates to:
  /// **'More from {artist}'**
  String moreFromArtist(String artist);

  /// Header above the next book of the series the finished audiobook belongs to
  ///
  /// In en, this message translates to:
  /// **'Next in the series'**
  String get nextInSeries;

  /// Header above the next unplayed episode of the podcast that just finished
  ///
  /// In en, this message translates to:
  /// **'Next unplayed episode'**
  String get nextUnplayedEpisode;

  /// Title of the server list / home page
  ///
  /// In en, this message translates to:
  /// **'Servers'**
  String get servers;

  /// Shown when the recently watched list is empty
  ///
  /// In en, this message translates to:
  /// **'No recent items'**
  String get noRecentItems;

  /// Shown when a season cannot be found
  ///
  /// In en, this message translates to:
  /// **'No season'**
  String get noSeason;

  /// Shown when a show has no seasons
  ///
  /// In en, this message translates to:
  /// **'No seasons found'**
  String get noSeasonsFound;

  /// Label for the automatic audio track option
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get trackAuto;

  /// Label for the 'no subtitle' option
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get trackNone;

  /// Shown when a show cannot be found
  ///
  /// In en, this message translates to:
  /// **'No show found'**
  String get noShowFound;

  /// Instructions shown on Android TV during device authorization flow
  ///
  /// In en, this message translates to:
  /// **'Go to the URL below on another device and enter the code:'**
  String get deviceFlowInstructions;

  /// Label for the transcode toggle in playback settings
  ///
  /// In en, this message translates to:
  /// **'Transcode'**
  String get transcode;

  /// Subtitle for the transcode toggle
  ///
  /// In en, this message translates to:
  /// **'Re-encode the stream server-side (always on for web)'**
  String get transcodeDescription;

  /// Title of the maximum video quality picker
  ///
  /// In en, this message translates to:
  /// **'Maximum quality'**
  String get maxQuality;

  /// Subtitle for the maximum video quality picker
  ///
  /// In en, this message translates to:
  /// **'Highest quality the server prepares for you'**
  String get maxQualityDescription;

  /// Value of the quality picker meaning: no cap
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get qualityAuto;

  /// Button label to start playback
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// Shuffle toggle / shuffle-play action
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get shuffle;

  /// Section header for the list of tracks on an album page
  ///
  /// In en, this message translates to:
  /// **'Songs'**
  String get songs;

  /// Section header for the list of albums on an artist page
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get albums;

  /// Section header for the list of books on a person page
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get books;

  /// Podcast overflow menu: sort the episode list newest to oldest
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get newestFirst;

  /// Podcast overflow menu: sort the episode list oldest to newest
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get oldestFirst;

  /// Snackbar shown when saving the podcast episode sort order failed
  ///
  /// In en, this message translates to:
  /// **'Could not change the sort order'**
  String get sortOrderFailed;

  /// Library sort field: item name; clicking again flips the direction
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortByName;

  /// Library sort field: date the item was added; clicking again flips the direction
  ///
  /// In en, this message translates to:
  /// **'Date added'**
  String get sortByDateAdded;

  /// Library sort field: release year; clicking again flips the direction
  ///
  /// In en, this message translates to:
  /// **'Release year'**
  String get sortByReleaseYear;

  /// Browse category for the artists in a music library (also used in Android Auto)
  ///
  /// In en, this message translates to:
  /// **'Artists'**
  String get artists;

  /// Android Auto browse item that lists the available music libraries to pick from
  ///
  /// In en, this message translates to:
  /// **'Switch library'**
  String get switchLibrary;

  /// Section header for the description of an album or artist
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// Tab label in the music player for previously played tracks
  ///
  /// In en, this message translates to:
  /// **'BACK TO'**
  String get previousTracks;

  /// Tab label in the music player for upcoming tracks
  ///
  /// In en, this message translates to:
  /// **'UP NEXT'**
  String get upNext;

  /// Shown in the music player when there are no previously played tracks
  ///
  /// In en, this message translates to:
  /// **'No previous tracks'**
  String get noPreviousTracks;

  /// Shown in the music player when there are no upcoming tracks
  ///
  /// In en, this message translates to:
  /// **'No upcoming tracks'**
  String get noNextTracks;

  /// Section header for the list of actors in a movie, show or episode
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get cast;

  /// Section header above the strip of shows comparable to the one on screen
  ///
  /// In en, this message translates to:
  /// **'Related shows'**
  String get relatedShows;

  /// Menu item / dialog title for setting a personal 1-10 rating on a media item
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// Compact display of a 1-10 rating next to the stars
  ///
  /// In en, this message translates to:
  /// **'{value}/10'**
  String ratingValue(int value);

  /// Toast shown when saving a rating to the server fails
  ///
  /// In en, this message translates to:
  /// **'Could not save your rating'**
  String get ratingFailed;

  /// Section header on a person page listing the movies and shows they appear in
  ///
  /// In en, this message translates to:
  /// **'Appears in'**
  String get appearsIn;

  /// Section header on a person page listing albums they are credited on without being the album artist (compilations, guest appearances)
  ///
  /// In en, this message translates to:
  /// **'Appears on'**
  String get appearsOn;

  /// Shown on the person page when the person does not exist or is not accessible
  ///
  /// In en, this message translates to:
  /// **'Person not found'**
  String get personNotFound;

  /// Toggle expanding a clamped long description to its full text
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// Section header on the artist page for the user's most played tracks
  ///
  /// In en, this message translates to:
  /// **'Most played'**
  String get mostPlayedTracks;

  /// Section header on the artist page for the user's most recently played tracks
  ///
  /// In en, this message translates to:
  /// **'Last played'**
  String get recentlyPlayedTracks;

  /// Section header on the artist page for the user's highest rated tracks
  ///
  /// In en, this message translates to:
  /// **'Highest rated'**
  String get highestRatedTracks;

  /// Library view switch: the carousel-based discover view
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get viewDiscover;

  /// In context menu an item when clicked navigates to the album page.
  ///
  /// In en, this message translates to:
  /// **'Go to album'**
  String get goToAlbum;

  /// Browse kind pill: list the albums of a music library
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get browseKindAlbums;

  /// Browse kind pill: list the artists of a music library
  ///
  /// In en, this message translates to:
  /// **'Artists'**
  String get browseKindArtists;

  /// Browse kind pill: list every track of a music library
  ///
  /// In en, this message translates to:
  /// **'Tracks'**
  String get browseKindTracks;

  /// Browse kind pill: list the shows of a show library
  ///
  /// In en, this message translates to:
  /// **'Shows'**
  String get browseKindShows;

  /// Browse kind pill: list every episode of a show library
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get browseKindEpisodes;

  /// Tooltip of the layout toggle while the list layout is active
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get viewAsGrid;

  /// Tooltip of the layout toggle while the grid layout is active
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get viewAsList;

  /// Episode sort field: air date; clicking again flips the direction
  ///
  /// In en, this message translates to:
  /// **'Air date'**
  String get sortByAirDate;

  /// Library view switch: the sortable grid view
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get viewBrowse;

  /// About page: link to the Ister project website
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get projectWebsite;

  /// About page: link to the Ister GitHub organisation
  ///
  /// In en, this message translates to:
  /// **'Source code on GitHub'**
  String get projectSourceCode;

  /// Tooltip/semantics of a tappable carousel header opening the row's full vertical list
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get showAll;

  /// Android Auto: folder closing the albums tab that opens the full alphabetical album list
  ///
  /// In en, this message translates to:
  /// **'All albums'**
  String get allAlbums;

  /// Android Auto: section title of the full book list below the discover groups
  ///
  /// In en, this message translates to:
  /// **'All books'**
  String get allBooks;

  /// Android Auto: section title of the full podcast list below the discover groups
  ///
  /// In en, this message translates to:
  /// **'All podcasts'**
  String get allPodcasts;

  /// Discover row of the library's newest items
  ///
  /// In en, this message translates to:
  /// **'Recently added'**
  String get recentlyAdded;

  /// Discover row of the user's most recently played items
  ///
  /// In en, this message translates to:
  /// **'Last played'**
  String get recentlyPlayed;

  /// Discover row of the user's most played items
  ///
  /// In en, this message translates to:
  /// **'Most played'**
  String get mostPlayed;

  /// Discover row of the user's highest rated items
  ///
  /// In en, this message translates to:
  /// **'Highest rated'**
  String get highestRated;

  /// Discover row of the user's most recently read books or series
  ///
  /// In en, this message translates to:
  /// **'Recently read'**
  String get recentlyRead;

  /// Tooltip/semantics label for the play-count badge in the most-played track list
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Played once} other{Played {count} times}}'**
  String playCountTimes(int count);

  /// Toggle expanding a collapsed track list to all its items
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// Relative time in the last-played track list for plays within the past hour
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get playedJustNow;

  /// Menu entry and sheet title: the dates and times the user played one media item
  ///
  /// In en, this message translates to:
  /// **'Playback history'**
  String get playbackHistory;

  /// Action in the playback-history sheet that records a play at the current moment
  ///
  /// In en, this message translates to:
  /// **'Mark as played just now'**
  String get markPlayedNow;

  /// Empty state of the playback-history sheet
  ///
  /// In en, this message translates to:
  /// **'Not played yet'**
  String get playbackHistoryEmpty;

  /// Hint under a book's single history entry: deleting it clears the reading position
  ///
  /// In en, this message translates to:
  /// **'Deleting removes your reading progress.'**
  String get playbackHistoryDeleteBookHint;

  /// Tooltip of the delete button on one playback-history entry
  ///
  /// In en, this message translates to:
  /// **'Delete entry'**
  String get deleteHistoryEntry;

  /// Compact relative time: hours
  ///
  /// In en, this message translates to:
  /// **'{count} hr ago'**
  String hoursAgoShort(int count);

  /// Compact relative time: days
  ///
  /// In en, this message translates to:
  /// **'{count} d ago'**
  String daysAgoShort(int count);

  /// Compact relative time: weeks
  ///
  /// In en, this message translates to:
  /// **'{count} wk ago'**
  String weeksAgoShort(int count);

  /// Compact relative time: months
  ///
  /// In en, this message translates to:
  /// **'{count} mo ago'**
  String monthsAgoShort(int count);

  /// Compact relative time: years
  ///
  /// In en, this message translates to:
  /// **'{count} yr ago'**
  String yearsAgoShort(int count);

  /// Toggle collapsing an expanded long description back to a few lines
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// Header above the tracks of one disc on a multi-disc album page
  ///
  /// In en, this message translates to:
  /// **'Disc {number}'**
  String discHeader(int number);

  /// Number of songs on an album, shown next to the play button
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 song} other{{count} songs}}'**
  String trackCount(int count);

  /// Album summary next to the play button: song count and total duration
  ///
  /// In en, this message translates to:
  /// **'{tracks} • {duration}'**
  String albumStats(String tracks, String duration);

  /// Number of episodes a person appears in, shown on the show tile in their filmography
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 episode} other{{count} episodes}}'**
  String episodeCount(int count);

  /// Number of albums by a person, shown in the person page hero subtitle
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 album} other{{count} albums}}'**
  String albumCount(int count);

  /// Number of books by a person, shown in the person page hero subtitle
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book} other{{count} books}}'**
  String bookCount(int count);

  /// Number of movies a person appears in, shown in the person page hero subtitle
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 movie} other{{count} movies}}'**
  String movieCount(int count);

  /// Number of shows a person appears in, shown in the person page hero subtitle
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 show} other{{count} shows}}'**
  String showCount(int count);

  /// Search field hint and page title
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Shown when a search returns nothing
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noResults;

  /// Label for a movie search result
  ///
  /// In en, this message translates to:
  /// **'Movie'**
  String get movie;

  /// Label for a show search result
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// Label for a person/artist search result
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get artist;

  /// Type label (badge) for an episode search result
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get typeEpisode;

  /// Type label (badge) for a person search result
  ///
  /// In en, this message translates to:
  /// **'Person'**
  String get typePerson;

  /// Type label (badge) for an album search result
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get typeAlbum;

  /// Type label (badge) for a track search result
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get typeTrack;

  /// Small hint on a search result when the query matched the description rather than the title
  ///
  /// In en, this message translates to:
  /// **'In description'**
  String get searchInDescription;

  /// Toggle option to search across every library
  ///
  /// In en, this message translates to:
  /// **'All libraries'**
  String get searchAllLibraries;

  /// Context menu action to append an item to the play queue
  ///
  /// In en, this message translates to:
  /// **'Add to queue'**
  String get addToQueue;

  /// Action to remove an item from the play queue
  ///
  /// In en, this message translates to:
  /// **'Remove from queue'**
  String get removeFromQueue;

  /// Action to play an entire library in shuffled order
  ///
  /// In en, this message translates to:
  /// **'Shuffle play'**
  String get shufflePlay;

  /// Shown when the user tries to play a track that has no media file
  ///
  /// In en, this message translates to:
  /// **'This track can\'t be played yet — it hasn\'t been analysed'**
  String get trackNotPlayable;

  /// Toast shown when an unplayable track is auto-skipped in the queue
  ///
  /// In en, this message translates to:
  /// **'Skipped ‘{title}’ — not analysed yet'**
  String skippedTrackNoFile(String title);

  /// Toast shown when a track is auto-skipped because its stream failed to start (e.g. a server-side transcode that never delivers segments)
  ///
  /// In en, this message translates to:
  /// **'Skipped ‘{title}’ — could not be played'**
  String skippedTrackPlaybackFailed(String title);

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get nowPlaying;

  /// No description provided for @noActiveSessions.
  ///
  /// In en, this message translates to:
  /// **'No active playback sessions'**
  String get noActiveSessions;

  /// No description provided for @queueDepth.
  ///
  /// In en, this message translates to:
  /// **'Depth {depth}'**
  String queueDepth(int depth);

  /// No description provided for @consumers.
  ///
  /// In en, this message translates to:
  /// **'{count} consumers'**
  String consumers(int count);

  /// No description provided for @recentFailures.
  ///
  /// In en, this message translates to:
  /// **'Recent failures'**
  String get recentFailures;

  /// No description provided for @noRecentFailures.
  ///
  /// In en, this message translates to:
  /// **'No recent failures'**
  String get noRecentFailures;

  /// No description provided for @processedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} processed'**
  String processedCount(int count);

  /// No description provided for @failedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} failed'**
  String failedCount(int count);

  /// No description provided for @idle.
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get idle;

  /// No description provided for @busyNow.
  ///
  /// In en, this message translates to:
  /// **'Working on now'**
  String get busyNow;

  /// No description provided for @queuedWork.
  ///
  /// In en, this message translates to:
  /// **'Queued work'**
  String get queuedWork;

  /// No description provided for @allQueuesEmpty.
  ///
  /// In en, this message translates to:
  /// **'All queues are empty'**
  String get allQueuesEmpty;

  /// No description provided for @queueDetails.
  ///
  /// In en, this message translates to:
  /// **'Queue details'**
  String get queueDetails;

  /// No description provided for @serverIdle.
  ///
  /// In en, this message translates to:
  /// **'The server is idle'**
  String get serverIdle;

  /// No description provided for @serverIdleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing is being processed and no work is queued.'**
  String get serverIdleSubtitle;

  /// No description provided for @lastSeenAgo.
  ///
  /// In en, this message translates to:
  /// **'Last seen {time}'**
  String lastSeenAgo(String time);

  /// No description provided for @backgroundTag.
  ///
  /// In en, this message translates to:
  /// **'background'**
  String get backgroundTag;

  /// No description provided for @transcodesTag.
  ///
  /// In en, this message translates to:
  /// **'Transcoding'**
  String get transcodesTag;

  /// No description provided for @activityKindAnalyzeFile.
  ///
  /// In en, this message translates to:
  /// **'Analyzing media file'**
  String get activityKindAnalyzeFile;

  /// No description provided for @activityKindScan.
  ///
  /// In en, this message translates to:
  /// **'Scanning for new files'**
  String get activityKindScan;

  /// No description provided for @activityKindAnalyzeLibrary.
  ///
  /// In en, this message translates to:
  /// **'Refreshing metadata'**
  String get activityKindAnalyzeLibrary;

  /// No description provided for @activityKindMetadata.
  ///
  /// In en, this message translates to:
  /// **'Fetching metadata'**
  String get activityKindMetadata;

  /// No description provided for @activityKindImportFiles.
  ///
  /// In en, this message translates to:
  /// **'Importing files'**
  String get activityKindImportFiles;

  /// No description provided for @activityKindArtwork.
  ///
  /// In en, this message translates to:
  /// **'Processing artwork'**
  String get activityKindArtwork;

  /// No description provided for @activityKindTranscode.
  ///
  /// In en, this message translates to:
  /// **'Transcoding'**
  String get activityKindTranscode;

  /// No description provided for @activityKindPodcast.
  ///
  /// In en, this message translates to:
  /// **'Updating podcasts'**
  String get activityKindPodcast;

  /// No description provided for @activityKindContinueWatching.
  ///
  /// In en, this message translates to:
  /// **'Updating continue watching'**
  String get activityKindContinueWatching;

  /// No description provided for @activityKindSegments.
  ///
  /// In en, this message translates to:
  /// **'Detecting intros and outros'**
  String get activityKindSegments;

  /// No description provided for @activityKindSearchIndex.
  ///
  /// In en, this message translates to:
  /// **'Updating search index'**
  String get activityKindSearchIndex;

  /// No description provided for @activityKindOther.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get activityKindOther;

  /// No description provided for @activityQueuedAnalyzeFile.
  ///
  /// In en, this message translates to:
  /// **'{count} files to analyze'**
  String activityQueuedAnalyzeFile(int count);

  /// No description provided for @activityQueuedScan.
  ///
  /// In en, this message translates to:
  /// **'{count} scan jobs waiting'**
  String activityQueuedScan(int count);

  /// No description provided for @activityQueuedMetadata.
  ///
  /// In en, this message translates to:
  /// **'{count} items awaiting metadata'**
  String activityQueuedMetadata(int count);

  /// No description provided for @activityQueuedArtwork.
  ///
  /// In en, this message translates to:
  /// **'{count} images to process'**
  String activityQueuedArtwork(int count);

  /// No description provided for @activityQueuedTranscode.
  ///
  /// In en, this message translates to:
  /// **'{count} transcode jobs waiting'**
  String activityQueuedTranscode(int count);

  /// No description provided for @activityQueuedSegments.
  ///
  /// In en, this message translates to:
  /// **'{count} seasons to check for intros'**
  String activityQueuedSegments(int count);

  /// No description provided for @activityQueuedGeneric.
  ///
  /// In en, this message translates to:
  /// **'{count} waiting — {label}'**
  String activityQueuedGeneric(int count, String label);

  /// No description provided for @activityStepProbe.
  ///
  /// In en, this message translates to:
  /// **'Reading streams'**
  String get activityStepProbe;

  /// No description provided for @activityStepCrop.
  ///
  /// In en, this message translates to:
  /// **'Detecting black bars'**
  String get activityStepCrop;

  /// No description provided for @activityStepSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Extracting subtitles'**
  String get activityStepSubtitles;

  /// No description provided for @activityStepBoundaries.
  ///
  /// In en, this message translates to:
  /// **'Finding episode boundaries'**
  String get activityStepBoundaries;

  /// No description provided for @activityStepStill.
  ///
  /// In en, this message translates to:
  /// **'Creating background still'**
  String get activityStepStill;

  /// No description provided for @activityStepFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Fingerprinting audio'**
  String get activityStepFingerprint;

  /// No description provided for @activityStepMatch.
  ///
  /// In en, this message translates to:
  /// **'Matching intros and outros'**
  String get activityStepMatch;

  /// No description provided for @activityStepTranscode.
  ///
  /// In en, this message translates to:
  /// **'Transcoding'**
  String get activityStepTranscode;

  /// No description provided for @relativeSecondsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}s ago'**
  String relativeSecondsAgo(int count);

  /// No description provided for @relativeMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String relativeMinutesAgo(int count);

  /// No description provided for @relativeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} hr ago'**
  String relativeHoursAgo(int count);

  /// No description provided for @relativeDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String relativeDaysAgo(int count);

  /// No description provided for @statePlaying.
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get statePlaying;

  /// No description provided for @statePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get statePaused;

  /// State chip on a now-playing card of a game that is being played right now.
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get activityPlayingChip;

  /// State chip on a now-playing card of a book or comic that is open in a reader right now.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get activityReadingChip;

  /// No description provided for @liveUpdatesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Live updates interrupted — reconnecting'**
  String get liveUpdatesUnavailable;

  /// No description provided for @sessionEnded.
  ///
  /// In en, this message translates to:
  /// **'Session ended'**
  String get sessionEnded;

  /// No description provided for @addToSession.
  ///
  /// In en, this message translates to:
  /// **'Add to session'**
  String get addToSession;

  /// No description provided for @chooseSession.
  ///
  /// In en, this message translates to:
  /// **'Choose a session'**
  String get chooseSession;

  /// No description provided for @playNext.
  ///
  /// In en, this message translates to:
  /// **'Play next'**
  String get playNext;

  /// No description provided for @addToEndOfQueue.
  ///
  /// In en, this message translates to:
  /// **'Add to end of queue'**
  String get addToEndOfQueue;

  /// No description provided for @addedToSession.
  ///
  /// In en, this message translates to:
  /// **'Added to session'**
  String get addedToSession;

  /// No description provided for @addToSessionFailed.
  ///
  /// In en, this message translates to:
  /// **'Adding to session failed'**
  String get addToSessionFailed;

  /// No description provided for @remotePlay.
  ///
  /// In en, this message translates to:
  /// **'Resumed via remote control'**
  String get remotePlay;

  /// No description provided for @remotePause.
  ///
  /// In en, this message translates to:
  /// **'Paused via remote control'**
  String get remotePause;

  /// No description provided for @remoteNext.
  ///
  /// In en, this message translates to:
  /// **'Next via remote control'**
  String get remoteNext;

  /// No description provided for @remotePrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous via remote control'**
  String get remotePrevious;

  /// No description provided for @remoteSeek.
  ///
  /// In en, this message translates to:
  /// **'Position changed via remote control'**
  String get remoteSeek;

  /// No description provided for @remoteSkipToItem.
  ///
  /// In en, this message translates to:
  /// **'Queue item selected via remote control'**
  String get remoteSkipToItem;

  /// No description provided for @remoteQueueChanged.
  ///
  /// In en, this message translates to:
  /// **'Queue updated via remote control'**
  String get remoteQueueChanged;

  /// No description provided for @remoteStop.
  ///
  /// In en, this message translates to:
  /// **'Playback stopped via remote control'**
  String get remoteStop;

  /// Tooltip/label for the stop button that ends the session and dismisses the mini player
  ///
  /// In en, this message translates to:
  /// **'Stop playback'**
  String get stopPlayback;

  /// No description provided for @repeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeat;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearSearch;

  /// No description provided for @removeCondition.
  ///
  /// In en, this message translates to:
  /// **'Remove condition'**
  String get removeCondition;

  /// No description provided for @decrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get decrease;

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get increase;

  /// No description provided for @changeFolder.
  ///
  /// In en, this message translates to:
  /// **'Change folder'**
  String get changeFolder;

  /// Tooltip for the overflow (...) button in the player opening the less-used actions sheet
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// Tooltip for the bottom-bar button that scrolls the full player to the queue lists
  ///
  /// In en, this message translates to:
  /// **'Show queue'**
  String get showQueue;

  /// No description provided for @tableOfContents.
  ///
  /// In en, this message translates to:
  /// **'Contents'**
  String get tableOfContents;

  /// No description provided for @readerSettings.
  ///
  /// In en, this message translates to:
  /// **'Reading settings'**
  String get readerSettings;

  /// No description provided for @fontSize.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get fontSize;

  /// No description provided for @readerTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get readerTheme;

  /// No description provided for @readerThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get readerThemeLight;

  /// No description provided for @readerThemeSepia.
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get readerThemeSepia;

  /// No description provided for @readerThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get readerThemeDark;

  /// No description provided for @lineHeight.
  ///
  /// In en, this message translates to:
  /// **'Line spacing'**
  String get lineHeight;

  /// No description provided for @pageMargins.
  ///
  /// In en, this message translates to:
  /// **'Margins'**
  String get pageMargins;

  /// No description provided for @readerFont.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get readerFont;

  /// No description provided for @readerFontStandard.
  ///
  /// In en, this message translates to:
  /// **'Book default'**
  String get readerFontStandard;

  /// No description provided for @readerFontSerif.
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get readerFontSerif;

  /// No description provided for @readerFontSans.
  ///
  /// In en, this message translates to:
  /// **'Sans'**
  String get readerFontSans;

  /// No description provided for @enterFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen'**
  String get enterFullscreen;

  /// No description provided for @exitFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Exit fullscreen'**
  String get exitFullscreen;

  /// No description provided for @couldNotLoadBook.
  ///
  /// In en, this message translates to:
  /// **'Could not load the book'**
  String get couldNotLoadBook;

  /// No description provided for @noReadAloudForChapter.
  ///
  /// In en, this message translates to:
  /// **'This chapter has no read-aloud audio'**
  String get noReadAloudForChapter;

  /// No description provided for @bookMayNotDisplayCorrectly.
  ///
  /// In en, this message translates to:
  /// **'This book has a fixed layout and may not display correctly'**
  String get bookMayNotDisplayCorrectly;

  /// No description provided for @previousChapter.
  ///
  /// In en, this message translates to:
  /// **'Previous chapter'**
  String get previousChapter;

  /// No description provided for @nextChapter.
  ///
  /// In en, this message translates to:
  /// **'Next chapter'**
  String get nextChapter;

  /// No description provided for @couldNotLoadComic.
  ///
  /// In en, this message translates to:
  /// **'Could not load the comic'**
  String get couldNotLoadComic;

  /// No description provided for @pageOfPages.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String pageOfPages(int current, int total);

  /// No description provided for @readingDirectionRtl.
  ///
  /// In en, this message translates to:
  /// **'Read right-to-left (manga)'**
  String get readingDirectionRtl;

  /// No description provided for @pageRangeOfPages.
  ///
  /// In en, this message translates to:
  /// **'Page {from}-{to} of {total}'**
  String pageRangeOfPages(int from, int to, int total);

  /// No description provided for @goToSeries.
  ///
  /// In en, this message translates to:
  /// **'Go to series'**
  String get goToSeries;

  /// No description provided for @volumes.
  ///
  /// In en, this message translates to:
  /// **'Volumes'**
  String get volumes;

  /// No description provided for @fitWidth.
  ///
  /// In en, this message translates to:
  /// **'Fit width'**
  String get fitWidth;

  /// No description provided for @fitPage.
  ///
  /// In en, this message translates to:
  /// **'Fit page'**
  String get fitPage;

  /// No description provided for @pageOverview.
  ///
  /// In en, this message translates to:
  /// **'Pages'**
  String get pageOverview;

  /// No description provided for @spreadModeAuto.
  ///
  /// In en, this message translates to:
  /// **'Pages per view: automatic'**
  String get spreadModeAuto;

  /// No description provided for @spreadModeSingle.
  ///
  /// In en, this message translates to:
  /// **'Pages per view: single'**
  String get spreadModeSingle;

  /// No description provided for @spreadModeDouble.
  ///
  /// In en, this message translates to:
  /// **'Pages per view: double'**
  String get spreadModeDouble;

  /// No description provided for @nextVolume.
  ///
  /// In en, this message translates to:
  /// **'Next volume'**
  String get nextVolume;

  /// No description provided for @readingDirection.
  ///
  /// In en, this message translates to:
  /// **'Reading direction'**
  String get readingDirection;

  /// Segment label for the series' detected reading direction; {direction} is the LTR/RTL abbreviation.
  ///
  /// In en, this message translates to:
  /// **'Default ({direction})'**
  String readingDirectionDefault(String direction);

  /// No description provided for @readingDirectionLtr.
  ///
  /// In en, this message translates to:
  /// **'Left-to-right'**
  String get readingDirectionLtr;

  /// No description provided for @readingDirectionRtlShort.
  ///
  /// In en, this message translates to:
  /// **'Right-to-left'**
  String get readingDirectionRtlShort;

  /// No description provided for @couldNotSaveReadingDirection.
  ///
  /// In en, this message translates to:
  /// **'Could not save the reading direction'**
  String get couldNotSaveReadingDirection;

  /// Per-item credit line naming the external metadata/artwork providers, e.g. "Source: TMDB · Wikipedia".
  ///
  /// In en, this message translates to:
  /// **'Source: {sources}'**
  String sourceAttribution(String sources);

  /// No description provided for @aboutAttributions.
  ///
  /// In en, this message translates to:
  /// **'About & data sources'**
  String get aboutAttributions;

  /// No description provided for @attributionsIntro.
  ///
  /// In en, this message translates to:
  /// **'Metadata and artwork on this server are provided by the following external sources:'**
  String get attributionsIntro;

  /// No description provided for @attributionLicense.
  ///
  /// In en, this message translates to:
  /// **'License: {license}'**
  String attributionLicense(String license);

  /// No description provided for @attributionsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The server does not report its data sources yet.'**
  String get attributionsUnavailable;

  /// No description provided for @openSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licenses'**
  String get openSourceLicenses;

  /// Title of the sharing/privacy settings subpage and its tile
  ///
  /// In en, this message translates to:
  /// **'Sharing & privacy'**
  String get sharingSettings;

  /// Subtitle for the sharing settings tile
  ///
  /// In en, this message translates to:
  /// **'Who can see and control what you play'**
  String get sharingSettingsSubtitle;

  /// Section header for who may see your active playback sessions
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get nowPlayingVisibility;

  /// Description under the now-playing visibility section
  ///
  /// In en, this message translates to:
  /// **'Who can see what you are currently playing'**
  String get nowPlayingVisibilityDescription;

  /// Section header for who may remote-control your sessions
  ///
  /// In en, this message translates to:
  /// **'Remote control'**
  String get remoteControlSharing;

  /// Description under the remote-control sharing section
  ///
  /// In en, this message translates to:
  /// **'Who can control your playback from their device'**
  String get remoteControlSharingDescription;

  /// Sharing scope: visible to or controllable by every user
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get sharingScopeEveryone;

  /// Sharing scope: private, nobody but the owner
  ///
  /// In en, this message translates to:
  /// **'Only me'**
  String get sharingScopePrivate;

  /// Sharing scope: only a chosen list of users
  ///
  /// In en, this message translates to:
  /// **'Specific people'**
  String get sharingScopeAllowlist;

  /// Remote-control scope that mirrors the now-playing audience
  ///
  /// In en, this message translates to:
  /// **'Same as now playing'**
  String get sharingScopeSameAsNowPlaying;

  /// Header above the user allowlist selector
  ///
  /// In en, this message translates to:
  /// **'Choose people'**
  String get sharingChoosePeople;

  /// Shown when the server has no other users to pick for an allowlist
  ///
  /// In en, this message translates to:
  /// **'There are no other users to share with yet.'**
  String get sharingNoOtherUsers;

  /// Error shown when the sharing settings fail to load (e.g. older server)
  ///
  /// In en, this message translates to:
  /// **'Could not load sharing settings.'**
  String get sharingCouldNotLoad;

  /// Error shown when saving sharing settings fails
  ///
  /// In en, this message translates to:
  /// **'Could not save sharing settings'**
  String get sharingCouldNotSave;

  /// Title of the per-session remote-control sharing sheet
  ///
  /// In en, this message translates to:
  /// **'Who can control this session'**
  String get sessionSharingTitle;

  /// Per-session option to fall back to the account-level remote-control setting
  ///
  /// In en, this message translates to:
  /// **'Use my default'**
  String get sessionSharingUseDefault;

  /// Menu action opening the per-session sharing sheet
  ///
  /// In en, this message translates to:
  /// **'Share this session'**
  String get shareThisSession;

  /// Name of the sleep timer feature; button tooltip, sheet title and settings tile
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get sleepTimer;

  /// Preset chip label for a sleep timer duration
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sleepTimerMinutes(int minutes);

  /// Countdown line in the sleep timer sheet, e.g. '14:59 remaining'
  ///
  /// In en, this message translates to:
  /// **'{time} remaining'**
  String sleepTimerRemaining(String time);

  /// Button that cancels a running sleep timer
  ///
  /// In en, this message translates to:
  /// **'Cancel timer'**
  String get sleepTimerCancel;

  /// Button that adds 15 minutes to a running sleep timer
  ///
  /// In en, this message translates to:
  /// **'+15 min'**
  String get sleepTimerExtend;

  /// Chip opening a dialog to enter a custom sleep timer duration
  ///
  /// In en, this message translates to:
  /// **'Custom…'**
  String get sleepTimerCustom;

  /// Title of the custom sleep timer duration dialog
  ///
  /// In en, this message translates to:
  /// **'Custom duration'**
  String get sleepTimerCustomDuration;

  /// Label of the minutes input in the custom duration dialog
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get sleepTimerMinutesLabel;

  /// Settings switch enabling the automatic sleep timer window
  ///
  /// In en, this message translates to:
  /// **'Automatic sleep timer'**
  String get sleepTimerAuto;

  /// Subtitle explaining the automatic sleep timer switch
  ///
  /// In en, this message translates to:
  /// **'Start the sleep timer automatically when playback begins between these times'**
  String get sleepTimerAutoDescription;

  /// Settings tile for the start of the automatic sleep timer window
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get sleepTimerFrom;

  /// Settings tile for the end of the automatic sleep timer window
  ///
  /// In en, this message translates to:
  /// **'Until'**
  String get sleepTimerUntil;

  /// Settings card for what an automatically started sleep timer counts: a duration or a number of items
  ///
  /// In en, this message translates to:
  /// **'Default timer'**
  String get sleepTimerDefault;

  /// Item-count preset chip on the sleep timer settings page, where no item is playing yet
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String sleepTimerItemsPreset(int count);

  /// Note that sleep timer settings are not synced to the server
  ///
  /// In en, this message translates to:
  /// **'Applies to this device only'**
  String get sleepTimerDeviceOnly;

  /// Settings switch enabling the 10-foot UI (focus highlights, directional navigation) on desktop, e.g. HTPCs and SteamOS devices
  ///
  /// In en, this message translates to:
  /// **'TV / controller mode'**
  String get tvModeTitle;

  /// Subtitle of the TV mode switch
  ///
  /// In en, this message translates to:
  /// **'Navigate with a remote or game controller; detected automatically on SteamOS'**
  String get tvModeSubtitle;

  /// Snackbar shown after flipping the TV mode switch
  ///
  /// In en, this message translates to:
  /// **'Takes full effect after restarting the app'**
  String get tvModeRestartNote;

  /// Snackbar shown when a sleep timer is armed, manually or automatically
  ///
  /// In en, this message translates to:
  /// **'Sleep timer started: playback pauses in {minutes} min'**
  String sleepTimerStartedMessage(int minutes);

  /// Snackbar shown when the sleep timer runs out and stops playback
  ///
  /// In en, this message translates to:
  /// **'Sleep timer ended: playback paused'**
  String get sleepTimerExpiredMessage;

  /// Heading above the duration presets in the sleep timer sheet
  ///
  /// In en, this message translates to:
  /// **'After a while'**
  String get sleepTimerAfterDuration;

  /// Heading above the item-count presets in the sleep timer sheet
  ///
  /// In en, this message translates to:
  /// **'After a number of items'**
  String get sleepTimerAfterItems;

  /// Preset chip for stopping after a number of media items
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This item} other{{count} items}}'**
  String sleepTimerItems(int count);

  /// Status line in the sleep timer sheet while counting items
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item left} other{{count} items left}}'**
  String sleepTimerItemsRemaining(int count);

  /// Compact badge under the player's sleep timer button while counting items
  ///
  /// In en, this message translates to:
  /// **'{count}×'**
  String sleepTimerItemsShort(int count);

  /// Label of the input in the custom item-count dialog
  ///
  /// In en, this message translates to:
  /// **'Number of items'**
  String get sleepTimerItemsCount;

  /// Snackbar shown when an item-counting sleep timer is armed
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Sleep timer started: playback pauses after this item} other{Sleep timer started: playback pauses after {count} items}}'**
  String sleepTimerItemsStartedMessage(int count);

  /// Tooltip/label of the filter button in the library browse bar
  ///
  /// In en, this message translates to:
  /// **'Custom filter'**
  String get customFilter;

  /// Filter builder: AND mode of a group
  ///
  /// In en, this message translates to:
  /// **'Match all of the following'**
  String get filterMatchAll;

  /// Filter builder: OR mode of a group
  ///
  /// In en, this message translates to:
  /// **'Match any of the following'**
  String get filterMatchAny;

  /// Filter builder: the + button tooltip
  ///
  /// In en, this message translates to:
  /// **'Add condition'**
  String get filterAddCondition;

  /// Filter builder menu: add a nested condition group
  ///
  /// In en, this message translates to:
  /// **'Add subgroup'**
  String get filterAddSubgroup;

  /// Filter builder menu: remove all conditions
  ///
  /// In en, this message translates to:
  /// **'Clear filter'**
  String get filterClear;

  /// Filter builder: apply button
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get filterApply;

  /// Filter builder menu: save the filter as a named view
  ///
  /// In en, this message translates to:
  /// **'Save as view'**
  String get filterSaveAsView;

  /// Filter builder: label of the maximum-results field
  ///
  /// In en, this message translates to:
  /// **'Limit to'**
  String get filterLimitTo;

  /// Chip showing the active filter with its condition count
  ///
  /// In en, this message translates to:
  /// **'Filter ({count})'**
  String filterActiveChip(int count);

  /// Save-as-view dialog: name field label
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get filterViewNameLabel;

  /// Filter sheet: header of the saved views section
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get filterSavedViews;

  /// Filter sheet: delete a saved view
  ///
  /// In en, this message translates to:
  /// **'Delete view'**
  String get filterDeleteView;

  /// Filter builder: hint of the value input
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get filterValueHint;

  /// Filter builder: hint of a date value input
  ///
  /// In en, this message translates to:
  /// **'YYYY-MM-DD'**
  String get filterDateHint;

  /// Filter builder: boolean value true
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get filterValueTrue;

  /// Filter builder: boolean value false
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get filterValueFalse;

  /// Play the filtered results as a queue
  ///
  /// In en, this message translates to:
  /// **'Play results'**
  String get filterPlayResults;

  /// Snackbar when createSavedView fails
  ///
  /// In en, this message translates to:
  /// **'Saving the view failed'**
  String get filterViewSaveFailed;

  /// Turn the active browse filter into a smart playlist
  ///
  /// In en, this message translates to:
  /// **'Save as playlist'**
  String get filterSaveAsPlaylist;

  /// Snackbar after creating a smart playlist from the browse filter
  ///
  /// In en, this message translates to:
  /// **'Playlist \"{name}\" created'**
  String filterPlaylistCreated(String name);

  /// Snackbar action opening the freshly created playlist
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get filterPlaylistOpen;

  /// Snackbar when createPlaylist from the browse filter fails
  ///
  /// In en, this message translates to:
  /// **'Creating the playlist failed'**
  String get filterPlaylistSaveFailed;

  /// Filter field label
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get filterFieldTitle;

  /// Filter field label
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get filterFieldArtistName;

  /// Filter field label
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get filterFieldAlbumName;

  /// Filter field label
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get filterFieldReleaseYear;

  /// Filter field label
  ///
  /// In en, this message translates to:
  /// **'Birth year'**
  String get filterFieldBirthYear;

  /// Filter field label
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get filterFieldGenre;

  /// Filter field label
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get filterFieldRating;

  /// Filter field label
  ///
  /// In en, this message translates to:
  /// **'Play count'**
  String get filterFieldPlayCount;

  /// Filter field label
  ///
  /// In en, this message translates to:
  /// **'Last played'**
  String get filterFieldLastPlayedAt;

  /// Filter field label; value is entered in minutes
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get filterFieldDuration;

  /// Filter field label
  ///
  /// In en, this message translates to:
  /// **'Watched'**
  String get filterFieldWatched;

  /// Filter field label
  ///
  /// In en, this message translates to:
  /// **'Date added'**
  String get filterFieldDateAdded;

  /// Filter operator label
  ///
  /// In en, this message translates to:
  /// **'contains'**
  String get filterOpContains;

  /// Filter operator label
  ///
  /// In en, this message translates to:
  /// **'does not contain'**
  String get filterOpNotContains;

  /// Filter operator label
  ///
  /// In en, this message translates to:
  /// **'is'**
  String get filterOpEquals;

  /// Filter operator label
  ///
  /// In en, this message translates to:
  /// **'is not'**
  String get filterOpNotEquals;

  /// Filter operator label
  ///
  /// In en, this message translates to:
  /// **'less than'**
  String get filterOpLessThan;

  /// Filter operator label
  ///
  /// In en, this message translates to:
  /// **'greater than'**
  String get filterOpGreaterThan;

  /// Filter operator label
  ///
  /// In en, this message translates to:
  /// **'before'**
  String get filterOpBefore;

  /// Filter operator label
  ///
  /// In en, this message translates to:
  /// **'after'**
  String get filterOpAfter;

  /// Filter operator label; the value is a number of days
  ///
  /// In en, this message translates to:
  /// **'in the last (days)'**
  String get filterOpInLastDays;

  /// Filter operator label
  ///
  /// In en, this message translates to:
  /// **'is set'**
  String get filterOpIsSet;

  /// Filter operator label
  ///
  /// In en, this message translates to:
  /// **'is not set'**
  String get filterOpIsNotSet;

  /// Action to start following another device's playback session on this device
  ///
  /// In en, this message translates to:
  /// **'Listen along'**
  String get followListenAlong;

  /// Title of the listen-together sheet, and of the buttons that open it
  ///
  /// In en, this message translates to:
  /// **'Listen together'**
  String get listenTogetherTitle;

  /// Title of the listen-together sheet and its opening buttons when the session plays a movie/episode
  ///
  /// In en, this message translates to:
  /// **'Watch together'**
  String get watchTogetherTitle;

  /// Join button label when the session plays a movie/episode
  ///
  /// In en, this message translates to:
  /// **'Watch along'**
  String get followWatchAlong;

  /// Indicator shown while this device follows a session that plays a movie/episode
  ///
  /// In en, this message translates to:
  /// **'Watching along'**
  String get watchingBadge;

  /// Stop-following button label when the session plays a movie/episode
  ///
  /// In en, this message translates to:
  /// **'Stop watching along'**
  String get stopWatchingAlong;

  /// Indicator shown while this device follows another device's session
  ///
  /// In en, this message translates to:
  /// **'Listening along'**
  String get followingBadge;

  /// Toast when a transport command from a follower is refused by the session owner's sharing settings
  ///
  /// In en, this message translates to:
  /// **'You can\'t control this session'**
  String get followControlDenied;

  /// Toast when starting to follow fails because the session stopped or the caller lost control permission
  ///
  /// In en, this message translates to:
  /// **'Can\'t listen along — this session is no longer available'**
  String get followQueueUnavailable;

  /// Toast when starting to follow fails because the caller's library access does not cover the queue's source
  ///
  /// In en, this message translates to:
  /// **'Can\'t listen along — you don\'t have access to this queue\'s library'**
  String get followNoLibraryAccess;

  /// Toast on a following device when the current item cannot be streamed with this user's library access; the device stays silent until the session owner moves on
  ///
  /// In en, this message translates to:
  /// **'\'{title}\' isn\'t available for you — waiting for the next track'**
  String followTrackNotAvailable(String title);

  /// Toast when the followed session disappears (owner stopped playing or the session timed out)
  ///
  /// In en, this message translates to:
  /// **'Listening along ended — the session stopped'**
  String get followLeaderStopped;

  /// Follower count on a now-playing session card
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 device listening along} other{{count} devices listening along}}'**
  String followersListening(int count);

  /// Empty state of the listeners sheet
  ///
  /// In en, this message translates to:
  /// **'Nobody is listening along right now'**
  String get followersNone;

  /// Error state of the listeners sheet, also shown on a server that does not know the query yet
  ///
  /// In en, this message translates to:
  /// **'Could not load the listeners'**
  String get followersCouldNotLoad;

  /// Fallback name for a follower whose user name the server did not report
  ///
  /// In en, this message translates to:
  /// **'Unknown user'**
  String get followerUnknownUser;

  /// Fallback name for a following device that never registered itself
  ///
  /// In en, this message translates to:
  /// **'Unknown device'**
  String get followerUnknownDevice;

  /// Action that kicks one device off your session
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get followerRemove;

  /// Action that kicks every device of one user off your session
  ///
  /// In en, this message translates to:
  /// **'Remove all their devices'**
  String get followerRemoveUser;

  /// Confirmation before kicking a follower; name is a device or a user name
  ///
  /// In en, this message translates to:
  /// **'Stop {name} from listening along?'**
  String followerRemoveConfirm(String name);

  /// Toast after kicking a follower
  ///
  /// In en, this message translates to:
  /// **'{name} is no longer listening along'**
  String followerRemoved(String name);

  /// Toast when kicking a follower failed
  ///
  /// In en, this message translates to:
  /// **'Could not remove that listener'**
  String get followerRemoveFailed;

  /// Toast on the follower's device after it was kicked off a session
  ///
  /// In en, this message translates to:
  /// **'The session owner ended your listening along'**
  String get followerRemovedByOwner;

  /// Action to leave follow mode on this device
  ///
  /// In en, this message translates to:
  /// **'Stop listening along'**
  String get stopListeningAlong;

  /// Switch on a following device: discipline playback tightly against the leader's clock so both devices can play audibly in the same room
  ///
  /// In en, this message translates to:
  /// **'In sync in the same room'**
  String get tightSyncToggle;

  /// Label of the output-latency slider for tight sync; the user tunes it until the echo between devices disappears (Bluetooth adds unmeasurable delay)
  ///
  /// In en, this message translates to:
  /// **'Audio delay of this device: {ms} ms'**
  String outputLatencySlider(int ms);

  /// Discover row header and playlist list page title
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get playlists;

  /// No description provided for @newPlaylist.
  ///
  /// In en, this message translates to:
  /// **'New playlist'**
  String get newPlaylist;

  /// No description provided for @editPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Edit playlist'**
  String get editPlaylist;

  /// No description provided for @deletePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Delete playlist'**
  String get deletePlaylist;

  /// No description provided for @deletePlaylistConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete playlist \'{name}\'? Anything currently playing keeps playing.'**
  String deletePlaylistConfirm(String name);

  /// No description provided for @playlistName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get playlistName;

  /// No description provided for @smartPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Smart playlist'**
  String get smartPlaylist;

  /// No description provided for @smartPlaylistDescription.
  ///
  /// In en, this message translates to:
  /// **'The contents follow a filter you define'**
  String get smartPlaylistDescription;

  /// No description provided for @manualPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Playlist'**
  String get manualPlaylist;

  /// No description provided for @manualPlaylistDescription.
  ///
  /// In en, this message translates to:
  /// **'You pick the items yourself'**
  String get manualPlaylistDescription;

  /// No description provided for @addToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to playlist'**
  String get addToPlaylist;

  /// No description provided for @addedToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Added to playlist'**
  String get addedToPlaylist;

  /// No description provided for @addToPlaylistFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not add to the playlist'**
  String get addToPlaylistFailed;

  /// No description provided for @noPlaylistsYet.
  ///
  /// In en, this message translates to:
  /// **'No playlists yet'**
  String get noPlaylistsYet;

  /// No description provided for @playlistEmpty.
  ///
  /// In en, this message translates to:
  /// **'This playlist is empty. Add items from their context menu.'**
  String get playlistEmpty;

  /// No description provided for @playlistItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String playlistItemCount(int count);

  /// No description provided for @removeFromPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Remove from playlist'**
  String get removeFromPlaylist;

  /// No description provided for @editFilter.
  ///
  /// In en, this message translates to:
  /// **'Edit filter'**
  String get editFilter;

  /// Settings tile + page title for the user's registered devices
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get devicesTitle;

  /// Subtitle of the devices tile on the settings page
  ///
  /// In en, this message translates to:
  /// **'Your devices, play on or hand off to another device'**
  String get devicesSubtitle;

  /// Chip marking the row of the device the app runs on
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get deviceThisDevice;

  /// Last-seen label when the device is online right now
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get deviceOnlineNow;

  /// Last-seen label when the server sent no usable timestamp
  ///
  /// In en, this message translates to:
  /// **'Last online: unknown'**
  String get deviceLastSeenUnknown;

  /// No description provided for @deviceLastSeenMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'Last online {count, plural, =1{1 minute} other{{count} minutes}} ago'**
  String deviceLastSeenMinutesAgo(int count);

  /// No description provided for @deviceLastSeenHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'Last online {count, plural, =1{1 hour} other{{count} hours}} ago'**
  String deviceLastSeenHoursAgo(int count);

  /// No description provided for @deviceLastSeenDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'Last online {count, plural, =1{1 day} other{{count} days}} ago'**
  String deviceLastSeenDaysAgo(int count);

  /// Device row subtitle while that device is playing something
  ///
  /// In en, this message translates to:
  /// **'Now playing: {title}'**
  String deviceNowPlaying(String title);

  /// Menu item + dialog title to rename a device
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get deviceRename;

  /// Menu item + confirm button to remove a device
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get deviceRemove;

  /// No description provided for @deviceRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove device \'{name}\'?'**
  String deviceRemoveConfirm(String name);

  /// No description provided for @deviceRemoveThisDeviceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this device (\'{name}\')? It re-registers itself the next time the app starts.'**
  String deviceRemoveThisDeviceConfirm(String name);

  /// Devices page error state, also shown against older servers
  ///
  /// In en, this message translates to:
  /// **'Could not load devices. The server may not support them yet.'**
  String get deviceCouldNotLoad;

  /// Snackbar when a device rename/remove fails
  ///
  /// In en, this message translates to:
  /// **'Could not save the change.'**
  String get deviceCouldNotSave;

  /// Devices page empty state
  ///
  /// In en, this message translates to:
  /// **'No devices registered yet.'**
  String get deviceNoDevices;

  /// Context action that plays an item on another of your devices
  ///
  /// In en, this message translates to:
  /// **'Play on device…'**
  String get devicePlayOn;

  /// Player menu action that hands the queue off to another device
  ///
  /// In en, this message translates to:
  /// **'Move playback to device…'**
  String get deviceMoveQueue;

  /// Action that makes another of your devices join this queue in follow mode
  ///
  /// In en, this message translates to:
  /// **'Listen along on device…'**
  String get deviceListenAlongOn;

  /// Device picker empty state
  ///
  /// In en, this message translates to:
  /// **'None of your other devices are online.'**
  String get devicePickerNoDevicesOnline;

  /// Snackbar after a device command was accepted
  ///
  /// In en, this message translates to:
  /// **'Sent to {name}'**
  String deviceCommandSent(String name);

  /// Snackbar when the server refuses a device command
  ///
  /// In en, this message translates to:
  /// **'The device did not accept the command. It may have just gone offline.'**
  String get deviceCommandFailed;

  /// Listen-together action that pulls the session's queue from the device playing it to this device
  ///
  /// In en, this message translates to:
  /// **'Play on this device'**
  String get devicePullQueueHere;

  /// Snackbar after the pull request was delivered to the playing device
  ///
  /// In en, this message translates to:
  /// **'Moving playback to this device…'**
  String get devicePullRequested;

  /// No description provided for @playbackStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Playback could not be started. Check the connection and try again.'**
  String get playbackStartFailed;

  /// Snackbar when playback is requested for an item whose media file has not been analyzed yet
  ///
  /// In en, this message translates to:
  /// **'This item cannot be played yet — the media file is still being processed.'**
  String get mediaNotReady;

  /// Tooltip of the pause button in the video controls
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// Tooltip of the next-item button in the video controls
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get skipNext;

  /// Tooltip of the previous-item button in the video controls
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get skipPrevious;

  /// Tooltip of the track-selection menu button in the video controls
  ///
  /// In en, this message translates to:
  /// **'Audio & subtitles'**
  String get audioAndSubtitles;

  /// Submenu header for audio track selection
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get audioTrackLabel;

  /// Submenu header for subtitle track selection
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get subtitlesTrackLabel;

  /// Tooltip of the mute button in the video controls
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get mute;

  /// Tooltip of the unmute button in the video controls
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get unmute;

  /// Disabled track-menu entry when the file only has image-based subtitles of a kind the server cannot serve (e.g. DVB)
  ///
  /// In en, this message translates to:
  /// **'Subtitles not supported (image-based)'**
  String get subtitlesUnsupportedImageBased;

  /// Snackbar when the picture-based (Blu-ray/DVD) subtitle track the viewer picked could not be fetched from the server
  ///
  /// In en, this message translates to:
  /// **'Could not load these subtitles'**
  String get subtitlesBitmapLoadFailed;

  /// Tooltip of the zoom button when the video is letterboxed (activating crops it to fill)
  ///
  /// In en, this message translates to:
  /// **'Fill screen'**
  String get zoomToFill;

  /// Tooltip of the zoom button when the video fills the surface (activating restores letterboxed fit)
  ///
  /// In en, this message translates to:
  /// **'Fit to screen'**
  String get zoomToFit;

  /// Snackbar after requesting an episode download.
  ///
  /// In en, this message translates to:
  /// **'Download started — the episode appears shortly'**
  String get fetchToServerStarted;

  /// Snackbar when requesting an episode download failed.
  ///
  /// In en, this message translates to:
  /// **'Download request failed'**
  String get fetchToServerFailed;

  /// Podcast episode action: the server downloads the episode audio into its cache
  ///
  /// In en, this message translates to:
  /// **'Fetch to server'**
  String get fetchToServer;

  /// No description provided for @downloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloads;

  /// No description provided for @downloadsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Media stored on this device'**
  String get downloadsSubtitle;

  /// No description provided for @downloadSettings.
  ///
  /// In en, this message translates to:
  /// **'Download settings'**
  String get downloadSettings;

  /// No description provided for @downloadAlbum.
  ///
  /// In en, this message translates to:
  /// **'Download album'**
  String get downloadAlbum;

  /// No description provided for @downloadAudiobook.
  ///
  /// In en, this message translates to:
  /// **'Download audiobook'**
  String get downloadAudiobook;

  /// No description provided for @downloadNextUnwatched.
  ///
  /// In en, this message translates to:
  /// **'Download next unwatched…'**
  String get downloadNextUnwatched;

  /// No description provided for @downloadNextUnlistened.
  ///
  /// In en, this message translates to:
  /// **'Download next unlistened…'**
  String get downloadNextUnlistened;

  /// No description provided for @downloadNextDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Download the next episodes'**
  String get downloadNextDialogTitle;

  /// No description provided for @downloadNextDialogHint.
  ///
  /// In en, this message translates to:
  /// **'Number of episodes'**
  String get downloadNextDialogHint;

  /// Snackbar after enqueueing downloads
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item queued for download} other{{count} items queued for download}}'**
  String downloadQueued(int count);

  /// No description provided for @downloadNothingToDownload.
  ///
  /// In en, this message translates to:
  /// **'Nothing to download'**
  String get downloadNothingToDownload;

  /// No description provided for @cancelDownload.
  ///
  /// In en, this message translates to:
  /// **'Cancel download'**
  String get cancelDownload;

  /// No description provided for @removeDownload.
  ///
  /// In en, this message translates to:
  /// **'Remove download'**
  String get removeDownload;

  /// No description provided for @retryDownload.
  ///
  /// In en, this message translates to:
  /// **'Retry download'**
  String get retryDownload;

  /// Download failure with the error text
  ///
  /// In en, this message translates to:
  /// **'Download failed: {error}'**
  String downloadFailedLocal(String error);

  /// No description provided for @downloadNoSpace.
  ///
  /// In en, this message translates to:
  /// **'Not enough storage space'**
  String get downloadNoSpace;

  /// No description provided for @downloadStatusQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get downloadStatusQueued;

  /// No description provided for @downloadStatusDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get downloadStatusDownloading;

  /// No description provided for @pauseAllDownloads.
  ///
  /// In en, this message translates to:
  /// **'Pause downloads'**
  String get pauseAllDownloads;

  /// No description provided for @resumeAllDownloads.
  ///
  /// In en, this message translates to:
  /// **'Resume downloads'**
  String get resumeAllDownloads;

  /// No description provided for @clearAllDownloads.
  ///
  /// In en, this message translates to:
  /// **'Remove all downloads'**
  String get clearAllDownloads;

  /// No description provided for @clearAllDownloadsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove every download on this device for this server?'**
  String get clearAllDownloadsConfirm;

  /// Storage summary on the downloads page
  ///
  /// In en, this message translates to:
  /// **'{size} used'**
  String storageUsed(String size);

  /// Item count in a download group header
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String downloadItemsCount(int count);

  /// No description provided for @noDownloadsYet.
  ///
  /// In en, this message translates to:
  /// **'No downloads yet'**
  String get noDownloadsYet;

  /// No description provided for @noDownloadsHint.
  ///
  /// In en, this message translates to:
  /// **'Use \"Download\" in the menu of a movie, episode, track, album, podcast episode or audiobook.'**
  String get noDownloadsHint;

  /// No description provided for @videoDownloadQuality.
  ///
  /// In en, this message translates to:
  /// **'Video download quality'**
  String get videoDownloadQuality;

  /// No description provided for @videoDownloadQualityDescription.
  ///
  /// In en, this message translates to:
  /// **'Original copies the file as is; 720p/480p make the server re-encode it first (slower, smaller)'**
  String get videoDownloadQualityDescription;

  /// No description provided for @audioDownloadQuality.
  ///
  /// In en, this message translates to:
  /// **'Audio download quality'**
  String get audioDownloadQuality;

  /// No description provided for @qualityOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get qualityOriginal;

  /// No description provided for @qualityCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact (192 kbit/s)'**
  String get qualityCompact;

  /// No description provided for @downloadSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Download subtitles'**
  String get downloadSubtitles;

  /// Which connections downloads may use; device-wide setting
  ///
  /// In en, this message translates to:
  /// **'Download over'**
  String get downloadNetworkPolicy;

  /// No description provided for @downloadNetworkPolicySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Applies to this device, for every server'**
  String get downloadNetworkPolicySubtitle;

  /// No description provided for @downloadNetworkPolicyAny.
  ///
  /// In en, this message translates to:
  /// **'Any connection'**
  String get downloadNetworkPolicyAny;

  /// No description provided for @downloadNetworkPolicyAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic downloads only without a data cap'**
  String get downloadNetworkPolicyAutomatic;

  /// No description provided for @downloadNetworkPolicyAll.
  ///
  /// In en, this message translates to:
  /// **'Only connections without a data cap'**
  String get downloadNetworkPolicyAll;

  /// Shown on the downloads page when the network policy holds the queue back
  ///
  /// In en, this message translates to:
  /// **'Waiting for a connection without a data cap'**
  String get downloadsWaitingForNetwork;

  /// Shown on the downloads page on iOS, which has no background download service
  ///
  /// In en, this message translates to:
  /// **'Keep Ister open while downloading'**
  String get downloadsKeepAppOpen;

  /// Subtitle explaining why downloads need the app in the foreground on iOS
  ///
  /// In en, this message translates to:
  /// **'iOS stops downloads when the app is closed. The screen is kept on while they run.'**
  String get downloadsKeepAppOpenHint;

  /// No description provided for @concurrentDownloads.
  ///
  /// In en, this message translates to:
  /// **'Simultaneous downloads'**
  String get concurrentDownloads;

  /// No description provided for @defaultNextCount.
  ///
  /// In en, this message translates to:
  /// **'Default for \"download next episodes\"'**
  String get defaultNextCount;

  /// No description provided for @autoNextTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep the next episodes downloaded'**
  String get autoNextTitle;

  /// No description provided for @autoNextDescription.
  ///
  /// In en, this message translates to:
  /// **'Once you have watched an episode its download is removed and the next unwatched one is fetched, so you always have a few ready to go.'**
  String get autoNextDescription;

  /// No description provided for @autoNextOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get autoNextOff;

  /// No description provided for @autoNextDisabled.
  ///
  /// In en, this message translates to:
  /// **'Automatic downloading turned off'**
  String get autoNextDisabled;

  /// Snackbar after following a show
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The next episode is downloaded automatically} other{The next {count} episodes are downloaded automatically}}'**
  String autoNextEnabled(int count);

  /// No description provided for @autoNextFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server; this show is topped up later'**
  String get autoNextFailed;

  /// Downloads page label on a show that is followed
  ///
  /// In en, this message translates to:
  /// **'Automatic · {count} ahead'**
  String autoNextFollowing(int count);

  /// No description provided for @openDownloads.
  ///
  /// In en, this message translates to:
  /// **'Open downloads'**
  String get openDownloads;

  /// No description provided for @playOffline.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get playOffline;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @syncOfflineProgress.
  ///
  /// In en, this message translates to:
  /// **'Sync offline progress'**
  String get syncOfflineProgress;

  /// Snackbar after replaying offline progress to the server
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing to sync} =1{1 play synced} other{{count} plays synced}}'**
  String offlineProgressSynced(int count);

  /// No description provided for @musicCache.
  ///
  /// In en, this message translates to:
  /// **'Music cache'**
  String get musicCache;

  /// No description provided for @musicCacheEnabled.
  ///
  /// In en, this message translates to:
  /// **'Keep recently played music on this device'**
  String get musicCacheEnabled;

  /// No description provided for @musicCacheDescription.
  ///
  /// In en, this message translates to:
  /// **'The most recently played tracks are downloaded automatically and the oldest removed when a limit is reached. Manual downloads are never removed.'**
  String get musicCacheDescription;

  /// No description provided for @musicCacheMaxTracks.
  ///
  /// In en, this message translates to:
  /// **'Maximum number of tracks'**
  String get musicCacheMaxTracks;

  /// No description provided for @musicCacheMaxSize.
  ///
  /// In en, this message translates to:
  /// **'Maximum size'**
  String get musicCacheMaxSize;

  /// No description provided for @musicCacheQuality.
  ///
  /// In en, this message translates to:
  /// **'Cache quality'**
  String get musicCacheQuality;

  /// No description provided for @fillCacheNow.
  ///
  /// In en, this message translates to:
  /// **'Fill cache now'**
  String get fillCacheNow;

  /// No description provided for @clearMusicCache.
  ///
  /// In en, this message translates to:
  /// **'Remove cached music'**
  String get clearMusicCache;

  /// No description provided for @musicCacheDisableKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep files'**
  String get musicCacheDisableKeep;

  /// No description provided for @musicCacheDisableRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove files'**
  String get musicCacheDisableRemove;

  /// No description provided for @musicCacheDisableTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep the cached music?'**
  String get musicCacheDisableTitle;

  /// No description provided for @musicCacheDisableBody.
  ///
  /// In en, this message translates to:
  /// **'The cache will no longer be filled. The tracks already on this device can stay or be removed now.'**
  String get musicCacheDisableBody;

  /// No description provided for @downloadNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get downloadNotificationTitle;

  /// Android foreground-service notification while downloads run
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 download · {percent}%} other{{count} downloads · {percent}%}}'**
  String downloadNotificationText(int count, int percent);

  /// No description provided for @downloadEpub.
  ///
  /// In en, this message translates to:
  /// **'Download book (EPUB)'**
  String get downloadEpub;

  /// No description provided for @downloadComic.
  ///
  /// In en, this message translates to:
  /// **'Download comic'**
  String get downloadComic;

  /// No description provided for @readAloudEdition.
  ///
  /// In en, this message translates to:
  /// **'read-aloud edition'**
  String get readAloudEdition;

  /// Snackbar after 'Fill cache now'
  ///
  /// In en, this message translates to:
  /// **'{queued, plural, =0{Nothing new to download} =1{1 track queued for download} other{{queued} tracks queued for download}}{evicted, plural, =0{} =1{, 1 removed} other{, {evicted} removed}}'**
  String musicCacheFillQueued(int queued, int evicted);

  /// No description provided for @musicCacheNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No play history yet — the cache fills with tracks you play for at least 30 seconds'**
  String get musicCacheNoHistory;

  /// No description provided for @musicCacheUpToDate.
  ///
  /// In en, this message translates to:
  /// **'The music cache is up to date'**
  String get musicCacheUpToDate;

  /// No description provided for @musicCacheFillBusy.
  ///
  /// In en, this message translates to:
  /// **'The cache is already being updated'**
  String get musicCacheFillBusy;

  /// No description provided for @downloadRetryLater.
  ///
  /// In en, this message translates to:
  /// **'Network problem — retrying automatically'**
  String get downloadRetryLater;

  /// No description provided for @downloadResumeAt.
  ///
  /// In en, this message translates to:
  /// **'resume at {position}'**
  String downloadResumeAt(String position);

  /// Download row subtitle
  ///
  /// In en, this message translates to:
  /// **'Season {season} · Episode {episode}'**
  String seasonEpisodeLabel(int season, int episode);

  /// Headline of the empty server overview on first run
  ///
  /// In en, this message translates to:
  /// **'Welcome to Ister'**
  String get welcomeTitle;

  /// Explanation under the welcome headline
  ///
  /// In en, this message translates to:
  /// **'Add your self-hosted Ister media server to start watching, listening and reading.'**
  String get welcomeBody;

  /// Title of the add-server page and of the add-server buttons
  ///
  /// In en, this message translates to:
  /// **'Add a server'**
  String get addServerTitle;

  /// Label of the address field on the add-server page
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get serverAddressLabel;

  /// Helper text under the address field
  ///
  /// In en, this message translates to:
  /// **'For example media.example.com or 192.168.1.10:8080/api'**
  String get serverAddressExamples;

  /// Validation error for an empty or malformed address
  ///
  /// In en, this message translates to:
  /// **'Enter a server address without spaces'**
  String get serverAddressInvalid;

  /// Button that probes the typed server address
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// Progress text while the add-server page probes an address
  ///
  /// In en, this message translates to:
  /// **'Connecting to {server}…'**
  String connecting(Object server);

  /// Heading above the discovered server card on the add-server page
  ///
  /// In en, this message translates to:
  /// **'Server found'**
  String get serverFound;

  /// Button that saves the discovered server and opens it
  ///
  /// In en, this message translates to:
  /// **'Add and sign in'**
  String get addAndSignIn;

  /// Error when the address answers but has no valid /.well-known/ister
  ///
  /// In en, this message translates to:
  /// **'No Ister server was found at this address. Check the address — it is usually the one you use in the browser.'**
  String get notAnIsterServer;

  /// Error when the add-server probe gets no answer at all
  ///
  /// In en, this message translates to:
  /// **'{server} could not be reached. Check the address and your network connection.'**
  String serverUnreachableHint(Object server);

  /// Notice when the typed address is already configured
  ///
  /// In en, this message translates to:
  /// **'This server is already in your list.'**
  String get serverAlreadyAdded;

  /// Generic open action (server card menu, duplicate notice)
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// Generic retry action
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// Server card menu entry that removes the server
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeServer;

  /// Title of the remove-server confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Remove {server}?'**
  String removeServerTitle(Object server);

  /// Body of the remove-server confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'The server is removed from this device together with your sign-in. Your data on the server is untouched.'**
  String get removeServerBody;

  /// Status chip on a reachable server card
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get statusConnected;

  /// Status chip on an unreachable server card
  ///
  /// In en, this message translates to:
  /// **'Unreachable'**
  String get statusUnreachable;

  /// Status chip on an unreachable server card that has downloads on this device
  ///
  /// In en, this message translates to:
  /// **'Available offline'**
  String get statusOfflineAvailable;

  /// Link on the login screen back to the server overview
  ///
  /// In en, this message translates to:
  /// **'Choose another server'**
  String get chooseAnotherServer;

  /// Explanation on the login screen
  ///
  /// In en, this message translates to:
  /// **'You will be taken to this server\'s sign-in page and returned to the app automatically.'**
  String get loginExplanation;

  /// Disabled login button label while the TV device flow is pending
  ///
  /// In en, this message translates to:
  /// **'Waiting for sign-in…'**
  String get waitingForLogin;

  /// Entry in the server switcher menu that opens the add-server page
  ///
  /// In en, this message translates to:
  /// **'Add a server…'**
  String get addServerMenu;

  /// Explanation on the server-unreachable screen
  ///
  /// In en, this message translates to:
  /// **'The app could not reach this server. Check your network connection, or open what you downloaded earlier.'**
  String get serverUnreachableBody;

  /// Heading when the user is signed in but the server refuses to serve the account (missing user role)
  ///
  /// In en, this message translates to:
  /// **'No access on this server'**
  String get noAccessTitle;

  /// Body text under noAccessTitle
  ///
  /// In en, this message translates to:
  /// **'Your account is signed in, but it has no access to {server}. Ask the administrator for the \'user\' role, then sign in again.'**
  String noAccessDescription(Object server);

  /// Button on the no-access screen: forget the session and go to the login screen
  ///
  /// In en, this message translates to:
  /// **'Sign out and sign in again'**
  String get loginAgain;

  /// Progress text while the stream token is being fetched
  ///
  /// In en, this message translates to:
  /// **'Connecting to {server}…'**
  String connectingTo(Object server);

  /// Settings action that saves the rolling app log to a file
  ///
  /// In en, this message translates to:
  /// **'Save error log'**
  String get saveErrorLog;

  /// Subtitle under the save-error-log settings action
  ///
  /// In en, this message translates to:
  /// **'Save the app log to a file for troubleshooting'**
  String get saveErrorLogSubtitle;

  /// Snackbar after the app log was saved successfully
  ///
  /// In en, this message translates to:
  /// **'Log saved'**
  String get errorLogSaved;

  /// Snackbar when saving the app log failed
  ///
  /// In en, this message translates to:
  /// **'Could not save the log: {error}'**
  String errorLogSaveFailed(Object error);

  /// Snackbar when the save-error-log action found nothing to save
  ///
  /// In en, this message translates to:
  /// **'There is no log to save yet'**
  String get errorLogEmpty;

  /// Section header in the settings list, above the preferences that follow you across devices
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get settingsSectionPlayback;

  /// Section header in the settings list, above the settings that apply to this device only
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get settingsSectionThisDevice;

  /// Section header in the settings list, above sharing, devices and now playing
  ///
  /// In en, this message translates to:
  /// **'Sharing & devices'**
  String get settingsSectionSharing;

  /// Section header in the settings list, above the server and administration entries
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get settingsSectionServer;

  /// Section header in the settings list, above the log and about entries
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get settingsSectionApp;

  /// Title of the Server entry in the settings list
  ///
  /// In en, this message translates to:
  /// **'Status & maintenance'**
  String get serverStatusAndMaintenance;

  /// Subtitle of the Playback entry in the settings list
  ///
  /// In en, this message translates to:
  /// **'Direct play, transcoding and quality'**
  String get playbackSettingsSubtitle;

  /// Subtitle of the Now playing entry in the settings list
  ///
  /// In en, this message translates to:
  /// **'What is playing on this server right now'**
  String get nowPlayingSubtitle;

  /// Subtitle of the Users & access entry in the settings list
  ///
  /// In en, this message translates to:
  /// **'Who may sign in and what they can reach'**
  String get usersAndAccessSubtitle;

  /// Subtitle of the Library visibility entry in the settings list
  ///
  /// In en, this message translates to:
  /// **'Which libraries everyone can see'**
  String get libraryVisibilitySubtitle;

  /// Subtitle of the About & data sources entry in the settings list
  ///
  /// In en, this message translates to:
  /// **'Data sources, licenses and app version'**
  String get aboutAttributionsSubtitle;

  /// Section header on the playback settings page, above direct play, transcoding and quality
  ///
  /// In en, this message translates to:
  /// **'Streaming'**
  String get playbackSectionStreaming;

  /// Section header on the playback settings page, above the skip-intro switch
  ///
  /// In en, this message translates to:
  /// **'During playback'**
  String get playbackSectionDuringPlayback;

  /// Section header on the download settings page, above the download preferences
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloadSettingsSection;

  /// Intro paragraph at the top of the playback settings page
  ///
  /// In en, this message translates to:
  /// **'These preferences are stored on the server for your account, so they apply on every device you sign in on.'**
  String get playbackIntro;

  /// Hint under the Streaming section header
  ///
  /// In en, this message translates to:
  /// **'How the server delivers media to you.'**
  String get playbackHintStreaming;

  /// Hint under the During playback section header
  ///
  /// In en, this message translates to:
  /// **'What the player does on its own while something is playing.'**
  String get playbackHintDuringPlayback;

  /// Section header on the playback settings page, above the surround pass-through switch (Linux only)
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get playbackSectionSound;

  /// Hint under the Sound section header: the setting is stored on the device, not on the server
  ///
  /// In en, this message translates to:
  /// **'For this computer only, whichever server you play from.'**
  String get playbackHintSound;

  /// Switch that hands Dolby and DTS sound undecoded to a receiver or soundbar
  ///
  /// In en, this message translates to:
  /// **'Pass surround sound through'**
  String get audioPassthrough;

  /// Explanation under the surround pass-through switch
  ///
  /// In en, this message translates to:
  /// **'Hand Dolby and DTS sound to a receiver or soundbar as it is in the file, with Dolby Atmos and DTS:X. Enable the formats your receiver decodes for the output in your system\'s sound settings; the receiver then sets the volume.'**
  String get audioPassthroughDescription;

  /// Tooltip on the disabled volume slider while sound is passed through to a receiver
  ///
  /// In en, this message translates to:
  /// **'Your receiver sets the volume while surround sound is passed through'**
  String get volumeSetByReceiver;

  /// Intro paragraph at the top of the sleep timer page
  ///
  /// In en, this message translates to:
  /// **'The sleep timer stops playback after a while or after a number of items. It is stored on this device only.'**
  String get sleepTimerIntro;

  /// Intro paragraph at the top of the download settings page
  ///
  /// In en, this message translates to:
  /// **'Downloads and the music cache live on this device. They are not shared with the other devices you sign in on.'**
  String get downloadSettingsIntro;

  /// Intro paragraph at the top of the downloads list
  ///
  /// In en, this message translates to:
  /// **'Everything here plays without a connection to the server.'**
  String get downloadsIntro;

  /// Intro paragraph at the top of the sharing & privacy page
  ///
  /// In en, this message translates to:
  /// **'Decide who may see what you are playing and who may take the controls. Applies to your account on this server.'**
  String get sharingIntro;

  /// Intro paragraph at the top of the devices page
  ///
  /// In en, this message translates to:
  /// **'Every device you sign in on registers itself here. From this list you can start playback on another device or hand the current session over to it.'**
  String get devicesIntro;

  /// Intro paragraph at the top of the now playing page
  ///
  /// In en, this message translates to:
  /// **'Everything playing on this server right now — yours, and other people\'s where they allow it.'**
  String get nowPlayingIntro;

  /// Intro paragraph at the top of the server status page
  ///
  /// In en, this message translates to:
  /// **'How your server is doing: the nodes it runs on, what they are working on and what is still queued.'**
  String get serverStatusIntro;

  /// Intro paragraph at the top of the per-user library access page
  ///
  /// In en, this message translates to:
  /// **'Choose which libraries this user can reach. A library that is visible to everyone is always on; restrict it first to grant it per user.'**
  String get userAccessIntro;

  /// Section header above the attributed data sources
  ///
  /// In en, this message translates to:
  /// **'Data sources'**
  String get aboutSectionSources;

  /// Section header above the website, source code and licenses links
  ///
  /// In en, this message translates to:
  /// **'The app'**
  String get aboutSectionProject;

  /// About-page tile opening the iOS audio-session diagnostics dialog
  ///
  /// In en, this message translates to:
  /// **'Audio diagnostics'**
  String get audioDiagnostics;

  /// Subtitle of the iOS audio diagnostics tile
  ///
  /// In en, this message translates to:
  /// **'Lock screen and CarPlay status'**
  String get audioDiagnosticsSubtitle;

  /// Body text shown above the raw values in the diagnostics dialog
  ///
  /// In en, this message translates to:
  /// **'Start playback first, then open this to see the live audio session state.'**
  String get audioDiagnosticsHint;

  /// Empty state on the library visibility and user access pages
  ///
  /// In en, this message translates to:
  /// **'No libraries yet — add one on the server first.'**
  String get noLibrariesYet;

  /// Headline of the generic settings error state
  ///
  /// In en, this message translates to:
  /// **'Could not load this page'**
  String get couldNotLoad;

  /// Label of the collapsed technical details in the error state
  ///
  /// In en, this message translates to:
  /// **'Technical details'**
  String get errorDetails;

  /// Label of the now-playing audience dropdown
  ///
  /// In en, this message translates to:
  /// **'Visible to'**
  String get sharingVisibleTo;

  /// Label of the remote-control audience dropdown
  ///
  /// In en, this message translates to:
  /// **'Can be controlled by'**
  String get sharingControlledBy;

  /// Label of the button that opens the trailer on YouTube
  ///
  /// In en, this message translates to:
  /// **'Trailer'**
  String get trailer;

  /// Caption under a movie that belongs to a TMDB collection
  ///
  /// In en, this message translates to:
  /// **'Part of {collection}'**
  String partOfCollection(String collection);

  /// Snackbar when launching the YouTube trailer url fails
  ///
  /// In en, this message translates to:
  /// **'Could not open the trailer'**
  String get trailerOpenFailed;

  /// Compact runtime with hours and minutes
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String runtimeHoursMinutes(int hours, int minutes);

  /// Compact runtime under an hour
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String runtimeMinutes(int minutes);

  /// Hint under the Management section header on the server status page
  ///
  /// In en, this message translates to:
  /// **'Maintenance actions for this server. They run in the background; progress shows above.'**
  String get managementHint;

  /// Management action: scan the library folders
  ///
  /// In en, this message translates to:
  /// **'Scan for new files'**
  String get scanLibraries;

  /// Subtitle of the scan action
  ///
  /// In en, this message translates to:
  /// **'Looks for newly added files in all libraries. Quick and safe.'**
  String get scanLibrariesSubtitle;

  /// Management action: backfill missing metadata
  ///
  /// In en, this message translates to:
  /// **'Fetch missing metadata'**
  String get fetchMissingMetadata;

  /// Subtitle of the backfill action
  ///
  /// In en, this message translates to:
  /// **'Downloads metadata and artwork only where they are missing. Safe to run anytime.'**
  String get fetchMissingMetadataSubtitle;

  /// Management action: force refresh one library
  ///
  /// In en, this message translates to:
  /// **'Rebuild library metadata'**
  String get rebuildLibraryMetadata;

  /// Subtitle of the rebuild action
  ///
  /// In en, this message translates to:
  /// **'Deletes and re-downloads all metadata and artwork for one library. Heavy; can take a long time.'**
  String get rebuildLibraryMetadataSubtitle;

  /// Title of the rebuild confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Rebuild metadata?'**
  String get rebuildLibraryConfirmTitle;

  /// Body of the rebuild confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'This deletes all stored metadata and artwork for \"{library}\" and downloads everything again from the metadata services. This can take a long time.'**
  String rebuildLibraryConfirmBody(String library);

  /// Management action: rebuild the Typesense index
  ///
  /// In en, this message translates to:
  /// **'Rebuild search index'**
  String get rebuildSearchIndex;

  /// Subtitle of the rebuild search index action
  ///
  /// In en, this message translates to:
  /// **'Recreates the search index from the database. Search stays available while it runs.'**
  String get rebuildSearchIndexSubtitle;

  /// Menu item: delete and re-fetch the metadata of one item
  ///
  /// In en, this message translates to:
  /// **'Refresh metadata'**
  String get refreshMetadataItem;

  /// No description provided for @activityKindSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Extracting subtitles'**
  String get activityKindSubtitles;

  /// No description provided for @activityQueuedSubtitles.
  ///
  /// In en, this message translates to:
  /// **'{count} subtitle streams to extract'**
  String activityQueuedSubtitles(int count);

  /// No description provided for @activityStepUpload.
  ///
  /// In en, this message translates to:
  /// **'Uploading result to the owning node'**
  String get activityStepUpload;

  /// No description provided for @activityOnNode.
  ///
  /// In en, this message translates to:
  /// **'on {node}'**
  String activityOnNode(String node);

  /// No description provided for @nodeDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a node for its disks and details.'**
  String get nodeDetailsHint;

  /// No description provided for @nodeStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get nodeStatus;

  /// No description provided for @nodeOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get nodeOnline;

  /// No description provided for @nodeOffline.
  ///
  /// In en, this message translates to:
  /// **'Not heard from'**
  String get nodeOffline;

  /// No description provided for @nodeUpFor.
  ///
  /// In en, this message translates to:
  /// **'Up for {duration}'**
  String nodeUpFor(String duration);

  /// No description provided for @nodeHost.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get nodeHost;

  /// No description provided for @nodeAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get nodeAddress;

  /// No description provided for @nodeVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get nodeVersion;

  /// No description provided for @nodeJava.
  ///
  /// In en, this message translates to:
  /// **'Java'**
  String get nodeJava;

  /// No description provided for @nodeCpus.
  ///
  /// In en, this message translates to:
  /// **'{count} CPUs'**
  String nodeCpus(int count);

  /// No description provided for @nodeHeapLimit.
  ///
  /// In en, this message translates to:
  /// **'Heap limit'**
  String get nodeHeapLimit;

  /// No description provided for @nodeDisks.
  ///
  /// In en, this message translates to:
  /// **'Disks'**
  String get nodeDisks;

  /// No description provided for @nodeCacheDisk.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get nodeCacheDisk;

  /// No description provided for @nodeNotMounted.
  ///
  /// In en, this message translates to:
  /// **'Not mounted'**
  String get nodeNotMounted;

  /// No description provided for @nodeFreeOf.
  ///
  /// In en, this message translates to:
  /// **'{free} free of {total}'**
  String nodeFreeOf(String free, String total);

  /// No description provided for @nodeHelperDisks.
  ///
  /// In en, this message translates to:
  /// **'Helps other nodes with'**
  String get nodeHelperDisks;

  /// No description provided for @nodeOffloadJobs.
  ///
  /// In en, this message translates to:
  /// **'Hands off to helpers'**
  String get nodeOffloadJobs;

  /// No description provided for @nodeNoDisks.
  ///
  /// In en, this message translates to:
  /// **'This node reports no disks.'**
  String get nodeNoDisks;

  /// No description provided for @nodeIdle.
  ///
  /// In en, this message translates to:
  /// **'Nothing is running on this node.'**
  String get nodeIdle;

  /// No description provided for @nodeInfoUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This node runs an older server version and does not report its details yet.'**
  String get nodeInfoUnavailable;

  /// No description provided for @nodeNoActivityYet.
  ///
  /// In en, this message translates to:
  /// **'No activity received from this node yet.'**
  String get nodeNoActivityYet;

  /// Video loading overlay: the play queue is being set up on the server
  ///
  /// In en, this message translates to:
  /// **'Preparing playback…'**
  String get videoLoadPreparing;

  /// Video loading overlay: the stream was requested, nothing received yet
  ///
  /// In en, this message translates to:
  /// **'Connecting to the server…'**
  String get videoLoadConnecting;

  /// Video loading overlay: the player is loading the first part of the stream
  ///
  /// In en, this message translates to:
  /// **'Loading video…'**
  String get videoLoadBuffering;

  /// Video loading overlay: second line once the start has taken a while
  ///
  /// In en, this message translates to:
  /// **'This is taking longer than usual. The server may still be preparing the video — hang on.'**
  String get videoLoadSlow;

  /// Title of the video surface when loading failed for good
  ///
  /// In en, this message translates to:
  /// **'This video could not be played'**
  String get videoLoadFailedTitle;

  /// Explanation under the failed-load title
  ///
  /// In en, this message translates to:
  /// **'The server did not deliver the video. Check the connection and try again.'**
  String get videoLoadFailedBody;

  /// Video loading overlay: the player re-opened a stream that did not start
  ///
  /// In en, this message translates to:
  /// **'Still not playing — trying again (attempt {attempt})…'**
  String videoLoadRetrying(int attempt);

  /// Notice in the player after a queue entry was swiped away, shown next to the undo action
  ///
  /// In en, this message translates to:
  /// **'Removed ‘{title}’ from the queue'**
  String queueItemRemoved(String title);

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Upload media'**
  String get uploadMedia;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Add shows, albums, books or games to a library'**
  String get uploadMediaSubtitle;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Pick where the media goes and the folder to upload. Before anything is sent you see how the library will recognise every file.'**
  String get uploadIntro;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Uploading is not available on this device yet. Use the desktop app or the web player.'**
  String get uploadNotSupportedHere;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get uploadLibrary;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'{free} free · {node}'**
  String uploadDirectoryFree(String free, String node);

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Not writable for the server'**
  String get uploadDirectoryNotWritable;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'This server has no library directory to upload to'**
  String get uploadNoDirectories;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Inside folder (optional)'**
  String get uploadTargetParent;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'For example the artist folder an album belongs under. Empty = the root of the directory.'**
  String get uploadTargetParentHint;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Choose folder…'**
  String get uploadPickFolder;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'{name} · {count, plural, =1{1 file} other{{count} files}} · {size}'**
  String uploadPickedFolder(String name, int count, String size);

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Upload as one folder'**
  String get uploadKeepFolder;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Off: the folders inside it land directly in the target, for a folder full of artists or shows'**
  String get uploadKeepFolderSubtitle;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Folder name on the server'**
  String get uploadFolderName;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Overwrite existing files'**
  String get uploadOverwrite;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Replaced files are analysed again; someone playing one right now is interrupted'**
  String get uploadOverwriteSubtitle;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get uploadPreviewTitle;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'{files, plural, =1{1 file} other{{files} files}} to upload · {size}'**
  String uploadPreviewSummary(int files, String size);

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'{name} — seen as {level}'**
  String uploadRootLevel(String name, String level);

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'{name} — not recognised as a library folder'**
  String uploadRootLevelNone(String name);

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Recognised'**
  String get uploadStatusRecognised;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Ignored'**
  String get uploadStatusIgnored;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Already there'**
  String get uploadStatusExists;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Will be overwritten'**
  String get uploadStatusWillOverwrite;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Being uploaded elsewhere'**
  String get uploadStatusBusy;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Invalid name'**
  String get uploadStatusInvalid;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get uploadStatusDuplicate;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Not a file this library uses'**
  String get uploadIgnoredUnsupported;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'The scan does not look inside \"{folder}\"'**
  String uploadIgnoredFolder(String folder);

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Only show files that will not be uploaded'**
  String get uploadShowOnlyProblems;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Start upload'**
  String get uploadStart;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'None of these files would be picked up by the library'**
  String get uploadNothingToUpload;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'{sent} of {total}'**
  String uploadProgress(String sent, String total);

  /// Admin media upload page: current upload speed, e.g. '74 MB/s'
  ///
  /// In en, this message translates to:
  /// **'{speed}/s'**
  String uploadSpeed(String speed);

  /// Admin media upload page: estimated time left, e.g. 'about 4 min left'
  ///
  /// In en, this message translates to:
  /// **'about {time} left'**
  String uploadTimeLeft(String time);

  /// Admin media upload page: shown until the speed is known
  ///
  /// In en, this message translates to:
  /// **'estimating time left…'**
  String get uploadTimeLeftUnknown;

  /// Admin media upload page: time spent uploading, pauses excluded
  ///
  /// In en, this message translates to:
  /// **'{time} so far'**
  String uploadElapsed(String time);

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} files done'**
  String uploadFilesDone(int done, int total);

  /// Admin media upload page: the upload is paused
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get uploadPaused;

  /// Compact duration, e.g. '2 h 5 min'
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String durationHoursMinutes(int hours, int minutes);

  /// Compact duration, e.g. '4 min'
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String durationMinutes(int minutes);

  /// Compact duration, e.g. '40 s'
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String durationSeconds(int seconds);

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get uploadResume;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Cancel upload'**
  String get uploadCancelUpload;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Cancel this upload? Files that are already complete stay in the library; the rest is removed from the server.'**
  String get uploadCancelConfirm;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Retry 1 failed file} other{Retry {count} failed files}}'**
  String uploadRetryFailed(int count);

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Upload finished. The files are being added to the library.'**
  String get uploadFinished;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Finished, 1 file failed} other{Finished, {count} files failed}}'**
  String uploadFinishedWithFailures(int count);

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Upload something else'**
  String get uploadAnother;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'An upload was not finished'**
  String get uploadUnfinishedTitle;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Choose the same folder again to continue where it stopped.'**
  String get uploadUnfinishedBody;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get uploadPhaseQueued;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Finishing…'**
  String get uploadPhaseCompleting;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get uploadPhaseDone;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Skipped, already there'**
  String get uploadPhaseSkipped;

  /// Admin media upload page
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get uploadPhaseFailed;

  /// Admin media upload page: a file whose chunks keep failing; error is the server's or the connection's message
  ///
  /// In en, this message translates to:
  /// **'Retrying: {error}'**
  String uploadRetrying(String error);

  /// Marks a disk on the node page the server cannot write to (so it takes no uploads)
  ///
  /// In en, this message translates to:
  /// **'Read-only'**
  String get nodeReadOnly;

  /// Submenu in the video track menu listing the media files (versions) of the playing item
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get videoVersionLabel;

  /// Title of the version picker on a movie/episode page with several media files
  ///
  /// In en, this message translates to:
  /// **'Choose a version'**
  String get videoVersionPickTitle;

  /// Dialog title when switching to a media file whose duration differs (another cut)
  ///
  /// In en, this message translates to:
  /// **'This version has a different length'**
  String get videoVersionOtherCutTitle;

  /// Dialog body for switching to another cut
  ///
  /// In en, this message translates to:
  /// **'It may be a different cut, so the same time can be a different scene.'**
  String get videoVersionOtherCutBody;

  /// Dialog action: play the other version from the beginning
  ///
  /// In en, this message translates to:
  /// **'From the start'**
  String get videoVersionFromStart;

  /// Dialog action: play the other version at the current position
  ///
  /// In en, this message translates to:
  /// **'Same time'**
  String get videoVersionSameTime;

  /// Version picker entry: let the app choose the best media file
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get videoVersionAuto;

  /// Chip on a movie/episode page with several media files, showing the selected version
  ///
  /// In en, this message translates to:
  /// **'Version: {label}'**
  String videoVersionChip(String label);

  /// Snackbar when a picked version is another cut than the one the resume position was recorded in
  ///
  /// In en, this message translates to:
  /// **'This version has a different length, so it starts from the beginning.'**
  String get videoVersionOtherCutRestart;

  /// Library type label and section title for game libraries
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get games;

  /// Game form chip: an emulator ROM file
  ///
  /// In en, this message translates to:
  /// **'ROM'**
  String get gameFormRom;

  /// Game form chip: a PS3 game folder played with RPCS3
  ///
  /// In en, this message translates to:
  /// **'PS3 game'**
  String get gameFormPs3Folder;

  /// Game form chip: a portable Windows game archive
  ///
  /// In en, this message translates to:
  /// **'Windows game'**
  String get gameFormPcZip;

  /// Game form chip: a GOG-style Linux installer
  ///
  /// In en, this message translates to:
  /// **'Linux installer'**
  String get gameFormLinuxInstaller;

  /// Game form chip: a portable Linux game archive
  ///
  /// In en, this message translates to:
  /// **'Linux game'**
  String get gameFormLinuxPortable;

  /// Game form chip: an installed Steam game restored into Steam
  ///
  /// In en, this message translates to:
  /// **'Steam game'**
  String get gameFormSteam;

  /// Game page: the size of the game's files
  ///
  /// In en, this message translates to:
  /// **'{size} on the server'**
  String gameSizeOnServer(String size);

  /// Game page: number of files in the game
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String gameFileCount(int count);

  /// Game page: accumulated play time of the user
  ///
  /// In en, this message translates to:
  /// **'Play time: {time}'**
  String gamePlayTime(String time);

  /// Play time of less than one minute
  ///
  /// In en, this message translates to:
  /// **'under a minute'**
  String get gamePlayTimeUnderMinute;

  /// Play time in minutes
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String gamePlayTimeMinutes(int minutes);

  /// Play time in hours and minutes
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String gamePlayTimeHours(int hours, int minutes);

  /// Game page: when the user last played
  ///
  /// In en, this message translates to:
  /// **'Last played {date}'**
  String gameLastPlayed(String date);

  /// Game page: the user never played this game
  ///
  /// In en, this message translates to:
  /// **'Not played yet'**
  String get gameNeverPlayed;

  /// Game page: section with the user's save snapshots
  ///
  /// In en, this message translates to:
  /// **'Save games'**
  String get gameSaves;

  /// Game page: empty state of the saves section
  ///
  /// In en, this message translates to:
  /// **'No saves on the server yet. Play once and the save is uploaded when you quit.'**
  String get gameNoSaves;

  /// Save list: version number of a snapshot
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String gameSaveVersion(int version);

  /// Save list: which device uploaded a snapshot and when
  ///
  /// In en, this message translates to:
  /// **'{device} · {date}'**
  String gameSaveFrom(String device, String date);

  /// Save list: make an older snapshot the current one
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get gameSaveRestore;

  /// Save list: delete a snapshot
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get gameSaveDelete;

  /// Snackbar after restoring a save
  ///
  /// In en, this message translates to:
  /// **'Restored as version {version}'**
  String gameSaveRestored(int version);

  /// Snackbar after deleting a save
  ///
  /// In en, this message translates to:
  /// **'Save deleted'**
  String get gameSaveDeleted;

  /// Snackbar when a save action fails
  ///
  /// In en, this message translates to:
  /// **'Could not update the save'**
  String get gameSaveActionFailed;

  /// Game page: section with trophies/achievements
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get gameAchievements;

  /// Game page: achievement progress
  ///
  /// In en, this message translates to:
  /// **'{unlocked} of {total} unlocked'**
  String gameAchievementsProgress(int unlocked, int total);

  /// Name shown for a hidden, locked achievement
  ///
  /// In en, this message translates to:
  /// **'Hidden achievement'**
  String get gameAchievementHidden;

  /// Game page: empty state of the achievements section
  ///
  /// In en, this message translates to:
  /// **'Achievements appear here after a play session on the desktop app.'**
  String get gameAchievementsNone;

  /// Game page: where the game keeps its saves on a PC
  ///
  /// In en, this message translates to:
  /// **'Save locations'**
  String get gameSavePaths;

  /// Save locations came from the admin override
  ///
  /// In en, this message translates to:
  /// **'Set by an administrator'**
  String get gameSavePathSourceAdmin;

  /// Save locations came from the community manifest
  ///
  /// In en, this message translates to:
  /// **'From the Ludusavi manifest'**
  String get gameSavePathSourceManifest;

  /// No save locations are known for a PC game
  ///
  /// In en, this message translates to:
  /// **'Unknown: saves are not synced for this game until an administrator sets the locations.'**
  String get gameSavePathSourceNone;

  /// Warning that Steam Cloud syncs the same saves
  ///
  /// In en, this message translates to:
  /// **'This game also syncs its saves through Steam Cloud.'**
  String get gameSteamCloudNote;

  /// Note on the game page of a Steam game
  ///
  /// In en, this message translates to:
  /// **'Steam games start through Steam and must be owned by your Steam account.'**
  String get gameSteamOwnershipNote;

  /// Game page on a platform that cannot launch games
  ///
  /// In en, this message translates to:
  /// **'Games are played from the desktop app on Linux or Windows.'**
  String get gameDesktopOnly;

  /// Launcher chip: RetroArch with a libretro core
  ///
  /// In en, this message translates to:
  /// **'RetroArch ({core})'**
  String gameLauncherRetroArch(String core);

  /// Launcher chip: the PS3 emulator
  ///
  /// In en, this message translates to:
  /// **'RPCS3'**
  String get gameLauncherRpcs3;

  /// Launcher chip: a native PC game
  ///
  /// In en, this message translates to:
  /// **'Runs directly'**
  String get gameLauncherNative;

  /// Launcher chip: started through Steam
  ///
  /// In en, this message translates to:
  /// **'Steam'**
  String get gameLauncherSteam;

  /// Game page when the game has no metadata description
  ///
  /// In en, this message translates to:
  /// **'No description available.'**
  String get gameNoDescription;

  /// Game page: start the game
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get gamePlay;

  /// Game page: the game process is running
  ///
  /// In en, this message translates to:
  /// **'Game is running…'**
  String get gameRunning;

  /// Game page: ends a Steam session by hand (the app notices the game quitting where it can) and syncs saves
  ///
  /// In en, this message translates to:
  /// **'I finished playing'**
  String get gameFinishedPlaying;

  /// Game page: download the game to this device
  ///
  /// In en, this message translates to:
  /// **'Install ({size})'**
  String gameInstall(String size);

  /// Game page: restore a Steam game into a local Steam library
  ///
  /// In en, this message translates to:
  /// **'Install into Steam'**
  String get gameInstallIntoSteam;

  /// Game page: delete the local install
  ///
  /// In en, this message translates to:
  /// **'Remove from this device'**
  String get gameUninstall;

  /// Confirmation body for removing a local install
  ///
  /// In en, this message translates to:
  /// **'The game files on this device are deleted. Your saves stay on the server.'**
  String get gameUninstallConfirm;

  /// Install error line
  ///
  /// In en, this message translates to:
  /// **'Install failed: {error}'**
  String gameInstallFailed(String error);

  /// Launch error line
  ///
  /// In en, this message translates to:
  /// **'Could not start the game: {error}'**
  String gameLaunchFailed(String error);

  /// Launch problem: emulator not installed
  ///
  /// In en, this message translates to:
  /// **'{name} was not found on this computer. Install it, or pick its location in Settings › Games.'**
  String gameEmulatorMissing(String name);

  /// Launch problem: libretro core missing
  ///
  /// In en, this message translates to:
  /// **'RetroArch has no \"{core}\" core installed. Add it through RetroArch\'s Online Updater › Core Downloader.'**
  String gameCoreMissing(String core);

  /// Launch problem: entry file missing
  ///
  /// In en, this message translates to:
  /// **'The game\'s files are incomplete; remove and install it again.'**
  String get gameEntryMissing;

  /// Launch problem: RPCS3 firmware missing
  ///
  /// In en, this message translates to:
  /// **'RPCS3 has no PS3 firmware installed yet. Install it in RPCS3 (File › Install Firmware) first.'**
  String get gamePs3FirmwareMissing;

  /// Message after a Steam launch
  ///
  /// In en, this message translates to:
  /// **'Steam is starting the game. Your saves are synced when you quit it; if that does not happen, press \"I finished playing\".'**
  String get gameSteamLaunched;

  /// Message after restoring a Steam game
  ///
  /// In en, this message translates to:
  /// **'Installed. Restart Steam if the game does not show up as installed yet; Steam verifies the files on first start.'**
  String get gameSteamRestartHint;

  /// Dialog title for picking a Steam library
  ///
  /// In en, this message translates to:
  /// **'Choose the Steam library folder'**
  String get gamePickSteamLibrary;

  /// Session summary: duration
  ///
  /// In en, this message translates to:
  /// **'Played {time}'**
  String gameSessionLength(String time);

  /// Session summary: the save snapshot version
  ///
  /// In en, this message translates to:
  /// **'Save uploaded as version {version}'**
  String gameSaveUploaded(int version);

  /// Session summary: achievements unlocked
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new achievement} other{{count} new achievements}}'**
  String gameNewAchievements(int count);

  /// Dialog title for a save conflict
  ///
  /// In en, this message translates to:
  /// **'Newer save on the server'**
  String get gameSaveConflictTitle;

  /// Settings entry: game installs, emulators and sync
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get gameSettings;

  /// Settings entry subtitle
  ///
  /// In en, this message translates to:
  /// **'Install folder, emulators, save sync'**
  String get gameSettingsSubtitle;

  /// Game settings section
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get gameSettingsStorage;

  /// Game settings: where games are installed
  ///
  /// In en, this message translates to:
  /// **'Games folder'**
  String get gameSettingsRoot;

  /// Button: back to the default value
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get gameSettingsResetDefault;

  /// Game settings section
  ///
  /// In en, this message translates to:
  /// **'Emulators and launchers'**
  String get gameSettingsEmulators;

  /// Game settings section hint
  ///
  /// In en, this message translates to:
  /// **'Found automatically on this computer; pick an executable when detection misses it.'**
  String get gameSettingsEmulatorsHint;

  /// Game settings: re-run emulator detection
  ///
  /// In en, this message translates to:
  /// **'Detect again'**
  String get gameSettingsRedetect;

  /// Emulator tile: nothing detected
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get gameSettingsNotFound;

  /// Emulator tile: detected command
  ///
  /// In en, this message translates to:
  /// **'Detected: {command}'**
  String gameSettingsDetected(String command);

  /// Emulator tile: user override
  ///
  /// In en, this message translates to:
  /// **'Chosen: {command}'**
  String gameSettingsManual(String command);

  /// Emulator tile: pick a binary
  ///
  /// In en, this message translates to:
  /// **'Choose executable'**
  String get gameSettingsPickExecutable;

  /// Game settings section
  ///
  /// In en, this message translates to:
  /// **'Synchronisation'**
  String get gameSettingsSync;

  /// Switch: upload/download saves around a session
  ///
  /// In en, this message translates to:
  /// **'Sync save games'**
  String get gameSettingsSaveSync;

  /// Switch subtitle
  ///
  /// In en, this message translates to:
  /// **'Download the latest save before playing and upload yours afterwards.'**
  String get gameSettingsSaveSyncSubtitle;

  /// Switch: read trophies/achievements after a session
  ///
  /// In en, this message translates to:
  /// **'Report achievements'**
  String get gameSettingsAchievementSync;

  /// Switch subtitle
  ///
  /// In en, this message translates to:
  /// **'Read PS3 trophies and Steam achievements from this computer after a session.'**
  String get gameSettingsAchievementSyncSubtitle;

  /// After the user cancels a game install
  ///
  /// In en, this message translates to:
  /// **'Install cancelled. The downloaded part is kept; Install continues where it stopped.'**
  String get gameInstallCancelled;

  /// Button on a failed install
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get gameInstallRetry;

  /// Button: delete a half-finished install
  ///
  /// In en, this message translates to:
  /// **'Remove downloaded files'**
  String get gameRemovePartial;

  /// Confirmation body for forgetting a Steam install
  ///
  /// In en, this message translates to:
  /// **'The game is forgotten here. Steam keeps the files; remove it in Steam to free the space.'**
  String get gameUninstallConfirmSteam;

  /// Snackbar after a local install was deleted
  ///
  /// In en, this message translates to:
  /// **'Removed from this device'**
  String get gameUninstalled;

  /// Snackbar when deleting a local install failed
  ///
  /// In en, this message translates to:
  /// **'Could not remove the game: {error}'**
  String gameUninstallFailed(String error);

  /// Why a game cannot be removed right now
  ///
  /// In en, this message translates to:
  /// **'Finish the running session first.'**
  String get gameUninstallWhilePlaying;

  /// Confirmation before deleting a save version on the server
  ///
  /// In en, this message translates to:
  /// **'Delete save version {version} from {device} ({date})? This cannot be undone.'**
  String gameSaveDeleteConfirm(int version, String device, String date);

  /// Button next to a missing-emulator message
  ///
  /// In en, this message translates to:
  /// **'Open game settings'**
  String get gameOpenSettings;

  /// Install error
  ///
  /// In en, this message translates to:
  /// **'Not enough free space in the games folder.'**
  String get gameErrorNoSpace;

  /// Install error
  ///
  /// In en, this message translates to:
  /// **'The server could not be reached. The install continues when you try again.'**
  String get gameErrorUnreachable;

  /// Install error
  ///
  /// In en, this message translates to:
  /// **'This game is no longer on the server.'**
  String get gameErrorGone;

  /// Play step
  ///
  /// In en, this message translates to:
  /// **'Fetching your latest save…'**
  String get gamePhasePreparingSaves;

  /// Play step
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get gamePhaseLaunching;

  /// Play step
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get gamePhaseRunning;

  /// Play step
  ///
  /// In en, this message translates to:
  /// **'Uploading your save…'**
  String get gamePhaseUploadingSaves;

  /// Play step
  ///
  /// In en, this message translates to:
  /// **'Reading achievements…'**
  String get gamePhaseReadingAchievements;

  /// Play step
  ///
  /// In en, this message translates to:
  /// **'Recording play time…'**
  String get gamePhaseRecording;

  /// Install state while another game installs first
  ///
  /// In en, this message translates to:
  /// **'Waiting to download ({position} in line)'**
  String gameInstallQueued(int position);

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get gameInstallPause;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get gameInstallResume;

  /// Install state
  ///
  /// In en, this message translates to:
  /// **'Paused · {done} of {total}'**
  String gameInstallPaused(String done, String total);

  /// Install progress line with speed and time left
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} · {filesDone} of {filesTotal} files · {speed}/s · {left}'**
  String gameDownloadingDetail(
    String done,
    String total,
    int filesDone,
    int filesTotal,
    String speed,
    String left,
  );

  /// Install progress: estimated time left
  ///
  /// In en, this message translates to:
  /// **'about {time} left'**
  String gameTimeLeft(String time);

  /// Install progress before the speed is known
  ///
  /// In en, this message translates to:
  /// **'estimating time left…'**
  String get gameTimeLeftUnknown;

  /// Install state
  ///
  /// In en, this message translates to:
  /// **'Unpacking… (this step cannot be interrupted)'**
  String get gameExtractingNoCancel;

  /// Downloads page: header of the games section
  ///
  /// In en, this message translates to:
  /// **'Games on this device: {size}'**
  String gameInstallsStorage(String size);

  /// Downloads page: game install state
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get gameInstallStatusInstalled;

  /// Downloads page: game install state
  ///
  /// In en, this message translates to:
  /// **'Cancelled, {done} kept'**
  String gameInstallStatusCancelled(String done);

  /// Downloads page: game install state
  ///
  /// In en, this message translates to:
  /// **'Unpacking'**
  String get gameInstallStatusUnpacking;

  /// Menu item: go to the game's page
  ///
  /// In en, this message translates to:
  /// **'Open game'**
  String get gameOpenPage;

  /// Settings hint under the games folder
  ///
  /// In en, this message translates to:
  /// **'Changing the folder hides the games installed under the previous one; move them by hand or install them again.'**
  String get gameSettingsRootChangedHint;

  /// Game state when the server has a newer version
  ///
  /// In en, this message translates to:
  /// **'Update available ({size})'**
  String gameUpdateAvailable(String size);

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get gameUpdate;

  /// Note on a Steam game
  ///
  /// In en, this message translates to:
  /// **'Steam keeps this game up to date.'**
  String get gameUpdateSteam;

  /// Fact chip: when the game's files last changed on the server
  ///
  /// In en, this message translates to:
  /// **'Updated {date}'**
  String gameUpdatedOn(String date);

  /// Card after a restart with a session still open
  ///
  /// In en, this message translates to:
  /// **'A session started {date} was not synced yet.'**
  String gameSessionUnsynced(String date);

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get gameSessionSyncNow;

  /// Button: forget an unsynced session
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get gameSessionDiscard;

  /// Conflict dialog: option title
  ///
  /// In en, this message translates to:
  /// **'On the server'**
  String get gameSaveConflictServer;

  /// Conflict dialog: option title
  ///
  /// In en, this message translates to:
  /// **'On this computer'**
  String get gameSaveConflictLocal;

  /// Conflict dialog: server side
  ///
  /// In en, this message translates to:
  /// **'Version {version} · {device} · {date}'**
  String gameSaveConflictServerLine(int version, String device, String date);

  /// Conflict dialog: local side
  ///
  /// In en, this message translates to:
  /// **'Changed after version {version} · last change {date}'**
  String gameSaveConflictLocalLine(int version, String date);

  /// Conflict dialog: local side when the change time is unknown
  ///
  /// In en, this message translates to:
  /// **'Changed after version {version}'**
  String gameSaveConflictLocalLineUnknown(int version);

  /// Conflict dialog: note
  ///
  /// In en, this message translates to:
  /// **'The other version stays in the server\'s history.'**
  String get gameSaveConflictHistoryNote;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get gameContinue;

  /// Session summary line
  ///
  /// In en, this message translates to:
  /// **'Save unchanged, nothing uploaded'**
  String get gameSaveUnchanged;

  /// Session summary line
  ///
  /// In en, this message translates to:
  /// **'No save files found: the game saved somewhere this app does not look, or did not save'**
  String get gameSaveNotFound;

  /// Button on a session summary with errors
  ///
  /// In en, this message translates to:
  /// **'Retry sync'**
  String get gameSessionRetrySync;

  /// Snackbar after a session
  ///
  /// In en, this message translates to:
  /// **'Played {time}'**
  String gameSessionDoneSnack(String time);

  /// Snackbar after a session with a save upload
  ///
  /// In en, this message translates to:
  /// **'Played {time} · save uploaded as version {version}'**
  String gameSessionDoneSnackSaved(String time, int version);

  /// Steam library picker: hint
  ///
  /// In en, this message translates to:
  /// **'The game is restored into this library\'s steamapps folder.'**
  String get gameSteamLibraryPickerHint;

  /// Session summary card title
  ///
  /// In en, this message translates to:
  /// **'Last session'**
  String get gameSessionSummary;

  /// Game upload: which platform folder the game goes under
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get uploadGamePlatform;

  /// Game upload: what a ROM platform expects
  ///
  /// In en, this message translates to:
  /// **'A ROM file ({extensions}); a .cue needs its .bin files next to it.'**
  String uploadGamePlatformHintRom(String extensions);

  /// Game upload: what the PS3 platform expects
  ///
  /// In en, this message translates to:
  /// **'The game folder as RPCS3 expects it: it must contain PS3_GAME/PARAM.SFO.'**
  String get uploadGamePlatformHintPs3;

  /// Game upload: what the Steam platform expects
  ///
  /// In en, this message translates to:
  /// **'Steam\'s appmanifest_<appid>.acf next to the steamapps/common/<installdir> folder of the game.'**
  String get uploadGamePlatformHintSteam;

  /// Game upload: what the Windows platform expects
  ///
  /// In en, this message translates to:
  /// **'One ready-to-run .zip of the game; it is unpacked on the player.'**
  String get uploadGamePlatformHintWindows;

  /// Game upload: what the Linux platform expects
  ///
  /// In en, this message translates to:
  /// **'A GOG .sh installer or a .tar archive of the game.'**
  String get uploadGamePlatformHintLinux;

  /// Game upload: title field
  ///
  /// In en, this message translates to:
  /// **'Game title'**
  String get uploadGameTitle;

  /// Game upload: year field
  ///
  /// In en, this message translates to:
  /// **'Year (optional)'**
  String get uploadGameYear;

  /// Game upload: year field error
  ///
  /// In en, this message translates to:
  /// **'Four digits, 1950–2100'**
  String get uploadGameYearInvalid;

  /// Game upload: title missing
  ///
  /// In en, this message translates to:
  /// **'Enter the game\'s title; it names the folder the game is scanned as.'**
  String get uploadGameTitleRequired;

  /// Game upload: where the folder lands
  ///
  /// In en, this message translates to:
  /// **'Uploads as {platform}/{folder}/'**
  String uploadGameFolderPreview(String platform, String folder);

  /// Upload preview: a game tree without its marker
  ///
  /// In en, this message translates to:
  /// **'Not uploaded: {detail}. The whole game folder, including its marker file, must be uploaded in one go.'**
  String uploadIgnoredGameIncomplete(String detail);

  /// Upload preview: root folder not recognised in a game library
  ///
  /// In en, this message translates to:
  /// **'{name} is not a game folder: expected platform/Title (year)/… with the game\'s files inside'**
  String uploadRootNotGame(String name);

  /// Upload preview: root folder is a platform folder
  ///
  /// In en, this message translates to:
  /// **'{name} is a platform folder: pick the platform above and upload the game folder itself'**
  String uploadRootPlatformFolder(String name);

  /// Upload preview: root folder recognised as a game
  ///
  /// In en, this message translates to:
  /// **'{name} — seen as a game'**
  String uploadRootGame(String name);

  /// After a game upload: polling
  ///
  /// In en, this message translates to:
  /// **'Waiting for the library to pick the game up…'**
  String get uploadGameLookingUp;

  /// After a game upload: not found in time
  ///
  /// In en, this message translates to:
  /// **'The scan has not listed the game yet; check the library in a minute.'**
  String get uploadGameNotYetFound;

  /// After a game upload: the game is listed
  ///
  /// In en, this message translates to:
  /// **'Found in the library: {title} ({platform})'**
  String uploadGameFound(String title, String platform);

  /// After a game upload: save paths from the manifest
  ///
  /// In en, this message translates to:
  /// **'Save locations known (Ludusavi): saves sync between devices.'**
  String get uploadGameSavesKnown;

  /// After a game upload: admin save paths
  ///
  /// In en, this message translates to:
  /// **'Save locations set by an administrator.'**
  String get uploadGameSavesAdmin;

  /// After a game upload: no save paths
  ///
  /// In en, this message translates to:
  /// **'No save locations known yet: saves are not synced until an administrator sets them on the game page.'**
  String get uploadGameSavesUnknown;

  /// Admin game upload: entry tile
  ///
  /// In en, this message translates to:
  /// **'Find games on this computer'**
  String get uploadGamesScanTitle;

  /// Admin game upload: entry tile subtitle
  ///
  /// In en, this message translates to:
  /// **'Looks in your game folders and Steam libraries'**
  String get uploadGamesScanSubtitle;

  /// Game candidates page title
  ///
  /// In en, this message translates to:
  /// **'Games on this computer'**
  String get uploadGamesCandidatesTitle;

  /// Game candidates page: scanning
  ///
  /// In en, this message translates to:
  /// **'Looking for games…'**
  String get uploadGamesScanning;

  /// Game candidates page: empty
  ///
  /// In en, this message translates to:
  /// **'No games found in {folders}. Add the folders your games are in under Game settings.'**
  String uploadGamesNoneFound(String folders);

  /// Game candidates page: nothing to scan
  ///
  /// In en, this message translates to:
  /// **'No game folders on this computer yet: add one under Game settings.'**
  String get uploadGamesNoFolders;

  /// Candidate badge
  ///
  /// In en, this message translates to:
  /// **'Already in the library'**
  String get uploadGamesInLibrary;

  /// Candidate badge
  ///
  /// In en, this message translates to:
  /// **'No year'**
  String get uploadGamesNoYear;

  /// Candidate badge: two candidates land in one server folder
  ///
  /// In en, this message translates to:
  /// **'Same folder as {title}'**
  String uploadGamesConflict(String title);

  /// Per platform group
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get uploadGamesSelectAll;

  /// Per platform group
  ///
  /// In en, this message translates to:
  /// **'Select none'**
  String get uploadGamesSelectNone;

  /// FAB; size is '' or ' · 12 GB'
  ///
  /// In en, this message translates to:
  /// **'Upload {count, plural, =1{1 game} other{{count} games}}{size}'**
  String uploadGamesUpload(int count, String size);

  /// Action
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get uploadGamesRescan;

  /// Action: manual pick
  ///
  /// In en, this message translates to:
  /// **'Choose another folder…'**
  String get uploadGamesOtherFolder;

  /// Action: link to the game settings
  ///
  /// In en, this message translates to:
  /// **'Game folders…'**
  String get uploadGamesSettings;

  /// Edit dialog title
  ///
  /// In en, this message translates to:
  /// **'Title and year'**
  String get uploadGamesEditTitle;

  /// Candidate subtitle when the tree is not listed yet
  ///
  /// In en, this message translates to:
  /// **'size known when listed'**
  String get uploadGamesSizeUnknown;

  /// Candidate subtitle
  ///
  /// In en, this message translates to:
  /// **'Steam app {appId}'**
  String uploadGamesSteamApp(int appId);

  /// Admin upload page: batch summary
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 game selected} other{{count} games selected}} · {size}'**
  String uploadGamesSelected(int count, String size);

  /// Admin upload page: back to the list
  ///
  /// In en, this message translates to:
  /// **'Change selection'**
  String get uploadGamesChange;

  /// Batch progress headline
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} games up'**
  String uploadGamesBatchProgress(int done, int total);

  /// Batch finished headline; rest is '' or ', 2 skipped, 1 failed'
  ///
  /// In en, this message translates to:
  /// **'{done, plural, =1{1 game uploaded} other{{done} games uploaded}}{rest}'**
  String uploadGamesBatchFinished(int done, String rest);

  /// Part of the finished headline
  ///
  /// In en, this message translates to:
  /// **'{count} skipped'**
  String uploadGamesSkippedN(int count);

  /// Part of the finished headline
  ///
  /// In en, this message translates to:
  /// **'{count} failed'**
  String uploadGamesFailedN(int count);

  /// Batch item phase
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get uploadGamesPhaseQueued;

  /// Batch item phase
  ///
  /// In en, this message translates to:
  /// **'Listing files…'**
  String get uploadGamesPhasePreparing;

  /// Batch item phase
  ///
  /// In en, this message translates to:
  /// **'Uploaded'**
  String get uploadGamesPhaseDone;

  /// Batch item phase
  ///
  /// In en, this message translates to:
  /// **'Already on the server'**
  String get uploadGamesPhaseSkipped;

  /// Batch item phase
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get uploadGamesPhaseFailed;

  /// Batch item phase
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get uploadGamesPhaseCancelled;

  /// Batch item: 429
  ///
  /// In en, this message translates to:
  /// **'The server is busy; trying again shortly'**
  String get uploadGamesWaitingServer;

  /// After the batch
  ///
  /// In en, this message translates to:
  /// **'{found} of {count} listed in the library'**
  String uploadGamesFoundCount(int found, int count);

  /// After the batch
  ///
  /// In en, this message translates to:
  /// **'Waiting for the scan to list the games…'**
  String get uploadGamesLookingUp;

  /// Batch item after the probe
  ///
  /// In en, this message translates to:
  /// **'Not listed by the scan yet'**
  String get uploadGamesNotListed;

  /// After the batch
  ///
  /// In en, this message translates to:
  /// **'Upload more games'**
  String get uploadGamesUploadMore;

  /// Resume card
  ///
  /// In en, this message translates to:
  /// **'A game batch was interrupted'**
  String get uploadGamesResumeTitle;

  /// Resume card
  ///
  /// In en, this message translates to:
  /// **'{title} and {count, plural, =0{no others} =1{1 more game} other{{count} more games}} are still to go up. Continue where it stopped?'**
  String uploadGamesResumeBody(String title, int count);

  /// Resume card action
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get uploadResumeNow;

  /// Game settings section
  ///
  /// In en, this message translates to:
  /// **'Game folders on this computer'**
  String get gameSettingsSources;

  /// Game settings section hint
  ///
  /// In en, this message translates to:
  /// **'Where the upload page looks for games. Steam libraries are found on their own.'**
  String get gameSettingsSourcesHint;

  /// Game settings: a default source folder
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get gameSettingsSourceDefault;

  /// Game settings action
  ///
  /// In en, this message translates to:
  /// **'Add folder…'**
  String get gameSettingsAddSource;

  /// Game settings: configured folder is gone
  ///
  /// In en, this message translates to:
  /// **'Folder not found'**
  String get gameSettingsSourceMissing;

  /// Game settings info line
  ///
  /// In en, this message translates to:
  /// **'Steam libraries: {paths}'**
  String gameSettingsSteamLibraries(String paths);

  /// Game settings info line
  ///
  /// In en, this message translates to:
  /// **'No Steam installation found'**
  String get gameSettingsSteamNone;

  /// Edit dialog action
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get uploadGamesSave;

  /// Candidates page: platform filter chip
  ///
  /// In en, this message translates to:
  /// **'All platforms'**
  String get uploadGamesAllPlatforms;

  /// Candidate subtitle: found through RPCS3's own game list
  ///
  /// In en, this message translates to:
  /// **'RPCS3'**
  String get uploadGamesFromRpcs3;

  /// Game page: a copy that was already on this computer
  ///
  /// In en, this message translates to:
  /// **'Plays your Steam copy in {path}; nothing was downloaded.'**
  String gameAdoptedSteam(String path);

  /// Game page: a copy that was already on this computer
  ///
  /// In en, this message translates to:
  /// **'Plays your RPCS3 copy in {path}; nothing was downloaded.'**
  String gameAdoptedRpcs3(String path);

  /// Game page: a copy that was already on this computer
  ///
  /// In en, this message translates to:
  /// **'your own copy, not downloaded by Ister'**
  String get gameAdoptedTile;

  /// Game page: a copy that was already on this computer
  ///
  /// In en, this message translates to:
  /// **'Forget on this device'**
  String get gameForgetCopy;

  /// Game page: a copy that was already on this computer
  ///
  /// In en, this message translates to:
  /// **'The game is no longer counted as installed here. Your copy and its saves stay where they are.'**
  String get gameForgetCopyConfirm;

  /// Game page: a copy that was already on this computer
  ///
  /// In en, this message translates to:
  /// **'Update replaces your own copy with the server\'s files.'**
  String get gameAdoptedUpdateHint;

  /// Menu item on a movie/show/album/… page (admins only): opens the artwork picker
  ///
  /// In en, this message translates to:
  /// **'Change artwork'**
  String get changeArtwork;

  /// Artwork picker: the poster/cover slot
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get artworkCover;

  /// Artwork picker: the backdrop slot
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get artworkBackground;

  /// Artwork picker: section with the image that wins today
  ///
  /// In en, this message translates to:
  /// **'Currently shown'**
  String get artworkCurrent;

  /// Artwork picker: the shown image is an explicit choice
  ///
  /// In en, this message translates to:
  /// **'Chosen by an admin'**
  String get artworkSelectedByAdmin;

  /// Artwork picker: the shown image is the automatic pick (no admin choice)
  ///
  /// In en, this message translates to:
  /// **'Picked automatically'**
  String get artworkAutomatic;

  /// Artwork picker: section with the images the server already has
  ///
  /// In en, this message translates to:
  /// **'On the server'**
  String get artworkOnServer;

  /// Artwork picker: section with alternatives a metadata provider offers; {source} is the provider name, e.g. TMDB
  ///
  /// In en, this message translates to:
  /// **'From {source}'**
  String artworkFromProvider(String source);

  /// Artwork picker: empty state of the provider section
  ///
  /// In en, this message translates to:
  /// **'No alternatives from a metadata provider for this item.'**
  String get artworkNoRemote;

  /// Artwork picker: the item has no image of this type
  ///
  /// In en, this message translates to:
  /// **'No images yet'**
  String get artworkEmpty;

  /// Artwork picker: button that opens the file picker
  ///
  /// In en, this message translates to:
  /// **'Upload image…'**
  String get artworkUpload;

  /// Artwork picker: button that opens the frame position dialog
  ///
  /// In en, this message translates to:
  /// **'Frame from video…'**
  String get artworkFromVideo;

  /// Frame dialog: the chosen position, e.g. 'Frame at 12:34'
  ///
  /// In en, this message translates to:
  /// **'Frame at {time}'**
  String artworkFrameAt(String time);

  /// Frame dialog: explanation under the slider
  ///
  /// In en, this message translates to:
  /// **'The server grabs this frame from the video and uses it as the image.'**
  String get artworkFrameHint;

  /// Frame dialog: confirm button
  ///
  /// In en, this message translates to:
  /// **'Use this frame'**
  String get artworkUseFrame;

  /// Artwork picker: drop the admin's choice
  ///
  /// In en, this message translates to:
  /// **'Back to automatic'**
  String get artworkResetAuto;

  /// Artwork picker: badge on a provider candidate the server already stored
  ///
  /// In en, this message translates to:
  /// **'Already on the server'**
  String get artworkAlreadyOnServer;

  /// Artwork picker: delete an uploaded/grabbed image (tooltip + dialog title + confirm button)
  ///
  /// In en, this message translates to:
  /// **'Delete image'**
  String get artworkDelete;

  /// Artwork picker: body of the delete confirmation
  ///
  /// In en, this message translates to:
  /// **'The uploaded image is removed from the server. Scanned and provider images cannot be deleted.'**
  String get artworkDeleteConfirm;

  /// Artwork picker: source label for an image the server found next to the media or generated itself
  ///
  /// In en, this message translates to:
  /// **'Local file or generated frame'**
  String get artworkSourceLocal;

  /// Artwork picker: source label for a frame an admin grabbed
  ///
  /// In en, this message translates to:
  /// **'Frame from the video'**
  String get artworkSourceFrame;

  /// Artwork picker: source label for an admin upload
  ///
  /// In en, this message translates to:
  /// **'Uploaded'**
  String get artworkSourceUpload;

  /// Snackbar after a successful artwork change
  ///
  /// In en, this message translates to:
  /// **'Artwork updated'**
  String get artworkChanged;

  /// Snackbar after a failed artwork change; {error} is the server's message
  ///
  /// In en, this message translates to:
  /// **'Could not change the artwork: {error}'**
  String artworkFailed(String error);

  /// Artwork picker: the server predates the feature
  ///
  /// In en, this message translates to:
  /// **'This server does not support changing artwork yet.'**
  String get artworkServerTooOld;

  /// Video controls: tooltip of the admin's artwork button
  ///
  /// In en, this message translates to:
  /// **'Artwork'**
  String get artworkMenuTooltip;

  /// Video controls sheet: take the current frame as the item's background image
  ///
  /// In en, this message translates to:
  /// **'Use this frame as background'**
  String get artworkSetFrameAsBackground;

  /// Video controls sheet: take the current frame as the item's cover image
  ///
  /// In en, this message translates to:
  /// **'Use this frame as cover'**
  String get artworkSetFrameAsCover;

  /// Server home: reminder card for an upload interrupted in an earlier run of the app
  ///
  /// In en, this message translates to:
  /// **'{title} stopped before it was done. Continue where it left off?'**
  String uploadUnfinishedHomeBody(String title);

  /// Server home: reminder card when the interrupted upload has no stored name
  ///
  /// In en, this message translates to:
  /// **'It stopped before it was done. Continue where it left off?'**
  String get uploadUnfinishedHomeBodyUnnamed;

  /// Photo library: tab with all photos by date
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get photosTabTimeline;

  /// Photo library: tab with the user's albums
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get photosTabAlbums;

  /// Photo library: tab that browses the folders on disk
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get photosTabFolders;

  /// Photo library: tab with places and the map
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get photosTabPlaces;

  /// Photo library: the list of favourite photos (menu item and page title)
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get photosFavorites;

  /// Photo library: the trash (menu item and page title)
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get photosTrash;

  /// Photo library: photos in folders the admin shared with every user
  ///
  /// In en, this message translates to:
  /// **'Shared with everyone'**
  String get photosSharedLibrary;

  /// Photo library: the user's own photos, as opposed to the shared ones
  ///
  /// In en, this message translates to:
  /// **'My photos'**
  String get photosMine;

  /// Photo library: empty timeline, title
  ///
  /// In en, this message translates to:
  /// **'No photos yet'**
  String get photosEmptyTimeline;

  /// Photo library: empty timeline, explanation
  ///
  /// In en, this message translates to:
  /// **'Photos you add or back up from your phone show up here.'**
  String get photosEmptyTimelineHint;

  /// Photo list (album, folder, favourites): empty state
  ///
  /// In en, this message translates to:
  /// **'Nothing here'**
  String get photosEmptyList;

  /// Photo selection bar: how many photos are selected
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String photosSelectedCount(int count);

  /// Photo action: add the photo(s) to an album
  ///
  /// In en, this message translates to:
  /// **'Add to album'**
  String get photosAddToAlbum;

  /// Photo action inside an album
  ///
  /// In en, this message translates to:
  /// **'Remove from album'**
  String get photosRemoveFromAlbum;

  /// Photo action: delete (to the trash)
  ///
  /// In en, this message translates to:
  /// **'Move to trash'**
  String get photosMoveToTrash;

  /// Confirmation before trashing photos
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Move this photo to the trash?} other{Move {count} photos to the trash?}}'**
  String photosMoveToTrashConfirm(int count);

  /// Note under the trash confirmation and on the trash page
  ///
  /// In en, this message translates to:
  /// **'Photos in the trash are deleted for good after {days} days.'**
  String photosTrashRetentionNote(int days);

  /// Trash: put photos back
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get photosRestore;

  /// Trash: delete photos for good
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get photosDeleteForever;

  /// Confirmation before deleting trashed photos for good
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete this photo permanently? This cannot be undone.} other{Delete {count} photos permanently? This cannot be undone.}}'**
  String photosDeleteForeverConfirm(int count);

  /// Trash: delete everything in it
  ///
  /// In en, this message translates to:
  /// **'Empty trash'**
  String get photosEmptyTrash;

  /// Confirmation before emptying the trash
  ///
  /// In en, this message translates to:
  /// **'Everything in the trash is deleted permanently. This cannot be undone.'**
  String get photosEmptyTrashConfirm;

  /// Trash: empty state
  ///
  /// In en, this message translates to:
  /// **'The trash is empty'**
  String get photosTrashIsEmpty;

  /// Photo action: mark as favourite
  ///
  /// In en, this message translates to:
  /// **'Favourite'**
  String get photosFavorite;

  /// Photo action: unmark as favourite
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get photosUnfavorite;

  /// Photo viewer: open the details sheet
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get photosInfo;

  /// Photo viewer: save the untouched file to this device
  ///
  /// In en, this message translates to:
  /// **'Save original'**
  String get photosDownloadOriginal;

  /// Snackbar after saving an original
  ///
  /// In en, this message translates to:
  /// **'Saved to {path}'**
  String photosSavedTo(String path);

  /// Photo viewer: start a slideshow
  ///
  /// In en, this message translates to:
  /// **'Slideshow'**
  String get photosSlideshow;

  /// Photo timeline: pick a month to scroll to
  ///
  /// In en, this message translates to:
  /// **'Jump to date'**
  String get photosJumpToDate;

  /// Create an album (button, dialog title)
  ///
  /// In en, this message translates to:
  /// **'New album'**
  String get photosNewAlbum;

  /// Text field label for an album's name
  ///
  /// In en, this message translates to:
  /// **'Album name'**
  String get photosAlbumName;

  /// Dialog button: create the album
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get photosCreate;

  /// How many photos an album, folder or place holds
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No photos} =1{1 photo} other{{count} photos}}'**
  String photosPhotoCount(int count);

  /// Albums tab: empty state title
  ///
  /// In en, this message translates to:
  /// **'No albums yet'**
  String get photosNoAlbums;

  /// Albums tab: empty state explanation
  ///
  /// In en, this message translates to:
  /// **'Collect photos in an album and share it with others.'**
  String get photosNoAlbumsHint;

  /// Album action and sheet title
  ///
  /// In en, this message translates to:
  /// **'Share album'**
  String get photosShareAlbum;

  /// Share sheet: heading above the member list
  ///
  /// In en, this message translates to:
  /// **'Shared with'**
  String get photosAlbumMembers;

  /// Share sheet: nobody else has access
  ///
  /// In en, this message translates to:
  /// **'Only you can see this album.'**
  String get photosAlbumNotShared;

  /// Share sheet: pick a user to share with
  ///
  /// In en, this message translates to:
  /// **'Add someone'**
  String get photosAddMember;

  /// Album role: viewer
  ///
  /// In en, this message translates to:
  /// **'Can view'**
  String get photosRoleViewer;

  /// Album role: contributor
  ///
  /// In en, this message translates to:
  /// **'Can add photos'**
  String get photosRoleContributor;

  /// Album role: co-manager
  ///
  /// In en, this message translates to:
  /// **'Can manage'**
  String get photosRoleManager;

  /// Share sheet: remove a member
  ///
  /// In en, this message translates to:
  /// **'Remove access'**
  String get photosRemoveMember;

  /// Share sheet: label of the album's owner
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get photosAlbumOwner;

  /// Album action
  ///
  /// In en, this message translates to:
  /// **'Rename album'**
  String get photosRenameAlbum;

  /// Album action
  ///
  /// In en, this message translates to:
  /// **'Delete album'**
  String get photosDeleteAlbum;

  /// Confirmation before deleting an album
  ///
  /// In en, this message translates to:
  /// **'Photos that were uploaded into this album go to the trash. Photos that were added from a library stay where they are.'**
  String get photosDeleteAlbumConfirm;

  /// Album action for a member
  ///
  /// In en, this message translates to:
  /// **'Leave album'**
  String get photosLeaveAlbum;

  /// Confirmation before leaving an album
  ///
  /// In en, this message translates to:
  /// **'You will no longer see this album or its photos.'**
  String get photosLeaveAlbumConfirm;

  /// Photo action inside an album
  ///
  /// In en, this message translates to:
  /// **'Use as album cover'**
  String get photosSetAsCover;

  /// Album card: who shared it with the user
  ///
  /// In en, this message translates to:
  /// **'Shared by {name}'**
  String photosSharedBy(String name);

  /// Upload photos from this device (button)
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get photosAddPhotos;

  /// Upload progress
  ///
  /// In en, this message translates to:
  /// **'Uploading {done} of {total}'**
  String photosUploadProgress(int done, int total);

  /// Snackbar after an upload
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo added} other{{count} photos added}}'**
  String photosUploadDone(int count);

  /// Upload result: files skipped because the server already had them
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 was already there} other{{count} were already there}}'**
  String photosUploadDuplicates(int count);

  /// Upload result: failures
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 could not be uploaded} other{{count} could not be uploaded}}'**
  String photosUploadFailed(int count);

  /// Shown when the server has no photo library to upload to
  ///
  /// In en, this message translates to:
  /// **'This server does not accept photo uploads.'**
  String get photosUploadUnavailable;

  /// Folders tab: empty state
  ///
  /// In en, this message translates to:
  /// **'No folders'**
  String get photosNoFolders;

  /// Places tab: empty state title
  ///
  /// In en, this message translates to:
  /// **'No places yet'**
  String get photosNoPlaces;

  /// Places tab: empty state explanation
  ///
  /// In en, this message translates to:
  /// **'Photos taken with location turned on show up here.'**
  String get photosNoPlacesHint;

  /// Places tab: the map
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get photosMap;

  /// Badge on a live photo; also the button that plays its clip
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get photosLive;

  /// Photo the server could not decode
  ///
  /// In en, this message translates to:
  /// **'No preview'**
  String get photosNoPreview;

  /// Photo info: shot date
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get photosDetailTaken;

  /// Photo info: file name and size
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get photosDetailFile;

  /// Photo info: camera and exposure
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get photosDetailCamera;

  /// Photo info: where it was taken
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get photosDetailPlace;

  /// Photo info: the folder on the server
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get photosDetailFolder;

  /// Photo info: the albums it is in
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get photosDetailAlbums;

  /// Photo info: who uploaded it
  ///
  /// In en, this message translates to:
  /// **'Uploaded by'**
  String get photosDetailUploadedBy;

  /// Backup of the device's camera roll (menu item, page title)
  ///
  /// In en, this message translates to:
  /// **'Phone backup'**
  String get photosBackup;

  /// Backup settings: main switch
  ///
  /// In en, this message translates to:
  /// **'Back up photos from this device'**
  String get photosBackupEnable;

  /// Backup settings: explanation under the main switch
  ///
  /// In en, this message translates to:
  /// **'New photos and videos are copied to your own photos on this server.'**
  String get photosBackupEnableHint;

  /// Backup settings
  ///
  /// In en, this message translates to:
  /// **'Only on Wi-Fi'**
  String get photosBackupWifiOnly;

  /// Backup settings
  ///
  /// In en, this message translates to:
  /// **'In the background only while charging'**
  String get photosBackupCharging;

  /// Backup settings: which device albums
  ///
  /// In en, this message translates to:
  /// **'Albums to back up'**
  String get photosBackupAlbums;

  /// Backup settings: back up every album on the device
  ///
  /// In en, this message translates to:
  /// **'All photos'**
  String get photosBackupAllAlbums;

  /// Backup settings: start a run by hand
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get photosBackupNow;

  /// Backup status
  ///
  /// In en, this message translates to:
  /// **'Everything is backed up'**
  String get photosBackupUpToDate;

  /// Backup status while running
  ///
  /// In en, this message translates to:
  /// **'Backing up {done} of {total}'**
  String photosBackupRunning(int done, int total);

  /// Backup status while scanning the camera roll
  ///
  /// In en, this message translates to:
  /// **'Checking for new photos…'**
  String get photosBackupChecking;

  /// Backup status
  ///
  /// In en, this message translates to:
  /// **'Waiting for Wi-Fi'**
  String get photosBackupWaitingWifi;

  /// Backup status: not yet uploaded
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo waiting} other{{count} photos waiting}}'**
  String photosBackupPending(int count);

  /// Backup status
  ///
  /// In en, this message translates to:
  /// **'Last backup: {when}'**
  String photosBackupLastRun(String when);

  /// Backup status
  ///
  /// In en, this message translates to:
  /// **'Not backed up yet'**
  String get photosBackupNever;

  /// Backup status: failures of the last run
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 failed and is retried next time} other{{count} failed and are retried next time}}'**
  String photosBackupErrors(int count);

  /// Backup settings: photo library permission missing
  ///
  /// In en, this message translates to:
  /// **'Ister needs access to your photos to back them up.'**
  String get photosBackupPermission;

  /// Backup settings: button that asks for the permission
  ///
  /// In en, this message translates to:
  /// **'Allow access'**
  String get photosBackupGrant;

  /// Backup settings: honest note about iOS background limits
  ///
  /// In en, this message translates to:
  /// **'iOS decides when a background backup may run, usually while the phone is charging on Wi-Fi. Open the app to back up right away.'**
  String get photosBackupIosNote;

  /// Backup settings: a device backs up to one server only
  ///
  /// In en, this message translates to:
  /// **'This device backs up to {server}. Turn it off there first.'**
  String photosBackupOtherServer(String server);

  /// Backup: delete backed-up photos from the device
  ///
  /// In en, this message translates to:
  /// **'Free up space'**
  String get photosFreeUpSpace;

  /// Free up space: what can be removed
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo ({size}) is safely on the server and can be removed from this device.} other{{count} photos ({size}) are safely on the server and can be removed from this device.}}'**
  String photosFreeUpSpaceBody(int count, String size);

  /// Free up space: nothing qualifies
  ///
  /// In en, this message translates to:
  /// **'Nothing to free up. Only photos the server has confirmed it holds are offered.'**
  String get photosFreeUpSpaceNone;

  /// Free up space: confirm button
  ///
  /// In en, this message translates to:
  /// **'Remove from device'**
  String get photosFreeUpSpaceConfirm;

  /// Snackbar after freeing up space
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo removed from this device} other{{count} photos removed from this device}}'**
  String photosFreeUpSpaceDone(int count);

  /// Admin: page that assigns photo folders to users
  ///
  /// In en, this message translates to:
  /// **'Photo folders'**
  String get photosRootsTitle;

  /// Admin photo folders: explanation
  ///
  /// In en, this message translates to:
  /// **'Only the owner sees the photos in a folder. Give each folder to the person it belongs to, or share it with everyone.'**
  String get photosRootsIntro;

  /// Admin photo folders: the folder is not assigned
  ///
  /// In en, this message translates to:
  /// **'Nobody'**
  String get photosRootUnassigned;

  /// Admin photo folders: shared with every user
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get photosRootEveryone;

  /// Admin photo folders: the folder belongs to an album
  ///
  /// In en, this message translates to:
  /// **'Album: {name}'**
  String photosRootAlbum(String name);

  /// Admin photo folders: files not in any folder
  ///
  /// In en, this message translates to:
  /// **'Files in the library root'**
  String get photosRootLoose;

  /// Admin photo folders: empty state
  ///
  /// In en, this message translates to:
  /// **'No folders yet. Scan the photo library first.'**
  String get photosRootsEmpty;

  /// Photo action: download for offline viewing
  ///
  /// In en, this message translates to:
  /// **'Keep offline'**
  String get photosOfflineSave;

  /// Snackbar after downloading photos
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo kept offline} other{{count} photos kept offline}}'**
  String photosOfflineSaved(int count);

  /// Downloads page: section with photos kept offline
  ///
  /// In en, this message translates to:
  /// **'Offline photos'**
  String get photosOfflineTitle;

  /// Generic snackbar for a failed photo action
  ///
  /// In en, this message translates to:
  /// **'That did not work. Try again.'**
  String get photosActionFailed;

  /// Server home: shelf with the newest photos
  ///
  /// In en, this message translates to:
  /// **'Recent photos'**
  String get photosRecent;

  /// Admin settings tile: subtitle of the photo folders entry
  ///
  /// In en, this message translates to:
  /// **'Who each photo folder belongs to'**
  String get photosRootsSubtitle;

  /// Settings tile and page title: keep the app running in the tray, start at login
  ///
  /// In en, this message translates to:
  /// **'Background & startup'**
  String get backgroundSettings;

  /// Settings tile subtitle for the background settings
  ///
  /// In en, this message translates to:
  /// **'Keep this computer available as a playback device'**
  String get backgroundSettingsSubtitle;

  /// Intro text on the background settings page
  ///
  /// In en, this message translates to:
  /// **'With Ister in the background this computer stays in the device list, so you can start playback here from your phone or another computer. These settings apply to this computer only.'**
  String get backgroundIntro;

  /// Switch: closing the window hides the app to the tray instead of quitting
  ///
  /// In en, this message translates to:
  /// **'Keep running in the background'**
  String get backgroundKeepRunning;

  /// Description of the keep-running switch
  ///
  /// In en, this message translates to:
  /// **'Closing the window hides Ister behind its tray icon instead of quitting'**
  String get backgroundKeepRunningDescription;

  /// Switch: launch the app at login
  ///
  /// In en, this message translates to:
  /// **'Start when the computer starts'**
  String get backgroundAutostart;

  /// Description of the start-at-login switch
  ///
  /// In en, this message translates to:
  /// **'Starts in the background, without opening a window'**
  String get backgroundAutostartDescription;

  /// Shown instead of the description when start-at-login cannot be offered
  ///
  /// In en, this message translates to:
  /// **'Not available on this version of the operating system'**
  String get backgroundAutostartUnsupported;

  /// Snackbar when registering start-at-login was refused
  ///
  /// In en, this message translates to:
  /// **'The system did not let Ister start automatically.'**
  String get backgroundAutostartFailed;

  /// Hint on desktops without a system tray (e.g. GNOME without an extension)
  ///
  /// In en, this message translates to:
  /// **'This desktop does not show tray icons. To bring the window back, start Ister again from the app launcher.'**
  String get backgroundNoTrayHint;

  /// Button: really quit the app instead of hiding it
  ///
  /// In en, this message translates to:
  /// **'Quit Ister'**
  String get backgroundQuit;

  /// Description of the quit button
  ///
  /// In en, this message translates to:
  /// **'Stops playback and closes the app completely'**
  String get backgroundQuitDescription;

  /// Tray icon menu: show the app window
  ///
  /// In en, this message translates to:
  /// **'Open Ister'**
  String get trayOpen;

  /// Tray icon menu: toggle playback
  ///
  /// In en, this message translates to:
  /// **'Play / pause'**
  String get trayPlayPause;

  /// Tray icon menu: quit the app
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get trayQuit;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'nl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'nl':
      return AppLocalizationsNl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
