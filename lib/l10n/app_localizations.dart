import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'TapLoad'**
  String get appTitle;

  /// No description provided for @downloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloads;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @plugins.
  ///
  /// In en, this message translates to:
  /// **'Plugins'**
  String get plugins;

  /// No description provided for @newDownload.
  ///
  /// In en, this message translates to:
  /// **'New Download'**
  String get newDownload;

  /// No description provided for @pasteUrl.
  ///
  /// In en, this message translates to:
  /// **'Paste URL here'**
  String get pasteUrl;

  /// No description provided for @xCdnUrlRejected.
  ///
  /// In en, this message translates to:
  /// **'Paste the tweet link (x.com/.../status/...), not the video file.'**
  String get xCdnUrlRejected;

  /// No description provided for @unsupportedDownloadUrl.
  ///
  /// In en, this message translates to:
  /// **'This page is not a downloadable video (invite or unsupported site).'**
  String get unsupportedDownloadUrl;

  /// No description provided for @startDownload.
  ///
  /// In en, this message translates to:
  /// **'Start Download'**
  String get startDownload;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @openFile.
  ///
  /// In en, this message translates to:
  /// **'Open File'**
  String get openFile;

  /// No description provided for @openFolder.
  ///
  /// In en, this message translates to:
  /// **'Open Folder'**
  String get openFolder;

  /// No description provided for @clearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get clearHistory;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get deselectAll;

  /// No description provided for @statusQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get statusQueued;

  /// No description provided for @statusDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get statusDownloading;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statusFailed;

  /// No description provided for @statusCanceled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get statusCanceled;

  /// No description provided for @statusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get statusPaused;

  /// No description provided for @statusExtracting.
  ///
  /// In en, this message translates to:
  /// **'Extracting'**
  String get statusExtracting;

  /// No description provided for @statusDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get statusDuplicate;

  /// No description provided for @sidebarAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get sidebarAll;

  /// No description provided for @sidebarActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get sidebarActive;

  /// No description provided for @sidebarCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get sidebarCompleted;

  /// No description provided for @sidebarFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get sidebarFailed;

  /// No description provided for @sidebarBySource.
  ///
  /// In en, this message translates to:
  /// **'By Source'**
  String get sidebarBySource;

  /// No description provided for @settingsGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneral;

  /// No description provided for @settingsOutput.
  ///
  /// In en, this message translates to:
  /// **'Output'**
  String get settingsOutput;

  /// No description provided for @settingsAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get settingsAdvanced;

  /// No description provided for @settingsPerformance.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get settingsPerformance;

  /// No description provided for @settingsSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsSystem;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsPlugins.
  ///
  /// In en, this message translates to:
  /// **'Plugins'**
  String get settingsPlugins;

  /// No description provided for @audioOnly.
  ///
  /// In en, this message translates to:
  /// **'Audio Only'**
  String get audioOnly;

  /// No description provided for @audioOnlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Extract audio only (MP3) from videos'**
  String get audioOnlyDesc;

  /// No description provided for @autoStart.
  ///
  /// In en, this message translates to:
  /// **'Auto-Start'**
  String get autoStart;

  /// No description provided for @autoStartDesc.
  ///
  /// In en, this message translates to:
  /// **'Start downloads immediately when added'**
  String get autoStartDesc;

  /// No description provided for @preferredQuality.
  ///
  /// In en, this message translates to:
  /// **'Preferred Quality'**
  String get preferredQuality;

  /// No description provided for @maxConcurrent.
  ///
  /// In en, this message translates to:
  /// **'Max Concurrent Downloads'**
  String get maxConcurrent;

  /// No description provided for @outputFolder.
  ///
  /// In en, this message translates to:
  /// **'Output Folder'**
  String get outputFolder;

  /// No description provided for @chooseFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose Folder'**
  String get chooseFolder;

  /// No description provided for @useCookies.
  ///
  /// In en, this message translates to:
  /// **'Use Browser Cookies'**
  String get useCookies;

  /// No description provided for @useCookiesDesc.
  ///
  /// In en, this message translates to:
  /// **'Use cookies from your browser for authentication'**
  String get useCookiesDesc;

  /// No description provided for @useProxy.
  ///
  /// In en, this message translates to:
  /// **'Use Proxy'**
  String get useProxy;

  /// No description provided for @useProxyDesc.
  ///
  /// In en, this message translates to:
  /// **'Route downloads through a proxy server'**
  String get useProxyDesc;

  /// No description provided for @minimizeToTray.
  ///
  /// In en, this message translates to:
  /// **'Minimize to Tray'**
  String get minimizeToTray;

  /// No description provided for @minimizeToTrayDesc.
  ///
  /// In en, this message translates to:
  /// **'Minimize to system tray instead of closing'**
  String get minimizeToTrayDesc;

  /// No description provided for @autoStartApp.
  ///
  /// In en, this message translates to:
  /// **'Start with Windows'**
  String get autoStartApp;

  /// No description provided for @autoStartAppDesc.
  ///
  /// In en, this message translates to:
  /// **'Launch app on system startup'**
  String get autoStartAppDesc;

  /// No description provided for @autoUpdateYtDlp.
  ///
  /// In en, this message translates to:
  /// **'Auto-update yt-dlp'**
  String get autoUpdateYtDlp;

  /// No description provided for @autoUpdateYtDlpDesc.
  ///
  /// In en, this message translates to:
  /// **'Check for yt-dlp updates on startup'**
  String get autoUpdateYtDlpDesc;

  /// No description provided for @showNotifications.
  ///
  /// In en, this message translates to:
  /// **'Show Notifications'**
  String get showNotifications;

  /// No description provided for @showNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Desktop notifications for downloads'**
  String get showNotificationsDesc;

  /// No description provided for @clipboardMonitor.
  ///
  /// In en, this message translates to:
  /// **'Clipboard Monitor'**
  String get clipboardMonitor;

  /// No description provided for @clipboardMonitorDesc.
  ///
  /// In en, this message translates to:
  /// **'Auto-detect URLs from clipboard'**
  String get clipboardMonitorDesc;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language'**
  String get languageDesc;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose application theme'**
  String get themeDesc;

  /// No description provided for @accentColor.
  ///
  /// In en, this message translates to:
  /// **'Accent Color'**
  String get accentColor;

  /// No description provided for @accentColorDesc.
  ///
  /// In en, this message translates to:
  /// **'Customize the accent color'**
  String get accentColorDesc;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @systemMode.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemMode;

  /// No description provided for @totalDownloads.
  ///
  /// In en, this message translates to:
  /// **'Total Downloads'**
  String get totalDownloads;

  /// No description provided for @downloadsToday.
  ///
  /// In en, this message translates to:
  /// **'Downloads Today'**
  String get downloadsToday;

  /// No description provided for @totalData.
  ///
  /// In en, this message translates to:
  /// **'Total Data'**
  String get totalData;

  /// No description provided for @freeSpace.
  ///
  /// In en, this message translates to:
  /// **'Free Space'**
  String get freeSpace;

  /// No description provided for @last7Days.
  ///
  /// In en, this message translates to:
  /// **'Activity (Last 7 Days)'**
  String get last7Days;

  /// No description provided for @sourceDistribution.
  ///
  /// In en, this message translates to:
  /// **'Source Distribution'**
  String get sourceDistribution;

  /// No description provided for @keyboardShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Keyboard Shortcuts'**
  String get keyboardShortcuts;

  /// No description provided for @newDownloadShortcut.
  ///
  /// In en, this message translates to:
  /// **'New Download'**
  String get newDownloadShortcut;

  /// No description provided for @settingsShortcut.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get settingsShortcut;

  /// No description provided for @dashboardShortcut.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardShortcut;

  /// No description provided for @minimizeShortcut.
  ///
  /// In en, this message translates to:
  /// **'Minimize'**
  String get minimizeShortcut;

  /// No description provided for @inspector.
  ///
  /// In en, this message translates to:
  /// **'Inspector'**
  String get inspector;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// No description provided for @logs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get logs;

  /// No description provided for @selectDownload.
  ///
  /// In en, this message translates to:
  /// **'Select a download'**
  String get selectDownload;

  /// No description provided for @checkDependencies.
  ///
  /// In en, this message translates to:
  /// **'Check Dependencies'**
  String get checkDependencies;

  /// No description provided for @checkDependenciesDesc.
  ///
  /// In en, this message translates to:
  /// **'Check yt-dlp, ffmpeg & aria2c status'**
  String get checkDependenciesDesc;

  /// No description provided for @verifyingBinaries.
  ///
  /// In en, this message translates to:
  /// **'Verifying binaries...'**
  String get verifyingBinaries;

  /// No description provided for @dependenciesVerified.
  ///
  /// In en, this message translates to:
  /// **'Dependencies verified'**
  String get dependenciesVerified;

  /// No description provided for @organizeLibrary.
  ///
  /// In en, this message translates to:
  /// **'Organize Library'**
  String get organizeLibrary;

  /// No description provided for @organizeLibraryDesc.
  ///
  /// In en, this message translates to:
  /// **'Sort files by source, move thumbnails, cleanup temp files'**
  String get organizeLibraryDesc;

  /// No description provided for @organizationComplete.
  ///
  /// In en, this message translates to:
  /// **'Organization Complete'**
  String get organizationComplete;

  /// No description provided for @filesMoved.
  ///
  /// In en, this message translates to:
  /// **'Files moved: {count}'**
  String filesMoved(int count);

  /// No description provided for @filesDeleted.
  ///
  /// In en, this message translates to:
  /// **'Temp files deleted: {count}'**
  String filesDeleted(int count);

  /// No description provided for @noPluginsInstalled.
  ///
  /// In en, this message translates to:
  /// **'No plugins installed'**
  String get noPluginsInstalled;

  /// No description provided for @pluginEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get pluginEnabled;

  /// No description provided for @pluginDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get pluginDisabled;

  /// No description provided for @builtIn.
  ///
  /// In en, this message translates to:
  /// **'Built-in'**
  String get builtIn;

  /// No description provided for @mediaPlayer.
  ///
  /// In en, this message translates to:
  /// **'Media Player'**
  String get mediaPlayer;

  /// No description provided for @playbackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback Speed'**
  String get playbackSpeed;

  /// No description provided for @volume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volume;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResults;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @librarySection.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get librarySection;

  /// No description provided for @sourcesSection.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get sourcesSection;

  /// No description provided for @mainPage.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get mainPage;

  /// No description provided for @allDownloads.
  ///
  /// In en, this message translates to:
  /// **'All downloads'**
  String get allDownloads;

  /// No description provided for @downloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started'**
  String get downloadStarted;

  /// No description provided for @videosDownloadingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} videos downloading'**
  String videosDownloadingCount(int count);

  /// No description provided for @videoDownloadingSingular.
  ///
  /// In en, this message translates to:
  /// **'1 video downloading'**
  String get videoDownloadingSingular;

  /// No description provided for @expandDownloadingVideos.
  ///
  /// In en, this message translates to:
  /// **'Show downloading videos'**
  String get expandDownloadingVideos;

  /// No description provided for @collapseDownloadingVideos.
  ///
  /// In en, this message translates to:
  /// **'Hide downloading videos'**
  String get collapseDownloadingVideos;

  /// No description provided for @moreDownloadingVideos.
  ///
  /// In en, this message translates to:
  /// **'+{count}'**
  String moreDownloadingVideos(int count);

  /// No description provided for @searchDownloads.
  ///
  /// In en, this message translates to:
  /// **'Filter titles or URLs'**
  String get searchDownloads;

  /// No description provided for @searchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get searchClear;

  /// No description provided for @searchMatchCount.
  ///
  /// In en, this message translates to:
  /// **'{visible} / {total}'**
  String searchMatchCount(int visible, int total);

  /// No description provided for @clearHistoryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove all completed, failed, and canceled downloads? Active downloads will remain.'**
  String get clearHistoryConfirm;

  /// No description provided for @refreshLibrary.
  ///
  /// In en, this message translates to:
  /// **'Refresh library'**
  String get refreshLibrary;

  /// No description provided for @yourListIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your download list is empty.'**
  String get yourListIsEmpty;

  /// No description provided for @sortAndView.
  ///
  /// In en, this message translates to:
  /// **'Sort & View'**
  String get sortAndView;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @sortDateNewest.
  ///
  /// In en, this message translates to:
  /// **'Date (newest)'**
  String get sortDateNewest;

  /// No description provided for @sortDateOldest.
  ///
  /// In en, this message translates to:
  /// **'Date (oldest)'**
  String get sortDateOldest;

  /// No description provided for @sortNameAsc.
  ///
  /// In en, this message translates to:
  /// **'Name (A-Z)'**
  String get sortNameAsc;

  /// No description provided for @sortSizeLargest.
  ///
  /// In en, this message translates to:
  /// **'Size (largest)'**
  String get sortSizeLargest;

  /// No description provided for @sortVideoCount.
  ///
  /// In en, this message translates to:
  /// **'Video count'**
  String get sortVideoCount;

  /// No description provided for @viewMode.
  ///
  /// In en, this message translates to:
  /// **'View mode'**
  String get viewMode;

  /// No description provided for @viewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get viewList;

  /// No description provided for @viewDetailed.
  ///
  /// In en, this message translates to:
  /// **'Detailed'**
  String get viewDetailed;

  /// No description provided for @viewFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get viewFolders;

  /// No description provided for @folderUnknownCreator.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get folderUnknownCreator;

  /// No description provided for @folderBack.
  ///
  /// In en, this message translates to:
  /// **'Back to folders'**
  String get folderBack;

  /// No description provided for @folderOpenHint.
  ///
  /// In en, this message translates to:
  /// **'Open folder'**
  String get folderOpenHint;

  /// No description provided for @folderVideoCount.
  ///
  /// In en, this message translates to:
  /// **'{count} videos'**
  String folderVideoCount(int count);

  /// No description provided for @playlistDetected.
  ///
  /// In en, this message translates to:
  /// **'Playlist detected ({count} videos)'**
  String playlistDetected(int count);

  /// No description provided for @downloadSelected.
  ///
  /// In en, this message translates to:
  /// **'Download selected ({count})'**
  String downloadSelected(int count);

  /// No description provided for @startedCountDownloads.
  ///
  /// In en, this message translates to:
  /// **'Started {count} downloads'**
  String startedCountDownloads(int count);

  /// No description provided for @downloadFolder.
  ///
  /// In en, this message translates to:
  /// **'Download folder'**
  String get downloadFolder;

  /// No description provided for @selectFolder.
  ///
  /// In en, this message translates to:
  /// **'Select folder...'**
  String get selectFolder;

  /// No description provided for @organizeBySite.
  ///
  /// In en, this message translates to:
  /// **'Organize by site'**
  String get organizeBySite;

  /// No description provided for @organizeBySiteDesc.
  ///
  /// In en, this message translates to:
  /// **'Create subfolders like Downloads/YouTube/'**
  String get organizeBySiteDesc;

  /// No description provided for @organizeByCreator.
  ///
  /// In en, this message translates to:
  /// **'Organize by creator'**
  String get organizeByCreator;

  /// No description provided for @organizeByCreatorDesc.
  ///
  /// In en, this message translates to:
  /// **'Create subfolders per account (e.g. TikTok/userxxx/, YouTube/channel/)'**
  String get organizeByCreatorDesc;

  /// No description provided for @formatLabel.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get formatLabel;

  /// No description provided for @adultSites.
  ///
  /// In en, this message translates to:
  /// **'Adult sites'**
  String get adultSites;

  /// No description provided for @adultSitesDesc.
  ///
  /// In en, this message translates to:
  /// **'Enable support for age-restricted content'**
  String get adultSitesDesc;

  /// No description provided for @doNotDisturb.
  ///
  /// In en, this message translates to:
  /// **'Do not disturb'**
  String get doNotDisturb;

  /// No description provided for @doNotDisturbDesc.
  ///
  /// In en, this message translates to:
  /// **'Silence all app and extension notifications'**
  String get doNotDisturbDesc;

  /// No description provided for @cookiesFromBrowser.
  ///
  /// In en, this message translates to:
  /// **'Cookies from browser'**
  String get cookiesFromBrowser;

  /// No description provided for @extensionApiToken.
  ///
  /// In en, this message translates to:
  /// **'Extension API token'**
  String get extensionApiToken;

  /// No description provided for @localServerPort.
  ///
  /// In en, this message translates to:
  /// **'Local server port'**
  String get localServerPort;

  /// No description provided for @backupHistory.
  ///
  /// In en, this message translates to:
  /// **'Backup history'**
  String get backupHistory;

  /// No description provided for @restoreHistory.
  ///
  /// In en, this message translates to:
  /// **'Restore history'**
  String get restoreHistory;

  /// No description provided for @restoreHistoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Import downloads from a backup file'**
  String get restoreHistoryDesc;

  /// No description provided for @cookiesFile.
  ///
  /// In en, this message translates to:
  /// **'Cookies file'**
  String get cookiesFile;

  /// No description provided for @simultaneousDownloads.
  ///
  /// In en, this message translates to:
  /// **'Simultaneous downloads'**
  String get simultaneousDownloads;

  /// No description provided for @simultaneousDownloadsDesc.
  ///
  /// In en, this message translates to:
  /// **'Max active downloads at once'**
  String get simultaneousDownloadsDesc;

  /// No description provided for @threadsPerDownload.
  ///
  /// In en, this message translates to:
  /// **'Threads per download'**
  String get threadsPerDownload;

  /// No description provided for @threadsPerDownloadDesc.
  ///
  /// In en, this message translates to:
  /// **'Parallel connections (fragments) per file'**
  String get threadsPerDownloadDesc;

  /// No description provided for @maxSpeedMode.
  ///
  /// In en, this message translates to:
  /// **'Max speed mode'**
  String get maxSpeedMode;

  /// No description provided for @maxSpeedModeDesc.
  ///
  /// In en, this message translates to:
  /// **'64 parallel connections, larger buffers, fast remux (no re-encode)'**
  String get maxSpeedModeDesc;

  /// No description provided for @libraryManagement.
  ///
  /// In en, this message translates to:
  /// **'Library management'**
  String get libraryManagement;

  /// No description provided for @smartOrganization.
  ///
  /// In en, this message translates to:
  /// **'Smart organization'**
  String get smartOrganization;

  /// No description provided for @smartOrganizationDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage auto-sort rules and smart guessing'**
  String get smartOrganizationDesc;

  /// No description provided for @outputFolderNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Output folder not configured'**
  String get outputFolderNotConfigured;

  /// No description provided for @pluginsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Plugins extend the functionality of TapLoad'**
  String get pluginsEmptyHint;

  /// No description provided for @statusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get statusProcessing;

  /// No description provided for @statsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your download activity and storage usage'**
  String get statsSubtitle;

  /// No description provided for @statsToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get statsToday;

  /// No description provided for @downloadActivity.
  ///
  /// In en, this message translates to:
  /// **'Download Activity'**
  String get downloadActivity;

  /// No description provided for @last7DaysShort.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get last7DaysShort;

  /// No description provided for @sourcesChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get sourcesChartTitle;

  /// No description provided for @sourcesByPlatform.
  ///
  /// In en, this message translates to:
  /// **'By platform'**
  String get sourcesByPlatform;

  /// No description provided for @shortcutsQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get shortcutsQuickActions;

  /// No description provided for @noDownloadHistory.
  ///
  /// In en, this message translates to:
  /// **'No download history yet'**
  String get noDownloadHistory;

  /// No description provided for @noSourceData.
  ///
  /// In en, this message translates to:
  /// **'No source data yet'**
  String get noSourceData;

  /// No description provided for @chartDownloadsTooltip.
  ///
  /// In en, this message translates to:
  /// **'{count} downloads\n{bytes}'**
  String chartDownloadsTooltip(int count, String bytes);

  /// No description provided for @currentAccent.
  ///
  /// In en, this message translates to:
  /// **'Current Accent'**
  String get currentAccent;

  /// No description provided for @dataAndHistory.
  ///
  /// In en, this message translates to:
  /// **'Data & History'**
  String get dataAndHistory;

  /// No description provided for @exportHistoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Export your download history to a JSON file'**
  String get exportHistoryDesc;

  /// No description provided for @saveHistoryBackup.
  ///
  /// In en, this message translates to:
  /// **'Save History Backup'**
  String get saveHistoryBackup;

  /// No description provided for @tokenCopied.
  ///
  /// In en, this message translates to:
  /// **'Token copied'**
  String get tokenCopied;

  /// No description provided for @tokenCopiedHint.
  ///
  /// In en, this message translates to:
  /// **'Token copied. Paste it in the browser extension.'**
  String get tokenCopiedHint;

  /// No description provided for @copyToken.
  ///
  /// In en, this message translates to:
  /// **'Copy token'**
  String get copyToken;

  /// No description provided for @portSavedRestart.
  ///
  /// In en, this message translates to:
  /// **'Port saved. Restart the app to apply.'**
  String get portSavedRestart;

  /// No description provided for @historyExported.
  ///
  /// In en, this message translates to:
  /// **'History exported successfully'**
  String get historyExported;

  /// No description provided for @historyRestored.
  ///
  /// In en, this message translates to:
  /// **'History restored successfully'**
  String get historyRestored;

  /// No description provided for @generatedOnFirstLaunch.
  ///
  /// In en, this message translates to:
  /// **'Generated on first launch'**
  String get generatedOnFirstLaunch;

  /// No description provided for @serverPortRestartHint.
  ///
  /// In en, this message translates to:
  /// **'Restart the app after changing. Current: {port}'**
  String serverPortRestartHint(int port);

  /// No description provided for @torBypassDesc.
  ///
  /// In en, this message translates to:
  /// **'Start Tor in the background and route downloads through it (127.0.0.1:9050)'**
  String get torBypassDesc;

  /// No description provided for @torProxyStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting Tor…'**
  String get torProxyStarting;

  /// No description provided for @torProxyReady.
  ///
  /// In en, this message translates to:
  /// **'Tor is ready at 127.0.0.1:9050'**
  String get torProxyReady;

  /// No description provided for @torProxyExisting.
  ///
  /// In en, this message translates to:
  /// **'A Tor proxy is already running at 127.0.0.1:9050'**
  String get torProxyExisting;

  /// No description provided for @torProxyStopped.
  ///
  /// In en, this message translates to:
  /// **'Tor is stopped'**
  String get torProxyStopped;

  /// No description provided for @torProxyFailed.
  ///
  /// In en, this message translates to:
  /// **'Tor is unavailable'**
  String get torProxyFailed;

  /// No description provided for @selectCookiesFile.
  ///
  /// In en, this message translates to:
  /// **'Select cookies.txt'**
  String get selectCookiesFile;

  /// No description provided for @clearCookies.
  ///
  /// In en, this message translates to:
  /// **'Clear cookies'**
  String get clearCookies;

  /// No description provided for @selectQuality.
  ///
  /// In en, this message translates to:
  /// **'Select Quality'**
  String get selectQuality;

  /// No description provided for @unknownSize.
  ///
  /// In en, this message translates to:
  /// **'Unknown size'**
  String get unknownSize;

  /// No description provided for @bestQuality.
  ///
  /// In en, this message translates to:
  /// **'Best Quality'**
  String get bestQuality;

  /// No description provided for @noLogsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No logs available'**
  String get noLogsAvailable;

  /// No description provided for @dropLinksHere.
  ///
  /// In en, this message translates to:
  /// **'Drop links or files here'**
  String get dropLinksHere;

  /// No description provided for @dropLinksHint.
  ///
  /// In en, this message translates to:
  /// **'They will be added to your download queue'**
  String get dropLinksHint;

  /// No description provided for @retryDownload.
  ///
  /// In en, this message translates to:
  /// **'Retry Download'**
  String get retryDownload;

  /// No description provided for @restartDownload.
  ///
  /// In en, this message translates to:
  /// **'Restart download'**
  String get restartDownload;

  /// No description provided for @copyUrl.
  ///
  /// In en, this message translates to:
  /// **'Copy URL'**
  String get copyUrl;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @urlLabel.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get urlLabel;

  /// No description provided for @pleaseEnterUrl.
  ///
  /// In en, this message translates to:
  /// **'Please enter a URL'**
  String get pleaseEnterUrl;

  /// No description provided for @enterValidUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid http(s) URL'**
  String get enterValidUrl;

  /// No description provided for @cookiesNoneDefault.
  ///
  /// In en, this message translates to:
  /// **'None (Default)'**
  String get cookiesNoneDefault;

  /// No description provided for @failedFetchQuality.
  ///
  /// In en, this message translates to:
  /// **'Failed to fetch quality options'**
  String get failedFetchQuality;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @inspectorId.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get inspectorId;

  /// No description provided for @storageUsage.
  ///
  /// In en, this message translates to:
  /// **'Storage Usage'**
  String get storageUsage;

  /// No description provided for @storageInfoUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Storage info unavailable'**
  String get storageInfoUnavailable;

  /// No description provided for @storageUsed.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get storageUsed;

  /// No description provided for @storageFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get storageFree;

  /// No description provided for @storageTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total: {size}'**
  String storageTotalLabel(String size);

  /// No description provided for @storageFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get storageFolder;

  /// No description provided for @storageOtherUsed.
  ///
  /// In en, this message translates to:
  /// **'Other used'**
  String get storageOtherUsed;

  /// No description provided for @storageFolderOfUsed.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of used'**
  String storageFolderOfUsed(String percent);

  /// No description provided for @storageFileCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 files} =1{1 file} other{{count} files}}'**
  String storageFileCount(int count);

  /// No description provided for @storageTypeVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get storageTypeVideo;

  /// No description provided for @storageTypeAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get storageTypeAudio;

  /// No description provided for @storageTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get storageTypeOther;

  /// No description provided for @storageTopSubfolders.
  ///
  /// In en, this message translates to:
  /// **'Largest folders'**
  String get storageTopSubfolders;

  /// No description provided for @storageScanInProgress.
  ///
  /// In en, this message translates to:
  /// **'Scanning folder...'**
  String get storageScanInProgress;

  /// No description provided for @storageLastScanned.
  ///
  /// In en, this message translates to:
  /// **'Scanned at {time}'**
  String storageLastScanned(String time);

  /// No description provided for @storageScanCached.
  ///
  /// In en, this message translates to:
  /// **'Cached'**
  String get storageScanCached;

  /// No description provided for @storageScanError.
  ///
  /// In en, this message translates to:
  /// **'Could not read this folder'**
  String get storageScanError;

  /// No description provided for @startingOrganization.
  ///
  /// In en, this message translates to:
  /// **'Starting organization...'**
  String get startingOrganization;

  /// No description provided for @organizationFailed.
  ///
  /// In en, this message translates to:
  /// **'Organization failed: {error}'**
  String organizationFailed(String error);

  /// No description provided for @thumbnailsOrganized.
  ///
  /// In en, this message translates to:
  /// **'Thumbnails organized: {count}'**
  String thumbnailsOrganized(int count);

  /// No description provided for @foldersCreated.
  ///
  /// In en, this message translates to:
  /// **'Folders created: {count}'**
  String foldersCreated(int count);

  /// No description provided for @emptyFoldersDeleted.
  ///
  /// In en, this message translates to:
  /// **'Empty folders deleted: {count}'**
  String emptyFoldersDeleted(int count);

  /// No description provided for @organizationErrors.
  ///
  /// In en, this message translates to:
  /// **'{count} errors occurred'**
  String organizationErrors(int count);

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @editRule.
  ///
  /// In en, this message translates to:
  /// **'Edit Rule'**
  String get editRule;

  /// No description provided for @newRule.
  ///
  /// In en, this message translates to:
  /// **'New Rule'**
  String get newRule;

  /// No description provided for @patternKeywordOrRegex.
  ///
  /// In en, this message translates to:
  /// **'Pattern (Keyword or Regex)'**
  String get patternKeywordOrRegex;

  /// No description provided for @regexpPattern.
  ///
  /// In en, this message translates to:
  /// **'RegExp pattern'**
  String get regexpPattern;

  /// No description provided for @containsText.
  ///
  /// In en, this message translates to:
  /// **'Contains text'**
  String get containsText;

  /// No description provided for @isRegex.
  ///
  /// In en, this message translates to:
  /// **'Is Regex'**
  String get isRegex;

  /// No description provided for @targetSubfolder.
  ///
  /// In en, this message translates to:
  /// **'Target Subfolder'**
  String get targetSubfolder;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @downloadModel.
  ///
  /// In en, this message translates to:
  /// **'Download Model'**
  String get downloadModel;

  /// No description provided for @selectPopularModel.
  ///
  /// In en, this message translates to:
  /// **'Select a popular model to pull:'**
  String get selectPopularModel;

  /// No description provided for @ollamaPullNote.
  ///
  /// In en, this message translates to:
  /// **'Note: This requires a fast internet connection. Check Ollama logs for progress.'**
  String get ollamaPullNote;

  /// No description provided for @smartGuessTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Guess (AI Curator)'**
  String get smartGuessTitle;

  /// No description provided for @smartGuessDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically categorize files based on common patterns or Local AI.'**
  String get smartGuessDesc;

  /// No description provided for @aiMode.
  ///
  /// In en, this message translates to:
  /// **'AI Mode'**
  String get aiMode;

  /// No description provided for @aiModeOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline (Heuristic - Fast)'**
  String get aiModeOffline;

  /// No description provided for @aiModeOllama.
  ///
  /// In en, this message translates to:
  /// **'Ollama / LocalAI'**
  String get aiModeOllama;

  /// No description provided for @ollamaApiUrl.
  ///
  /// In en, this message translates to:
  /// **'Ollama API URL'**
  String get ollamaApiUrl;

  /// No description provided for @modelName.
  ///
  /// In en, this message translates to:
  /// **'Model Name'**
  String get modelName;

  /// No description provided for @selectOrTypeModel.
  ///
  /// In en, this message translates to:
  /// **'Select from list or type manually'**
  String get selectOrTypeModel;

  /// No description provided for @refreshModels.
  ///
  /// In en, this message translates to:
  /// **'Refresh Models'**
  String get refreshModels;

  /// No description provided for @customRules.
  ///
  /// In en, this message translates to:
  /// **'Custom Rules'**
  String get customRules;

  /// No description provided for @addRule.
  ///
  /// In en, this message translates to:
  /// **'Add Rule'**
  String get addRule;

  /// No description provided for @noRulesDefined.
  ///
  /// In en, this message translates to:
  /// **'No rules defined. Add one using the + button.'**
  String get noRulesDefined;

  /// No description provided for @organizeExistingFiles.
  ///
  /// In en, this message translates to:
  /// **'Organize Existing Files'**
  String get organizeExistingFiles;

  /// No description provided for @organizeExistingFilesDesc.
  ///
  /// In en, this message translates to:
  /// **'Scan a folder and organize files using current rules/AI.'**
  String get organizeExistingFilesDesc;

  /// No description provided for @ollamaMustRun.
  ///
  /// In en, this message translates to:
  /// **'Make sure Ollama is running (`ollama serve`).'**
  String get ollamaMustRun;

  /// No description provided for @requestingOllamaPull.
  ///
  /// In en, this message translates to:
  /// **'Requesting Ollama to pull {model}... This may take a while.'**
  String requestingOllamaPull(String model);

  /// No description provided for @organizationCompleteDetail.
  ///
  /// In en, this message translates to:
  /// **'Organization complete. Scanned {scanned} files, moved {moved}.'**
  String organizationCompleteDetail(int scanned, int moved);

  /// No description provided for @toolsSection.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get toolsSection;

  /// No description provided for @configurePlugin.
  ///
  /// In en, this message translates to:
  /// **'Configure Plugin'**
  String get configurePlugin;

  /// No description provided for @pluginError.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String pluginError(String error);

  /// No description provided for @setupPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing download tools…'**
  String get setupPreparing;

  /// No description provided for @setupCheckingTools.
  ///
  /// In en, this message translates to:
  /// **'Checking installed tools'**
  String get setupCheckingTools;

  /// No description provided for @setupDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading {name}…'**
  String setupDownloading(String name);

  /// No description provided for @setupExtracting.
  ///
  /// In en, this message translates to:
  /// **'Extracting {name}…'**
  String setupExtracting(String name);

  /// No description provided for @setupVerifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying {name}…'**
  String setupVerifying(String name);

  /// No description provided for @setupUpdatingYtDlp.
  ///
  /// In en, this message translates to:
  /// **'Updating yt-dlp…'**
  String get setupUpdatingYtDlp;

  /// No description provided for @setupReady.
  ///
  /// In en, this message translates to:
  /// **'All tools are ready'**
  String get setupReady;

  /// No description provided for @setupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not install every tool'**
  String get setupFailed;

  /// No description provided for @setupRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get setupRetry;

  /// No description provided for @setupContinueAnyway.
  ///
  /// In en, this message translates to:
  /// **'Continue anyway'**
  String get setupContinueAnyway;

  /// No description provided for @setupDownloadPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String setupDownloadPercent(int percent);

  /// No description provided for @previewSetup.
  ///
  /// In en, this message translates to:
  /// **'Check and repair the download tools'**
  String get previewSetup;

  /// No description provided for @previewSetupDesc.
  ///
  /// In en, this message translates to:
  /// **'Re-checks yt-dlp, ffmpeg and aria2c and reinstalls what is missing'**
  String get previewSetupDesc;

  /// No description provided for @pluginsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Download workflow plugins'**
  String get pluginsSectionTitle;

  /// No description provided for @pluginsSectionHint.
  ///
  /// In en, this message translates to:
  /// **'These plugins add actions before or after a download completes.'**
  String get pluginsSectionHint;

  /// No description provided for @browserExtensionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Browser extension'**
  String get browserExtensionsTitle;

  /// No description provided for @browserExtensionsHint.
  ///
  /// In en, this message translates to:
  /// **'Send links from the browser to the app. One click prepares the extension and opens the browser page.'**
  String get browserExtensionsHint;

  /// No description provided for @chromeExtensionTitle.
  ///
  /// In en, this message translates to:
  /// **'Chrome / Edge / Brave'**
  String get chromeExtensionTitle;

  /// No description provided for @chromeExtensionSteps.
  ///
  /// In en, this message translates to:
  /// **'1. Click Install. 2. Turn on Developer mode. 3. Load unpacked, then Ctrl+V to paste the path.'**
  String get chromeExtensionSteps;

  /// No description provided for @firefoxExtensionTitle.
  ///
  /// In en, this message translates to:
  /// **'Firefox'**
  String get firefoxExtensionTitle;

  /// No description provided for @firefoxExtensionSteps.
  ///
  /// In en, this message translates to:
  /// **'Install opens the signed XPI from GitHub. If Firefox blocks it, use Manual install (about:debugging).'**
  String get firefoxExtensionSteps;

  /// No description provided for @installInChrome.
  ///
  /// In en, this message translates to:
  /// **'Install in Chrome'**
  String get installInChrome;

  /// No description provided for @installInFirefox.
  ///
  /// In en, this message translates to:
  /// **'Install in Firefox'**
  String get installInFirefox;

  /// No description provided for @downloadExtensionZip.
  ///
  /// In en, this message translates to:
  /// **'Download ZIP'**
  String get downloadExtensionZip;

  /// No description provided for @firefoxManualInstall.
  ///
  /// In en, this message translates to:
  /// **'Manual install'**
  String get firefoxManualInstall;

  /// No description provided for @extensionDownloading.
  ///
  /// In en, this message translates to:
  /// **'Preparing extension…'**
  String get extensionDownloading;

  /// No description provided for @extensionDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Check your connection and try again.'**
  String get extensionDownloadFailed;

  /// No description provided for @extensionInstallGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Extension installation'**
  String get extensionInstallGuideTitle;

  /// No description provided for @extensionInstallInProgress.
  ///
  /// In en, this message translates to:
  /// **'Do not close this window until the download finishes.'**
  String get extensionInstallInProgress;

  /// No description provided for @extensionInstallClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get extensionInstallClose;

  /// No description provided for @extensionInstallRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get extensionInstallRetry;

  /// No description provided for @extensionStepDownload.
  ///
  /// In en, this message translates to:
  /// **'Download extension files'**
  String get extensionStepDownload;

  /// No description provided for @extensionStepDownloadZip.
  ///
  /// In en, this message translates to:
  /// **'Download ZIP to Downloads'**
  String get extensionStepDownloadZip;

  /// No description provided for @extensionStepCopyPath.
  ///
  /// In en, this message translates to:
  /// **'Copy install path to clipboard'**
  String get extensionStepCopyPath;

  /// No description provided for @extensionStepOpenBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open browser install page'**
  String get extensionStepOpenBrowser;

  /// No description provided for @extensionStepLaunchFirefox.
  ///
  /// In en, this message translates to:
  /// **'Launch Firefox installer'**
  String get extensionStepLaunchFirefox;

  /// No description provided for @extensionStepReadyChrome.
  ///
  /// In en, this message translates to:
  /// **'Ready! One-time setup: in Chrome turn on Developer mode, click Load unpacked, then Ctrl+V to paste the path.'**
  String get extensionStepReadyChrome;

  /// No description provided for @extensionStepReadyZip.
  ///
  /// In en, this message translates to:
  /// **'ZIP saved. Extract it if needed, or use Install in Chrome for automatic setup.'**
  String get extensionStepReadyZip;

  /// No description provided for @extensionStepReadyFirefox.
  ///
  /// In en, this message translates to:
  /// **'Ready! In about:debugging, click Load Temporary Add-on and select manifest.json (path already copied).'**
  String get extensionStepReadyFirefox;

  /// No description provided for @extensionStepReadyFirefoxXpi.
  ///
  /// In en, this message translates to:
  /// **'Ready! Confirm the add-on install prompt in Firefox; once accepted, it survives browser restarts. Then paste the API token in the extension popup.'**
  String get extensionStepReadyFirefoxXpi;

  /// No description provided for @extensionStepFirefoxFallback.
  ///
  /// In en, this message translates to:
  /// **'Could not open XPI directly — using manual install page.'**
  String get extensionStepFirefoxFallback;

  /// No description provided for @extensionStepSkippedBrowser.
  ///
  /// In en, this message translates to:
  /// **'Skipped — Firefox opened the installer directly.'**
  String get extensionStepSkippedBrowser;

  /// No description provided for @chromeInstallStarted.
  ///
  /// In en, this message translates to:
  /// **'Path copied. In Chrome: Developer mode → Load unpacked → Ctrl+V.'**
  String get chromeInstallStarted;

  /// No description provided for @firefoxInstallStarted.
  ///
  /// In en, this message translates to:
  /// **'Firefox will install the add-on. If blocked, use Manual install.'**
  String get firefoxInstallStarted;

  /// No description provided for @extensionPathCopied.
  ///
  /// In en, this message translates to:
  /// **'Path copied: {path}'**
  String extensionPathCopied(String path);

  /// No description provided for @extensionInstallFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the browser. Try Download ZIP instead.'**
  String get extensionInstallFailed;

  /// No description provided for @extractingTitle.
  ///
  /// In en, this message translates to:
  /// **'Extracting title...'**
  String get extractingTitle;

  /// No description provided for @extractingSource.
  ///
  /// In en, this message translates to:
  /// **'Extracting source...'**
  String get extractingSource;

  /// No description provided for @extractingSize.
  ///
  /// In en, this message translates to:
  /// **'Extracting size...'**
  String get extractingSize;

  /// No description provided for @unknownTitle.
  ///
  /// In en, this message translates to:
  /// **'Unknown title'**
  String get unknownTitle;

  /// No description provided for @collapseSidebar.
  ///
  /// In en, this message translates to:
  /// **'Collapse sidebar'**
  String get collapseSidebar;

  /// No description provided for @expandSidebar.
  ///
  /// In en, this message translates to:
  /// **'Expand sidebar'**
  String get expandSidebar;

  /// No description provided for @collapseInspector.
  ///
  /// In en, this message translates to:
  /// **'Collapse inspector'**
  String get collapseInspector;

  /// No description provided for @expandInspector.
  ///
  /// In en, this message translates to:
  /// **'Expand inspector'**
  String get expandInspector;

  /// No description provided for @experimentalXFeedSection.
  ///
  /// In en, this message translates to:
  /// **'Experimental X Feed'**
  String get experimentalXFeedSection;

  /// No description provided for @experimentalXFeedGobird.
  ///
  /// In en, this message translates to:
  /// **'Use gobird (experimental)'**
  String get experimentalXFeedGobird;

  /// No description provided for @experimentalXFeedGobirdDesc.
  ///
  /// In en, this message translates to:
  /// **'Read-only home feed via bundled gobird. Off by default. Violates X Terms of Service and may risk account suspension.'**
  String get experimentalXFeedGobirdDesc;

  /// No description provided for @experimentalXFeedWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning: gobird uses unofficial private X APIs. You accept all risk. Local DOM feed remains the default fallback.'**
  String get experimentalXFeedWarning;

  /// No description provided for @experimentalXFeedConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable experimental gobird?'**
  String get experimentalXFeedConsentTitle;

  /// No description provided for @experimentalXFeedConsentBody.
  ///
  /// In en, this message translates to:
  /// **'gobird uses unofficial X APIs, may break without notice, and can lead to account suspension or ban. Cookies stay on this PC. Continue only if you accept these risks.'**
  String get experimentalXFeedConsentBody;

  /// No description provided for @experimentalXFeedConsentConfirm.
  ///
  /// In en, this message translates to:
  /// **'I understand — enable'**
  String get experimentalXFeedConsentConfirm;

  /// No description provided for @gobirdBrowser.
  ///
  /// In en, this message translates to:
  /// **'gobird browser session'**
  String get gobirdBrowser;

  /// No description provided for @gobirdBrowserDesc.
  ///
  /// In en, this message translates to:
  /// **'Browser logged into X.com for cookie extraction (Chrome or Firefox)'**
  String get gobirdBrowserDesc;

  /// No description provided for @gobirdBinaryStatus.
  ///
  /// In en, this message translates to:
  /// **'gobird binary'**
  String get gobirdBinaryStatus;

  /// No description provided for @gobirdBinaryFound.
  ///
  /// In en, this message translates to:
  /// **'Found: {version}'**
  String gobirdBinaryFound(String version);

  /// No description provided for @gobirdBinaryMissing.
  ///
  /// In en, this message translates to:
  /// **'Not bundled — experimental engine unavailable'**
  String get gobirdBinaryMissing;

  /// No description provided for @gobirdDisableNow.
  ///
  /// In en, this message translates to:
  /// **'Disable gobird now'**
  String get gobirdDisableNow;

  /// No description provided for @playerPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get playerPrevious;

  /// No description provided for @playerNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get playerNext;

  /// No description provided for @duplicatesSkipped.
  ///
  /// In en, this message translates to:
  /// **'{count} duplicates skipped'**
  String duplicatesSkipped(int count);

  /// No description provided for @trayShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get trayShow;

  /// No description provided for @trayExit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get trayExit;

  /// No description provided for @needTweetLink.
  ///
  /// In en, this message translates to:
  /// **'Need tweet link'**
  String get needTweetLink;

  /// No description provided for @openFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Open fullscreen'**
  String get openFullscreen;

  /// No description provided for @previewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Preview unavailable'**
  String get previewUnavailable;

  /// No description provided for @sourceYouTube.
  ///
  /// In en, this message translates to:
  /// **'YouTube'**
  String get sourceYouTube;

  /// No description provided for @sourceInstagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get sourceInstagram;

  /// No description provided for @sourceTwitter.
  ///
  /// In en, this message translates to:
  /// **'Twitter'**
  String get sourceTwitter;

  /// No description provided for @sourceTwitch.
  ///
  /// In en, this message translates to:
  /// **'Twitch'**
  String get sourceTwitch;

  /// No description provided for @sourceKick.
  ///
  /// In en, this message translates to:
  /// **'Kick'**
  String get sourceKick;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @qualityManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get qualityManual;

  /// No description provided for @qualityManualPlus.
  ///
  /// In en, this message translates to:
  /// **'Manual+'**
  String get qualityManualPlus;

  /// No description provided for @notificationDownloadCompleted.
  ///
  /// In en, this message translates to:
  /// **'Download Completed'**
  String get notificationDownloadCompleted;

  /// No description provided for @notificationDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download Failed'**
  String get notificationDownloadFailed;

  /// No description provided for @notificationLinkDetected.
  ///
  /// In en, this message translates to:
  /// **'Link Detected'**
  String get notificationLinkDetected;

  /// No description provided for @notificationLinkDetectedBody.
  ///
  /// In en, this message translates to:
  /// **'Click to download: {url}'**
  String notificationLinkDetectedBody(String url);

  /// No description provided for @notificationLinksQueuedTitle.
  ///
  /// In en, this message translates to:
  /// **'Links queued'**
  String get notificationLinksQueuedTitle;

  /// No description provided for @notificationLinksQueuedBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} link queued} other{{count} links queued}}'**
  String notificationLinksQueuedBody(int count);

  /// No description provided for @notificationExtensionConnected.
  ///
  /// In en, this message translates to:
  /// **'Extension Connected'**
  String get notificationExtensionConnected;

  /// No description provided for @notificationExtensionConnectedBody.
  ///
  /// In en, this message translates to:
  /// **'Browser extension successfully connected.'**
  String get notificationExtensionConnectedBody;

  /// No description provided for @notificationBatchComplete.
  ///
  /// In en, this message translates to:
  /// **'Batch Download Complete'**
  String get notificationBatchComplete;

  /// No description provided for @notificationBatchCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'{count} downloads finished — {totalSize} total'**
  String notificationBatchCompleteBody(int count, String totalSize);

  /// No description provided for @notificationYtDlpUpdated.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp Updated'**
  String get notificationYtDlpUpdated;

  /// No description provided for @notificationYtDlpUpdatedBody.
  ///
  /// In en, this message translates to:
  /// **'Updated to {version}'**
  String notificationYtDlpUpdatedBody(String version);

  /// No description provided for @browseX.
  ///
  /// In en, this message translates to:
  /// **'Browse X'**
  String get browseX;

  /// No description provided for @browseXHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in if needed, then tap Download on any video.'**
  String get browseXHint;

  /// No description provided for @mobileLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get mobileLibrary;

  /// No description provided for @shareDownloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started from share'**
  String get shareDownloadStarted;

  /// No description provided for @transferTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transferTitle;

  /// No description provided for @transferSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Same Wi-Fi. Scan the QR or tap a device.'**
  String get transferSubtitle;

  /// No description provided for @transferPortBusy.
  ///
  /// In en, this message translates to:
  /// **'Port 53317 is taken. QR still works; LocalSend inbound on this PC may fail.'**
  String get transferPortBusy;

  /// No description provided for @transferMe.
  ///
  /// In en, this message translates to:
  /// **'This PC'**
  String get transferMe;

  /// No description provided for @transferDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get transferDevices;

  /// No description provided for @transferPayload.
  ///
  /// In en, this message translates to:
  /// **'What to send'**
  String get transferPayload;

  /// No description provided for @transferSearchCreator.
  ///
  /// In en, this message translates to:
  /// **'Search a creator…'**
  String get transferSearchCreator;

  /// No description provided for @transferEntireLibrary.
  ///
  /// In en, this message translates to:
  /// **'Entire library'**
  String get transferEntireLibrary;

  /// No description provided for @transferClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get transferClearSelection;

  /// No description provided for @transferSelectedFolders.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} folder} other{{count} folders}}'**
  String transferSelectedFolders(int count);

  /// No description provided for @transferNoCreatorMatch.
  ///
  /// In en, this message translates to:
  /// **'No creator matches'**
  String get transferNoCreatorMatch;

  /// No description provided for @transferNoDevices.
  ///
  /// In en, this message translates to:
  /// **'No device yet — scan the QR on your phone.'**
  String get transferNoDevices;

  /// No description provided for @transferWaitingNetwork.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a LAN address…'**
  String get transferWaitingNetwork;

  /// No description provided for @transferKnown.
  ///
  /// In en, this message translates to:
  /// **'Known device'**
  String get transferKnown;

  /// No description provided for @transferSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get transferSend;

  /// No description provided for @transferOtherFolder.
  ///
  /// In en, this message translates to:
  /// **'Another folder…'**
  String get transferOtherFolder;

  /// No description provided for @transferSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get transferSending;

  /// No description provided for @transferPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing files…'**
  String get transferPreparing;

  /// No description provided for @transferCompressing.
  ///
  /// In en, this message translates to:
  /// **'Creating ZIP archive…'**
  String get transferCompressing;

  /// No description provided for @transferWaitingPeer.
  ///
  /// In en, this message translates to:
  /// **'Waiting for LocalSend to accept…'**
  String get transferWaitingPeer;

  /// No description provided for @transferNeedPayload.
  ///
  /// In en, this message translates to:
  /// **'Pick a creator or Entire library first.'**
  String get transferNeedPayload;

  /// No description provided for @transferErrorHttp.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the phone. Same Wi-Fi, LocalSend Receive on, encryption on. If it asks for a PIN, enter it.'**
  String get transferErrorHttp;

  /// No description provided for @transferErrorBusy.
  ///
  /// In en, this message translates to:
  /// **'The phone is busy with another transfer.'**
  String get transferErrorBusy;

  /// No description provided for @transferErrorRejected.
  ///
  /// In en, this message translates to:
  /// **'The phone refused the transfer.'**
  String get transferErrorRejected;

  /// No description provided for @transferDone.
  ///
  /// In en, this message translates to:
  /// **'Sent.'**
  String get transferDone;

  /// No description provided for @transferIncomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Incoming transfer'**
  String get transferIncomingTitle;

  /// No description provided for @transferIncomingBody.
  ///
  /// In en, this message translates to:
  /// **'{alias} wants to send {count} files ({size})'**
  String transferIncomingBody(String alias, int count, String size);

  /// No description provided for @transferAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get transferAccept;

  /// No description provided for @transferReject.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get transferReject;

  /// No description provided for @transferPeerPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Device PIN'**
  String get transferPeerPinTitle;

  /// No description provided for @transferPeerPinHint.
  ///
  /// In en, this message translates to:
  /// **'PIN shown on the other device'**
  String get transferPeerPinHint;

  /// No description provided for @transferTabSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get transferTabSend;

  /// No description provided for @transferTabReceive.
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get transferTabReceive;

  /// No description provided for @transferDirectIpTitle.
  ///
  /// In en, this message translates to:
  /// **'Direct IP Connection'**
  String get transferDirectIpTitle;

  /// No description provided for @transferDirectIpHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. 192.168.1.122'**
  String get transferDirectIpHint;

  /// No description provided for @transferDirectIpAction.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get transferDirectIpAction;

  /// No description provided for @transferScanSubnet.
  ///
  /// In en, this message translates to:
  /// **'Scan network'**
  String get transferScanSubnet;

  /// No description provided for @transferScanningSubnet.
  ///
  /// In en, this message translates to:
  /// **'Scanning subnet…'**
  String get transferScanningSubnet;

  /// No description provided for @transferRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get transferRetry;

  /// No description provided for @transferCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get transferCancel;

  /// No description provided for @transferDirectBrowserUrl.
  ///
  /// In en, this message translates to:
  /// **'Web browser link'**
  String get transferDirectBrowserUrl;

  /// No description provided for @transferCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get transferCopyLink;

  /// No description provided for @transferCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied!'**
  String get transferCopied;

  /// No description provided for @transferListeningOn.
  ///
  /// In en, this message translates to:
  /// **'Listening on network'**
  String get transferListeningOn;

  /// No description provided for @transferVideosFound.
  ///
  /// In en, this message translates to:
  /// **'{count} found'**
  String transferVideosFound(int count);

  /// No description provided for @transferAlreadyTransferred.
  ///
  /// In en, this message translates to:
  /// **'{count} already transferred'**
  String transferAlreadyTransferred(int count);

  /// No description provided for @transferNewVideos.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String transferNewVideos(int count);

  /// No description provided for @transferSendNewOnly.
  ///
  /// In en, this message translates to:
  /// **'Send {count} new videos'**
  String transferSendNewOnly(int count);

  /// No description provided for @transferSendAll.
  ///
  /// In en, this message translates to:
  /// **'Send all ({count})'**
  String transferSendAll(int count);

  /// No description provided for @transferOnlyNewToggle.
  ///
  /// In en, this message translates to:
  /// **'Send new videos only'**
  String get transferOnlyNewToggle;

  /// No description provided for @transferFolderBreakdown.
  ///
  /// In en, this message translates to:
  /// **'{newCount} new • {alreadyCount} transferred'**
  String transferFolderBreakdown(int newCount, int alreadyCount);

  /// No description provided for @transferForgetDeviceHistory.
  ///
  /// In en, this message translates to:
  /// **'Forget history for this device'**
  String get transferForgetDeviceHistory;

  /// No description provided for @transferHistoryCleared.
  ///
  /// In en, this message translates to:
  /// **'Transfer history cleared'**
  String get transferHistoryCleared;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get onboardingStart;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get onboardingDone;

  /// No description provided for @onboardingSkipStep.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkipStep;

  /// No description provided for @onboardingSkipAll.
  ///
  /// In en, this message translates to:
  /// **'Skip tour'**
  String get onboardingSkipAll;

  /// No description provided for @onboardingReplay.
  ///
  /// In en, this message translates to:
  /// **'Replay tour'**
  String get onboardingReplay;

  /// No description provided for @onboardingReplayDesc.
  ///
  /// In en, this message translates to:
  /// **'Show the tour again'**
  String get onboardingReplayDesc;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick tour'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'A short walk through the main screens. Skip anytime.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingNewDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'New download'**
  String get onboardingNewDownloadTitle;

  /// No description provided for @onboardingNewDownloadBody.
  ///
  /// In en, this message translates to:
  /// **'Paste a URL or send one from the browser extension.'**
  String get onboardingNewDownloadBody;

  /// No description provided for @onboardingLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get onboardingLibraryTitle;

  /// No description provided for @onboardingLibraryBody.
  ///
  /// In en, this message translates to:
  /// **'Filter downloads by active, done, or failed.'**
  String get onboardingLibraryBody;

  /// No description provided for @onboardingTopBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Toolbar'**
  String get onboardingTopBarTitle;

  /// No description provided for @onboardingTopBarBody.
  ///
  /// In en, this message translates to:
  /// **'Search, pause the queue, and retry failed downloads.'**
  String get onboardingTopBarBody;

  /// No description provided for @onboardingFoldersTitle.
  ///
  /// In en, this message translates to:
  /// **'Creator folders'**
  String get onboardingFoldersTitle;

  /// No description provided for @onboardingFoldersBody.
  ///
  /// In en, this message translates to:
  /// **'Downloads are grouped by channel. Switch list or folders, then sort.'**
  String get onboardingFoldersBody;

  /// No description provided for @onboardingTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get onboardingTransferTitle;

  /// No description provided for @onboardingTransferBody.
  ///
  /// In en, this message translates to:
  /// **'Pick folders, scan the QR, then accept on the other device.'**
  String get onboardingTransferBody;

  /// No description provided for @onboardingStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get onboardingStatsTitle;

  /// No description provided for @onboardingStatsBody.
  ///
  /// In en, this message translates to:
  /// **'Totals, disk space, and download history.'**
  String get onboardingStatsBody;

  /// No description provided for @onboardingOutputTitle.
  ///
  /// In en, this message translates to:
  /// **'Output folder'**
  String get onboardingOutputTitle;

  /// No description provided for @onboardingOutputBody.
  ///
  /// In en, this message translates to:
  /// **'Choose where files are saved.'**
  String get onboardingOutputBody;

  /// No description provided for @onboardingExtensionTitle.
  ///
  /// In en, this message translates to:
  /// **'Browser extension'**
  String get onboardingExtensionTitle;

  /// No description provided for @onboardingExtensionBody.
  ///
  /// In en, this message translates to:
  /// **'Install the Chrome or Firefox extension to send links here.'**
  String get onboardingExtensionBody;

  /// No description provided for @onboardingReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get onboardingReadyTitle;

  /// No description provided for @onboardingReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Replay the tour from Settings > General.'**
  String get onboardingReadyBody;

  /// No description provided for @pluginFeaturesTitle.
  ///
  /// In en, this message translates to:
  /// **'App features'**
  String get pluginFeaturesTitle;

  /// No description provided for @pluginFeaturesHint.
  ///
  /// In en, this message translates to:
  /// **'Turn on only the screens and tools you use. Disabling a feature keeps its code and data intact.'**
  String get pluginFeaturesHint;

  /// No description provided for @pluginRequired.
  ///
  /// In en, this message translates to:
  /// **'Essential'**
  String get pluginRequired;

  /// No description provided for @pluginActivate.
  ///
  /// In en, this message translates to:
  /// **'Enable feature'**
  String get pluginActivate;

  /// No description provided for @pluginOpen.
  ///
  /// In en, this message translates to:
  /// **'Open feature'**
  String get pluginOpen;

  /// No description provided for @pluginInactiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Feature is disabled'**
  String get pluginInactiveTitle;

  /// No description provided for @pluginInactiveBody.
  ///
  /// In en, this message translates to:
  /// **'The feature is still available and its data is untouched. You can turn it back on in plugin settings.'**
  String get pluginInactiveBody;

  /// No description provided for @pluginManage.
  ///
  /// In en, this message translates to:
  /// **'Manage plugins'**
  String get pluginManage;

  /// No description provided for @pluginWebRequest.
  ///
  /// In en, this message translates to:
  /// **'TapLoad’s website requested this feature. Confirm here to add it to your interface.'**
  String get pluginWebRequest;

  /// No description provided for @pluginExternalHint.
  ///
  /// In en, this message translates to:
  /// **'This extension is installed in your browser. Use the existing setup steps below.'**
  String get pluginExternalHint;

  /// No description provided for @addSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'New download'**
  String get addSheetTitle;

  /// No description provided for @addSheetPasteCopiedLink.
  ///
  /// In en, this message translates to:
  /// **'Paste copied link: {url}'**
  String addSheetPasteCopiedLink(String url);

  /// No description provided for @addSheetModeVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get addSheetModeVideo;

  /// No description provided for @addSheetModeAudioOnly.
  ///
  /// In en, this message translates to:
  /// **'Audio only'**
  String get addSheetModeAudioOnly;

  /// No description provided for @addSheetBrowserSession.
  ///
  /// In en, this message translates to:
  /// **'Browser session'**
  String get addSheetBrowserSession;

  /// No description provided for @addSheetQualityChosen.
  ///
  /// In en, this message translates to:
  /// **'Selected quality'**
  String get addSheetQualityChosen;

  /// No description provided for @addSheetQualityChosenWithSize.
  ///
  /// In en, this message translates to:
  /// **'Selected quality, {size}'**
  String addSheetQualityChosenWithSize(String size);

  /// No description provided for @addSheetStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get addSheetStarting;

  /// No description provided for @addSheetDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get addSheetDownload;

  /// No description provided for @addSheetPreviewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Preview unavailable. The download may still work.'**
  String get addSheetPreviewUnavailable;

  /// No description provided for @addSheetAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing link…'**
  String get addSheetAnalyzing;

  /// No description provided for @addSheetUrlHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the video or media link'**
  String get addSheetUrlHint;

  /// No description provided for @addSheetValidLink.
  ///
  /// In en, this message translates to:
  /// **'Valid link'**
  String get addSheetValidLink;

  /// No description provided for @addSheetClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get addSheetClear;

  /// No description provided for @addSheetPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get addSheetPaste;

  /// No description provided for @addSheetInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid URL.'**
  String get addSheetInvalidUrl;

  /// No description provided for @addSheetUnsupportedUrl.
  ///
  /// In en, this message translates to:
  /// **'Unsupported URL or restricted domain.'**
  String get addSheetUnsupportedUrl;

  /// No description provided for @addSheetError.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String addSheetError(String error);

  /// No description provided for @addSheetDetailBest.
  ///
  /// In en, this message translates to:
  /// **'Maximum resolution available'**
  String get addSheetDetailBest;

  /// No description provided for @addSheetDetail1080.
  ///
  /// In en, this message translates to:
  /// **'High definition'**
  String get addSheetDetail1080;

  /// No description provided for @addSheetDetail720.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get addSheetDetail720;

  /// No description provided for @addSheetDetail480.
  ///
  /// In en, this message translates to:
  /// **'Data saver'**
  String get addSheetDetail480;

  /// No description provided for @addSheetDetailAudio.
  ///
  /// In en, this message translates to:
  /// **'Extracted audio, best quality available'**
  String get addSheetDetailAudio;

  /// No description provided for @addSheetReadoutMax.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get addSheetReadoutMax;

  /// No description provided for @addSheetUntitledMedia.
  ///
  /// In en, this message translates to:
  /// **'Untitled media'**
  String get addSheetUntitledMedia;

  /// No description provided for @sizeUnitKb.
  ///
  /// In en, this message translates to:
  /// **'KB'**
  String get sizeUnitKb;

  /// No description provided for @sizeUnitMb.
  ///
  /// In en, this message translates to:
  /// **'MB'**
  String get sizeUnitMb;

  /// No description provided for @sizeUnitGb.
  ///
  /// In en, this message translates to:
  /// **'GB'**
  String get sizeUnitGb;

  /// No description provided for @archiveMobileTitle.
  ///
  /// In en, this message translates to:
  /// **'TikTok archive'**
  String get archiveMobileTitle;

  /// No description provided for @archiveMobileFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get archiveMobileFilters;

  /// No description provided for @archiveMobileReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get archiveMobileReset;

  /// No description provided for @archiveMobileType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get archiveMobileType;

  /// No description provided for @archiveMobileFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get archiveMobileFilterAll;

  /// No description provided for @archiveMobileFilterFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get archiveMobileFilterFavorites;

  /// No description provided for @archiveMobileFilterLikes.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get archiveMobileFilterLikes;

  /// No description provided for @archiveMobileYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get archiveMobileYear;

  /// No description provided for @archiveMobileAllYears.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get archiveMobileAllYears;

  /// No description provided for @archiveMobileApplyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get archiveMobileApplyFilters;

  /// No description provided for @archiveMobileBackToVideos.
  ///
  /// In en, this message translates to:
  /// **'Back to videos'**
  String get archiveMobileBackToVideos;

  /// No description provided for @archiveMobileDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get archiveMobileDownload;

  /// No description provided for @archiveMobileBatchStarted.
  ///
  /// In en, this message translates to:
  /// **'Batch download started'**
  String get archiveMobileBatchStarted;

  /// No description provided for @archiveMobileSyncTooltip.
  ///
  /// In en, this message translates to:
  /// **'Import or sync'**
  String get archiveMobileSyncTooltip;

  /// No description provided for @archiveMobileBackToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Back to library'**
  String get archiveMobileBackToLibrary;

  /// No description provided for @archiveMobileBatchRunning.
  ///
  /// In en, this message translates to:
  /// **'Batch download in progress'**
  String get archiveMobileBatchRunning;

  /// No description provided for @archiveMobileSkippedVideos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} video skipped} other{{count} videos skipped}}'**
  String archiveMobileSkippedVideos(int count);

  /// No description provided for @archiveMobileStopBatch.
  ///
  /// In en, this message translates to:
  /// **'Stop batch'**
  String get archiveMobileStopBatch;

  /// No description provided for @archiveMobileSyncingCollections.
  ///
  /// In en, this message translates to:
  /// **'Syncing collections'**
  String get archiveMobileSyncingCollections;

  /// No description provided for @archiveMobileSyncWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the browser\'s response. Keep a TikTok page open.'**
  String get archiveMobileSyncWaiting;

  /// No description provided for @archiveMobileChipAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get archiveMobileChipAll;

  /// No description provided for @archiveMobileSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a video or a collection'**
  String get archiveMobileSearchHint;

  /// No description provided for @archiveMobileClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get archiveMobileClearSearch;

  /// No description provided for @archiveMobileVideoCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} video} other{{count} videos}}'**
  String archiveMobileVideoCount(int count);

  /// No description provided for @archiveMobileClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get archiveMobileClearSelection;

  /// No description provided for @archiveMobileSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get archiveMobileSelectAll;

  /// No description provided for @archiveMobileManageCollections.
  ///
  /// In en, this message translates to:
  /// **'Manage collections'**
  String get archiveMobileManageCollections;

  /// No description provided for @archiveMobilePlayFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Play videos full screen'**
  String get archiveMobilePlayFullscreen;

  /// No description provided for @archiveMobileNoVideos.
  ///
  /// In en, this message translates to:
  /// **'No videos found'**
  String get archiveMobileNoVideos;

  /// No description provided for @archiveMobileVideoAdded.
  ///
  /// In en, this message translates to:
  /// **'Video added to the download queue.'**
  String get archiveMobileVideoAdded;

  /// No description provided for @archiveMobileTileLabel.
  ///
  /// In en, this message translates to:
  /// **'Video {date}'**
  String archiveMobileTileLabel(String date);

  /// No description provided for @archiveMobileProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get archiveMobileProgress;

  /// No description provided for @archiveMobileSelectedLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{selected} other{selected}}'**
  String archiveMobileSelectedLabel(int count);

  /// No description provided for @statsMobileBackToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Back to library'**
  String get statsMobileBackToLibrary;

  /// No description provided for @statsMobileTotalSinceInstall.
  ///
  /// In en, this message translates to:
  /// **'Total downloaded since installation'**
  String get statsMobileTotalSinceInstall;

  /// No description provided for @statsMobileActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get statsMobileActivity;

  /// No description provided for @statsMobileLast12Weeks.
  ///
  /// In en, this message translates to:
  /// **'Last 12 weeks'**
  String get statsMobileLast12Weeks;

  /// No description provided for @statsMobileLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get statsMobileLess;

  /// No description provided for @statsMobileMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get statsMobileMore;

  /// No description provided for @statsMobileBySource.
  ///
  /// In en, this message translates to:
  /// **'Downloads by source'**
  String get statsMobileBySource;

  /// No description provided for @statsMobileDownloadsSummary.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, one{{total} download} other{{total} downloads}}, {today} today'**
  String statsMobileDownloadsSummary(int total, int today);

  /// No description provided for @statsMobileHeatmapLabel.
  ///
  /// In en, this message translates to:
  /// **'Heatmap of downloads per day'**
  String get statsMobileHeatmapLabel;

  /// No description provided for @statsMobileOthers.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get statsMobileOthers;

  /// No description provided for @statsMobileUnitB.
  ///
  /// In en, this message translates to:
  /// **'B'**
  String get statsMobileUnitB;

  /// No description provided for @statsMobileUnitKB.
  ///
  /// In en, this message translates to:
  /// **'KB'**
  String get statsMobileUnitKB;

  /// No description provided for @statsMobileUnitMB.
  ///
  /// In en, this message translates to:
  /// **'MB'**
  String get statsMobileUnitMB;

  /// No description provided for @statsMobileUnitGB.
  ///
  /// In en, this message translates to:
  /// **'GB'**
  String get statsMobileUnitGB;

  /// No description provided for @statsMobileUnitTB.
  ///
  /// In en, this message translates to:
  /// **'TB'**
  String get statsMobileUnitTB;

  /// No description provided for @settingsHubEngine.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp engine'**
  String get settingsHubEngine;

  /// No description provided for @settingsHubUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get settingsHubUnavailable;

  /// No description provided for @settingsHubChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get settingsHubChecking;

  /// No description provided for @settingsHubCheckUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get settingsHubCheckUpdates;

  /// No description provided for @settingsHubAutoUpdate.
  ///
  /// In en, this message translates to:
  /// **'Automatic update'**
  String get settingsHubAutoUpdate;

  /// No description provided for @settingsHubChannel.
  ///
  /// In en, this message translates to:
  /// **'Update channel'**
  String get settingsHubChannel;

  /// No description provided for @settingsHubChannelNightly.
  ///
  /// In en, this message translates to:
  /// **'Nightly'**
  String get settingsHubChannelNightly;

  /// No description provided for @settingsHubChannelStable.
  ///
  /// In en, this message translates to:
  /// **'Stable'**
  String get settingsHubChannelStable;

  /// No description provided for @settingsHubUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Check failed, try again later.'**
  String get settingsHubUpdateFailed;

  /// No description provided for @settingsHubUpToDate.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp is up to date'**
  String get settingsHubUpToDate;

  /// No description provided for @settingsHubUpdated.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp updated'**
  String get settingsHubUpdated;

  /// No description provided for @settingsHubUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Update error: {error}'**
  String settingsHubUpdateError(String error);

  /// No description provided for @settingsHubParallel.
  ///
  /// In en, this message translates to:
  /// **'Parallel downloads'**
  String get settingsHubParallel;

  /// No description provided for @settingsHubParallelHint.
  ///
  /// In en, this message translates to:
  /// **'More speed, more heat'**
  String get settingsHubParallelHint;

  /// No description provided for @settingsHubStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get settingsHubStorage;

  /// No description provided for @settingsHubStorageFree.
  ///
  /// In en, this message translates to:
  /// **'{free} free of {total}'**
  String settingsHubStorageFree(String free, String total);

  /// No description provided for @settingsHubWifiOnly.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi only'**
  String get settingsHubWifiOnly;

  /// No description provided for @settingsHubWifiOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Never start a download on mobile data'**
  String get settingsHubWifiOnlyHint;

  /// No description provided for @detailsWifiOnlyHeadline.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi only is on: connect to Wi-Fi, then retry'**
  String get detailsWifiOnlyHeadline;

  /// No description provided for @detailsStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get detailsStatusFailed;

  /// No description provided for @detailsStatusDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get detailsStatusDownloading;

  /// No description provided for @detailsStatusExtracting.
  ///
  /// In en, this message translates to:
  /// **'Analyzing link'**
  String get detailsStatusExtracting;

  /// No description provided for @detailsStatusDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Already added'**
  String get detailsStatusDuplicate;

  /// No description provided for @detailsDiagnostic.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic'**
  String get detailsDiagnostic;

  /// No description provided for @detailsStepResolve.
  ///
  /// In en, this message translates to:
  /// **'Resolving link'**
  String get detailsStepResolve;

  /// No description provided for @detailsStepReadPage.
  ///
  /// In en, this message translates to:
  /// **'Reading page'**
  String get detailsStepReadPage;

  /// No description provided for @detailsStepExtractFormats.
  ///
  /// In en, this message translates to:
  /// **'Extracting formats'**
  String get detailsStepExtractFormats;

  /// No description provided for @detailsStepDownload.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get detailsStepDownload;

  /// No description provided for @detailsStepMerge.
  ///
  /// In en, this message translates to:
  /// **'Merging audio and video'**
  String get detailsStepMerge;

  /// No description provided for @detailsStepFailMerge.
  ///
  /// In en, this message translates to:
  /// **'Merging the file failed'**
  String get detailsStepFailMerge;

  /// No description provided for @detailsStepFailTransfer.
  ///
  /// In en, this message translates to:
  /// **'The transfer was interrupted'**
  String get detailsStepFailTransfer;

  /// No description provided for @detailsStepFailNoMedia.
  ///
  /// In en, this message translates to:
  /// **'No accessible media'**
  String get detailsStepFailNoMedia;

  /// No description provided for @detailsEngineUpdated.
  ///
  /// In en, this message translates to:
  /// **'Engine updated: {status}'**
  String detailsEngineUpdated(String status);

  /// No description provided for @detailsYtDlpUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp update succeeded: {status}'**
  String detailsYtDlpUpdateSuccess(String status);

  /// No description provided for @detailsEngineUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Error during update: {error}'**
  String detailsEngineUpdateError(String error);

  /// No description provided for @detailsLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard'**
  String get detailsLinkCopied;

  /// No description provided for @detailsShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get detailsShare;

  /// No description provided for @detailsOpenWith.
  ///
  /// In en, this message translates to:
  /// **'Open with'**
  String get detailsOpenWith;

  /// No description provided for @detailsCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get detailsCopyLink;

  /// No description provided for @detailsRestart.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get detailsRestart;

  /// No description provided for @detailsPlayVideo.
  ///
  /// In en, this message translates to:
  /// **'Play video'**
  String get detailsPlayVideo;

  /// No description provided for @detailsInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get detailsInfoTitle;

  /// No description provided for @detailsInfoSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get detailsInfoSource;

  /// No description provided for @detailsInfoSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get detailsInfoSize;

  /// No description provided for @detailsInfoFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get detailsInfoFile;

  /// No description provided for @detailsInfoId.
  ///
  /// In en, this message translates to:
  /// **'Identifier'**
  String get detailsInfoId;

  /// No description provided for @detailsUpdatingEngine.
  ///
  /// In en, this message translates to:
  /// **'Updating engine…'**
  String get detailsUpdatingEngine;

  /// No description provided for @detailsRepairAuto.
  ///
  /// In en, this message translates to:
  /// **'Repair automatically'**
  String get detailsRepairAuto;

  /// No description provided for @detailsSignInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Sign in in the browser'**
  String get detailsSignInBrowser;

  /// No description provided for @detailsAgeSolutions.
  ///
  /// In en, this message translates to:
  /// **'See solutions (18+)'**
  String get detailsAgeSolutions;

  /// No description provided for @detailsTechnicalDetails.
  ///
  /// In en, this message translates to:
  /// **'Technical details'**
  String get detailsTechnicalDetails;

  /// No description provided for @detailsNoLogs.
  ///
  /// In en, this message translates to:
  /// **'No logs available.'**
  String get detailsNoLogs;

  /// No description provided for @detailsCopyLogs.
  ///
  /// In en, this message translates to:
  /// **'Copy logs'**
  String get detailsCopyLogs;

  /// No description provided for @detailsLogsCopied.
  ///
  /// In en, this message translates to:
  /// **'Logs copied'**
  String get detailsLogsCopied;

  /// No description provided for @detailsHeadlineAgeVerification.
  ///
  /// In en, this message translates to:
  /// **'Age verification required'**
  String get detailsHeadlineAgeVerification;

  /// No description provided for @detailsHeadlineHostRefused.
  ///
  /// In en, this message translates to:
  /// **'{host} refused the request'**
  String detailsHeadlineHostRefused(String host);

  /// No description provided for @detailsHeadlineTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests, access limited'**
  String get detailsHeadlineTooManyRequests;

  /// No description provided for @detailsHeadlinePrivateVideo.
  ///
  /// In en, this message translates to:
  /// **'Private or removed video'**
  String get detailsHeadlinePrivateVideo;

  /// No description provided for @detailsHeadlineGeoBlocked.
  ///
  /// In en, this message translates to:
  /// **'Content blocked in your country'**
  String get detailsHeadlineGeoBlocked;

  /// No description provided for @detailsHeadlineCopyright.
  ///
  /// In en, this message translates to:
  /// **'Removed for copyright'**
  String get detailsHeadlineCopyright;

  /// No description provided for @detailsHeadlineSuspended.
  ///
  /// In en, this message translates to:
  /// **'Account or content suspended'**
  String get detailsHeadlineSuspended;

  /// No description provided for @detailsHeadlineNoMedia.
  ///
  /// In en, this message translates to:
  /// **'No media in this link'**
  String get detailsHeadlineNoMedia;

  /// No description provided for @detailsHeadlineUnsupportedUrl.
  ///
  /// In en, this message translates to:
  /// **'Link not supported'**
  String get detailsHeadlineUnsupportedUrl;

  /// No description provided for @detailsHeadlineUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Content unavailable'**
  String get detailsHeadlineUnavailable;

  /// No description provided for @detailsHeadlineLiveOffline.
  ///
  /// In en, this message translates to:
  /// **'The live stream is offline'**
  String get detailsHeadlineLiveOffline;

  /// No description provided for @detailsHeadlineAntiBot.
  ///
  /// In en, this message translates to:
  /// **'Anti-bot protection detected'**
  String get detailsHeadlineAntiBot;

  /// No description provided for @detailsHeadlineNoFormats.
  ///
  /// In en, this message translates to:
  /// **'No accessible format'**
  String get detailsHeadlineNoFormats;

  /// No description provided for @detailsHeadlineLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign-in required'**
  String get detailsHeadlineLoginRequired;

  /// No description provided for @detailsHeadlineNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network problem'**
  String get detailsHeadlineNetwork;

  /// No description provided for @detailsHeadlineFailed.
  ///
  /// In en, this message translates to:
  /// **'The download failed'**
  String get detailsHeadlineFailed;

  /// No description provided for @downloadCardDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\"?'**
  String downloadCardDeleteConfirm(String title);

  /// No description provided for @downloadCardAgeVerification.
  ///
  /// In en, this message translates to:
  /// **'Age verification (18+), see solutions'**
  String get downloadCardAgeVerification;

  /// No description provided for @fileDeletedFromDisk.
  ///
  /// In en, this message translates to:
  /// **'The file will be deleted from your disk. This can\'t be undone.'**
  String get fileDeletedFromDisk;

  /// No description provided for @downloadCardFailedMeta.
  ///
  /// In en, this message translates to:
  /// **'{source}, failed. See diagnostic'**
  String downloadCardFailedMeta(String source);

  /// No description provided for @downloadCardQueuePosition.
  ///
  /// In en, this message translates to:
  /// **'Position {position} in queue'**
  String downloadCardQueuePosition(int position);

  /// No description provided for @downloadCardSizeOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String downloadCardSizeOf(String done, String total);

  /// No description provided for @libraryHeaderArchive.
  ///
  /// In en, this message translates to:
  /// **'TikTok archive'**
  String get libraryHeaderArchive;

  /// No description provided for @libraryHeaderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get libraryHeaderFailed;

  /// No description provided for @libraryHeaderFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get libraryHeaderFolders;

  /// No description provided for @libraryHeaderMoreActive.
  ///
  /// In en, this message translates to:
  /// **'+{count} in progress'**
  String libraryHeaderMoreActive(int count);

  /// No description provided for @libraryHeaderLiveSpeed.
  ///
  /// In en, this message translates to:
  /// **'Live speed'**
  String get libraryHeaderLiveSpeed;

  /// No description provided for @libraryHeaderRemaining.
  ///
  /// In en, this message translates to:
  /// **'{eta} left'**
  String libraryHeaderRemaining(String eta);

  /// No description provided for @libraryHeaderUnitGBps.
  ///
  /// In en, this message translates to:
  /// **'GB/s'**
  String get libraryHeaderUnitGBps;

  /// No description provided for @libraryHeaderUnitMBps.
  ///
  /// In en, this message translates to:
  /// **'MB/s'**
  String get libraryHeaderUnitMBps;

  /// No description provided for @libraryHeaderUnitKBps.
  ///
  /// In en, this message translates to:
  /// **'KB/s'**
  String get libraryHeaderUnitKBps;

  /// No description provided for @libraryHeaderUnitBps.
  ///
  /// In en, this message translates to:
  /// **'B/s'**
  String get libraryHeaderUnitBps;

  /// No description provided for @clipboardCapsuleCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied, {platform}'**
  String clipboardCapsuleCopied(String platform);

  /// No description provided for @clipboardCapsuleMediaLink.
  ///
  /// In en, this message translates to:
  /// **'Media link'**
  String get clipboardCapsuleMediaLink;

  /// No description provided for @clipboardCapsuleDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get clipboardCapsuleDownload;

  /// No description provided for @clipboardCapsuleDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get clipboardCapsuleDismiss;

  /// No description provided for @shellTabLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get shellTabLibrary;

  /// No description provided for @shellTabBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get shellTabBrowse;

  /// No description provided for @shellTabSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get shellTabSend;

  /// No description provided for @shellTabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get shellTabSettings;

  /// No description provided for @browserMobileTitle.
  ///
  /// In en, this message translates to:
  /// **'Browser'**
  String get browserMobileTitle;

  /// No description provided for @browserMobileBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get browserMobileBack;

  /// No description provided for @browserMobileForward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get browserMobileForward;

  /// No description provided for @browserMobileReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get browserMobileReload;

  /// No description provided for @browserMobileReadyToDownload.
  ///
  /// In en, this message translates to:
  /// **'Page ready to download'**
  String get browserMobileReadyToDownload;

  /// No description provided for @browserMobileDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get browserMobileDownload;

  /// No description provided for @oledKitStepperLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get oledKitStepperLess;

  /// No description provided for @oledKitStepperMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get oledKitStepperMore;

  /// No description provided for @oledKitFragmentsReceived.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} fragments received'**
  String oledKitFragmentsReceived(int done, int total);

  /// No description provided for @settingsTilesNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get settingsTilesNotFound;

  /// No description provided for @settingsOutputChangeFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Change folder'**
  String get settingsOutputChangeFolderTitle;

  /// No description provided for @settingsOutputChangeFolderBody.
  ///
  /// In en, this message translates to:
  /// **'Do you want to automatically migrate all your existing videos and thumbnails to this new folder?'**
  String get settingsOutputChangeFolderBody;

  /// No description provided for @settingsOutputChangeFolderOnly.
  ///
  /// In en, this message translates to:
  /// **'Only change the folder'**
  String get settingsOutputChangeFolderOnly;

  /// No description provided for @settingsOutputMigrateFiles.
  ///
  /// In en, this message translates to:
  /// **'Migrate files'**
  String get settingsOutputMigrateFiles;

  /// No description provided for @settingsOutputMigrateLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Migrate library'**
  String get settingsOutputMigrateLibraryTitle;

  /// No description provided for @settingsOutputMigrateLibraryDesc.
  ///
  /// In en, this message translates to:
  /// **'Move all videos and thumbnails to another drive or folder'**
  String get settingsOutputMigrateLibraryDesc;

  /// No description provided for @settingsOutputReorganizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Reorganize existing videos'**
  String get settingsOutputReorganizeTitle;

  /// No description provided for @settingsOutputReorganizeDesc.
  ///
  /// In en, this message translates to:
  /// **'Sort already downloaded videos into subfolders by creator (with preview)'**
  String get settingsOutputReorganizeDesc;

  /// No description provided for @settingsSmartRecommendedRules.
  ///
  /// In en, this message translates to:
  /// **'Recommended rules'**
  String get settingsSmartRecommendedRules;

  /// No description provided for @settingsSystemYtDlpUpdated.
  ///
  /// In en, this message translates to:
  /// **'yt-dlp updated: {result}'**
  String settingsSystemYtDlpUpdated(String result);

  /// No description provided for @settingsSystemUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Update error: {error}'**
  String settingsSystemUpdateError(String error);

  /// No description provided for @settingsSystemUpdateEngineTitle.
  ///
  /// In en, this message translates to:
  /// **'Update the yt-dlp engine'**
  String get settingsSystemUpdateEngineTitle;

  /// No description provided for @settingsSystemUpdateEngineDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading the latest version (nightly)...'**
  String get settingsSystemUpdateEngineDownloading;

  /// No description provided for @settingsSystemUpdateEngineDesc.
  ///
  /// In en, this message translates to:
  /// **'Check for and install the latest version of yt-dlp'**
  String get settingsSystemUpdateEngineDesc;

  /// No description provided for @transferMobileAddFolders.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Add {count} folder} other{Add {count} folders}}'**
  String transferMobileAddFolders(int count);

  /// No description provided for @transferMobileBroadcastDone.
  ///
  /// In en, this message translates to:
  /// **'Discovery signal broadcast on the network'**
  String get transferMobileBroadcastDone;

  /// No description provided for @transferMobileBroadcastTooltip.
  ///
  /// In en, this message translates to:
  /// **'Broadcast a network announcement'**
  String get transferMobileBroadcastTooltip;

  /// No description provided for @transferMobileBytesOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String transferMobileBytesOf(String done, String total);

  /// No description provided for @transferMobileCheckAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get transferMobileCheckAll;

  /// No description provided for @transferMobileUncheckAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get transferMobileUncheckAll;

  /// No description provided for @transferMobileClearList.
  ///
  /// In en, this message translates to:
  /// **'Clear list'**
  String get transferMobileClearList;

  /// No description provided for @transferMobileCreatorCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} creator} other{{count} creators}}'**
  String transferMobileCreatorCount(int count);

  /// No description provided for @transferMobileDemoNoFiles.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: no personal files accessible.'**
  String get transferMobileDemoNoFiles;

  /// No description provided for @transferMobileDemoSendSimulated.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: simulated send, no file transmitted.'**
  String get transferMobileDemoSendSimulated;

  /// No description provided for @transferMobileDeviceNotFound.
  ///
  /// In en, this message translates to:
  /// **'No device found at this address.'**
  String get transferMobileDeviceNotFound;

  /// No description provided for @transferMobileDeviceUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Device unreachable ({address})'**
  String transferMobileDeviceUnreachable(String address);

  /// No description provided for @transferMobileDiagBusy.
  ///
  /// In en, this message translates to:
  /// **'The receiving device is already busy with another transfer.'**
  String get transferMobileDiagBusy;

  /// No description provided for @transferMobileDiagChecksumMismatch.
  ///
  /// In en, this message translates to:
  /// **'Data integrity error (checksum mismatch).'**
  String get transferMobileDiagChecksumMismatch;

  /// No description provided for @transferMobileDiagCommunication.
  ///
  /// In en, this message translates to:
  /// **'Error communicating with the device.'**
  String get transferMobileDiagCommunication;

  /// No description provided for @transferMobileDiagConnectionRefused.
  ///
  /// In en, this message translates to:
  /// **'Connection refused. Open LocalSend on the receiving device and turn on Receive mode.'**
  String get transferMobileDiagConnectionRefused;

  /// No description provided for @transferMobileDiagPinRequired.
  ///
  /// In en, this message translates to:
  /// **'PIN required by the receiving device.'**
  String get transferMobileDiagPinRequired;

  /// No description provided for @transferMobileDiagRejected.
  ///
  /// In en, this message translates to:
  /// **'Transfer declined by the user on the receiving device.'**
  String get transferMobileDiagRejected;

  /// No description provided for @transferMobileDiagTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. Check that the receiving device is on and on the same Wi-Fi.'**
  String get transferMobileDiagTimeout;

  /// No description provided for @transferMobileDiagUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Check that LocalSend is open on that device, on the same Wi-Fi network.'**
  String get transferMobileDiagUnreachable;

  /// No description provided for @transferMobileFileCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} file} other{{count} files}}'**
  String transferMobileFileCount(int count);

  /// No description provided for @transferMobileFolderCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} folder} other{{count} folders}}'**
  String transferMobileFolderCount(int count);

  /// No description provided for @transferMobileFolderPickError.
  ///
  /// In en, this message translates to:
  /// **'Folder selection error: {error}'**
  String transferMobileFolderPickError(String error);

  /// No description provided for @transferMobileFoldersAction.
  ///
  /// In en, this message translates to:
  /// **'Folders…'**
  String get transferMobileFoldersAction;

  /// No description provided for @transferMobileVideosAction.
  ///
  /// In en, this message translates to:
  /// **'Videos…'**
  String get transferMobileVideosAction;

  /// No description provided for @transferMobileHeaderReceiving.
  ///
  /// In en, this message translates to:
  /// **'Receiving'**
  String get transferMobileHeaderReceiving;

  /// No description provided for @transferMobileHeaderSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get transferMobileHeaderSending;

  /// No description provided for @transferMobileIpAddress.
  ///
  /// In en, this message translates to:
  /// **'IP address'**
  String get transferMobileIpAddress;

  /// No description provided for @transferMobileKindDesktop.
  ///
  /// In en, this message translates to:
  /// **'Computer'**
  String get transferMobileKindDesktop;

  /// No description provided for @transferMobileKindHeadless.
  ///
  /// In en, this message translates to:
  /// **'Headless'**
  String get transferMobileKindHeadless;

  /// No description provided for @transferMobileKindMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get transferMobileKindMobile;

  /// No description provided for @transferMobileKindServer.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get transferMobileKindServer;

  /// No description provided for @transferMobileKindWeb.
  ///
  /// In en, this message translates to:
  /// **'Browser'**
  String get transferMobileKindWeb;

  /// No description provided for @transferMobileLibraryNewOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{library} ({newest} new / {found})'**
  String transferMobileLibraryNewOfTotal(String library, int newest, int found);

  /// No description provided for @transferMobileMarkKnown.
  ///
  /// In en, this message translates to:
  /// **'Mark as known device'**
  String get transferMobileMarkKnown;

  /// No description provided for @transferMobileUnmarkKnown.
  ///
  /// In en, this message translates to:
  /// **'Remove from known devices'**
  String get transferMobileUnmarkKnown;

  /// No description provided for @transferMobileMediaCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} media item} other{{count} media items}}'**
  String transferMobileMediaCount(int count);

  /// No description provided for @transferMobileMediaFallback.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get transferMobileMediaFallback;

  /// No description provided for @transferMobileMediaSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} media item selected} other{{count} media items selected}}'**
  String transferMobileMediaSelected(int count);

  /// No description provided for @transferMobileNameNewCount.
  ///
  /// In en, this message translates to:
  /// **'{name} ({newest} new)'**
  String transferMobileNameNewCount(String name, int newest);

  /// No description provided for @transferMobileNearbyCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No nearby devices} one{{count} nearby device} other{{count} nearby devices}}'**
  String transferMobileNearbyCount(int count);

  /// No description provided for @transferMobileNewVideosCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} new video} other{{count} new videos}}'**
  String transferMobileNewVideosCount(int count);

  /// No description provided for @transferMobileNoDataSent.
  ///
  /// In en, this message translates to:
  /// **'no data sent'**
  String get transferMobileNoDataSent;

  /// No description provided for @transferMobileNoFolderMatch.
  ///
  /// In en, this message translates to:
  /// **'No folder matches'**
  String get transferMobileNoFolderMatch;

  /// No description provided for @transferMobilePeerPinExplain.
  ///
  /// In en, this message translates to:
  /// **'This receiving device protects incoming transfers with a PIN set in its LocalSend settings.\n\nEnter the PIN configured on your phone (or turn off the PIN option in the settings of your phone to send without a code).'**
  String get transferMobilePeerPinExplain;

  /// No description provided for @transferMobilePeerPinRequired.
  ///
  /// In en, this message translates to:
  /// **'PIN required by {alias}'**
  String transferMobilePeerPinRequired(String alias);

  /// No description provided for @transferMobilePinExample.
  ///
  /// In en, this message translates to:
  /// **'E.g. 1234'**
  String get transferMobilePinExample;

  /// No description provided for @transferMobilePinLabel.
  ///
  /// In en, this message translates to:
  /// **'Security PIN'**
  String get transferMobilePinLabel;

  /// No description provided for @transferMobilePortAltActive.
  ///
  /// In en, this message translates to:
  /// **'Port 53317 is busy. Alternate port {port} is active.'**
  String transferMobilePortAltActive(int port);

  /// No description provided for @transferMobilePortDefault.
  ///
  /// In en, this message translates to:
  /// **'Port (default: 53317)'**
  String get transferMobilePortDefault;

  /// No description provided for @transferMobileQrHide.
  ///
  /// In en, this message translates to:
  /// **'Hide QR code'**
  String get transferMobileQrHide;

  /// No description provided for @transferMobileQrShow.
  ///
  /// In en, this message translates to:
  /// **'Show QR code'**
  String get transferMobileQrShow;

  /// No description provided for @transferMobileQrShowMobileToMobile.
  ///
  /// In en, this message translates to:
  /// **'Show QR code (phone to phone)'**
  String get transferMobileQrShowMobileToMobile;

  /// No description provided for @transferMobileReadyToReceive.
  ///
  /// In en, this message translates to:
  /// **'Ready to receive'**
  String get transferMobileReadyToReceive;

  /// No description provided for @transferMobileReceiveFiles.
  ///
  /// In en, this message translates to:
  /// **'Receive files'**
  String get transferMobileReceiveFiles;

  /// No description provided for @transferMobileRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get transferMobileRefresh;

  /// No description provided for @transferMobileRefreshSearch.
  ///
  /// In en, this message translates to:
  /// **'Refresh search'**
  String get transferMobileRefreshSearch;

  /// No description provided for @transferMobileScanFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders {scanned} / {total} ({videos, plural, one{{videos} video} other{{videos} videos}})…'**
  String transferMobileScanFolders(int scanned, int total, int videos);

  /// No description provided for @transferMobileScanVideosFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} video found…} other{{count} videos found…}}'**
  String transferMobileScanVideosFound(int count);

  /// No description provided for @transferMobileSearchDemoMedia.
  ///
  /// In en, this message translates to:
  /// **'Search a demo media item…'**
  String get transferMobileSearchDemoMedia;

  /// No description provided for @transferMobileSelectedOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{selected}/{total} selected'**
  String transferMobileSelectedOfTotal(int selected, int total);

  /// No description provided for @transferMobileShowPinQr.
  ///
  /// In en, this message translates to:
  /// **'Show my PIN and QR code'**
  String get transferMobileShowPinQr;

  /// No description provided for @transferMobileSimulation.
  ///
  /// In en, this message translates to:
  /// **'simulation'**
  String get transferMobileSimulation;

  /// No description provided for @transferMobileSubfoldersFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter subfolders…'**
  String get transferMobileSubfoldersFilter;

  /// No description provided for @transferMobileSubfoldersFoundIn.
  ///
  /// In en, this message translates to:
  /// **'Folders found in {name}'**
  String transferMobileSubfoldersFoundIn(String name);

  /// No description provided for @transferMobileSubfoldersTitle.
  ///
  /// In en, this message translates to:
  /// **'Select folders'**
  String get transferMobileSubfoldersTitle;

  /// No description provided for @transferMobileUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Up to date'**
  String get transferMobileUpToDate;

  /// No description provided for @transferMobileUpToDateCount.
  ///
  /// In en, this message translates to:
  /// **'Up to date ({count})'**
  String transferMobileUpToDateCount(int count);

  /// No description provided for @transferMobileVideoCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} video} other{{count} videos}}'**
  String transferMobileVideoCount(int count);

  /// No description provided for @transferMobileVideosZipped.
  ///
  /// In en, this message translates to:
  /// **'{count} videos (bundled in a ZIP)'**
  String transferMobileVideosZipped(int count);

  /// No description provided for @transferMobileVisibleOnLan.
  ///
  /// In en, this message translates to:
  /// **'Visible on the local network'**
  String get transferMobileVisibleOnLan;

  /// No description provided for @transferMobileVisibleOnWifi.
  ///
  /// In en, this message translates to:
  /// **'Visible on the local Wi-Fi'**
  String get transferMobileVisibleOnWifi;

  /// No description provided for @transferMobileZipActive.
  ///
  /// In en, this message translates to:
  /// **'ZIP on'**
  String get transferMobileZipActive;

  /// No description provided for @transferMobileZipArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive as ZIP'**
  String get transferMobileZipArchive;

  /// No description provided for @transferMobileZipEnabled.
  ///
  /// In en, this message translates to:
  /// **'ZIP archive: On'**
  String get transferMobileZipEnabled;

  /// No description provided for @transferMobileZipHintLarge.
  ///
  /// In en, this message translates to:
  /// **'ZIP is on. For large folders, turning ZIP off speeds up direct sending to the gallery.'**
  String get transferMobileZipHintLarge;

  /// No description provided for @transferMobileZipHintMulti.
  ///
  /// In en, this message translates to:
  /// **'Several files → one ZIP archive (no compression, videos are already compressed)'**
  String get transferMobileZipHintMulti;

  /// No description provided for @transferMobileZipHintOff.
  ///
  /// In en, this message translates to:
  /// **'Files are sent as they are to LocalSend (straight into the gallery)'**
  String get transferMobileZipHintOff;

  /// No description provided for @transferMobileZipTooltip.
  ///
  /// In en, this message translates to:
  /// **'Bundle several files into a ZIP archive (copy, no compression)'**
  String get transferMobileZipTooltip;

  /// No description provided for @detailsStepFailMetered.
  ///
  /// In en, this message translates to:
  /// **'Mobile data in use'**
  String get detailsStepFailMetered;

  /// No description provided for @archiveMobileCollectionLiked.
  ///
  /// In en, this message translates to:
  /// **'Liked videos'**
  String get archiveMobileCollectionLiked;

  /// No description provided for @archiveMobileCollectionUnsortedFavorites.
  ///
  /// In en, this message translates to:
  /// **'Unsorted favorites'**
  String get archiveMobileCollectionUnsortedFavorites;

  /// No description provided for @browserSniffTitle.
  ///
  /// In en, this message translates to:
  /// **'Detected media'**
  String get browserSniffTitle;

  /// No description provided for @browserSniffHint.
  ///
  /// In en, this message translates to:
  /// **'What this page loaded. Picking one downloads it with your browser session.'**
  String get browserSniffHint;

  /// No description provided for @browserSniffCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 media detected} other{{count} media detected}}'**
  String browserSniffCount(int count);

  /// No description provided for @browserSniffOpen.
  ///
  /// In en, this message translates to:
  /// **'Streams'**
  String get browserSniffOpen;

  /// No description provided for @browserSniffKindHls.
  ///
  /// In en, this message translates to:
  /// **'HLS stream'**
  String get browserSniffKindHls;

  /// No description provided for @browserSniffKindDash.
  ///
  /// In en, this message translates to:
  /// **'DASH stream'**
  String get browserSniffKindDash;

  /// No description provided for @browserSniffKindVideo.
  ///
  /// In en, this message translates to:
  /// **'Video file'**
  String get browserSniffKindVideo;

  /// No description provided for @browserSniffKindAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio file'**
  String get browserSniffKindAudio;

  /// No description provided for @browserSniffDrmNote.
  ///
  /// In en, this message translates to:
  /// **'Protected (DRM) content is detected but cannot be downloaded.'**
  String get browserSniffDrmNote;

  /// No description provided for @backAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get backAgainToExit;

  /// No description provided for @archiveHubImport.
  ///
  /// In en, this message translates to:
  /// **'Import your TikTok export'**
  String get archiveHubImport;

  /// No description provided for @archiveHubImportHint.
  ///
  /// In en, this message translates to:
  /// **'Pick the JSON file exported from TikTok.'**
  String get archiveHubImportHint;

  /// No description provided for @archiveHubPick.
  ///
  /// In en, this message translates to:
  /// **'Choose a file'**
  String get archiveHubPick;

  /// No description provided for @archiveHubOpen.
  ///
  /// In en, this message translates to:
  /// **'Open library'**
  String get archiveHubOpen;

  /// No description provided for @archiveHubCollections.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} collection} other{{count} collections}}'**
  String archiveHubCollections(int count);

  /// No description provided for @archiveHubLoading.
  ///
  /// In en, this message translates to:
  /// **'Indexing your library…'**
  String get archiveHubLoading;

  /// No description provided for @launchWordmark.
  ///
  /// In en, this message translates to:
  /// **'TapLoad'**
  String get launchWordmark;

  /// No description provided for @launchContinueAnyway.
  ///
  /// In en, this message translates to:
  /// **'Continue anyway'**
  String get launchContinueAnyway;

  /// No description provided for @onbSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onbSkip;

  /// No description provided for @onbNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onbNext;

  /// No description provided for @onbStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onbStart;

  /// No description provided for @onbPage1Title.
  ///
  /// In en, this message translates to:
  /// **'Paste a link.\nDone.'**
  String get onbPage1Title;

  /// No description provided for @onbPage1Body.
  ///
  /// In en, this message translates to:
  /// **'Share from any app, or tap + to add a download.'**
  String get onbPage1Body;

  /// No description provided for @onbPage2Title.
  ///
  /// In en, this message translates to:
  /// **'Browse.\nWe detect.'**
  String get onbPage2Title;

  /// No description provided for @onbPage2Body.
  ///
  /// In en, this message translates to:
  /// **'Open a site in the Web tab. The media it plays shows up, ready to save.'**
  String get onbPage2Body;

  /// No description provided for @onbPage3Title.
  ///
  /// In en, this message translates to:
  /// **'Your library,\noffline.'**
  String get onbPage3Title;

  /// No description provided for @onbPage3Body.
  ///
  /// In en, this message translates to:
  /// **'Everything is stored on your phone and plays without a connection.'**
  String get onbPage3Body;

  /// No description provided for @onbPage4Title.
  ///
  /// In en, this message translates to:
  /// **'You\'re set.'**
  String get onbPage4Title;

  /// No description provided for @onbPage4Body.
  ///
  /// In en, this message translates to:
  /// **'Share a link to the app, or tap + to start.'**
  String get onbPage4Body;

  /// No description provided for @onbPageLabel.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String onbPageLabel(int current, int total);

  /// No description provided for @etaSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String etaSeconds(int seconds);

  /// No description provided for @etaMinutesSeconds.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min {seconds} s'**
  String etaMinutesSeconds(int minutes, int seconds);

  /// No description provided for @etaHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String etaHoursMinutes(int hours, int minutes);

  /// No description provided for @archiveCollSearch.
  ///
  /// In en, this message translates to:
  /// **'Search a collection'**
  String get archiveCollSearch;

  /// No description provided for @archiveCollEmpty.
  ///
  /// In en, this message translates to:
  /// **'No collection found'**
  String get archiveCollEmpty;

  /// No description provided for @archiveCollShowVideos.
  ///
  /// In en, this message translates to:
  /// **'View videos'**
  String get archiveCollShowVideos;

  /// No description provided for @archiveCollDownloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download all ({count})'**
  String archiveCollDownloadAll(int count);

  /// No description provided for @archiveCollReset.
  ///
  /// In en, this message translates to:
  /// **'Remove the videos from this collection'**
  String get archiveCollReset;

  /// No description provided for @archiveCollResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset the collection'**
  String get archiveCollResetTitle;

  /// No description provided for @archiveCollResetBody.
  ///
  /// In en, this message translates to:
  /// **'Remove the {count} videos from “{name}”? The videos and their other collections are kept.'**
  String archiveCollResetBody(int count, String name);

  /// No description provided for @archiveCollResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get archiveCollResetConfirm;

  /// No description provided for @archiveCollResetDone.
  ///
  /// In en, this message translates to:
  /// **'“{name}” emptied'**
  String archiveCollResetDone(String name);

  /// No description provided for @archiveCollDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete the collection'**
  String get archiveCollDelete;

  /// No description provided for @archiveCollDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete “{name}”? Its {count} videos stay on your device but leave this folder.'**
  String archiveCollDeleteBody(int count, String name);

  /// No description provided for @archiveCollDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get archiveCollDeleteConfirm;

  /// No description provided for @archiveCollDeleteDone.
  ///
  /// In en, this message translates to:
  /// **'“{name}” deleted'**
  String archiveCollDeleteDone(String name);

  /// No description provided for @archiveCollClear.
  ///
  /// In en, this message translates to:
  /// **'Reset the whole archive'**
  String get archiveCollClear;

  /// No description provided for @archiveCollClearBody.
  ///
  /// In en, this message translates to:
  /// **'Delete all collections, rankings and the local TikTok import? Videos already downloaded are kept.'**
  String get archiveCollClearBody;

  /// No description provided for @archiveCollClearConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get archiveCollClearConfirm;

  /// No description provided for @archiveCollClearDone.
  ///
  /// In en, this message translates to:
  /// **'TikTok archive reset'**
  String get archiveCollClearDone;

  /// No description provided for @libraryPhaseAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing the link…'**
  String get libraryPhaseAnalyzing;

  /// No description provided for @libraryPhaseConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to the server…'**
  String get libraryPhaseConnecting;

  /// No description provided for @libraryPhaseFinalizing.
  ///
  /// In en, this message translates to:
  /// **'Finalizing the file…'**
  String get libraryPhaseFinalizing;

  /// No description provided for @libraryDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get libraryDoneTitle;

  /// No description provided for @libraryDoneAverage.
  ///
  /// In en, this message translates to:
  /// **'on average'**
  String get libraryDoneAverage;

  /// No description provided for @libraryDoneSummary.
  ///
  /// In en, this message translates to:
  /// **'{size} in {time}'**
  String libraryDoneSummary(String size, String time);

  /// No description provided for @alreadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Already in your library'**
  String get alreadyTitle;

  /// No description provided for @alreadyBody.
  ///
  /// In en, this message translates to:
  /// **'“{title}” was already downloaded, so nothing was transferred. Open it, or replace it with a fresh copy.'**
  String alreadyBody(String title);

  /// No description provided for @alreadyOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get alreadyOpen;

  /// No description provided for @alreadyReplace.
  ///
  /// In en, this message translates to:
  /// **'Download again'**
  String get alreadyReplace;

  /// No description provided for @alreadyDismiss.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get alreadyDismiss;

  /// No description provided for @sortFieldDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get sortFieldDate;

  /// No description provided for @sortFieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortFieldName;

  /// No description provided for @sortFieldSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get sortFieldSize;

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moreActions;

  /// No description provided for @retryFailedAction.
  ///
  /// In en, this message translates to:
  /// **'Retry failed'**
  String get retryFailedAction;

  /// No description provided for @retryingFailed.
  ///
  /// In en, this message translates to:
  /// **'Retrying {count} failed download(s)'**
  String retryingFailed(int count);

  /// No description provided for @pauseActiveAction.
  ///
  /// In en, this message translates to:
  /// **'Pause active downloads'**
  String get pauseActiveAction;

  /// No description provided for @pauseActiveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pause all active downloads'**
  String get pauseActiveTooltip;

  /// No description provided for @activeDownloadsPaused.
  ///
  /// In en, this message translates to:
  /// **'Active downloads paused'**
  String get activeDownloadsPaused;

  /// No description provided for @startQueueAction.
  ///
  /// In en, this message translates to:
  /// **'Start the queue'**
  String get startQueueAction;

  /// No description provided for @startQueueTooltip.
  ///
  /// In en, this message translates to:
  /// **'Start all waiting, paused and failed downloads'**
  String get startQueueTooltip;

  /// No description provided for @queueStarted.
  ///
  /// In en, this message translates to:
  /// **'Queue started'**
  String get queueStarted;

  /// No description provided for @clearCompletedAction.
  ///
  /// In en, this message translates to:
  /// **'Clear completed'**
  String get clearCompletedAction;

  /// No description provided for @clearCompletedDone.
  ///
  /// In en, this message translates to:
  /// **'Completed downloads deleted'**
  String get clearCompletedDone;

  /// No description provided for @clearFailedAction.
  ///
  /// In en, this message translates to:
  /// **'Clear failed'**
  String get clearFailedAction;

  /// No description provided for @clearFailedDone.
  ///
  /// In en, this message translates to:
  /// **'Failed downloads cleared'**
  String get clearFailedDone;

  /// No description provided for @reduceEffects.
  ///
  /// In en, this message translates to:
  /// **'Reduce visual effects'**
  String get reduceEffects;

  /// No description provided for @reduceEffectsDesc.
  ///
  /// In en, this message translates to:
  /// **'Turns off blur and background animations. Smoother on modest PCs.'**
  String get reduceEffectsDesc;

  /// No description provided for @emptyLibraryHint.
  ///
  /// In en, this message translates to:
  /// **'Press Ctrl+N and paste a video link.'**
  String get emptyLibraryHint;

  /// No description provided for @clearSearchAndFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear search and filters'**
  String get clearSearchAndFilters;

  /// No description provided for @inspectorPlayMedia.
  ///
  /// In en, this message translates to:
  /// **'Play media'**
  String get inspectorPlayMedia;

  /// No description provided for @inspectorSourceUrl.
  ///
  /// In en, this message translates to:
  /// **'Source URL'**
  String get inspectorSourceUrl;

  /// No description provided for @inspectorLocalFile.
  ///
  /// In en, this message translates to:
  /// **'Local file'**
  String get inspectorLocalFile;

  /// No description provided for @urlCopied.
  ///
  /// In en, this message translates to:
  /// **'URL copied to the clipboard'**
  String get urlCopied;

  /// No description provided for @showInFolder.
  ///
  /// In en, this message translates to:
  /// **'Show in folder'**
  String get showInFolder;

  /// No description provided for @detailsAction.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detailsAction;

  /// No description provided for @failedRetryBadge.
  ///
  /// In en, this message translates to:
  /// **'{count} failed · Retry'**
  String failedRetryBadge(int count);

  /// No description provided for @retryAllFailedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Retry all failed downloads ({count})'**
  String retryAllFailedTooltip(int count);

  /// No description provided for @ageCheckRequired.
  ///
  /// In en, this message translates to:
  /// **'Age verification required (18+)'**
  String get ageCheckRequired;

  /// No description provided for @ageCheckSeeSolutions.
  ///
  /// In en, this message translates to:
  /// **'See solutions (18+)'**
  String get ageCheckSeeSolutions;

  /// No description provided for @clearCompletedConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} completed download(s)?'**
  String clearCompletedConfirm(int count);

  /// No description provided for @filesDeletedFromDisk.
  ///
  /// In en, this message translates to:
  /// **'Their files will be deleted from your disk. This can\'t be undone.'**
  String get filesDeletedFromDisk;

  /// No description provided for @archivePurgeSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get archivePurgeSelect;

  /// No description provided for @archivePurgeSelectTooltip.
  ///
  /// In en, this message translates to:
  /// **'Select collections to delete their videos'**
  String get archivePurgeSelectTooltip;

  /// No description provided for @archivePurgeSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String archivePurgeSelectedCount(int count);

  /// No description provided for @archivePurgeAction.
  ///
  /// In en, this message translates to:
  /// **'Delete their videos'**
  String get archivePurgeAction;

  /// No description provided for @archivePurgeMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete the downloaded videos'**
  String get archivePurgeMenu;

  /// No description provided for @archivePurgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the videos of {count} collection(s)?'**
  String archivePurgeTitle(int count);

  /// No description provided for @archivePurgeBody.
  ///
  /// In en, this message translates to:
  /// **'{videos} videos leave the archive and {files} downloaded files are permanently deleted from your disk. The collections are removed.'**
  String archivePurgeBody(int videos, int files);

  /// No description provided for @archivePurgeKept.
  ///
  /// In en, this message translates to:
  /// **'{count} videos that are also in a collection you keep are kept.'**
  String archivePurgeKept(int count);

  /// No description provided for @archivePurgeDone.
  ///
  /// In en, this message translates to:
  /// **'{files} files deleted, {videos} videos removed'**
  String archivePurgeDone(int files, int videos);

  /// No description provided for @archiveVideoTitle.
  ///
  /// In en, this message translates to:
  /// **'Video from {date}'**
  String archiveVideoTitle(String date);

  /// No description provided for @settingsToolsSection.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get settingsToolsSection;

  /// No description provided for @transferAddressTooltip.
  ///
  /// In en, this message translates to:
  /// **'Your address on this Wi-Fi: other devices connect to it'**
  String get transferAddressTooltip;

  /// No description provided for @designHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'What are we\ndownloading?'**
  String get designHeroTitle;

  /// No description provided for @designPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a YouTube, TikTok, Instagram, X… link'**
  String get designPasteHint;

  /// No description provided for @designDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get designDownload;

  /// No description provided for @designClipboardFound.
  ///
  /// In en, this message translates to:
  /// **'Link found in the clipboard'**
  String get designClipboardFound;

  /// No description provided for @designTodayCaption.
  ///
  /// In en, this message translates to:
  /// **'downloads · {size}'**
  String designTodayCaption(String size);

  /// No description provided for @designInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get designInProgress;

  /// No description provided for @designPauseAll.
  ///
  /// In en, this message translates to:
  /// **'Pause all'**
  String get designPauseAll;

  /// No description provided for @designResumeAll.
  ///
  /// In en, this message translates to:
  /// **'Resume all'**
  String get designResumeAll;

  /// No description provided for @designRemaining.
  ///
  /// In en, this message translates to:
  /// **'{eta} left'**
  String designRemaining(String eta);

  /// No description provided for @designQueue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get designQueue;

  /// No description provided for @designSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get designSeeAll;

  /// No description provided for @designStorageDrive.
  ///
  /// In en, this message translates to:
  /// **'Storage · {drive}'**
  String designStorageDrive(String drive);

  /// No description provided for @designFree.
  ///
  /// In en, this message translates to:
  /// **'{size} free'**
  String designFree(String size);

  /// No description provided for @designFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get designFilterAll;

  /// No description provided for @designFilterVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get designFilterVideo;

  /// No description provided for @designFilterAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get designFilterAudio;

  /// No description provided for @designFilterImages.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get designFilterImages;

  /// No description provided for @designFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get designFailed;

  /// No description provided for @designNothingActive.
  ///
  /// In en, this message translates to:
  /// **'Nothing is downloading. Paste a link to start.'**
  String get designNothingActive;

  /// No description provided for @designQueueEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing waiting'**
  String get designQueueEmpty;

  /// No description provided for @designLibraryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your library is empty for now.'**
  String get designLibraryEmpty;

  /// No description provided for @designArchivesTab.
  ///
  /// In en, this message translates to:
  /// **'Archives'**
  String get designArchivesTab;

  /// No description provided for @nocturneGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get nocturneGreetingMorning;

  /// No description provided for @nocturneGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get nocturneGreetingAfternoon;

  /// No description provided for @nocturneGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get nocturneGreetingEvening;

  /// No description provided for @nocturneActiveTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No downloads in progress} =1{1 download in progress} other{{count} downloads in progress}}'**
  String nocturneActiveTitle(int count);

  /// No description provided for @nocturneNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get nocturneNext;

  /// No description provided for @nocturneRecent.
  ///
  /// In en, this message translates to:
  /// **'Latest downloads'**
  String get nocturneRecent;

  /// No description provided for @nocturneSizeOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String nocturneSizeOf(String done, String total);

  /// No description provided for @nocturneStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your activity'**
  String get nocturneStatsTitle;

  /// No description provided for @nocturneStatDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get nocturneStatDownloads;

  /// No description provided for @nocturneStatVolume.
  ///
  /// In en, this message translates to:
  /// **'Downloaded volume'**
  String get nocturneStatVolume;

  /// No description provided for @nocturneLastDays.
  ///
  /// In en, this message translates to:
  /// **'Last {count} days'**
  String nocturneLastDays(int count);

  /// No description provided for @nocturnePerDay.
  ///
  /// In en, this message translates to:
  /// **'Downloads per day'**
  String get nocturnePerDay;

  /// No description provided for @nocturneDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{count} d'**
  String nocturneDaysShort(int count);

  /// No description provided for @nocturneDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String nocturneDaysAgo(int count);

  /// No description provided for @nocturneToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get nocturneToday;

  /// No description provided for @nocturneBySource.
  ///
  /// In en, this message translates to:
  /// **'By source'**
  String get nocturneBySource;

  /// No description provided for @nocturneByFormat.
  ///
  /// In en, this message translates to:
  /// **'By format'**
  String get nocturneByFormat;

  /// No description provided for @nocturneChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get nocturneChange;

  /// No description provided for @nocturneFileLayout.
  ///
  /// In en, this message translates to:
  /// **'File layout'**
  String get nocturneFileLayout;

  /// No description provided for @nocturneTokenSite.
  ///
  /// In en, this message translates to:
  /// **'site'**
  String get nocturneTokenSite;

  /// No description provided for @nocturneTokenCreator.
  ///
  /// In en, this message translates to:
  /// **'creator'**
  String get nocturneTokenCreator;

  /// No description provided for @nocturneTokenTitle.
  ///
  /// In en, this message translates to:
  /// **'title'**
  String get nocturneTokenTitle;

  /// No description provided for @nocturneAppearanceDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick TapLoad’s design.'**
  String get nocturneAppearanceDesc;

  /// No description provided for @nocturneToolsDesc.
  ///
  /// In en, this message translates to:
  /// **'The tools that do the downloading.'**
  String get nocturneToolsDesc;

  /// No description provided for @nocturneDecrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get nocturneDecrease;

  /// No description provided for @nocturneIncrease.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get nocturneIncrease;

  /// No description provided for @nocturneArchiveEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Local archive · TikTok'**
  String get nocturneArchiveEyebrow;

  /// No description provided for @nocturneWordVideos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{video} other{videos}}'**
  String nocturneWordVideos(int count);

  /// No description provided for @nocturneWordCollections.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{collection} other{collections}}'**
  String nocturneWordCollections(int count);

  /// No description provided for @nocturneWordFavorites.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{favourite} other{favourites}}'**
  String nocturneWordFavorites(int count);

  /// No description provided for @nocturneSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get nocturneSync;

  /// No description provided for @nocturneSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get nocturneSyncing;

  /// No description provided for @nocturneStopBatch.
  ///
  /// In en, this message translates to:
  /// **'Stop · {done}/{total}'**
  String nocturneStopBatch(int done, int total);

  /// No description provided for @nocturneDownloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download all'**
  String get nocturneDownloadAll;

  /// No description provided for @nocturneTabVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get nocturneTabVideos;

  /// No description provided for @nocturneTabCollections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get nocturneTabCollections;

  /// No description provided for @nocturneTabFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get nocturneTabFavorites;

  /// No description provided for @nocturneImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get nocturneImport;

  /// No description provided for @nocturneArchiveSearch.
  ///
  /// In en, this message translates to:
  /// **'Search a video or a collection…'**
  String get nocturneArchiveSearch;

  /// No description provided for @nocturneClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get nocturneClear;

  /// No description provided for @nocturneCountVideos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 video} other{{count} videos}}'**
  String nocturneCountVideos(int count);

  /// No description provided for @nocturneSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get nocturneSelectAll;

  /// No description provided for @nocturneSelectedClear.
  ///
  /// In en, this message translates to:
  /// **'{count} selected · Clear'**
  String nocturneSelectedClear(int count);

  /// No description provided for @nocturneDownloadSelection.
  ///
  /// In en, this message translates to:
  /// **'Download selection'**
  String get nocturneDownloadSelection;

  /// No description provided for @nocturneQueued.
  ///
  /// In en, this message translates to:
  /// **'Videos added to the download queue.'**
  String get nocturneQueued;

  /// No description provided for @nocturneBatchSkipped.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} ({skipped} skipped)'**
  String nocturneBatchSkipped(int done, int total, int skipped);

  /// No description provided for @nocturneNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No video matches the active filters'**
  String get nocturneNoMatch;

  /// No description provided for @nocturneResetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get nocturneResetFilters;

  /// No description provided for @nocturneFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get nocturneFilters;

  /// No description provided for @nocturneTransferEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Local Wi-Fi'**
  String get nocturneTransferEyebrow;

  /// No description provided for @nocturneTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Send to your phone'**
  String get nocturneTransferTitle;

  /// No description provided for @nocturneAllOptions.
  ///
  /// In en, this message translates to:
  /// **'All options'**
  String get nocturneAllOptions;

  /// No description provided for @nocturneSimpleView.
  ///
  /// In en, this message translates to:
  /// **'Simple view'**
  String get nocturneSimpleView;

  /// No description provided for @nocturneQrCaption.
  ///
  /// In en, this message translates to:
  /// **'QR code'**
  String get nocturneQrCaption;

  /// No description provided for @nocturneScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Open TapLoad on your phone and scan'**
  String get nocturneScanTitle;

  /// No description provided for @nocturnePinLabel.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get nocturnePinLabel;

  /// No description provided for @nocturneAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get nocturneAddressLabel;

  /// No description provided for @nocturneOnNetwork.
  ///
  /// In en, this message translates to:
  /// **'On this Wi-Fi'**
  String get nocturneOnNetwork;

  /// No description provided for @nocturneNoTransfer.
  ///
  /// In en, this message translates to:
  /// **'Nothing being sent'**
  String get nocturneNoTransfer;

  /// No description provided for @nocturneFilesToSend.
  ///
  /// In en, this message translates to:
  /// **'Files to send'**
  String get nocturneFilesToSend;

  /// No description provided for @nocturneAddFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder…'**
  String get nocturneAddFolder;

  /// No description provided for @nocturneAddFiles.
  ///
  /// In en, this message translates to:
  /// **'Files…'**
  String get nocturneAddFiles;

  /// No description provided for @nocturneTotalSelected.
  ///
  /// In en, this message translates to:
  /// **'Total selected'**
  String get nocturneTotalSelected;

  /// No description provided for @nocturneZip.
  ///
  /// In en, this message translates to:
  /// **'Compress as ZIP'**
  String get nocturneZip;

  /// No description provided for @nocturneSendTo.
  ///
  /// In en, this message translates to:
  /// **'Send to {name}'**
  String nocturneSendTo(String name);

  /// No description provided for @nocturneRefreshDevices.
  ///
  /// In en, this message translates to:
  /// **'Look for devices'**
  String get nocturneRefreshDevices;

  /// No description provided for @nocturneClassicView.
  ///
  /// In en, this message translates to:
  /// **'Classic view'**
  String get nocturneClassicView;

  /// No description provided for @nocturneCardsView.
  ///
  /// In en, this message translates to:
  /// **'Card view'**
  String get nocturneCardsView;

  /// No description provided for @nocturneDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get nocturneDone;

  /// No description provided for @nocturnePurgeHint.
  ///
  /// In en, this message translates to:
  /// **'Videos shared with a kept collection stay.'**
  String get nocturnePurgeHint;

  /// No description provided for @nocturneAllDownloaded.
  ///
  /// In en, this message translates to:
  /// **'All downloaded'**
  String get nocturneAllDownloaded;

  /// No description provided for @nocturnePartDownloaded.
  ///
  /// In en, this message translates to:
  /// **'{percent}% downloaded'**
  String nocturnePartDownloaded(int percent);

  /// No description provided for @studioItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 items} =1{1 item} other{{count} items}}'**
  String studioItems(int count);

  /// No description provided for @studioLiveCount.
  ///
  /// In en, this message translates to:
  /// **'{count} in progress'**
  String studioLiveCount(int count);

  /// No description provided for @studioPasteLink.
  ///
  /// In en, this message translates to:
  /// **'Paste a link'**
  String get studioPasteLink;

  /// No description provided for @studioColState.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get studioColState;

  /// No description provided for @studioAutoStart.
  ///
  /// In en, this message translates to:
  /// **'Start automatically'**
  String get studioAutoStart;

  /// No description provided for @studioChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get studioChange;

  /// No description provided for @studioTools.
  ///
  /// In en, this message translates to:
  /// **'Download tools'**
  String get studioTools;

  /// No description provided for @studioChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get studioChecking;

  /// No description provided for @studioReplay.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get studioReplay;

  /// No description provided for @studioDecrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get studioDecrease;

  /// No description provided for @studioIncrease.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get studioIncrease;

  /// No description provided for @studioStatsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What you downloaded, from where and from whom.'**
  String get studioStatsSubtitle;

  /// No description provided for @studioStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get studioStorage;

  /// No description provided for @studioChartTitle7.
  ///
  /// In en, this message translates to:
  /// **'Downloads · last 7 days'**
  String get studioChartTitle7;

  /// No description provided for @studioChartTitle30.
  ///
  /// In en, this message translates to:
  /// **'Downloads · last 30 days'**
  String get studioChartTitle30;

  /// No description provided for @studioDays7.
  ///
  /// In en, this message translates to:
  /// **'7 d'**
  String get studioDays7;

  /// No description provided for @studioDays30.
  ///
  /// In en, this message translates to:
  /// **'30 d'**
  String get studioDays30;

  /// No description provided for @studioDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} d ago'**
  String studioDaysAgo(int count);

  /// No description provided for @studioToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get studioToday;

  /// No description provided for @studioBySource.
  ///
  /// In en, this message translates to:
  /// **'By source'**
  String get studioBySource;

  /// No description provided for @studioByFormat.
  ///
  /// In en, this message translates to:
  /// **'By format'**
  String get studioByFormat;

  /// No description provided for @studioTopCreators.
  ///
  /// In en, this message translates to:
  /// **'Top creators'**
  String get studioTopCreators;

  /// No description provided for @studioPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get studioPeriod;

  /// No description provided for @studioTransferSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send your files to your phone over local Wi-Fi, no cable, no cloud.'**
  String get studioTransferSubtitle;

  /// No description provided for @studioScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Open TapLoad on your phone and scan.'**
  String get studioScanTitle;

  /// No description provided for @studioQrCode.
  ///
  /// In en, this message translates to:
  /// **'QR code'**
  String get studioQrCode;

  /// No description provided for @studioPin.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get studioPin;

  /// No description provided for @studioAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get studioAddress;

  /// No description provided for @studioFilesToSend.
  ///
  /// In en, this message translates to:
  /// **'Files to send'**
  String get studioFilesToSend;

  /// No description provided for @studioSelection.
  ///
  /// In en, this message translates to:
  /// **'Selection'**
  String get studioSelection;

  /// No description provided for @studioZip.
  ///
  /// In en, this message translates to:
  /// **'Compress to ZIP'**
  String get studioZip;

  /// No description provided for @studioTarget.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get studioTarget;

  /// No description provided for @studioChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get studioChoose;

  /// No description provided for @studioAllOptions.
  ///
  /// In en, this message translates to:
  /// **'All options'**
  String get studioAllOptions;

  /// No description provided for @studioSimpleView.
  ///
  /// In en, this message translates to:
  /// **'Simple view'**
  String get studioSimpleView;

  /// No description provided for @studioTransferIssue.
  ///
  /// In en, this message translates to:
  /// **'The transfer ran into a problem.'**
  String get studioTransferIssue;

  /// No description provided for @studioArchiveCap.
  ///
  /// In en, this message translates to:
  /// **'Local archive · TikTok'**
  String get studioArchiveCap;

  /// No description provided for @studioArchiveTitle.
  ///
  /// In en, this message translates to:
  /// **'My archive'**
  String get studioArchiveTitle;

  /// No description provided for @studioSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get studioSync;

  /// No description provided for @studioDownloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download all'**
  String get studioDownloadAll;

  /// No description provided for @studioDownloadAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count} videos not downloaded yet will be added to the queue.'**
  String studioDownloadAllConfirm(int count);

  /// No description provided for @studioVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get studioVideos;

  /// No description provided for @studioCollections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get studioCollections;

  /// No description provided for @studioVideosUnit.
  ///
  /// In en, this message translates to:
  /// **'videos'**
  String get studioVideosUnit;

  /// No description provided for @studioCollectionsUnit.
  ///
  /// In en, this message translates to:
  /// **'collections'**
  String get studioCollectionsUnit;

  /// No description provided for @studioFavoritesUnit.
  ///
  /// In en, this message translates to:
  /// **'favorites'**
  String get studioFavoritesUnit;

  /// No description provided for @studioDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get studioDone;

  /// No description provided for @studioPurgeNote.
  ///
  /// In en, this message translates to:
  /// **'Videos shared with a kept collection are kept.'**
  String get studioPurgeNote;

  /// No description provided for @studioAllDownloaded.
  ///
  /// In en, this message translates to:
  /// **'All downloaded'**
  String get studioAllDownloaded;

  /// No description provided for @studioPartDownloaded.
  ///
  /// In en, this message translates to:
  /// **'downloaded'**
  String get studioPartDownloaded;

  /// No description provided for @studioToDownload.
  ///
  /// In en, this message translates to:
  /// **'To download'**
  String get studioToDownload;

  /// No description provided for @terminalCommandHint.
  ///
  /// In en, this message translates to:
  /// **'paste a URL'**
  String get terminalCommandHint;

  /// No description provided for @terminalEnterKey.
  ///
  /// In en, this message translates to:
  /// **'Enter'**
  String get terminalEnterKey;

  /// No description provided for @terminalEnterDownload.
  ///
  /// In en, this message translates to:
  /// **'download'**
  String get terminalEnterDownload;

  /// No description provided for @terminalHelp.
  ///
  /// In en, this message translates to:
  /// **'help'**
  String get terminalHelp;

  /// No description provided for @terminalAll.
  ///
  /// In en, this message translates to:
  /// **'all'**
  String get terminalAll;

  /// No description provided for @terminalActive.
  ///
  /// In en, this message translates to:
  /// **'running'**
  String get terminalActive;

  /// No description provided for @terminalDone.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get terminalDone;

  /// No description provided for @terminalFailed.
  ///
  /// In en, this message translates to:
  /// **'failed'**
  String get terminalFailed;

  /// No description provided for @terminalDesignLine.
  ///
  /// In en, this message translates to:
  /// **'design {id}'**
  String terminalDesignLine(String id);

  /// No description provided for @terminalActiveCount.
  ///
  /// In en, this message translates to:
  /// **'{count} active'**
  String terminalActiveCount(int count);

  /// No description provided for @terminalQueuedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} queued'**
  String terminalQueuedCount(int count);

  /// No description provided for @terminalDownloadsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} download} other{{count} downloads}}'**
  String terminalDownloadsCount(int count);

  /// No description provided for @terminalLocalArchive.
  ///
  /// In en, this message translates to:
  /// **'local archive'**
  String get terminalLocalArchive;

  /// No description provided for @terminalVideosCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} video} other{{count} videos}}'**
  String terminalVideosCount(int count);

  /// No description provided for @terminalCollectionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} collection} other{{count} collections}}'**
  String terminalCollectionsCount(int count);

  /// No description provided for @terminalLocalWifi.
  ///
  /// In en, this message translates to:
  /// **'local Wi-Fi'**
  String get terminalLocalWifi;

  /// No description provided for @terminalSending.
  ///
  /// In en, this message translates to:
  /// **'sending'**
  String get terminalSending;

  /// No description provided for @terminalKeyFilters.
  ///
  /// In en, this message translates to:
  /// **'filter the library'**
  String get terminalKeyFilters;

  /// No description provided for @terminalKeyTools.
  ///
  /// In en, this message translates to:
  /// **'statistics, transfer, archives'**
  String get terminalKeyTools;

  /// No description provided for @terminalKeySearch.
  ///
  /// In en, this message translates to:
  /// **'search'**
  String get terminalKeySearch;

  /// No description provided for @terminalFlagLive.
  ///
  /// In en, this message translates to:
  /// **'--live'**
  String get terminalFlagLive;

  /// No description provided for @terminalFlagRecent.
  ///
  /// In en, this message translates to:
  /// **'--recent'**
  String get terminalFlagRecent;

  /// No description provided for @terminalColState.
  ///
  /// In en, this message translates to:
  /// **'state'**
  String get terminalColState;

  /// No description provided for @terminalColTitle.
  ///
  /// In en, this message translates to:
  /// **'title'**
  String get terminalColTitle;

  /// No description provided for @terminalColSource.
  ///
  /// In en, this message translates to:
  /// **'source'**
  String get terminalColSource;

  /// No description provided for @terminalColFormat.
  ///
  /// In en, this message translates to:
  /// **'format'**
  String get terminalColFormat;

  /// No description provided for @terminalStateOk.
  ///
  /// In en, this message translates to:
  /// **'ok'**
  String get terminalStateOk;

  /// No description provided for @terminalStateErr.
  ///
  /// In en, this message translates to:
  /// **'err'**
  String get terminalStateErr;

  /// No description provided for @terminalStateWait.
  ///
  /// In en, this message translates to:
  /// **'wait'**
  String get terminalStateWait;

  /// No description provided for @terminalStateRun.
  ///
  /// In en, this message translates to:
  /// **'run'**
  String get terminalStateRun;

  /// No description provided for @terminalFlagSummary.
  ///
  /// In en, this message translates to:
  /// **'--summary'**
  String get terminalFlagSummary;

  /// No description provided for @terminalKpiDownloads.
  ///
  /// In en, this message translates to:
  /// **'downloads'**
  String get terminalKpiDownloads;

  /// No description provided for @terminalKpiStorage.
  ///
  /// In en, this message translates to:
  /// **'storage'**
  String get terminalKpiStorage;

  /// No description provided for @terminalKpiToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get terminalKpiToday;

  /// No description provided for @terminalKpiFree.
  ///
  /// In en, this message translates to:
  /// **'free_space'**
  String get terminalKpiFree;

  /// No description provided for @terminalPeriod.
  ///
  /// In en, this message translates to:
  /// **'period'**
  String get terminalPeriod;

  /// No description provided for @terminalPeriod7.
  ///
  /// In en, this message translates to:
  /// **'7 d'**
  String get terminalPeriod7;

  /// No description provided for @terminalPeriod30.
  ///
  /// In en, this message translates to:
  /// **'30 d'**
  String get terminalPeriod30;

  /// No description provided for @terminalPeriod12.
  ///
  /// In en, this message translates to:
  /// **'12 months'**
  String get terminalPeriod12;

  /// No description provided for @terminalFlagPeriod.
  ///
  /// In en, this message translates to:
  /// **'--period'**
  String get terminalFlagPeriod;

  /// No description provided for @terminalPerDay.
  ///
  /// In en, this message translates to:
  /// **'downloads per day'**
  String get terminalPerDay;

  /// No description provided for @terminalPerMonth.
  ///
  /// In en, this message translates to:
  /// **'downloads per month'**
  String get terminalPerMonth;

  /// No description provided for @terminalLastDays.
  ///
  /// In en, this message translates to:
  /// **'last {count} days'**
  String terminalLastDays(int count);

  /// No description provided for @terminalLastMonths.
  ///
  /// In en, this message translates to:
  /// **'last {count} months'**
  String terminalLastMonths(int count);

  /// No description provided for @terminalDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'d-{count}'**
  String terminalDaysAgo(int count);

  /// No description provided for @terminalToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get terminalToday;

  /// No description provided for @terminalMonthsAgo.
  ///
  /// In en, this message translates to:
  /// **'m-{count}'**
  String terminalMonthsAgo(int count);

  /// No description provided for @terminalThisMonth.
  ///
  /// In en, this message translates to:
  /// **'this month'**
  String get terminalThisMonth;

  /// No description provided for @terminalFlagBySource.
  ///
  /// In en, this message translates to:
  /// **'--by source'**
  String get terminalFlagBySource;

  /// No description provided for @terminalFlagByFormat.
  ///
  /// In en, this message translates to:
  /// **'--by format'**
  String get terminalFlagByFormat;

  /// No description provided for @terminalFlagTopCreators.
  ///
  /// In en, this message translates to:
  /// **'--top creators'**
  String get terminalFlagTopCreators;

  /// No description provided for @terminalSections.
  ///
  /// In en, this message translates to:
  /// **'sections'**
  String get terminalSections;

  /// No description provided for @terminalSection.
  ///
  /// In en, this message translates to:
  /// **'section'**
  String get terminalSection;

  /// No description provided for @terminalFlagEdit.
  ///
  /// In en, this message translates to:
  /// **'--edit'**
  String get terminalFlagEdit;

  /// No description provided for @terminalChangeFolder.
  ///
  /// In en, this message translates to:
  /// **'change the folder'**
  String get terminalChangeFolder;

  /// No description provided for @terminalAdjust.
  ///
  /// In en, this message translates to:
  /// **'adjust'**
  String get terminalAdjust;

  /// No description provided for @terminalCheckTools.
  ///
  /// In en, this message translates to:
  /// **'check the tools'**
  String get terminalCheckTools;

  /// No description provided for @terminalToolOk.
  ///
  /// In en, this message translates to:
  /// **'ok'**
  String get terminalToolOk;

  /// No description provided for @terminalToolChecking.
  ///
  /// In en, this message translates to:
  /// **'checking…'**
  String get terminalToolChecking;

  /// No description provided for @terminalToolMissing.
  ///
  /// In en, this message translates to:
  /// **'missing'**
  String get terminalToolMissing;

  /// No description provided for @terminalToolUnchecked.
  ///
  /// In en, this message translates to:
  /// **'not checked'**
  String get terminalToolUnchecked;

  /// No description provided for @terminalConfigComment.
  ///
  /// In en, this message translates to:
  /// **'tapload configuration · edited live'**
  String get terminalConfigComment;

  /// No description provided for @terminalCfgAudioOnly.
  ///
  /// In en, this message translates to:
  /// **'audio_only'**
  String get terminalCfgAudioOnly;

  /// No description provided for @terminalCfgAutoStart.
  ///
  /// In en, this message translates to:
  /// **'auto_start'**
  String get terminalCfgAutoStart;

  /// No description provided for @terminalCfgQuality.
  ///
  /// In en, this message translates to:
  /// **'preferred_quality'**
  String get terminalCfgQuality;

  /// No description provided for @terminalCfgFolder.
  ///
  /// In en, this message translates to:
  /// **'folder'**
  String get terminalCfgFolder;

  /// No description provided for @terminalCfgDesign.
  ///
  /// In en, this message translates to:
  /// **'design'**
  String get terminalCfgDesign;

  /// No description provided for @terminalCfgConcurrent.
  ///
  /// In en, this message translates to:
  /// **'simultaneous_downloads'**
  String get terminalCfgConcurrent;

  /// No description provided for @terminalCfgReduceEffects.
  ///
  /// In en, this message translates to:
  /// **'reduce_effects'**
  String get terminalCfgReduceEffects;

  /// No description provided for @terminalChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get terminalChange;

  /// No description provided for @terminalFlagArchive.
  ///
  /// In en, this message translates to:
  /// **'--archive'**
  String get terminalFlagArchive;

  /// No description provided for @terminalTabVideos.
  ///
  /// In en, this message translates to:
  /// **'videos'**
  String get terminalTabVideos;

  /// No description provided for @terminalTabCollections.
  ///
  /// In en, this message translates to:
  /// **'collections'**
  String get terminalTabCollections;

  /// No description provided for @terminalTabFavorites.
  ///
  /// In en, this message translates to:
  /// **'favorites'**
  String get terminalTabFavorites;

  /// No description provided for @terminalTabLikes.
  ///
  /// In en, this message translates to:
  /// **'likes'**
  String get terminalTabLikes;

  /// No description provided for @terminalFinish.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get terminalFinish;

  /// No description provided for @terminalFlagCollections.
  ///
  /// In en, this message translates to:
  /// **'--collections'**
  String get terminalFlagCollections;

  /// No description provided for @terminalFlagVideos.
  ///
  /// In en, this message translates to:
  /// **'--videos'**
  String get terminalFlagVideos;

  /// No description provided for @terminalSuggestions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} sorting suggestion} other{{count} sorting suggestions}}'**
  String terminalSuggestions(int count);

  /// No description provided for @terminalReview.
  ///
  /// In en, this message translates to:
  /// **'review'**
  String get terminalReview;

  /// No description provided for @terminalPurgeNote.
  ///
  /// In en, this message translates to:
  /// **'videos shared with a kept collection are kept'**
  String get terminalPurgeNote;

  /// No description provided for @terminalSelection.
  ///
  /// In en, this message translates to:
  /// **'selection'**
  String get terminalSelection;

  /// No description provided for @terminalRightClick.
  ///
  /// In en, this message translates to:
  /// **'right-click'**
  String get terminalRightClick;

  /// No description provided for @terminalActions.
  ///
  /// In en, this message translates to:
  /// **'actions'**
  String get terminalActions;

  /// No description provided for @terminalDownloadedOf.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} videos downloaded'**
  String terminalDownloadedOf(int done, int total);

  /// No description provided for @terminalDownloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download all'**
  String get terminalDownloadAll;

  /// No description provided for @terminalAllDownloaded.
  ///
  /// In en, this message translates to:
  /// **'all downloaded'**
  String get terminalAllDownloaded;

  /// No description provided for @terminalDownloadedPct.
  ///
  /// In en, this message translates to:
  /// **'{percent}% downloaded'**
  String terminalDownloadedPct(int percent);

  /// No description provided for @terminalToDownload.
  ///
  /// In en, this message translates to:
  /// **'to download'**
  String get terminalToDownload;

  /// No description provided for @terminalVidCount.
  ///
  /// In en, this message translates to:
  /// **'{count} vid.'**
  String terminalVidCount(int count);

  /// No description provided for @terminalAllCollections.
  ///
  /// In en, this message translates to:
  /// **'all collections'**
  String get terminalAllCollections;

  /// No description provided for @terminalDownloadSelection.
  ///
  /// In en, this message translates to:
  /// **'Download selection ({count})'**
  String terminalDownloadSelection(int count);

  /// No description provided for @terminalCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get terminalCopyLink;

  /// No description provided for @terminalOpenBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get terminalOpenBrowser;

  /// No description provided for @terminalApply.
  ///
  /// In en, this message translates to:
  /// **'Apply ({count})'**
  String terminalApply(int count);

  /// No description provided for @terminalFlagWifi.
  ///
  /// In en, this message translates to:
  /// **'--wifi'**
  String get terminalFlagWifi;

  /// No description provided for @terminalFlagSelect.
  ///
  /// In en, this message translates to:
  /// **'--select'**
  String get terminalFlagSelect;

  /// No description provided for @terminalFlagStatus.
  ///
  /// In en, this message translates to:
  /// **'--status'**
  String get terminalFlagStatus;

  /// No description provided for @terminalFlagPeers.
  ///
  /// In en, this message translates to:
  /// **'--devices'**
  String get terminalFlagPeers;

  /// No description provided for @terminalPin.
  ///
  /// In en, this message translates to:
  /// **'pin'**
  String get terminalPin;

  /// No description provided for @terminalAddress.
  ///
  /// In en, this message translates to:
  /// **'address'**
  String get terminalAddress;

  /// No description provided for @terminalScanHint.
  ///
  /// In en, this message translates to:
  /// **'Open TapLoad on your phone and scan'**
  String get terminalScanHint;

  /// No description provided for @terminalDevice.
  ///
  /// In en, this message translates to:
  /// **'device'**
  String get terminalDevice;

  /// No description provided for @terminalOnline.
  ///
  /// In en, this message translates to:
  /// **'online'**
  String get terminalOnline;

  /// No description provided for @terminalBroadcast.
  ///
  /// In en, this message translates to:
  /// **'announce'**
  String get terminalBroadcast;

  /// No description provided for @terminalCheckAll.
  ///
  /// In en, this message translates to:
  /// **'check all'**
  String get terminalCheckAll;

  /// No description provided for @terminalAddFiles.
  ///
  /// In en, this message translates to:
  /// **'add'**
  String get terminalAddFiles;

  /// No description provided for @terminalClearPayload.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get terminalClearPayload;

  /// No description provided for @terminalZipKey.
  ///
  /// In en, this message translates to:
  /// **'zip_archive'**
  String get terminalZipKey;

  /// No description provided for @terminalOnlyNewKey.
  ///
  /// In en, this message translates to:
  /// **'only_new'**
  String get terminalOnlyNewKey;

  /// No description provided for @terminalTotal.
  ///
  /// In en, this message translates to:
  /// **'total'**
  String get terminalTotal;

  /// No description provided for @terminalNoTransfer.
  ///
  /// In en, this message translates to:
  /// **'nothing being sent'**
  String get terminalNoTransfer;

  /// No description provided for @pastilleGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get pastilleGreetingMorning;

  /// No description provided for @pastilleGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get pastilleGreetingEvening;

  /// No description provided for @pastilleHomeBusy.
  ///
  /// In en, this message translates to:
  /// **'{greeting}, all running.'**
  String pastilleHomeBusy(String greeting);

  /// No description provided for @pastilleHomeIdle.
  ///
  /// In en, this message translates to:
  /// **'{greeting}, all quiet.'**
  String pastilleHomeIdle(String greeting);

  /// No description provided for @pastilleOneOf.
  ///
  /// In en, this message translates to:
  /// **'{index} of {total}'**
  String pastilleOneOf(int index, int total);

  /// No description provided for @pastilleQuickLink.
  ///
  /// In en, this message translates to:
  /// **'Quick link'**
  String get pastilleQuickLink;

  /// No description provided for @pastilleClipboard.
  ///
  /// In en, this message translates to:
  /// **'Clipboard: {url}'**
  String pastilleClipboard(String url);

  /// No description provided for @pastilleAdded.
  ///
  /// In en, this message translates to:
  /// **'Added ✓'**
  String get pastilleAdded;

  /// No description provided for @pastilleSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get pastilleSpeed;

  /// No description provided for @pastilleStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get pastilleStorage;

  /// No description provided for @pastilleActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity · {month}'**
  String pastilleActivity(String month);

  /// No description provided for @pastilleTodayCount.
  ///
  /// In en, this message translates to:
  /// **'{count} today'**
  String pastilleTodayCount(int count);

  /// No description provided for @pastilleThisMonth.
  ///
  /// In en, this message translates to:
  /// **'this month'**
  String get pastilleThisMonth;

  /// No description provided for @pastilleNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {title}'**
  String pastilleNext(String title);

  /// No description provided for @pastilleRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get pastilleRecent;

  /// No description provided for @pastilleTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} in total'**
  String pastilleTotal(int count);

  /// No description provided for @pastilleAllLibrary.
  ///
  /// In en, this message translates to:
  /// **'Whole library'**
  String get pastilleAllLibrary;

  /// No description provided for @pastilleNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing finished yet'**
  String get pastilleNothingYet;

  /// No description provided for @pastilleLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your whole library.'**
  String get pastilleLibraryTitle;

  /// No description provided for @pastilleStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your activity, in dots.'**
  String get pastilleStatsTitle;

  /// No description provided for @pastilleDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get pastilleDownloads;

  /// No description provided for @pastilleSinceStart.
  ///
  /// In en, this message translates to:
  /// **'since the start'**
  String get pastilleSinceStart;

  /// No description provided for @pastilleVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get pastilleVolume;

  /// No description provided for @pastilleDownloadedTotal.
  ///
  /// In en, this message translates to:
  /// **'downloaded in total'**
  String get pastilleDownloadedTotal;

  /// No description provided for @pastilleLast7.
  ///
  /// In en, this message translates to:
  /// **'last 7 days'**
  String get pastilleLast7;

  /// No description provided for @pastilleLast30.
  ///
  /// In en, this message translates to:
  /// **'last 30 days'**
  String get pastilleLast30;

  /// No description provided for @pastilleDownloadsWord.
  ///
  /// In en, this message translates to:
  /// **'downloads'**
  String get pastilleDownloadsWord;

  /// No description provided for @pastilleChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloads · {period}'**
  String pastilleChartTitle(String period);

  /// No description provided for @pastillePeriod7.
  ///
  /// In en, this message translates to:
  /// **'7 d'**
  String get pastillePeriod7;

  /// No description provided for @pastillePeriod30.
  ///
  /// In en, this message translates to:
  /// **'30 d'**
  String get pastillePeriod30;

  /// No description provided for @pastilleDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'d-{days}'**
  String pastilleDaysAgo(int days);

  /// No description provided for @pastilleTodayShort.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get pastilleTodayShort;

  /// No description provided for @pastilleByFormat.
  ///
  /// In en, this message translates to:
  /// **'By format'**
  String get pastilleByFormat;

  /// No description provided for @pastilleBySource.
  ///
  /// In en, this message translates to:
  /// **'By source'**
  String get pastilleBySource;

  /// No description provided for @pastilleSettingsEyebrow.
  ///
  /// In en, this message translates to:
  /// **'settings'**
  String get pastilleSettingsEyebrow;

  /// No description provided for @pastilleMoreSettings.
  ///
  /// In en, this message translates to:
  /// **'More settings'**
  String get pastilleMoreSettings;

  /// No description provided for @pastilleChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get pastilleChange;

  /// No description provided for @pastilleAppDesign.
  ///
  /// In en, this message translates to:
  /// **'App design'**
  String get pastilleAppDesign;

  /// No description provided for @pastilleConcurrentLess.
  ///
  /// In en, this message translates to:
  /// **'One fewer simultaneous download'**
  String get pastilleConcurrentLess;

  /// No description provided for @pastilleConcurrentMore.
  ///
  /// In en, this message translates to:
  /// **'One more simultaneous download'**
  String get pastilleConcurrentMore;

  /// No description provided for @pastilleReduceEffects.
  ///
  /// In en, this message translates to:
  /// **'Reduce effects'**
  String get pastilleReduceEffects;

  /// No description provided for @pastilleSystemTools.
  ///
  /// In en, this message translates to:
  /// **'System · tools'**
  String get pastilleSystemTools;

  /// No description provided for @pastilleToolReady.
  ///
  /// In en, this message translates to:
  /// **'ready'**
  String get pastilleToolReady;

  /// No description provided for @pastilleToolChecking.
  ///
  /// In en, this message translates to:
  /// **'checking…'**
  String get pastilleToolChecking;

  /// No description provided for @pastilleToolUnchecked.
  ///
  /// In en, this message translates to:
  /// **'not checked'**
  String get pastilleToolUnchecked;

  /// No description provided for @pastilleRepair.
  ///
  /// In en, this message translates to:
  /// **'Check and repair'**
  String get pastilleRepair;

  /// No description provided for @pastilleArchiveEyebrow.
  ///
  /// In en, this message translates to:
  /// **'TikTok archives'**
  String get pastilleArchiveEyebrow;

  /// No description provided for @pastilleArchiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Your archive, sorted.'**
  String get pastilleArchiveTitle;

  /// No description provided for @pastilleSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get pastilleSync;

  /// No description provided for @pastilleDownloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download all'**
  String get pastilleDownloadAll;

  /// No description provided for @pastilleBatchStop.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} · Stop'**
  String pastilleBatchStop(int done, int total);

  /// No description provided for @pastilleDemoDownload.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: download simulated.'**
  String get pastilleDemoDownload;

  /// No description provided for @pastilleArchiveVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get pastilleArchiveVideos;

  /// No description provided for @pastilleArchiveCollections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get pastilleArchiveCollections;

  /// No description provided for @pastilleArchiveFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get pastilleArchiveFavorites;

  /// No description provided for @pastilleDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get pastilleDone;

  /// No description provided for @pastilleMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get pastilleMoreActions;

  /// No description provided for @pastilleDetailedView.
  ///
  /// In en, this message translates to:
  /// **'Detailed collections view'**
  String get pastilleDetailedView;

  /// No description provided for @pastilleInArchive.
  ///
  /// In en, this message translates to:
  /// **'in the archive'**
  String get pastilleInArchive;

  /// No description provided for @pastilleByTheme.
  ///
  /// In en, this message translates to:
  /// **'sorted by theme'**
  String get pastilleByTheme;

  /// No description provided for @pastilleKeptOnTikTok.
  ///
  /// In en, this message translates to:
  /// **'saved on TikTok'**
  String get pastilleKeptOnTikTok;

  /// No description provided for @pastilleVideosLabel.
  ///
  /// In en, this message translates to:
  /// **'videos in the archive'**
  String get pastilleVideosLabel;

  /// No description provided for @pastilleFavoritesLabel.
  ///
  /// In en, this message translates to:
  /// **'favorites'**
  String get pastilleFavoritesLabel;

  /// No description provided for @pastilleVideosText.
  ///
  /// In en, this message translates to:
  /// **'Every video of your archive, sorted by collection. Open the Collections tab to choose what to keep on this PC.'**
  String get pastilleVideosText;

  /// No description provided for @pastilleFavoritesText.
  ///
  /// In en, this message translates to:
  /// **'The videos you saved as favorites on TikTok. “Download all” fetches them with the rest of the archive.'**
  String get pastilleFavoritesText;

  /// No description provided for @pastilleLocalArchive.
  ///
  /// In en, this message translates to:
  /// **'Local archive'**
  String get pastilleLocalArchive;

  /// No description provided for @pastilleLikes.
  ///
  /// In en, this message translates to:
  /// **'{count} likes'**
  String pastilleLikes(int count);

  /// No description provided for @pastilleSharedKept.
  ///
  /// In en, this message translates to:
  /// **'Videos shared with a kept collection stay.'**
  String get pastilleSharedKept;

  /// No description provided for @pastilleNoCollections.
  ///
  /// In en, this message translates to:
  /// **'No collections found'**
  String get pastilleNoCollections;

  /// No description provided for @pastilleAllDownloaded.
  ///
  /// In en, this message translates to:
  /// **'All downloaded'**
  String get pastilleAllDownloaded;

  /// No description provided for @pastillePercentDownloaded.
  ///
  /// In en, this message translates to:
  /// **'{percent}% downloaded'**
  String pastillePercentDownloaded(int percent);

  /// No description provided for @pastilleToDownload.
  ///
  /// In en, this message translates to:
  /// **'To download'**
  String get pastilleToDownload;

  /// No description provided for @pastilleVideosWord.
  ///
  /// In en, this message translates to:
  /// **'videos'**
  String get pastilleVideosWord;

  /// No description provided for @pastilleOneDotTen.
  ///
  /// In en, this message translates to:
  /// **'1 dot = 10 videos'**
  String get pastilleOneDotTen;

  /// No description provided for @pastilleSeeCollections.
  ///
  /// In en, this message translates to:
  /// **'See collections'**
  String get pastilleSeeCollections;

  /// No description provided for @pastilleArchiveSearch.
  ///
  /// In en, this message translates to:
  /// **'Search a video or a collection…'**
  String get pastilleArchiveSearch;

  /// No description provided for @pastilleVideoCount.
  ///
  /// In en, this message translates to:
  /// **'{count} videos'**
  String pastilleVideoCount(int count);

  /// No description provided for @pastilleSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get pastilleSelectAll;

  /// No description provided for @pastilleClearSelection.
  ///
  /// In en, this message translates to:
  /// **'{count} selected · Clear'**
  String pastilleClearSelection(int count);

  /// No description provided for @pastilleBatchProgress.
  ///
  /// In en, this message translates to:
  /// **'Running ({done}/{total})'**
  String pastilleBatchProgress(int done, int total);

  /// No description provided for @pastilleDownloadSelection.
  ///
  /// In en, this message translates to:
  /// **'Download selection'**
  String get pastilleDownloadSelection;

  /// No description provided for @pastilleQueued.
  ///
  /// In en, this message translates to:
  /// **'Videos added to the download queue.'**
  String get pastilleQueued;

  /// No description provided for @pastilleNoVideoMatch.
  ///
  /// In en, this message translates to:
  /// **'No video matches the active filters'**
  String get pastilleNoVideoMatch;

  /// No description provided for @pastilleResetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get pastilleResetFilters;

  /// No description provided for @pastilleTransferEyebrow.
  ///
  /// In en, this message translates to:
  /// **'transfer over local Wi-Fi'**
  String get pastilleTransferEyebrow;

  /// No description provided for @pastilleTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Send to your phone.'**
  String get pastilleTransferTitle;

  /// No description provided for @pastilleConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get pastilleConnection;

  /// No description provided for @pastilleQrCode.
  ///
  /// In en, this message translates to:
  /// **'QR code'**
  String get pastilleQrCode;

  /// No description provided for @pastillePinCode.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get pastillePinCode;

  /// No description provided for @pastilleScanHint.
  ///
  /// In en, this message translates to:
  /// **'Open TapLoad on your phone and scan.'**
  String get pastilleScanHint;

  /// No description provided for @pastilleTransferInFlight.
  ///
  /// In en, this message translates to:
  /// **'Transfer in progress'**
  String get pastilleTransferInFlight;

  /// No description provided for @pastilleTo.
  ///
  /// In en, this message translates to:
  /// **'to {name}'**
  String pastilleTo(String name);

  /// No description provided for @pastilleLocalWifi.
  ///
  /// In en, this message translates to:
  /// **'Local Wi-Fi'**
  String get pastilleLocalWifi;

  /// No description provided for @pastilleNoTransfer.
  ///
  /// In en, this message translates to:
  /// **'No transfer in progress'**
  String get pastilleNoTransfer;

  /// No description provided for @pastilleConnectedDevice.
  ///
  /// In en, this message translates to:
  /// **'Connected device'**
  String get pastilleConnectedDevice;

  /// No description provided for @pastilleConnected.
  ///
  /// In en, this message translates to:
  /// **'connected'**
  String get pastilleConnected;

  /// No description provided for @pastilleNoDevice.
  ///
  /// In en, this message translates to:
  /// **'no device chosen'**
  String get pastilleNoDevice;

  /// No description provided for @pastilleFilesToSend.
  ///
  /// In en, this message translates to:
  /// **'Files to send'**
  String get pastilleFilesToSend;

  /// No description provided for @pastilleCreator.
  ///
  /// In en, this message translates to:
  /// **'Creator'**
  String get pastilleCreator;

  /// No description provided for @pastilleFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get pastilleFolder;

  /// No description provided for @pastilleFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get pastilleFile;

  /// No description provided for @pastilleAddFiles.
  ///
  /// In en, this message translates to:
  /// **'Add files'**
  String get pastilleAddFiles;

  /// No description provided for @pastilleAddFolder.
  ///
  /// In en, this message translates to:
  /// **'Add a folder'**
  String get pastilleAddFolder;

  /// No description provided for @pastilleSelection.
  ///
  /// In en, this message translates to:
  /// **'Selection'**
  String get pastilleSelection;

  /// No description provided for @pastilleZip.
  ///
  /// In en, this message translates to:
  /// **'Compress to ZIP'**
  String get pastilleZip;

  /// No description provided for @pastilleMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get pastilleMoreOptions;

  /// No description provided for @porcelaineSpace.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get porcelaineSpace;

  /// No description provided for @porcelaineSettingsTab.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get porcelaineSettingsTab;

  /// No description provided for @porcelaineEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get porcelaineEdit;

  /// No description provided for @porcelaineDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get porcelaineDone;

  /// No description provided for @porcelaineReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get porcelaineReset;

  /// No description provided for @porcelaineAddWidget.
  ///
  /// In en, this message translates to:
  /// **'Add a widget'**
  String get porcelaineAddWidget;

  /// No description provided for @porcelaineGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Hello.'**
  String get porcelaineGoodMorning;

  /// No description provided for @porcelaineGoodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening.'**
  String get porcelaineGoodEvening;

  /// No description provided for @porcelaineIdle.
  ///
  /// In en, this message translates to:
  /// **'nothing downloading'**
  String get porcelaineIdle;

  /// No description provided for @porcelaineActiveNow.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 download running} other{{count} downloads running}}, {speed}'**
  String porcelaineActiveNow(int count, String speed);

  /// No description provided for @porcelaineEditHint.
  ///
  /// In en, this message translates to:
  /// **'Drag a card to move it · pull the corner to resize it'**
  String get porcelaineEditHint;

  /// No description provided for @porcelaineQuickLink.
  ///
  /// In en, this message translates to:
  /// **'Quick link'**
  String get porcelaineQuickLink;

  /// No description provided for @porcelaineSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get porcelaineSpeed;

  /// No description provided for @porcelaineStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get porcelaineStorage;

  /// No description provided for @porcelaineRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get porcelaineRecent;

  /// No description provided for @porcelaineDescActive.
  ///
  /// In en, this message translates to:
  /// **'Progress of what is downloading.'**
  String get porcelaineDescActive;

  /// No description provided for @porcelaineDescPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste and start in one click.'**
  String get porcelaineDescPaste;

  /// No description provided for @porcelaineDescSpeed.
  ///
  /// In en, this message translates to:
  /// **'Live speed and its history.'**
  String get porcelaineDescSpeed;

  /// No description provided for @porcelaineDescStorage.
  ///
  /// In en, this message translates to:
  /// **'Free space and what fills it.'**
  String get porcelaineDescStorage;

  /// No description provided for @porcelaineDescRecent.
  ///
  /// In en, this message translates to:
  /// **'Your latest downloads.'**
  String get porcelaineDescRecent;

  /// No description provided for @porcelaineDescQueue.
  ///
  /// In en, this message translates to:
  /// **'What starts next.'**
  String get porcelaineDescQueue;

  /// No description provided for @porcelaineSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get porcelaineSizeSmall;

  /// No description provided for @porcelaineSizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get porcelaineSizeMedium;

  /// No description provided for @porcelaineSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get porcelaineSizeLarge;

  /// No description provided for @porcelaineSizeSmallShort.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get porcelaineSizeSmallShort;

  /// No description provided for @porcelaineSizeMediumShort.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get porcelaineSizeMediumShort;

  /// No description provided for @porcelaineSizeLargeShort.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get porcelaineSizeLargeShort;

  /// No description provided for @porcelaineSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Size {size}'**
  String porcelaineSizeLabel(String size);

  /// No description provided for @porcelaineMoveBack.
  ///
  /// In en, this message translates to:
  /// **'Move back'**
  String get porcelaineMoveBack;

  /// No description provided for @porcelaineMoveForward.
  ///
  /// In en, this message translates to:
  /// **'Move forward'**
  String get porcelaineMoveForward;

  /// No description provided for @porcelaineRemoveWidget.
  ///
  /// In en, this message translates to:
  /// **'Remove the {name} widget'**
  String porcelaineRemoveWidget(String name);

  /// No description provided for @porcelaineWidgetOptions.
  ///
  /// In en, this message translates to:
  /// **'{name} widget options'**
  String porcelaineWidgetOptions(String name);

  /// No description provided for @porcelaineResizeHint.
  ///
  /// In en, this message translates to:
  /// **'Pull to resize'**
  String get porcelaineResizeHint;

  /// No description provided for @porcelaineRemoved.
  ///
  /// In en, this message translates to:
  /// **'“{name}” removed'**
  String porcelaineRemoved(String name);

  /// No description provided for @porcelaineCatalogHint.
  ///
  /// In en, this message translates to:
  /// **'It lands at the end of your space, at its suggested size.'**
  String get porcelaineCatalogHint;

  /// No description provided for @porcelaineAlreadyThere.
  ///
  /// In en, this message translates to:
  /// **'Already in your space'**
  String get porcelaineAlreadyThere;

  /// No description provided for @porcelaineAddAt.
  ///
  /// In en, this message translates to:
  /// **'Add · {size}'**
  String porcelaineAddAt(String size);

  /// No description provided for @porcelaineEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your space is empty'**
  String get porcelaineEmptyTitle;

  /// No description provided for @porcelaineEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add the widgets you need: progress, quick link, speed, storage…'**
  String get porcelaineEmptyBody;

  /// No description provided for @porcelainePaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get porcelainePaste;

  /// No description provided for @porcelainePasteAndDownload.
  ///
  /// In en, this message translates to:
  /// **'Paste and download'**
  String get porcelainePasteAndDownload;

  /// No description provided for @porcelainePasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a link…'**
  String get porcelainePasteHint;

  /// No description provided for @porcelaineAdded.
  ///
  /// In en, this message translates to:
  /// **'Added ✓'**
  String get porcelaineAdded;

  /// No description provided for @porcelaineAddedShort.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get porcelaineAddedShort;

  /// No description provided for @porcelaineClipboard.
  ///
  /// In en, this message translates to:
  /// **'Clipboard: {url}'**
  String porcelaineClipboard(String url);

  /// No description provided for @porcelaineClipboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Link in the clipboard'**
  String get porcelaineClipboardTitle;

  /// No description provided for @porcelaineClipboardNone.
  ///
  /// In en, this message translates to:
  /// **'No link in the clipboard'**
  String get porcelaineClipboardNone;

  /// No description provided for @porcelaineFormatAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get porcelaineFormatAuto;

  /// No description provided for @porcelaineFormatAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio only'**
  String get porcelaineFormatAudio;

  /// No description provided for @porcelaineMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options…'**
  String get porcelaineMoreOptions;

  /// No description provided for @porcelaineSpeedNow.
  ///
  /// In en, this message translates to:
  /// **'{unit} right now'**
  String porcelaineSpeedNow(String unit);

  /// No description provided for @porcelainePeak.
  ///
  /// In en, this message translates to:
  /// **'Peak'**
  String get porcelainePeak;

  /// No description provided for @porcelaineAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get porcelaineAverage;

  /// No description provided for @porcelaineFreeUnit.
  ///
  /// In en, this message translates to:
  /// **'{unit} free'**
  String porcelaineFreeUnit(String unit);

  /// No description provided for @porcelaineHeaviest.
  ///
  /// In en, this message translates to:
  /// **'Largest'**
  String get porcelaineHeaviest;

  /// No description provided for @porcelaineFreeUp.
  ///
  /// In en, this message translates to:
  /// **'Free up space'**
  String get porcelaineFreeUp;

  /// No description provided for @porcelaineWholeLibrary.
  ///
  /// In en, this message translates to:
  /// **'Whole library'**
  String get porcelaineWholeLibrary;

  /// No description provided for @porcelaineWaiting.
  ///
  /// In en, this message translates to:
  /// **'waiting'**
  String get porcelaineWaiting;

  /// No description provided for @porcelaineStatsDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get porcelaineStatsDownloads;

  /// No description provided for @porcelaineStatsVolume.
  ///
  /// In en, this message translates to:
  /// **'Downloaded volume'**
  String get porcelaineStatsVolume;

  /// No description provided for @porcelaineStatsDownloadsUnit.
  ///
  /// In en, this message translates to:
  /// **'downloads'**
  String get porcelaineStatsDownloadsUnit;

  /// No description provided for @porcelaineStatsChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloads · {period}'**
  String porcelaineStatsChartTitle(String period);

  /// No description provided for @porcelaineLast30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get porcelaineLast30Days;

  /// No description provided for @porcelaineDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{days} d'**
  String porcelaineDaysShort(int days);

  /// No description provided for @porcelaineDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days} d ago'**
  String porcelaineDaysAgo(int days);

  /// No description provided for @porcelaineTodayAxis.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get porcelaineTodayAxis;

  /// No description provided for @porcelaineBySource.
  ///
  /// In en, this message translates to:
  /// **'By source'**
  String get porcelaineBySource;

  /// No description provided for @porcelaineByFormat.
  ///
  /// In en, this message translates to:
  /// **'By format'**
  String get porcelaineByFormat;

  /// No description provided for @porcelaineTopCreators.
  ///
  /// In en, this message translates to:
  /// **'Top creators'**
  String get porcelaineTopCreators;

  /// No description provided for @porcelaineSettingsGeneralDesc.
  ///
  /// In en, this message translates to:
  /// **'How TapLoad behaves day to day.'**
  String get porcelaineSettingsGeneralDesc;

  /// No description provided for @porcelaineAutoStart.
  ///
  /// In en, this message translates to:
  /// **'Start automatically'**
  String get porcelaineAutoStart;

  /// No description provided for @porcelaineChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get porcelaineChange;

  /// No description provided for @porcelaineParallelDownloads.
  ///
  /// In en, this message translates to:
  /// **'Simultaneous downloads'**
  String get porcelaineParallelDownloads;

  /// No description provided for @porcelaineOneLess.
  ///
  /// In en, this message translates to:
  /// **'One less'**
  String get porcelaineOneLess;

  /// No description provided for @porcelaineOneMore.
  ///
  /// In en, this message translates to:
  /// **'One more'**
  String get porcelaineOneMore;

  /// No description provided for @porcelaineReduceEffects.
  ///
  /// In en, this message translates to:
  /// **'Reduce effects'**
  String get porcelaineReduceEffects;

  /// No description provided for @porcelaineReduceEffectsHint.
  ///
  /// In en, this message translates to:
  /// **'Fewer animations, handy on a modest PC.'**
  String get porcelaineReduceEffectsHint;

  /// No description provided for @porcelaineDesignActive.
  ///
  /// In en, this message translates to:
  /// **'{name} active'**
  String porcelaineDesignActive(String name);

  /// No description provided for @porcelaineToolReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get porcelaineToolReady;

  /// No description provided for @porcelaineToolChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get porcelaineToolChecking;

  /// No description provided for @porcelaineToolUnchecked.
  ///
  /// In en, this message translates to:
  /// **'Not checked'**
  String get porcelaineToolUnchecked;

  /// No description provided for @porcelaineTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'To your phone'**
  String get porcelaineTransferTitle;

  /// No description provided for @porcelaineTransferSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Over local Wi-Fi, no cable, no cloud.'**
  String get porcelaineTransferSubtitle;

  /// No description provided for @porcelaineSimpleView.
  ///
  /// In en, this message translates to:
  /// **'Simple view'**
  String get porcelaineSimpleView;

  /// No description provided for @porcelaineConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get porcelaineConnection;

  /// No description provided for @porcelaineScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Open TapLoad on your phone and scan'**
  String get porcelaineScanTitle;

  /// No description provided for @porcelaineScanHint.
  ///
  /// In en, this message translates to:
  /// **'Or type the PIN and the address by hand.'**
  String get porcelaineScanHint;

  /// No description provided for @porcelaineQrCode.
  ///
  /// In en, this message translates to:
  /// **'QR code'**
  String get porcelaineQrCode;

  /// No description provided for @porcelainePinCode.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get porcelainePinCode;

  /// No description provided for @porcelaineAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get porcelaineAddress;

  /// No description provided for @porcelaineConnectedDevice.
  ///
  /// In en, this message translates to:
  /// **'Connected device'**
  String get porcelaineConnectedDevice;

  /// No description provided for @porcelaineConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get porcelaineConnected;

  /// No description provided for @porcelaineTransferInProgress.
  ///
  /// In en, this message translates to:
  /// **'Transfer in progress'**
  String get porcelaineTransferInProgress;

  /// No description provided for @porcelaineToDevice.
  ///
  /// In en, this message translates to:
  /// **'to {name}'**
  String porcelaineToDevice(String name);

  /// No description provided for @porcelaineFilesToSend.
  ///
  /// In en, this message translates to:
  /// **'Files to send'**
  String get porcelaineFilesToSend;

  /// No description provided for @porcelaineVideoCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 video} other{{count} videos}}'**
  String porcelaineVideoCount(int count);

  /// No description provided for @porcelaineCompressZip.
  ///
  /// In en, this message translates to:
  /// **'Compress as ZIP'**
  String get porcelaineCompressZip;

  /// No description provided for @porcelaineSelectedTotal.
  ///
  /// In en, this message translates to:
  /// **'Selected total'**
  String get porcelaineSelectedTotal;

  /// No description provided for @porcelaineNearbyDevices.
  ///
  /// In en, this message translates to:
  /// **'Nearby devices'**
  String get porcelaineNearbyDevices;

  /// No description provided for @porcelaineRecipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get porcelaineRecipient;

  /// No description provided for @porcelaineSearchDevices.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get porcelaineSearchDevices;

  /// No description provided for @porcelaineAllTransferTools.
  ///
  /// In en, this message translates to:
  /// **'All tools'**
  String get porcelaineAllTransferTools;

  /// No description provided for @porcelaineLocalArchive.
  ///
  /// In en, this message translates to:
  /// **'Local archive'**
  String get porcelaineLocalArchive;

  /// No description provided for @porcelaineArchiveVideos.
  ///
  /// In en, this message translates to:
  /// **'videos'**
  String get porcelaineArchiveVideos;

  /// No description provided for @porcelaineArchiveCollections.
  ///
  /// In en, this message translates to:
  /// **'collections'**
  String get porcelaineArchiveCollections;

  /// No description provided for @porcelaineArchiveFavorites.
  ///
  /// In en, this message translates to:
  /// **'favorites'**
  String get porcelaineArchiveFavorites;

  /// No description provided for @porcelaineArchiveVideosTab.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get porcelaineArchiveVideosTab;

  /// No description provided for @porcelaineArchiveCollectionsTab.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get porcelaineArchiveCollectionsTab;

  /// No description provided for @porcelaineArchiveFavoritesTab.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get porcelaineArchiveFavoritesTab;

  /// No description provided for @porcelaineArchiveKeptHint.
  ///
  /// In en, this message translates to:
  /// **'Videos shared with a collection you keep are kept.'**
  String get porcelaineArchiveKeptHint;

  /// No description provided for @porcelaineSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get porcelaineSync;

  /// No description provided for @porcelaineDownloadSelection.
  ///
  /// In en, this message translates to:
  /// **'Download ({count})'**
  String porcelaineDownloadSelection(int count);

  /// No description provided for @porcelaineDownloadSelectionNone.
  ///
  /// In en, this message translates to:
  /// **'Download selection'**
  String get porcelaineDownloadSelectionNone;

  /// No description provided for @porcelaineSelectFirst.
  ///
  /// In en, this message translates to:
  /// **'Tick videos in the list first.'**
  String get porcelaineSelectFirst;

  /// No description provided for @signalStatsVolume.
  ///
  /// In en, this message translates to:
  /// **'Downloaded volume'**
  String get signalStatsVolume;

  /// No description provided for @signalStatsLastDays.
  ///
  /// In en, this message translates to:
  /// **'Last {count} days'**
  String signalStatsLastDays(int count);

  /// No description provided for @signalStatsPeriodDays.
  ///
  /// In en, this message translates to:
  /// **'{count} d'**
  String signalStatsPeriodDays(int count);

  /// No description provided for @signalStatsDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} d ago'**
  String signalStatsDaysAgo(int count);

  /// No description provided for @signalStatsTodayAxis.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get signalStatsTodayAxis;

  /// No description provided for @signalStatsByFormat.
  ///
  /// In en, this message translates to:
  /// **'By format'**
  String get signalStatsByFormat;

  /// No description provided for @signalStatsInVideo.
  ///
  /// In en, this message translates to:
  /// **'video'**
  String get signalStatsInVideo;

  /// No description provided for @signalStatsTopCreators.
  ///
  /// In en, this message translates to:
  /// **'Top creators'**
  String get signalStatsTopCreators;

  /// No description provided for @signalStatsNoCreators.
  ///
  /// In en, this message translates to:
  /// **'No creators yet.'**
  String get signalStatsNoCreators;

  /// No description provided for @signalSettingsGeneralHint.
  ///
  /// In en, this message translates to:
  /// **'What TapLoad does by default.'**
  String get signalSettingsGeneralHint;

  /// No description provided for @signalSettingsChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get signalSettingsChange;

  /// No description provided for @signalSettingsDesignTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance · design'**
  String get signalSettingsDesignTitle;

  /// No description provided for @signalSettingsCurrentDesign.
  ///
  /// In en, this message translates to:
  /// **'Current: {name}'**
  String signalSettingsCurrentDesign(String name);

  /// No description provided for @signalSettingsToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'System · tools'**
  String get signalSettingsToolsTitle;

  /// No description provided for @signalSettingsLess.
  ///
  /// In en, this message translates to:
  /// **'One fewer'**
  String get signalSettingsLess;

  /// No description provided for @signalSettingsMore.
  ///
  /// In en, this message translates to:
  /// **'One more'**
  String get signalSettingsMore;

  /// No description provided for @signalArchiveLocal.
  ///
  /// In en, this message translates to:
  /// **'Local archive'**
  String get signalArchiveLocal;

  /// No description provided for @signalArchiveDownloaded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing downloaded yet} one{{count} video already downloaded} other{{count} videos already downloaded}}'**
  String signalArchiveDownloaded(int count);

  /// No description provided for @signalArchiveVideosTab.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get signalArchiveVideosTab;

  /// No description provided for @signalArchiveCollectionsTab.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get signalArchiveCollectionsTab;

  /// No description provided for @signalArchiveSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get signalArchiveSync;

  /// No description provided for @signalArchiveDownloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download all'**
  String get signalArchiveDownloadAll;

  /// No description provided for @signalArchiveConfirmAll.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Download {count} video?} other{Download {count} videos?}}'**
  String signalArchiveConfirmAll(int count);

  /// No description provided for @signalArchiveConfirmAllBody.
  ///
  /// In en, this message translates to:
  /// **'Those not downloaded yet join the queue.'**
  String get signalArchiveConfirmAllBody;

  /// No description provided for @signalArchiveAllDone.
  ///
  /// In en, this message translates to:
  /// **'All downloaded'**
  String get signalArchiveAllDone;

  /// No description provided for @signalArchiveNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded'**
  String get signalArchiveNotDownloaded;

  /// No description provided for @signalArchiveSharedKept.
  ///
  /// In en, this message translates to:
  /// **'Videos shared with a kept collection stay.'**
  String get signalArchiveSharedKept;

  /// No description provided for @signalArchiveCardView.
  ///
  /// In en, this message translates to:
  /// **'Back to cards'**
  String get signalArchiveCardView;

  /// No description provided for @signalArchiveDownloadSelection.
  ///
  /// In en, this message translates to:
  /// **'Download selection'**
  String get signalArchiveDownloadSelection;

  /// No description provided for @signalTransferWifi.
  ///
  /// In en, this message translates to:
  /// **'On the local Wi-Fi'**
  String get signalTransferWifi;

  /// No description provided for @signalTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Send to your phone'**
  String get signalTransferTitle;

  /// No description provided for @signalTransferScanHint.
  ///
  /// In en, this message translates to:
  /// **'Open TapLoad on your phone and scan.'**
  String get signalTransferScanHint;

  /// No description provided for @signalTransferCode.
  ///
  /// In en, this message translates to:
  /// **'Or type the code'**
  String get signalTransferCode;

  /// No description provided for @signalTransferTarget.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get signalTransferTarget;

  /// No description provided for @signalTransferReachable.
  ///
  /// In en, this message translates to:
  /// **'Reachable'**
  String get signalTransferReachable;

  /// No description provided for @signalTransferFiles.
  ///
  /// In en, this message translates to:
  /// **'Files to send'**
  String get signalTransferFiles;

  /// No description provided for @signalTransferTotal.
  ///
  /// In en, this message translates to:
  /// **'Selected total'**
  String get signalTransferTotal;

  /// No description provided for @signalTransferInProgress.
  ///
  /// In en, this message translates to:
  /// **'Transfer in progress'**
  String get signalTransferInProgress;

  /// No description provided for @signalTransferTo.
  ///
  /// In en, this message translates to:
  /// **'to {name}'**
  String signalTransferTo(String name);

  /// No description provided for @signalTransferPickDevice.
  ///
  /// In en, this message translates to:
  /// **'Pick the device in the Devices list.'**
  String get signalTransferPickDevice;

  /// No description provided for @porcelaineSelectedCollections.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing selected} =1{1 selected} other{{count} selected}}'**
  String porcelaineSelectedCollections(int count);

  /// No description provided for @porcelaineNotDownloadedYet.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded yet'**
  String get porcelaineNotDownloadedYet;

  /// No description provided for @terminalEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'nothing downloaded yet'**
  String get terminalEmptyTitle;

  /// No description provided for @terminalEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Paste a link in the command bar above, or start a new download.'**
  String get terminalEmptyBody;

  /// No description provided for @terminalNoMatch.
  ///
  /// In en, this message translates to:
  /// **'grep: \"{query}\": no matching line'**
  String terminalNoMatch(String query);

  /// No description provided for @terminalNoMatchFilters.
  ///
  /// In en, this message translates to:
  /// **'no line matches the filters'**
  String get terminalNoMatchFilters;

  /// No description provided for @terminalLoading.
  ///
  /// In en, this message translates to:
  /// **'reading the library…'**
  String get terminalLoading;

  /// No description provided for @terminalLoadError.
  ///
  /// In en, this message translates to:
  /// **'could not read the library'**
  String get terminalLoadError;

  /// No description provided for @terminalFailedSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} failed download} other{{count} failed downloads}}'**
  String terminalFailedSummary(int count);

  /// No description provided for @terminalFinished.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get terminalFinished;

  /// No description provided for @terminalFinishedIn.
  ///
  /// In en, this message translates to:
  /// **'{size} in {duration}'**
  String terminalFinishedIn(String size, String duration);

  /// No description provided for @terminalStatsEmpty.
  ///
  /// In en, this message translates to:
  /// **'no statistics yet'**
  String get terminalStatsEmpty;

  /// No description provided for @terminalStatsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Numbers show up after your first finished download.'**
  String get terminalStatsEmptyBody;

  /// No description provided for @terminalNoPeers.
  ///
  /// In en, this message translates to:
  /// **'no device found on this network'**
  String get terminalNoPeers;

  /// No description provided for @terminalArchiveEmpty.
  ///
  /// In en, this message translates to:
  /// **'no archive imported'**
  String get terminalArchiveEmpty;

  /// No description provided for @terminalArchiveEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Import your TikTok data export to browse your favorites, likes and collections.'**
  String get terminalArchiveEmptyBody;

  /// No description provided for @pastilleEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here, yet.'**
  String get pastilleEmptyTitle;

  /// No description provided for @pastilleEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Paste a YouTube, TikTok, Instagram or X link: every download fills this grid, dot by dot.'**
  String get pastilleEmptyBody;

  /// No description provided for @pastilleNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results for “{query}”'**
  String pastilleNoResultsTitle(String query);

  /// No description provided for @pastilleNoResultsFilters.
  ///
  /// In en, this message translates to:
  /// **'No download matches these filters'**
  String get pastilleNoResultsFilters;

  /// No description provided for @pastilleNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Check the spelling or widen the filters.'**
  String get pastilleNoResultsBody;

  /// No description provided for @pastilleLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'The library could not load.'**
  String get pastilleLoadErrorTitle;

  /// No description provided for @pastilleLoadErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Your files are still on disk. Try again in a moment.'**
  String get pastilleLoadErrorBody;

  /// No description provided for @pastilleRetryFailed.
  ///
  /// In en, this message translates to:
  /// **'Retry failed ({count})'**
  String pastilleRetryFailed(int count);

  /// No description provided for @pastilleLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the library…'**
  String get pastilleLoading;

  /// No description provided for @pastilleFinished.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get pastilleFinished;

  /// No description provided for @pastilleFailedIdle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{One download failed} other{{count} downloads failed}}'**
  String pastilleFailedIdle(int count);

  /// No description provided for @pastilleStatsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No dots yet.'**
  String get pastilleStatsEmptyTitle;

  /// No description provided for @pastilleStatsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Every finished download adds a bar here, day after day.'**
  String get pastilleStatsEmptyBody;

  /// No description provided for @studioEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your library is empty.'**
  String get studioEmptyTitle;

  /// No description provided for @studioEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Copy a video link, then paste it here. Ctrl+N also starts a new download.'**
  String get studioEmptyBody;

  /// No description provided for @studioNoResultsFor.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”.'**
  String studioNoResultsFor(String query);

  /// No description provided for @studioNoResultsHint.
  ///
  /// In en, this message translates to:
  /// **'Check the spelling or remove a filter.'**
  String get studioNoResultsHint;

  /// No description provided for @studioLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'The library couldn’t be loaded.'**
  String get studioLoadErrorTitle;

  /// No description provided for @studioLoadErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Your files are untouched. Try again in a moment.'**
  String get studioLoadErrorBody;

  /// No description provided for @studioFailedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 download failed} other{{count} downloads failed}}'**
  String studioFailedCount(int count);

  /// No description provided for @studioRetryFailed.
  ///
  /// In en, this message translates to:
  /// **'Retry failed ({count})'**
  String studioRetryFailed(int count);

  /// No description provided for @studioNoDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'No device nearby'**
  String get studioNoDevicesTitle;

  /// No description provided for @studioNoStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'No stats yet'**
  String get studioNoStatsTitle;

  /// No description provided for @studioNoStatsBody.
  ///
  /// In en, this message translates to:
  /// **'They’ll show up here after your first download.'**
  String get studioNoStatsBody;

  /// No description provided for @nocturneEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your library is waiting'**
  String get nocturneEmptyTitle;

  /// No description provided for @nocturneEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Paste a YouTube, TikTok, Instagram or X link: TapLoad downloads it and keeps it here.'**
  String get nocturneEmptyBody;

  /// No description provided for @nocturneNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get nocturneNoResultsTitle;

  /// No description provided for @nocturneNoResultsQuery.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}” with these filters.'**
  String nocturneNoResultsQuery(String query);

  /// No description provided for @nocturneNoResultsFilters.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches the active filters.'**
  String get nocturneNoResultsFilters;

  /// No description provided for @nocturneClearSearchFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear search and filters'**
  String get nocturneClearSearchFilters;

  /// No description provided for @nocturneLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'The library could not be loaded'**
  String get nocturneLoadErrorTitle;

  /// No description provided for @nocturneLoadErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Your files are safe. Try again in a moment.'**
  String get nocturneLoadErrorBody;

  /// No description provided for @nocturneFailedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 download failed} other{{count} downloads failed}}'**
  String nocturneFailedCount(int count);

  /// No description provided for @nocturneStatsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No statistics yet'**
  String get nocturneStatsEmptyTitle;

  /// No description provided for @nocturneStatsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your numbers will show up here after your first download.'**
  String get nocturneStatsEmptyBody;

  /// No description provided for @nocturneArchiveEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No archive imported yet'**
  String get nocturneArchiveEmptyTitle;

  /// No description provided for @nocturneArchiveEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Import the JSON export of your TikTok favorites or sync your collections through the extension. Nothing downloads without you.'**
  String get nocturneArchiveEmptyBody;

  /// No description provided for @nocturneArchiveImportJson.
  ///
  /// In en, this message translates to:
  /// **'Choose a JSON file'**
  String get nocturneArchiveImportJson;

  /// No description provided for @nocturneArchiveSyncHint.
  ///
  /// In en, this message translates to:
  /// **'To sync, open TikTok in a browser with the extension installed, then come back here.'**
  String get nocturneArchiveSyncHint;

  /// No description provided for @porcelaineEmptyLibTitle.
  ///
  /// In en, this message translates to:
  /// **'Your space is waiting for its first link.'**
  String get porcelaineEmptyLibTitle;

  /// No description provided for @porcelaineEmptyLibBody.
  ///
  /// In en, this message translates to:
  /// **'Paste a video, music or image link: your widgets fill up as downloads finish.'**
  String get porcelaineEmptyLibBody;

  /// No description provided for @porcelaineNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches.'**
  String get porcelaineNoResultsTitle;

  /// No description provided for @porcelaineNoResultsQuery.
  ///
  /// In en, this message translates to:
  /// **'No download for “{query}”.'**
  String porcelaineNoResultsQuery(String query);

  /// No description provided for @porcelaineNoResultsFilters.
  ///
  /// In en, this message translates to:
  /// **'No download matches these filters.'**
  String get porcelaineNoResultsFilters;

  /// No description provided for @porcelaineLoadingLibrary.
  ///
  /// In en, this message translates to:
  /// **'Loading your library…'**
  String get porcelaineLoadingLibrary;

  /// No description provided for @porcelaineLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'The library could not open.'**
  String get porcelaineLoadErrorTitle;

  /// No description provided for @porcelaineLoadErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Your files are safe on disk. Try again in a moment.'**
  String get porcelaineLoadErrorBody;

  /// No description provided for @porcelaineFailedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 download failed} other{{count} downloads failed}}'**
  String porcelaineFailedCount(int count);

  /// No description provided for @porcelaineRetryFailedCount.
  ///
  /// In en, this message translates to:
  /// **'Retry failed ({count})'**
  String porcelaineRetryFailedCount(int count);

  /// No description provided for @porcelaineNothingActiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing running'**
  String get porcelaineNothingActiveTitle;

  /// No description provided for @porcelaineUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable right now'**
  String get porcelaineUnavailable;

  /// No description provided for @signalEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your first download starts here.'**
  String get signalEmptyTitle;

  /// No description provided for @signalEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Copy a YouTube, TikTok, Instagram or X link and paste it above: the video lands here, ready to watch.'**
  String get signalEmptyBody;

  /// No description provided for @signalEmptyAction.
  ///
  /// In en, this message translates to:
  /// **'Paste a link'**
  String get signalEmptyAction;

  /// No description provided for @signalLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'The library could not load.'**
  String get signalLoadErrorTitle;

  /// No description provided for @signalLoadErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Your files are still on disk. Try again to read the list.'**
  String get signalLoadErrorBody;

  /// No description provided for @signalNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get signalNoResultsTitle;

  /// No description provided for @signalNoResultsQuery.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”.'**
  String signalNoResultsQuery(String query);

  /// No description provided for @signalNoResultsFilters.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches these filters.'**
  String get signalNoResultsFilters;

  /// No description provided for @signalClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear search and filters'**
  String get signalClearFilters;

  /// No description provided for @signalFailedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} download failed} other{{count} downloads failed}}'**
  String signalFailedCount(int count);

  /// No description provided for @signalRetryFailed.
  ///
  /// In en, this message translates to:
  /// **'Retry failed ({count})'**
  String signalRetryFailed(int count);

  /// No description provided for @signalStatsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No stats yet.'**
  String get signalStatsEmptyTitle;

  /// No description provided for @signalStatsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your volumes, sources and creators will show here after your first download.'**
  String get signalStatsEmptyBody;

  /// No description provided for @signalTransferNoDevicesHint.
  ///
  /// In en, this message translates to:
  /// **'Open TapLoad on the phone, on the same Wi-Fi, or look for it on the network.'**
  String get signalTransferNoDevicesHint;

  /// No description provided for @signalArchiveEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No archive imported yet.'**
  String get signalArchiveEmptyTitle;

  /// No description provided for @signalArchiveEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Import the JSON export of your TikTok favorites: your collections and liked videos show up here, ready to download.'**
  String get signalArchiveEmptyBody;

  /// No description provided for @signalArchiveImport.
  ///
  /// In en, this message translates to:
  /// **'Choose a JSON file'**
  String get signalArchiveImport;

  /// No description provided for @signalArchiveSyncHint.
  ///
  /// In en, this message translates to:
  /// **'Sync goes through the extension, in a browser open on TikTok.'**
  String get signalArchiveSyncHint;

  /// No description provided for @archiveDeskIntro.
  ///
  /// In en, this message translates to:
  /// **'Import your TikTok favorites list, find a video by collection or search, then download it when you need it. This page never downloads anything on its own.'**
  String get archiveDeskIntro;

  /// No description provided for @archiveDeskImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import a TikTok export'**
  String get archiveDeskImportTitle;

  /// No description provided for @archiveDeskImportBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the JSON file exported from TikTok to load your favorites and likes.'**
  String get archiveDeskImportBody;

  /// No description provided for @archiveDeskPickJson.
  ///
  /// In en, this message translates to:
  /// **'Choose a JSON file'**
  String get archiveDeskPickJson;

  /// No description provided for @archiveDeskSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync collections'**
  String get archiveDeskSyncTitle;

  /// No description provided for @archiveDeskSyncConnected.
  ///
  /// In en, this message translates to:
  /// **'The extension fetches the videos of your collections from an open TikTok page.'**
  String get archiveDeskSyncConnected;

  /// No description provided for @archiveDeskSyncDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Open TikTok in a browser where the TapLoad extension is installed, then come back here.'**
  String get archiveDeskSyncDisconnected;

  /// No description provided for @archiveDeskSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get archiveDeskSyncing;

  /// No description provided for @archiveDeskSyncAction.
  ///
  /// In en, this message translates to:
  /// **'Sync my collections'**
  String get archiveDeskSyncAction;

  /// No description provided for @archiveDeskSyncManual.
  ///
  /// In en, this message translates to:
  /// **'Sync is manual. To refresh your collections, keep TikTok open in the browser and run it again here.'**
  String get archiveDeskSyncManual;

  /// No description provided for @terminalLogInit.
  ///
  /// In en, this message translates to:
  /// **'Initialized download {id}'**
  String terminalLogInit(String id);

  /// No description provided for @terminalLogStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started…'**
  String get terminalLogStarted;

  /// No description provided for @terminalLogDone.
  ///
  /// In en, this message translates to:
  /// **'Download completed.'**
  String get terminalLogDone;

  /// No description provided for @terminalLogCanceled.
  ///
  /// In en, this message translates to:
  /// **'Download canceled.'**
  String get terminalLogCanceled;

  /// No description provided for @terminalClearFilters.
  ///
  /// In en, this message translates to:
  /// **'clear'**
  String get terminalClearFilters;

  /// No description provided for @terminalFeedNavigate.
  ///
  /// In en, this message translates to:
  /// **'next video'**
  String get terminalFeedNavigate;

  /// No description provided for @terminalArchiveIndexing.
  ///
  /// In en, this message translates to:
  /// **'reading and indexing the TikTok catalog…'**
  String get terminalArchiveIndexing;

  /// No description provided for @terminalArchiveIndexingNote.
  ///
  /// In en, this message translates to:
  /// **'runs in the background, the app stays usable'**
  String get terminalArchiveIndexingNote;

  /// No description provided for @terminalExtensionOnline.
  ///
  /// In en, this message translates to:
  /// **'extension connected'**
  String get terminalExtensionOnline;

  /// No description provided for @terminalExtensionOffline.
  ///
  /// In en, this message translates to:
  /// **'extension not connected'**
  String get terminalExtensionOffline;

  /// No description provided for @nocturneBadgeFavorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get nocturneBadgeFavorite;

  /// No description provided for @nocturneBadgeLike.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get nocturneBadgeLike;

  /// No description provided for @nocturneOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get nocturneOpenInBrowser;

  /// No description provided for @nocturneLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get nocturneLinkCopied;

  /// No description provided for @nocturneDemoClip.
  ///
  /// In en, this message translates to:
  /// **'{film} · clip {number}'**
  String nocturneDemoClip(String film, int number);

  /// No description provided for @nocturneAllCollections.
  ///
  /// In en, this message translates to:
  /// **'All collections'**
  String get nocturneAllCollections;

  /// No description provided for @nocturneDownloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started: {id}'**
  String nocturneDownloadStarted(String id);

  /// No description provided for @nocturneFolderDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading the folder’s {count} videos…'**
  String nocturneFolderDownloading(int count);

  /// No description provided for @nocturneShowCovers.
  ///
  /// In en, this message translates to:
  /// **'Show covers'**
  String get nocturneShowCovers;

  /// No description provided for @nocturneShowFolders.
  ///
  /// In en, this message translates to:
  /// **'Show folders'**
  String get nocturneShowFolders;

  /// No description provided for @nocturneSyncIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Sync incomplete. The last reliable state is kept.'**
  String get nocturneSyncIncomplete;

  /// No description provided for @nocturneSyncIncompleteReason.
  ///
  /// In en, this message translates to:
  /// **'Sync incomplete: {reason}'**
  String nocturneSyncIncompleteReason(String reason);

  /// No description provided for @nocturneSuggestionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 classification suggestion to review} other{{count} classification suggestions to review}}'**
  String nocturneSuggestionsCount(int count);

  /// No description provided for @nocturneSuggestionsReview.
  ///
  /// In en, this message translates to:
  /// **'Review ({count})'**
  String nocturneSuggestionsReview(int count);

  /// No description provided for @nocturneSuggestionsApplying.
  ///
  /// In en, this message translates to:
  /// **'Sorting…'**
  String get nocturneSuggestionsApplying;

  /// No description provided for @nocturneSuggestionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Review the suggestions'**
  String get nocturneSuggestionsTitle;

  /// No description provided for @nocturneSuggestionsHint.
  ///
  /// In en, this message translates to:
  /// **'Tick the videos to file. Nothing changes until you apply.'**
  String get nocturneSuggestionsHint;

  /// No description provided for @nocturneSuggestionVideo.
  ///
  /// In en, this message translates to:
  /// **'Video {id}'**
  String nocturneSuggestionVideo(String id);

  /// No description provided for @nocturneReasonPartial.
  ///
  /// In en, this message translates to:
  /// **'Incomplete sync result'**
  String get nocturneReasonPartial;

  /// No description provided for @nocturneReasonDate.
  ///
  /// In en, this message translates to:
  /// **'Date close to confirmed videos'**
  String get nocturneReasonDate;

  /// No description provided for @nocturneReasonImported.
  ///
  /// In en, this message translates to:
  /// **'Old mapping file'**
  String get nocturneReasonImported;

  /// No description provided for @nocturneReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Old classification to check'**
  String get nocturneReasonOther;

  /// No description provided for @nocturneSuggestionsSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 selected} other{{count} selected}}'**
  String nocturneSuggestionsSelected(int count);

  /// No description provided for @nocturneSuggestionsApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get nocturneSuggestionsApply;

  /// No description provided for @nocturneSuggestionsApplied.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 suggestion added to the collections.} other{{count} suggestions added to the collections.}}'**
  String nocturneSuggestionsApplied(int count);

  /// No description provided for @nocturneSuggestionsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t apply these suggestions: {error}'**
  String nocturneSuggestionsFailed(String error);

  /// No description provided for @nocturneClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get nocturneClose;

  /// No description provided for @nocturneArchiveLoadingHint.
  ///
  /// In en, this message translates to:
  /// **'Reading in the background: the app stays usable.'**
  String get nocturneArchiveLoadingHint;

  /// No description provided for @nocturneLogInit.
  ///
  /// In en, this message translates to:
  /// **'Download prepared: {id}'**
  String nocturneLogInit(String id);

  /// No description provided for @nocturneLogStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started…'**
  String get nocturneLogStarted;

  /// No description provided for @nocturneLogCompleted.
  ///
  /// In en, this message translates to:
  /// **'Download completed.'**
  String get nocturneLogCompleted;

  /// No description provided for @nocturneLogCanceled.
  ///
  /// In en, this message translates to:
  /// **'Download canceled.'**
  String get nocturneLogCanceled;

  /// No description provided for @signalArchiveFavorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get signalArchiveFavorite;

  /// No description provided for @signalArchiveLiked.
  ///
  /// In en, this message translates to:
  /// **'Liked'**
  String get signalArchiveLiked;

  /// No description provided for @signalArchiveOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in the browser'**
  String get signalArchiveOpenInBrowser;

  /// No description provided for @signalArchiveSearchCollection.
  ///
  /// In en, this message translates to:
  /// **'Search collections'**
  String get signalArchiveSearchCollection;

  /// No description provided for @signalArchiveAllCollections.
  ///
  /// In en, this message translates to:
  /// **'All collections'**
  String get signalArchiveAllCollections;

  /// No description provided for @signalArchiveResetMenu.
  ///
  /// In en, this message translates to:
  /// **'Remove the videos from this collection'**
  String get signalArchiveResetMenu;

  /// No description provided for @signalArchiveResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset the collection'**
  String get signalArchiveResetTitle;

  /// No description provided for @signalArchiveResetBody.
  ///
  /// In en, this message translates to:
  /// **'Remove the {count} videos from “{name}”? The videos and their other collections are kept.'**
  String signalArchiveResetBody(int count, String name);

  /// No description provided for @signalArchiveResetAction.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get signalArchiveResetAction;

  /// No description provided for @signalArchiveResetDone.
  ///
  /// In en, this message translates to:
  /// **'Removed the collection from “{name}”. The videos are kept.'**
  String signalArchiveResetDone(String name);

  /// No description provided for @signalArchiveDeleteMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get signalArchiveDeleteMenu;

  /// No description provided for @signalArchiveDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the collection'**
  String get signalArchiveDeleteTitle;

  /// No description provided for @signalArchiveDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Delete the collection “{name}” permanently? Its {count} videos stay on disk but no longer belong to it.'**
  String signalArchiveDeleteBody(int count, String name);

  /// No description provided for @signalArchiveDeleteDone.
  ///
  /// In en, this message translates to:
  /// **'Collection “{name}” deleted.'**
  String signalArchiveDeleteDone(String name);

  /// No description provided for @pastilleArcFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get pastilleArcFilters;

  /// No description provided for @pastilleArcClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get pastilleArcClear;

  /// No description provided for @pastilleArcType.
  ///
  /// In en, this message translates to:
  /// **'Video type'**
  String get pastilleArcType;

  /// No description provided for @pastilleArcAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get pastilleArcAll;

  /// No description provided for @pastilleArcLikes.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get pastilleArcLikes;

  /// No description provided for @pastilleArcYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get pastilleArcYear;

  /// No description provided for @pastilleArcCollections.
  ///
  /// In en, this message translates to:
  /// **'Collections ({count})'**
  String pastilleArcCollections(int count);

  /// No description provided for @pastilleArcCollectionSearch.
  ///
  /// In en, this message translates to:
  /// **'Search a collection'**
  String get pastilleArcCollectionSearch;

  /// No description provided for @pastilleArcFavoriteTag.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get pastilleArcFavoriteTag;

  /// No description provided for @pastilleArcLikeTag.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get pastilleArcLikeTag;

  /// No description provided for @pastilleArcCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get pastilleArcCopyLink;

  /// No description provided for @pastilleArcLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get pastilleArcLinkCopied;

  /// No description provided for @pastilleArcOpenBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get pastilleArcOpenBrowser;

  /// No description provided for @pastilleArcDemoClip.
  ///
  /// In en, this message translates to:
  /// **'{film} · clip {number}'**
  String pastilleArcDemoClip(String film, int number);

  /// No description provided for @pastilleArcAllCollections.
  ///
  /// In en, this message translates to:
  /// **'All collections'**
  String get pastilleArcAllCollections;

  /// No description provided for @pastilleArcRemoveFromCollection.
  ///
  /// In en, this message translates to:
  /// **'Remove the videos from this collection'**
  String get pastilleArcRemoveFromCollection;

  /// No description provided for @pastilleArcResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset the collection'**
  String get pastilleArcResetTitle;

  /// No description provided for @pastilleArcResetBody.
  ///
  /// In en, this message translates to:
  /// **'Remove the {count} videos from “{name}”? The videos and their other collections are kept.'**
  String pastilleArcResetBody(int count, String name);

  /// No description provided for @pastilleArcResetAction.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get pastilleArcResetAction;

  /// No description provided for @pastilleArcResetDone.
  ///
  /// In en, this message translates to:
  /// **'“{name}” is cleared. The videos are kept.'**
  String pastilleArcResetDone(String name);

  /// No description provided for @pastilleArcDeleteMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get pastilleArcDeleteMenu;

  /// No description provided for @pastilleArcDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the collection'**
  String get pastilleArcDeleteTitle;

  /// No description provided for @pastilleArcDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Delete the collection “{name}” for good? The {count} videos stay on your disk but leave this folder.'**
  String pastilleArcDeleteBody(String name, int count);

  /// No description provided for @pastilleArcDeleteDone.
  ///
  /// In en, this message translates to:
  /// **'Collection “{name}” deleted.'**
  String pastilleArcDeleteDone(String name);

  /// No description provided for @pastilleArcPlayFeed.
  ///
  /// In en, this message translates to:
  /// **'Play the videos full screen, vertically'**
  String get pastilleArcPlayFeed;

  /// No description provided for @pastilleArcDownloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download all ({count})'**
  String pastilleArcDownloadAll(int count);

  /// No description provided for @pastilleArcDownloadingFolder.
  ///
  /// In en, this message translates to:
  /// **'Downloading the {count} videos of this folder…'**
  String pastilleArcDownloadingFolder(int count);

  /// No description provided for @pastilleArcDownloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started: {id}'**
  String pastilleArcDownloadStarted(String id);

  /// No description provided for @pastilleArcEmptyCollection.
  ///
  /// In en, this message translates to:
  /// **'No video in this collection'**
  String get pastilleArcEmptyCollection;

  /// No description provided for @studioArchiveAllCollections.
  ///
  /// In en, this message translates to:
  /// **'All collections'**
  String get studioArchiveAllCollections;

  /// No description provided for @studioArchiveBatchRunning.
  ///
  /// In en, this message translates to:
  /// **'Running ({done}/{total})'**
  String studioArchiveBatchRunning(int done, int total);

  /// No description provided for @studioArchiveDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: download simulated.'**
  String get studioArchiveDemo;

  /// No description provided for @studioArchiveFavorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get studioArchiveFavorite;

  /// No description provided for @studioArchiveLike.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get studioArchiveLike;

  /// No description provided for @studioArchiveCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get studioArchiveCopyLink;

  /// No description provided for @studioArchiveLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get studioArchiveLinkCopied;

  /// No description provided for @studioArchiveOpenBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get studioArchiveOpenBrowser;

  /// No description provided for @studioArchiveShowPosters.
  ///
  /// In en, this message translates to:
  /// **'Show thumbnails'**
  String get studioArchiveShowPosters;

  /// No description provided for @studioArchiveShowFolders.
  ///
  /// In en, this message translates to:
  /// **'Show folders'**
  String get studioArchiveShowFolders;

  /// No description provided for @studioArchiveSyncIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Sync incomplete. The last reliable state is kept.'**
  String get studioArchiveSyncIncomplete;

  /// No description provided for @studioArchiveSyncIncompleteWhy.
  ///
  /// In en, this message translates to:
  /// **'Sync incomplete: {error}'**
  String studioArchiveSyncIncompleteWhy(String error);

  /// No description provided for @studioArchiveDeclared.
  ///
  /// In en, this message translates to:
  /// **'{count} videos synced out of {total} declared'**
  String studioArchiveDeclared(int count, int total);

  /// No description provided for @studioArchiveSuggestions.
  ///
  /// In en, this message translates to:
  /// **'{count} sorting suggestions to review'**
  String studioArchiveSuggestions(int count);

  /// No description provided for @studioArchiveReview.
  ///
  /// In en, this message translates to:
  /// **'Review the {count} suggestions'**
  String studioArchiveReview(int count);

  /// No description provided for @studioArchiveApplying.
  ///
  /// In en, this message translates to:
  /// **'Sorting…'**
  String get studioArchiveApplying;

  /// No description provided for @studioArchiveReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review the suggestions'**
  String get studioArchiveReviewTitle;

  /// No description provided for @studioArchiveReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Tick the videos to sort. Nothing changes until you apply.'**
  String get studioArchiveReviewHint;

  /// No description provided for @studioArchiveReasonPartial.
  ///
  /// In en, this message translates to:
  /// **'Incomplete sync result'**
  String get studioArchiveReasonPartial;

  /// No description provided for @studioArchiveReasonDate.
  ///
  /// In en, this message translates to:
  /// **'Date close to confirmed videos'**
  String get studioArchiveReasonDate;

  /// No description provided for @studioArchiveReasonMapping.
  ///
  /// In en, this message translates to:
  /// **'Old mapping file'**
  String get studioArchiveReasonMapping;

  /// No description provided for @studioArchiveReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Old sorting to check'**
  String get studioArchiveReasonOther;

  /// No description provided for @studioArchiveSuggestionVideo.
  ///
  /// In en, this message translates to:
  /// **'Video {id}'**
  String studioArchiveSuggestionVideo(String id);

  /// No description provided for @studioArchiveApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get studioArchiveApply;

  /// No description provided for @studioArchiveApplied.
  ///
  /// In en, this message translates to:
  /// **'{count} suggestions added to the collections.'**
  String studioArchiveApplied(int count);

  /// No description provided for @studioArchiveApplyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not apply these suggestions: {error}'**
  String studioArchiveApplyFailed(String error);

  /// No description provided for @studioArchiveFolderQueued.
  ///
  /// In en, this message translates to:
  /// **'Downloading the folder’s {count} videos…'**
  String studioArchiveFolderQueued(int count);

  /// No description provided for @studioArchiveEmptyCollection.
  ///
  /// In en, this message translates to:
  /// **'No video in this collection'**
  String get studioArchiveEmptyCollection;

  /// No description provided for @porcelaineArchiveFavorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get porcelaineArchiveFavorite;

  /// No description provided for @porcelaineArchiveLike.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get porcelaineArchiveLike;

  /// No description provided for @porcelaineCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get porcelaineCopyLink;

  /// No description provided for @porcelaineLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get porcelaineLinkCopied;

  /// No description provided for @porcelaineOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get porcelaineOpenInBrowser;

  /// No description provided for @porcelaineDemoExcerpt.
  ///
  /// In en, this message translates to:
  /// **'{film} · excerpt {n}'**
  String porcelaineDemoExcerpt(String film, int n);

  /// No description provided for @porcelaineClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get porcelaineClear;

  /// No description provided for @porcelaineAllCollections.
  ///
  /// In en, this message translates to:
  /// **'All collections'**
  String get porcelaineAllCollections;

  /// No description provided for @porcelaineCollectionEmpty.
  ///
  /// In en, this message translates to:
  /// **'No videos in this collection'**
  String get porcelaineCollectionEmpty;

  /// No description provided for @porcelaineDownloadingFolder.
  ///
  /// In en, this message translates to:
  /// **'Downloading the folder\'s {count} videos…'**
  String porcelaineDownloadingFolder(int count);

  /// No description provided for @porcelaineSuggestionsBanner.
  ///
  /// In en, this message translates to:
  /// **'{count} sorting suggestions to review'**
  String porcelaineSuggestionsBanner(int count);

  /// No description provided for @porcelaineSuggestionsReview.
  ///
  /// In en, this message translates to:
  /// **'Review the {count} suggestions'**
  String porcelaineSuggestionsReview(int count);

  /// No description provided for @porcelaineSuggestionsApplying.
  ///
  /// In en, this message translates to:
  /// **'Sorting…'**
  String get porcelaineSuggestionsApplying;

  /// No description provided for @porcelaineSuggestionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Review suggestions'**
  String get porcelaineSuggestionsTitle;

  /// No description provided for @porcelaineSuggestionsHint.
  ///
  /// In en, this message translates to:
  /// **'Tick the videos to file. Nothing changes until you apply.'**
  String get porcelaineSuggestionsHint;

  /// No description provided for @porcelaineSuggestionVideo.
  ///
  /// In en, this message translates to:
  /// **'Video {id}'**
  String porcelaineSuggestionVideo(String id);

  /// No description provided for @porcelaineSuggestionPartial.
  ///
  /// In en, this message translates to:
  /// **'Incomplete sync result'**
  String get porcelaineSuggestionPartial;

  /// No description provided for @porcelaineSuggestionDate.
  ///
  /// In en, this message translates to:
  /// **'Date close to confirmed videos'**
  String get porcelaineSuggestionDate;

  /// No description provided for @porcelaineSuggestionMapping.
  ///
  /// In en, this message translates to:
  /// **'Old mapping file'**
  String get porcelaineSuggestionMapping;

  /// No description provided for @porcelaineSuggestionOther.
  ///
  /// In en, this message translates to:
  /// **'Old classification to check'**
  String get porcelaineSuggestionOther;

  /// No description provided for @porcelaineSuggestionsSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String porcelaineSuggestionsSelected(int count);

  /// No description provided for @porcelaineSuggestionsApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get porcelaineSuggestionsApply;

  /// No description provided for @porcelaineSuggestionsDone.
  ///
  /// In en, this message translates to:
  /// **'{count} suggestions added to collections.'**
  String porcelaineSuggestionsDone(int count);

  /// No description provided for @porcelaineSuggestionsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not apply these suggestions: {error}'**
  String porcelaineSuggestionsFailed(String error);

  /// No description provided for @porcelaineEta.
  ///
  /// In en, this message translates to:
  /// **'ETA {eta}'**
  String porcelaineEta(String eta);

  /// No description provided for @porcelaineLogInit.
  ///
  /// In en, this message translates to:
  /// **'Download set up: {id}'**
  String porcelaineLogInit(String id);

  /// No description provided for @porcelaineLogStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started…'**
  String get porcelaineLogStarted;

  /// No description provided for @porcelaineLogStep.
  ///
  /// In en, this message translates to:
  /// **'Step: {step}'**
  String porcelaineLogStep(String step);

  /// No description provided for @porcelaineLogSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed: {speed}'**
  String porcelaineLogSpeed(String speed);

  /// No description provided for @porcelaineLogError.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String porcelaineLogError(String error);

  /// No description provided for @porcelaineLogDone.
  ///
  /// In en, this message translates to:
  /// **'Download completed.'**
  String get porcelaineLogDone;

  /// No description provided for @porcelaineLogCanceled.
  ///
  /// In en, this message translates to:
  /// **'Download canceled.'**
  String get porcelaineLogCanceled;

  /// No description provided for @designLogInit.
  ///
  /// In en, this message translates to:
  /// **'Download prepared: {id}'**
  String designLogInit(String id);

  /// No description provided for @designLogStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started…'**
  String get designLogStarted;

  /// No description provided for @designLogCompleted.
  ///
  /// In en, this message translates to:
  /// **'Download completed.'**
  String get designLogCompleted;

  /// No description provided for @designLogCanceled.
  ///
  /// In en, this message translates to:
  /// **'Download canceled.'**
  String get designLogCanceled;

  /// No description provided for @vitrineListLabel.
  ///
  /// In en, this message translates to:
  /// **'Available designs'**
  String get vitrineListLabel;

  /// No description provided for @vitrinePreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get vitrinePreviewLabel;

  /// No description provided for @vitrineCurrentBadge.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get vitrineCurrentBadge;

  /// No description provided for @vitrineApply.
  ///
  /// In en, this message translates to:
  /// **'Use {name}'**
  String vitrineApply(String name);

  /// No description provided for @vitrineApplyCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current design'**
  String get vitrineApplyCurrent;

  /// No description provided for @vitrineColors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get vitrineColors;

  /// No description provided for @vitrineFont.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get vitrineFont;

  /// No description provided for @vitrineNav.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get vitrineNav;

  /// No description provided for @vitrineChipDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get vitrineChipDark;

  /// No description provided for @vitrineChipLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get vitrineChipLight;

  /// No description provided for @vitrineSignalShort.
  ///
  /// In en, this message translates to:
  /// **'Dark and vivid, in bento blocks.'**
  String get vitrineSignalShort;

  /// No description provided for @vitrineSignalLong.
  ///
  /// In en, this message translates to:
  /// **'A dashboard of blocks on a near-black ground, with a single chartreuse accent for what matters: the link to paste and what is downloading.'**
  String get vitrineSignalLong;

  /// No description provided for @vitrineSignalChip2.
  ///
  /// In en, this message translates to:
  /// **'Top tabs'**
  String get vitrineSignalChip2;

  /// No description provided for @vitrineSignalChip3.
  ///
  /// In en, this message translates to:
  /// **'Energetic'**
  String get vitrineSignalChip3;

  /// No description provided for @vitrineSignalNav.
  ///
  /// In en, this message translates to:
  /// **'Top tabs'**
  String get vitrineSignalNav;

  /// No description provided for @vitrinePorcelaineShort.
  ///
  /// In en, this message translates to:
  /// **'Light and calm, in widgets.'**
  String get vitrinePorcelaineShort;

  /// No description provided for @vitrinePorcelaineLong.
  ///
  /// In en, this message translates to:
  /// **'A space of white widgets on a porcelain ground that you arrange your way. Cobalt blue is only for actions.'**
  String get vitrinePorcelaineLong;

  /// No description provided for @vitrinePorcelaineChip2.
  ///
  /// In en, this message translates to:
  /// **'Centre dock'**
  String get vitrinePorcelaineChip2;

  /// No description provided for @vitrinePorcelaineChip3.
  ///
  /// In en, this message translates to:
  /// **'Serene'**
  String get vitrinePorcelaineChip3;

  /// No description provided for @vitrinePorcelaineNav.
  ///
  /// In en, this message translates to:
  /// **'Centred dock'**
  String get vitrinePorcelaineNav;

  /// No description provided for @vitrinePastilleShort.
  ///
  /// In en, this message translates to:
  /// **'Playful, pastel tiles.'**
  String get vitrinePastilleShort;

  /// No description provided for @vitrinePastilleLong.
  ///
  /// In en, this message translates to:
  /// **'Big soft-coloured tiles and giant numbers: every piece of information has its own pastille. The most playful of the eight.'**
  String get vitrinePastilleLong;

  /// No description provided for @vitrinePastilleChip2.
  ///
  /// In en, this message translates to:
  /// **'Bottom dock'**
  String get vitrinePastilleChip2;

  /// No description provided for @vitrinePastilleChip3.
  ///
  /// In en, this message translates to:
  /// **'Playful'**
  String get vitrinePastilleChip3;

  /// No description provided for @vitrinePastilleNav.
  ///
  /// In en, this message translates to:
  /// **'Bottom dock'**
  String get vitrinePastilleNav;

  /// No description provided for @vitrineStudioShort.
  ///
  /// In en, this message translates to:
  /// **'Editorial, paper and ink.'**
  String get vitrineStudioShort;

  /// No description provided for @vitrineStudioLong.
  ///
  /// In en, this message translates to:
  /// **'A magazine layout: paper, black ink, fine rules and a red recording dot. Your library reads like a table.'**
  String get vitrineStudioLong;

  /// No description provided for @vitrineStudioChip2.
  ///
  /// In en, this message translates to:
  /// **'Sidebar'**
  String get vitrineStudioChip2;

  /// No description provided for @vitrineStudioChip3.
  ///
  /// In en, this message translates to:
  /// **'Understated'**
  String get vitrineStudioChip3;

  /// No description provided for @vitrineStudioNav.
  ///
  /// In en, this message translates to:
  /// **'Text sidebar'**
  String get vitrineStudioNav;

  /// No description provided for @vitrineTerminalShort.
  ///
  /// In en, this message translates to:
  /// **'Keyboard-first, green phosphor.'**
  String get vitrineTerminalShort;

  /// No description provided for @vitrineTerminalLong.
  ///
  /// In en, this message translates to:
  /// **'Everything is driven from the keyboard, like a console: each action has its key, text is monospaced and phosphor green marks what is running.'**
  String get vitrineTerminalLong;

  /// No description provided for @vitrineTerminalChip2.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get vitrineTerminalChip2;

  /// No description provided for @vitrineTerminalChip3.
  ///
  /// In en, this message translates to:
  /// **'Technical'**
  String get vitrineTerminalChip3;

  /// No description provided for @vitrineTerminalNav.
  ///
  /// In en, this message translates to:
  /// **'Key bar'**
  String get vitrineTerminalNav;

  /// No description provided for @vitrineNocturneShort.
  ///
  /// In en, this message translates to:
  /// **'Deep night, rings.'**
  String get vitrineNocturneShort;

  /// No description provided for @vitrineNocturneLong.
  ///
  /// In en, this message translates to:
  /// **'A soothing night blue, soft light and progress rings. Made for long evening sessions.'**
  String get vitrineNocturneLong;

  /// No description provided for @vitrineNocturneChip2.
  ///
  /// In en, this message translates to:
  /// **'Icon rail'**
  String get vitrineNocturneChip2;

  /// No description provided for @vitrineNocturneChip3.
  ///
  /// In en, this message translates to:
  /// **'Gentle'**
  String get vitrineNocturneChip3;

  /// No description provided for @vitrineNocturneNav.
  ///
  /// In en, this message translates to:
  /// **'Icon rail'**
  String get vitrineNocturneNav;

  /// No description provided for @vitrineOledShort.
  ///
  /// In en, this message translates to:
  /// **'Absolute black, only what is alive lights up.'**
  String get vitrineOledShort;

  /// No description provided for @vitrineOledLong.
  ///
  /// In en, this message translates to:
  /// **'A 0% brightness ground: on an OLED screen these pixels are off. Only what is alive lights up, in dot-matrix numbers and one vivid colour.'**
  String get vitrineOledLong;

  /// No description provided for @vitrineOledChip1.
  ///
  /// In en, this message translates to:
  /// **'Pure black'**
  String get vitrineOledChip1;

  /// No description provided for @vitrineOledChip2.
  ///
  /// In en, this message translates to:
  /// **'Text navigation'**
  String get vitrineOledChip2;

  /// No description provided for @vitrineOledChip3.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get vitrineOledChip3;

  /// No description provided for @vitrineOledNav.
  ///
  /// In en, this message translates to:
  /// **'Text links at the top'**
  String get vitrineOledNav;

  /// No description provided for @vitrineIosShort.
  ///
  /// In en, this message translates to:
  /// **'Liquid Glass: living glass over your videos.'**
  String get vitrineIosShort;

  /// No description provided for @vitrineIosLong.
  ///
  /// In en, this message translates to:
  /// **'Floating glass panels that take on the colour of your thumbnails, XXL titles, capsule controls and progress rings. Dark by default, light if your system is.'**
  String get vitrineIosLong;

  /// No description provided for @vitrineIosChip1.
  ///
  /// In en, this message translates to:
  /// **'Liquid Glass'**
  String get vitrineIosChip1;

  /// No description provided for @vitrineIosChip2.
  ///
  /// In en, this message translates to:
  /// **'Dark or light'**
  String get vitrineIosChip2;

  /// No description provided for @vitrineIosChip3.
  ///
  /// In en, this message translates to:
  /// **'Floating bar'**
  String get vitrineIosChip3;

  /// No description provided for @vitrineIosNav.
  ///
  /// In en, this message translates to:
  /// **'Sidebar'**
  String get vitrineIosNav;

  /// No description provided for @oledNavHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get oledNavHome;

  /// No description provided for @oledMainNavigation.
  ///
  /// In en, this message translates to:
  /// **'Main navigation'**
  String get oledMainNavigation;

  /// No description provided for @oledFreeWord.
  ///
  /// In en, this message translates to:
  /// **'free'**
  String get oledFreeWord;

  /// No description provided for @oledPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a YouTube, TikTok, Instagram, X link…'**
  String get oledPasteHint;

  /// No description provided for @oledActiveOf.
  ///
  /// In en, this message translates to:
  /// **'In progress · {index} of {count}'**
  String oledActiveOf(int index, int count);

  /// No description provided for @oledEtaLeft.
  ///
  /// In en, this message translates to:
  /// **'{eta} left'**
  String oledEtaLeft(String eta);

  /// No description provided for @oledNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get oledNext;

  /// No description provided for @oledDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{days} d'**
  String oledDaysShort(int days);

  /// No description provided for @oledStatsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing has lit up yet'**
  String get oledStatsEmptyTitle;

  /// No description provided for @oledStatsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your figures appear here after your first download.'**
  String get oledStatsEmptyBody;

  /// No description provided for @oledDownloadsInDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{download} other{downloads}} in {days} days'**
  String oledDownloadsInDays(int count, int days);

  /// No description provided for @oledDownloadsInAll.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{download} other{downloads}} in all'**
  String oledDownloadsInAll(int count);

  /// No description provided for @oledTodayCount.
  ///
  /// In en, this message translates to:
  /// **'{count} today'**
  String oledTodayCount(int count);

  /// No description provided for @oledVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get oledVolume;

  /// No description provided for @oledSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get oledSuccess;

  /// No description provided for @oledFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get oledFree;

  /// No description provided for @oledLastDays.
  ///
  /// In en, this message translates to:
  /// **'Last {days} days'**
  String oledLastDays(int days);

  /// No description provided for @oledPerDot.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 dot = 1 download} other{1 dot = {count} downloads}}'**
  String oledPerDot(int count);

  /// No description provided for @oledHistogramLabel.
  ///
  /// In en, this message translates to:
  /// **'Downloads per day over {days} days, {count} in all'**
  String oledHistogramLabel(int days, int count);

  /// No description provided for @oledTodayWord.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get oledTodayWord;

  /// No description provided for @oledSources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get oledSources;

  /// No description provided for @oledSpaceUsed.
  ///
  /// In en, this message translates to:
  /// **'Space used'**
  String get oledSpaceUsed;

  /// No description provided for @oledWordVideos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{video} other{videos}}'**
  String oledWordVideos(int count);

  /// No description provided for @oledWordCollections.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{collection} other{collections}}'**
  String oledWordCollections(int count);

  /// No description provided for @oledWordFavorites.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{favourite} other{favourites}}'**
  String oledWordFavorites(int count);

  /// No description provided for @oledSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get oledSync;

  /// No description provided for @oledSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get oledSyncing;

  /// No description provided for @oledImportExport.
  ///
  /// In en, this message translates to:
  /// **'Import an export'**
  String get oledImportExport;

  /// No description provided for @oledTabVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get oledTabVideos;

  /// No description provided for @oledTabCollections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get oledTabCollections;

  /// No description provided for @oledTabFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get oledTabFavorites;

  /// No description provided for @oledSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get oledSelectAll;

  /// No description provided for @oledSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 selected} other{{count} selected}}'**
  String oledSelectedCount(int count);

  /// No description provided for @oledDownloadSelection.
  ///
  /// In en, this message translates to:
  /// **'Download selection'**
  String get oledDownloadSelection;

  /// No description provided for @oledQueued.
  ///
  /// In en, this message translates to:
  /// **'Added to the downloads'**
  String get oledQueued;

  /// No description provided for @oledStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get oledStop;

  /// No description provided for @oledAllOptions.
  ///
  /// In en, this message translates to:
  /// **'All options'**
  String get oledAllOptions;

  /// No description provided for @oledSimpleView.
  ///
  /// In en, this message translates to:
  /// **'Simple view'**
  String get oledSimpleView;

  /// No description provided for @oledThisPc.
  ///
  /// In en, this message translates to:
  /// **'this PC'**
  String get oledThisPc;

  /// No description provided for @oledRefreshDevices.
  ///
  /// In en, this message translates to:
  /// **'Look for devices'**
  String get oledRefreshDevices;

  /// No description provided for @oledPairingCode.
  ///
  /// In en, this message translates to:
  /// **'Pairing code'**
  String get oledPairingCode;

  /// No description provided for @oledPairingHint.
  ///
  /// In en, this message translates to:
  /// **'Enter this code in TapLoad on your phone.'**
  String get oledPairingHint;

  /// No description provided for @oledSendToDevice.
  ///
  /// In en, this message translates to:
  /// **'To send to {name}'**
  String oledSendToDevice(String name);

  /// No description provided for @oledSendNoDevice.
  ///
  /// In en, this message translates to:
  /// **'To send'**
  String get oledSendNoDevice;

  /// No description provided for @oledVideoCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 video} other{{count} videos}}'**
  String oledVideoCount(int count);

  /// No description provided for @oledChooseFiles.
  ///
  /// In en, this message translates to:
  /// **'Choose files'**
  String get oledChooseFiles;

  /// No description provided for @oledSettingsSections.
  ///
  /// In en, this message translates to:
  /// **'Settings sections'**
  String get oledSettingsSections;

  /// No description provided for @oledLeadGeneral.
  ///
  /// In en, this message translates to:
  /// **'What TapLoad does by default.'**
  String get oledLeadGeneral;

  /// No description provided for @oledLeadOutput.
  ///
  /// In en, this message translates to:
  /// **'Where files go, their format and how they are sorted.'**
  String get oledLeadOutput;

  /// No description provided for @oledLeadAppearance.
  ///
  /// In en, this message translates to:
  /// **'The design, the language and the look.'**
  String get oledLeadAppearance;

  /// No description provided for @oledLeadPerformance.
  ///
  /// In en, this message translates to:
  /// **'Simultaneous downloads, speed and effects.'**
  String get oledLeadPerformance;

  /// No description provided for @oledLeadSystem.
  ///
  /// In en, this message translates to:
  /// **'Engines, dependencies and library upkeep.'**
  String get oledLeadSystem;

  /// No description provided for @oledLeadPlugins.
  ///
  /// In en, this message translates to:
  /// **'Turn the app’s features on or off.'**
  String get oledLeadPlugins;

  /// No description provided for @oledLeadAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Cookies, clipboard, history and experiments.'**
  String get oledLeadAdvanced;

  /// No description provided for @oledLeadOrganizer.
  ///
  /// In en, this message translates to:
  /// **'Rules that sort your downloads into folders.'**
  String get oledLeadOrganizer;

  /// No description provided for @iosFailures.
  ///
  /// In en, this message translates to:
  /// **'Failures'**
  String get iosFailures;

  /// No description provided for @iosTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get iosTools;

  /// No description provided for @iosRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get iosRecent;

  /// No description provided for @iosEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get iosEmptyTitle;

  /// No description provided for @iosEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Paste a link from YouTube, TikTok, X or anywhere else: your videos, music and pictures will line up here.'**
  String get iosEmptyBody;

  /// No description provided for @iosNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No match'**
  String get iosNoResultsTitle;

  /// No description provided for @iosNoResultsFilters.
  ///
  /// In en, this message translates to:
  /// **'No download matches these filters.'**
  String get iosNoResultsFilters;

  /// No description provided for @iosNoResultsQuery.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”.'**
  String iosNoResultsQuery(String query);

  /// No description provided for @iosClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear search and filters'**
  String get iosClearFilters;

  /// No description provided for @iosClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get iosClearSearch;

  /// No description provided for @iosLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'The library could not be read'**
  String get iosLoadErrorTitle;

  /// No description provided for @iosLoadErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Your files are untouched. Try reading it again.'**
  String get iosLoadErrorBody;

  /// No description provided for @iosFailedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 download failed} other{{count} downloads failed}}'**
  String iosFailedCount(int count);

  /// No description provided for @iosEtaLeft.
  ///
  /// In en, this message translates to:
  /// **'{eta} left'**
  String iosEtaLeft(String eta);

  /// No description provided for @iosWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get iosWeek;

  /// No description provided for @iosMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get iosMonth;

  /// No description provided for @iosStatsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No statistics yet'**
  String get iosStatsEmptyTitle;

  /// No description provided for @iosStatsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your first download will draw the bars, the rings and the storage here.'**
  String get iosStatsEmptyBody;

  /// No description provided for @iosDownloadsWord.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{download} other{downloads}}'**
  String iosDownloadsWord(int count);

  /// No description provided for @iosVsBefore.
  ///
  /// In en, this message translates to:
  /// **'vs the period before'**
  String get iosVsBefore;

  /// No description provided for @iosBarsLabel.
  ///
  /// In en, this message translates to:
  /// **'Downloads per day over {days} days, {today} today'**
  String iosBarsLabel(int days, int today);

  /// No description provided for @iosSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get iosSuccess;

  /// No description provided for @iosSpaceUsed.
  ///
  /// In en, this message translates to:
  /// **'Space used'**
  String get iosSpaceUsed;

  /// No description provided for @iosStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get iosStorage;

  /// No description provided for @iosFreeLeft.
  ///
  /// In en, this message translates to:
  /// **'{free} free'**
  String iosFreeLeft(String free);

  /// No description provided for @iosTransferHint.
  ///
  /// In en, this message translates to:
  /// **'Devices on the same Wi-Fi · click a device to send it the selection'**
  String get iosTransferHint;

  /// No description provided for @iosThisPc.
  ///
  /// In en, this message translates to:
  /// **'This PC'**
  String get iosThisPc;

  /// No description provided for @iosSending.
  ///
  /// In en, this message translates to:
  /// **'Sending… {percent} %'**
  String iosSending(int percent);

  /// No description provided for @iosSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get iosSelected;

  /// No description provided for @iosAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get iosAvailable;

  /// No description provided for @iosSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get iosSent;

  /// No description provided for @iosRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get iosRemove;

  /// No description provided for @iosPairingCode.
  ///
  /// In en, this message translates to:
  /// **'Pairing code'**
  String get iosPairingCode;

  /// No description provided for @iosCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get iosCopy;

  /// No description provided for @iosCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied.'**
  String get iosCopied;

  /// No description provided for @iosChooseFiles.
  ///
  /// In en, this message translates to:
  /// **'Choose files…'**
  String get iosChooseFiles;

  /// No description provided for @iosCollectionFigures.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 video} other{{count} videos}} · {downloaded} downloaded'**
  String iosCollectionFigures(int count, int downloaded);

  /// No description provided for @iosInCollection.
  ///
  /// In en, this message translates to:
  /// **'In {name}'**
  String iosInCollection(String name);

  /// No description provided for @iosSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 selected} other{{count} selected}}'**
  String iosSelectedCount(int count);

  /// No description provided for @iosClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get iosClearSelection;

  /// No description provided for @iosSelectVideo.
  ///
  /// In en, this message translates to:
  /// **'Select {date}'**
  String iosSelectVideo(String date);

  /// No description provided for @iosDownloadsGroup.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get iosDownloadsGroup;

  /// No description provided for @iosNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get iosNotifications;

  /// No description provided for @iosNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Tells you when each download finishes'**
  String get iosNotificationsDesc;

  /// No description provided for @iosQualityDesc.
  ///
  /// In en, this message translates to:
  /// **'Used when nothing is specified'**
  String get iosQualityDesc;

  /// No description provided for @iosAutoStartOn.
  ///
  /// In en, this message translates to:
  /// **'New links start as soon as they are added.'**
  String get iosAutoStartOn;

  /// No description provided for @iosAutoStartOff.
  ///
  /// In en, this message translates to:
  /// **'New links wait in the queue until you start them.'**
  String get iosAutoStartOff;

  /// No description provided for @iosOutputGroup.
  ///
  /// In en, this message translates to:
  /// **'Output folder'**
  String get iosOutputGroup;

  /// No description provided for @iosAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get iosAuto;

  /// No description provided for @iosTint.
  ///
  /// In en, this message translates to:
  /// **'Tint'**
  String get iosTint;

  /// No description provided for @iosTintBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get iosTintBlue;

  /// No description provided for @iosTintPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get iosTintPurple;

  /// No description provided for @iosTintPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get iosTintPink;

  /// No description provided for @iosTintOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get iosTintOrange;

  /// No description provided for @iosTintGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get iosTintGreen;

  /// No description provided for @iosTintGraphite.
  ///
  /// In en, this message translates to:
  /// **'Graphite'**
  String get iosTintGraphite;

  /// No description provided for @iosChangeDesign.
  ///
  /// In en, this message translates to:
  /// **'Change design'**
  String get iosChangeDesign;

  /// No description provided for @iosDesignCount.
  ///
  /// In en, this message translates to:
  /// **'{count} interface styles'**
  String iosDesignCount(int count);

  /// No description provided for @iosLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get iosLight;

  /// No description provided for @iosDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get iosDark;

  /// No description provided for @pairingInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'A {browser} extension is asking to control TapLoad'**
  String pairingInviteTitle(String browser);

  /// No description provided for @pairingInviteBody.
  ///
  /// In en, this message translates to:
  /// **'Is the code shown in the extension {code}?'**
  String pairingInviteBody(String code);

  /// No description provided for @pairingInviteHint.
  ///
  /// In en, this message translates to:
  /// **'Click the TapLoad icon in the browser toolbar to see the code.'**
  String get pairingInviteHint;

  /// No description provided for @pairingAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get pairingAllow;

  /// No description provided for @pairingDeny.
  ///
  /// In en, this message translates to:
  /// **'Deny'**
  String get pairingDeny;

  /// No description provided for @pairingAlwaysDeny.
  ///
  /// In en, this message translates to:
  /// **'Always deny'**
  String get pairingAlwaysDeny;

  /// No description provided for @pairedBrowsersTitle.
  ///
  /// In en, this message translates to:
  /// **'Paired browsers'**
  String get pairedBrowsersTitle;

  /// No description provided for @pairedBrowsersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No paired browser. Install the extension and click its icon to pair it.'**
  String get pairedBrowsersEmpty;

  /// No description provided for @pairedBrowsersPairedOn.
  ///
  /// In en, this message translates to:
  /// **'Paired on {date}'**
  String pairedBrowsersPairedOn(String date);

  /// No description provided for @pairedBrowsersLastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen: {date}'**
  String pairedBrowsersLastSeen(String date);

  /// No description provided for @pairedBrowsersNeverSeen.
  ///
  /// In en, this message translates to:
  /// **'Never connected'**
  String get pairedBrowsersNeverSeen;

  /// No description provided for @revokeBrowser.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get revokeBrowser;

  /// No description provided for @revokeBrowserConfirm.
  ///
  /// In en, this message translates to:
  /// **'Revoke access for {browser}? It will have to be paired again.'**
  String revokeBrowserConfirm(String browser);

  /// No description provided for @revokeAll.
  ///
  /// In en, this message translates to:
  /// **'Revoke all'**
  String get revokeAll;

  /// No description provided for @revokeAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Revoke access for all paired browsers?'**
  String get revokeAllConfirm;

  /// No description provided for @blockedOriginsTitle.
  ///
  /// In en, this message translates to:
  /// **'Blocked origins'**
  String get blockedOriginsTitle;

  /// No description provided for @unblockOrigin.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblockOrigin;

  /// No description provided for @manualTokenAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced: manual token'**
  String get manualTokenAdvanced;

  /// No description provided for @unknownBrowser.
  ///
  /// In en, this message translates to:
  /// **'Browser'**
  String get unknownBrowser;

  /// No description provided for @archiveAccountDefaultName.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get archiveAccountDefaultName;

  /// No description provided for @archiveAccountDefaultNameN.
  ///
  /// In en, this message translates to:
  /// **'Account {n}'**
  String archiveAccountDefaultNameN(int n);

  /// No description provided for @archiveAccountRename.
  ///
  /// In en, this message translates to:
  /// **'Rename account'**
  String get archiveAccountRename;

  /// No description provided for @archiveAccountDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get archiveAccountDelete;

  /// No description provided for @archiveAccountNew.
  ///
  /// In en, this message translates to:
  /// **'New account'**
  String get archiveAccountNew;

  /// No description provided for @archiveAccountNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get archiveAccountNameLabel;

  /// No description provided for @archiveAccountSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch account'**
  String get archiveAccountSwitch;

  /// No description provided for @archiveAccountDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\" and its {count} videos? This cannot be undone.'**
  String archiveAccountDeleteConfirm(String name, int count);

  /// No description provided for @archiveAccountPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Which account is this archive from?'**
  String get archiveAccountPromptTitle;

  /// No description provided for @archiveAccountPromptBodyHandle.
  ///
  /// In en, this message translates to:
  /// **'The file says @{handle}, which matches none of your accounts.'**
  String archiveAccountPromptBodyHandle(String handle);

  /// No description provided for @archiveAccountPromptBodyNoHandle.
  ///
  /// In en, this message translates to:
  /// **'The file does not say which TikTok account it belongs to.'**
  String get archiveAccountPromptBodyNoHandle;

  /// No description provided for @archiveAccountNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Give the account a name.'**
  String get archiveAccountNameEmpty;

  /// No description provided for @archiveAccountNameTaken.
  ///
  /// In en, this message translates to:
  /// **'An account already has this name.'**
  String get archiveAccountNameTaken;

  /// No description provided for @archiveAccountLastOne.
  ///
  /// In en, this message translates to:
  /// **'The last account cannot be deleted.'**
  String get archiveAccountLastOne;

  /// No description provided for @archiveAccountUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Accounts are not available right now.'**
  String get archiveAccountUnavailable;

  /// No description provided for @archiveAccountForgetHandle.
  ///
  /// In en, this message translates to:
  /// **'Forget @{handle}'**
  String archiveAccountForgetHandle(String handle);

  /// No description provided for @archiveUnavailableTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} unavailable'**
  String archiveUnavailableTotal(int count);

  /// No description provided for @archiveUnavailableDeleted.
  ///
  /// In en, this message translates to:
  /// **'{count} deleted'**
  String archiveUnavailableDeleted(int count);

  /// No description provided for @archiveUnavailablePrivate.
  ///
  /// In en, this message translates to:
  /// **'{count} private'**
  String archiveUnavailablePrivate(int count);

  /// No description provided for @archiveUnavailableChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking {done}/{total}'**
  String archiveUnavailableChecking(int done, int total);

  /// No description provided for @settingsDocs.
  ///
  /// In en, this message translates to:
  /// **'Docs'**
  String get settingsDocs;

  /// No description provided for @docsStepCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} step} other{{count} steps}}'**
  String docsStepCount(int count);

  /// No description provided for @docsStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String docsStepOf(int current, int total);

  /// No description provided for @docsPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get docsPrevious;

  /// No description provided for @docsNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get docsNext;

  /// No description provided for @docsDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get docsDone;

  /// No description provided for @docsAllTutorials.
  ///
  /// In en, this message translates to:
  /// **'All tutorials'**
  String get docsAllTutorials;

  /// No description provided for @docsCategoryExtension.
  ///
  /// In en, this message translates to:
  /// **'Browser extension'**
  String get docsCategoryExtension;

  /// No description provided for @docsCategoryTiktok.
  ///
  /// In en, this message translates to:
  /// **'TikTok'**
  String get docsCategoryTiktok;

  /// No description provided for @docsCategoryDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get docsCategoryDevices;

  /// No description provided for @docsCategoryAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get docsCategoryAdvanced;

  /// No description provided for @oledLeadDocs.
  ///
  /// In en, this message translates to:
  /// **'Short guides to the trickier features.'**
  String get oledLeadDocs;

  /// No description provided for @docsPairTitle.
  ///
  /// In en, this message translates to:
  /// **'Pair the extension'**
  String get docsPairTitle;

  /// No description provided for @docsPairSummary.
  ///
  /// In en, this message translates to:
  /// **'Link your browser to TapLoad with a 4-digit code.'**
  String get docsPairSummary;

  /// No description provided for @docsPair1Title.
  ///
  /// In en, this message translates to:
  /// **'Read the code in the extension'**
  String get docsPair1Title;

  /// No description provided for @docsPair1Body.
  ///
  /// In en, this message translates to:
  /// **'Click the TapLoad icon in your browser. It shows a 4-digit code and waits for your approval.'**
  String get docsPair1Body;

  /// No description provided for @docsPair2Title.
  ///
  /// In en, this message translates to:
  /// **'Compare it in TapLoad'**
  String get docsPair2Title;

  /// No description provided for @docsPair2Body.
  ///
  /// In en, this message translates to:
  /// **'TapLoad shows the same request. Check that both codes match, leading zeros included.'**
  String get docsPair2Body;

  /// No description provided for @docsPair3Title.
  ///
  /// In en, this message translates to:
  /// **'Allow the browser'**
  String get docsPair3Title;

  /// No description provided for @docsPair3Body.
  ///
  /// In en, this message translates to:
  /// **'Click Allow. Deny pauses new requests for 10 minutes. Always deny blocks that browser until you choose Unblock in the Browser extension settings. A request expires after 2 minutes.'**
  String get docsPair3Body;

  /// No description provided for @docsPair4Title.
  ///
  /// In en, this message translates to:
  /// **'Find and remove browsers'**
  String get docsPair4Title;

  /// No description provided for @docsPair4Body.
  ///
  /// In en, this message translates to:
  /// **'Settings › Plugins › Browser extension lists every paired browser. Revoke disconnects it at once, and that browser can ask again after 10 minutes.'**
  String get docsPair4Body;

  /// No description provided for @docsPairScenePending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for approval in the app'**
  String get docsPairScenePending;

  /// No description provided for @docsPairSceneCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Comparison code'**
  String get docsPairSceneCodeLabel;

  /// No description provided for @docsInstallTitle.
  ///
  /// In en, this message translates to:
  /// **'Install the extension'**
  String get docsInstallTitle;

  /// No description provided for @docsInstallSummary.
  ///
  /// In en, this message translates to:
  /// **'Add TapLoad to Chrome, Edge, Brave or Firefox.'**
  String get docsInstallSummary;

  /// No description provided for @docsInstall1Title.
  ///
  /// In en, this message translates to:
  /// **'Pick your browser'**
  String get docsInstall1Title;

  /// No description provided for @docsInstall1Body.
  ///
  /// In en, this message translates to:
  /// **'Open Settings › Plugins › Browser extension, then click Install in Chrome (also for Edge and Brave) or Install in Firefox.'**
  String get docsInstall1Body;

  /// No description provided for @docsInstall2Title.
  ///
  /// In en, this message translates to:
  /// **'Let TapLoad prepare it'**
  String get docsInstall2Title;

  /// No description provided for @docsInstall2Body.
  ///
  /// In en, this message translates to:
  /// **'A window downloads the files, copies their path and opens the browser\'s install page. Keep it open until it finishes.'**
  String get docsInstall2Body;

  /// No description provided for @docsInstall3Title.
  ///
  /// In en, this message translates to:
  /// **'Load the extension'**
  String get docsInstall3Title;

  /// No description provided for @docsInstall3Body.
  ///
  /// In en, this message translates to:
  /// **'Chrome, Edge, Brave: turn on Developer mode, choose Load unpacked, then paste the path with Ctrl+V. Firefox: confirm the add-on.'**
  String get docsInstall3Body;

  /// No description provided for @docsInstall4Title.
  ///
  /// In en, this message translates to:
  /// **'Pin the icon'**
  String get docsInstall4Title;

  /// No description provided for @docsInstall4Body.
  ///
  /// In en, this message translates to:
  /// **'Pin TapLoad in the browser\'s extensions menu. You will click it to pair the browser: see the next tutorial.'**
  String get docsInstall4Body;

  /// No description provided for @docsInstallSceneDevMode.
  ///
  /// In en, this message translates to:
  /// **'Developer mode'**
  String get docsInstallSceneDevMode;

  /// No description provided for @docsInstallSceneLoad.
  ///
  /// In en, this message translates to:
  /// **'Load unpacked'**
  String get docsInstallSceneLoad;

  /// No description provided for @docsInstallSceneExtensions.
  ///
  /// In en, this message translates to:
  /// **'Extensions'**
  String get docsInstallSceneExtensions;

  /// No description provided for @docsPanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Use the video panel'**
  String get docsPanelTitle;

  /// No description provided for @docsPanelSummary.
  ///
  /// In en, this message translates to:
  /// **'Select videos on X or TikTok and send them to TapLoad.'**
  String get docsPanelSummary;

  /// No description provided for @docsPanel1Title.
  ///
  /// In en, this message translates to:
  /// **'Open the panel'**
  String get docsPanel1Title;

  /// No description provided for @docsPanel1Body.
  ///
  /// In en, this message translates to:
  /// **'On a page with videos, open the extension popup and choose Open video panel. It lists the videos found on the page.'**
  String get docsPanel1Body;

  /// No description provided for @docsPanel2Title.
  ///
  /// In en, this message translates to:
  /// **'Select videos'**
  String get docsPanel2Title;

  /// No description provided for @docsPanel2Body.
  ///
  /// In en, this message translates to:
  /// **'Click a card to select it, Shift+click to select a range, or drag across cards. On a touch screen, long-press then drag.'**
  String get docsPanel2Body;

  /// No description provided for @docsPanel3Title.
  ///
  /// In en, this message translates to:
  /// **'Send and follow'**
  String get docsPanel3Title;

  /// No description provided for @docsPanel3Body.
  ///
  /// In en, this message translates to:
  /// **'Choose Send selection. The panel then follows the TapLoad queue live: progress, speed, time left, with cancel and retry.'**
  String get docsPanel3Body;

  /// No description provided for @docsPanel4Title.
  ///
  /// In en, this message translates to:
  /// **'Like and bookmark on X'**
  String get docsPanel4Title;

  /// No description provided for @docsPanel4Body.
  ///
  /// In en, this message translates to:
  /// **'X cards have Like and Bookmark buttons. They use your own x.com session, ask for a one-time confirmation, and need a signed-in x.com tab open.'**
  String get docsPanel4Body;

  /// No description provided for @docsPanelSceneOpen.
  ///
  /// In en, this message translates to:
  /// **'Open video panel'**
  String get docsPanelSceneOpen;

  /// No description provided for @docsPanelSceneSend.
  ///
  /// In en, this message translates to:
  /// **'Send selection'**
  String get docsPanelSceneSend;

  /// No description provided for @docsTiktokImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import a TikTok archive'**
  String get docsTiktokImportTitle;

  /// No description provided for @docsTiktokImportSummary.
  ///
  /// In en, this message translates to:
  /// **'Load your favorites and likes from TikTok\'s JSON export.'**
  String get docsTiktokImportSummary;

  /// No description provided for @docsTiktokImport1Title.
  ///
  /// In en, this message translates to:
  /// **'Request your data from TikTok'**
  String get docsTiktokImport1Title;

  /// No description provided for @docsTiktokImport1Body.
  ///
  /// In en, this message translates to:
  /// **'In TikTok, request your data as a JSON file (Settings › Account › Download your data). TikTok tells you when it is ready.'**
  String get docsTiktokImport1Body;

  /// No description provided for @docsTiktokImport2Title.
  ///
  /// In en, this message translates to:
  /// **'Import the file in Archives'**
  String get docsTiktokImport2Title;

  /// No description provided for @docsTiktokImport2Body.
  ///
  /// In en, this message translates to:
  /// **'In TapLoad, open Archives and choose Import your TikTok export, then pick the JSON file. Your favorites and likes load.'**
  String get docsTiktokImport2Body;

  /// No description provided for @docsTiktokImport3Title.
  ///
  /// In en, this message translates to:
  /// **'Choose the account'**
  String get docsTiktokImport3Title;

  /// No description provided for @docsTiktokImport3Body.
  ///
  /// In en, this message translates to:
  /// **'If the file matches none of your accounts, TapLoad asks which account it comes from. Pick one or create a new account.'**
  String get docsTiktokImport3Body;

  /// No description provided for @docsTiktokAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage several accounts'**
  String get docsTiktokAccountsTitle;

  /// No description provided for @docsTiktokAccountsSummary.
  ///
  /// In en, this message translates to:
  /// **'Keep one archive per TikTok account.'**
  String get docsTiktokAccountsSummary;

  /// No description provided for @docsTiktokAccounts1Title.
  ///
  /// In en, this message translates to:
  /// **'The account bar'**
  String get docsTiktokAccounts1Title;

  /// No description provided for @docsTiktokAccounts1Body.
  ///
  /// In en, this message translates to:
  /// **'At the top of Archives, the bar shows which account\'s archive is on screen. With one account, tap its name to rename it.'**
  String get docsTiktokAccounts1Body;

  /// No description provided for @docsTiktokAccounts2Title.
  ///
  /// In en, this message translates to:
  /// **'Switch accounts'**
  String get docsTiktokAccounts2Title;

  /// No description provided for @docsTiktokAccounts2Body.
  ///
  /// In en, this message translates to:
  /// **'From two accounts on, the name becomes a selector: pick an account to show its archive.'**
  String get docsTiktokAccounts2Body;

  /// No description provided for @docsTiktokAccounts3Title.
  ///
  /// In en, this message translates to:
  /// **'Rename, delete, add'**
  String get docsTiktokAccounts3Title;

  /// No description provided for @docsTiktokAccounts3Body.
  ///
  /// In en, this message translates to:
  /// **'The same menu has Rename account, Delete account (permanent, with a confirmation) and New account.'**
  String get docsTiktokAccounts3Body;

  /// No description provided for @docsTiktokAccounts4Title.
  ///
  /// In en, this message translates to:
  /// **'Forget the handle'**
  String get docsTiktokAccounts4Title;

  /// No description provided for @docsTiktokAccounts4Body.
  ///
  /// In en, this message translates to:
  /// **'If an account is tied to the wrong TikTok handle, or you renamed it on TikTok, Forget @handle detaches it. The next import or sync ties it again.'**
  String get docsTiktokAccounts4Body;

  /// No description provided for @docsTiktokSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync your collections'**
  String get docsTiktokSyncTitle;

  /// No description provided for @docsTiktokSyncSummary.
  ///
  /// In en, this message translates to:
  /// **'Refresh your TikTok collections from the browser.'**
  String get docsTiktokSyncSummary;

  /// No description provided for @docsTiktokSync1Title.
  ///
  /// In en, this message translates to:
  /// **'Keep TikTok open'**
  String get docsTiktokSync1Title;

  /// No description provided for @docsTiktokSync1Body.
  ///
  /// In en, this message translates to:
  /// **'Open tiktok.com in a browser where the TapLoad extension is paired, signed in to your TikTok account.'**
  String get docsTiktokSync1Body;

  /// No description provided for @docsTiktokSync2Title.
  ///
  /// In en, this message translates to:
  /// **'Pick the account'**
  String get docsTiktokSync2Title;

  /// No description provided for @docsTiktokSync2Body.
  ///
  /// In en, this message translates to:
  /// **'In Archives, select the account to update in the account bar. The sync is bound to the account on screen when you start it.'**
  String get docsTiktokSync2Body;

  /// No description provided for @docsTiktokSync3Title.
  ///
  /// In en, this message translates to:
  /// **'Start the sync'**
  String get docsTiktokSync3Title;

  /// No description provided for @docsTiktokSync3Body.
  ///
  /// In en, this message translates to:
  /// **'Press Sync my collections. The extension fetches your collections\' videos from the open TikTok page. Syncing is manual: run it again to refresh.'**
  String get docsTiktokSync3Body;

  /// No description provided for @docsTiktokSync4Title.
  ///
  /// In en, this message translates to:
  /// **'If it is refused'**
  String get docsTiktokSync4Title;

  /// No description provided for @docsTiktokSync4Body.
  ///
  /// In en, this message translates to:
  /// **'TapLoad refuses the sync when the browser is signed in to a different TikTok account than the selected one. Switch account in TapLoad, or sign in to the right one on TikTok.'**
  String get docsTiktokSync4Body;

  /// No description provided for @docsTiktokSceneDownloadData.
  ///
  /// In en, this message translates to:
  /// **'Download your data'**
  String get docsTiktokSceneDownloadData;

  /// No description provided for @docsTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Send to another device'**
  String get docsTransferTitle;

  /// No description provided for @docsTransferSummary.
  ///
  /// In en, this message translates to:
  /// **'Move your library between PC and phone over Wi-Fi.'**
  String get docsTransferSummary;

  /// No description provided for @docsTransfer1Title.
  ///
  /// In en, this message translates to:
  /// **'Same Wi-Fi'**
  String get docsTransfer1Title;

  /// No description provided for @docsTransfer1Body.
  ///
  /// In en, this message translates to:
  /// **'Put both devices on the same Wi-Fi. On the other one, open TapLoad or LocalSend in Receive mode.'**
  String get docsTransfer1Body;

  /// No description provided for @docsTransfer2Title.
  ///
  /// In en, this message translates to:
  /// **'Find the device'**
  String get docsTransfer2Title;

  /// No description provided for @docsTransfer2Body.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code with the other device, or tap it in the Devices list. Not showing up? Use Connect by IP and type its address.'**
  String get docsTransfer2Body;

  /// No description provided for @docsTransfer3Title.
  ///
  /// In en, this message translates to:
  /// **'Choose what to send'**
  String get docsTransfer3Title;

  /// No description provided for @docsTransfer3Body.
  ///
  /// In en, this message translates to:
  /// **'Under What to send, pick one or more creators, or the whole library. Turn on the new-only option to skip what the device already has.'**
  String get docsTransfer3Body;

  /// No description provided for @docsTransfer4Title.
  ///
  /// In en, this message translates to:
  /// **'Send, then accept'**
  String get docsTransfer4Title;

  /// No description provided for @docsTransfer4Body.
  ///
  /// In en, this message translates to:
  /// **'Press Send. On the other device, accept the incoming transfer. If it asks for a PIN, enter it.'**
  String get docsTransfer4Body;

  /// No description provided for @docsTorTitle.
  ///
  /// In en, this message translates to:
  /// **'Route downloads through Tor'**
  String get docsTorTitle;

  /// No description provided for @docsTorSummary.
  ///
  /// In en, this message translates to:
  /// **'Send your downloads through the bundled Tor, on Windows.'**
  String get docsTorSummary;

  /// No description provided for @docsTor1Title.
  ///
  /// In en, this message translates to:
  /// **'Turn on the proxy'**
  String get docsTor1Title;

  /// No description provided for @docsTor1Body.
  ///
  /// In en, this message translates to:
  /// **'Open Settings › Advanced and switch on Use Proxy. TapLoad starts the Tor it ships with, in the background.'**
  String get docsTor1Body;

  /// No description provided for @docsTor2Title.
  ///
  /// In en, this message translates to:
  /// **'Wait for Tor to be ready'**
  String get docsTor2Title;

  /// No description provided for @docsTor2Body.
  ///
  /// In en, this message translates to:
  /// **'The first start can take a few minutes. The line under the switch goes from Starting Tor… to Tor is ready at 127.0.0.1:9050. If a Tor is already running there, TapLoad uses it and never stops it.'**
  String get docsTor2Body;

  /// No description provided for @docsTor3Title.
  ///
  /// In en, this message translates to:
  /// **'If Tor is unavailable'**
  String get docsTor3Title;

  /// No description provided for @docsTor3Body.
  ///
  /// In en, this message translates to:
  /// **'With Tor on but unreachable, downloads fail instead of going out without the proxy, so your connection is never exposed by mistake. Switch it off or restart Tor, then retry.'**
  String get docsTor3Body;

  /// No description provided for @docsSmartTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort downloads automatically'**
  String get docsSmartTitle;

  /// No description provided for @docsSmartSummary.
  ///
  /// In en, this message translates to:
  /// **'Rules move finished downloads into the right folder.'**
  String get docsSmartSummary;

  /// No description provided for @docsSmart1Title.
  ///
  /// In en, this message translates to:
  /// **'Open Smart organization'**
  String get docsSmart1Title;

  /// No description provided for @docsSmart1Body.
  ///
  /// In en, this message translates to:
  /// **'Settings › Smart organization lists your custom rules. Add one with the + button.'**
  String get docsSmart1Body;

  /// No description provided for @docsSmart2Title.
  ///
  /// In en, this message translates to:
  /// **'Write a rule'**
  String get docsSmart2Title;

  /// No description provided for @docsSmart2Body.
  ///
  /// In en, this message translates to:
  /// **'Give it a name, a keyword (or a regex) and a target subfolder (pick it with the folder button). You can turn a rule off without deleting it.'**
  String get docsSmart2Body;

  /// No description provided for @docsSmart3Title.
  ///
  /// In en, this message translates to:
  /// **'What happens when a download ends'**
  String get docsSmart3Title;

  /// No description provided for @docsSmart3Body.
  ///
  /// In en, this message translates to:
  /// **'When a download finishes, TapLoad tests your active rules on its title and file name. The first match moves the file to that rule\'s folder.'**
  String get docsSmart3Body;

  /// No description provided for @docsSmart4Title.
  ///
  /// In en, this message translates to:
  /// **'Smart guess and existing files'**
  String get docsSmart4Title;

  /// No description provided for @docsSmart4Body.
  ///
  /// In en, this message translates to:
  /// **'Turn on Smart Guess to sort files that match no rule into category folders such as music, series or tutorials. Organize existing files scans a folder with your rules.'**
  String get docsSmart4Body;

  /// No description provided for @docsSmartSceneRuleName.
  ///
  /// In en, this message translates to:
  /// **'Podcasts'**
  String get docsSmartSceneRuleName;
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
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
