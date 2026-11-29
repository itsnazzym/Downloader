// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'TapLoad';

  @override
  String get downloads => 'Downloads';

  @override
  String get statistics => 'Statistics';

  @override
  String get settings => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get plugins => 'Plugins';

  @override
  String get newDownload => 'New Download';

  @override
  String get pasteUrl => 'Paste URL here';

  @override
  String get xCdnUrlRejected =>
      'Paste the tweet link (x.com/.../status/...), not the video file.';

  @override
  String get unsupportedDownloadUrl =>
      'This page is not a downloadable video (invite or unsupported site).';

  @override
  String get startDownload => 'Start Download';

  @override
  String get cancel => 'Cancel';

  @override
  String get retry => 'Retry';

  @override
  String get delete => 'Delete';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get openFile => 'Open File';

  @override
  String get openFolder => 'Open Folder';

  @override
  String get clearHistory => 'Clear History';

  @override
  String get selectAll => 'Select All';

  @override
  String get deselectAll => 'Deselect All';

  @override
  String get statusQueued => 'Queued';

  @override
  String get statusDownloading => 'Downloading';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusFailed => 'Failed';

  @override
  String get statusCanceled => 'Canceled';

  @override
  String get statusPaused => 'Paused';

  @override
  String get statusExtracting => 'Extracting';

  @override
  String get statusDuplicate => 'Duplicate';

  @override
  String get sidebarAll => 'All';

  @override
  String get sidebarActive => 'Active';

  @override
  String get sidebarCompleted => 'Completed';

  @override
  String get sidebarFailed => 'Failed';

  @override
  String get sidebarBySource => 'By Source';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsOutput => 'Output';

  @override
  String get settingsAdvanced => 'Advanced';

  @override
  String get settingsPerformance => 'Performance';

  @override
  String get settingsSystem => 'System';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsPlugins => 'Plugins';

  @override
  String get audioOnly => 'Audio Only';

  @override
  String get audioOnlyDesc => 'Extract audio only (MP3) from videos';

  @override
  String get autoStart => 'Auto-Start';

  @override
  String get autoStartDesc => 'Start downloads immediately when added';

  @override
  String get preferredQuality => 'Preferred Quality';

  @override
  String get maxConcurrent => 'Max Concurrent Downloads';

  @override
  String get outputFolder => 'Output Folder';

  @override
  String get chooseFolder => 'Choose Folder';

  @override
  String get useCookies => 'Use Browser Cookies';

  @override
  String get useCookiesDesc =>
      'Use cookies from your browser for authentication';

  @override
  String get useProxy => 'Use Proxy';

  @override
  String get useProxyDesc => 'Route downloads through a proxy server';

  @override
  String get minimizeToTray => 'Minimize to Tray';

  @override
  String get minimizeToTrayDesc => 'Minimize to system tray instead of closing';

  @override
  String get autoStartApp => 'Start with Windows';

  @override
  String get autoStartAppDesc => 'Launch app on system startup';

  @override
  String get autoUpdateYtDlp => 'Auto-update yt-dlp';

  @override
  String get autoUpdateYtDlpDesc => 'Check for yt-dlp updates on startup';

  @override
  String get showNotifications => 'Show Notifications';

  @override
  String get showNotificationsDesc => 'Desktop notifications for downloads';

  @override
  String get clipboardMonitor => 'Clipboard Monitor';

  @override
  String get clipboardMonitorDesc => 'Auto-detect URLs from clipboard';

  @override
  String get language => 'Language';

  @override
  String get languageDesc => 'Choose your preferred language';

  @override
  String get theme => 'Theme';

  @override
  String get themeDesc => 'Choose application theme';

  @override
  String get accentColor => 'Accent Color';

  @override
  String get accentColorDesc => 'Customize the accent color';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get systemMode => 'System';

  @override
  String get totalDownloads => 'Total Downloads';

  @override
  String get downloadsToday => 'Downloads Today';

  @override
  String get totalData => 'Total Data';

  @override
  String get freeSpace => 'Free Space';

  @override
  String get last7Days => 'Activity (Last 7 Days)';

  @override
  String get sourceDistribution => 'Source Distribution';

  @override
  String get keyboardShortcuts => 'Keyboard Shortcuts';

  @override
  String get newDownloadShortcut => 'New Download';

  @override
  String get settingsShortcut => 'Open Settings';

  @override
  String get dashboardShortcut => 'Dashboard';

  @override
  String get minimizeShortcut => 'Minimize';

  @override
  String get inspector => 'Inspector';

  @override
  String get title => 'Title';

  @override
  String get status => 'Status';

  @override
  String get progress => 'Progress';

  @override
  String get logs => 'Logs';

  @override
  String get selectDownload => 'Select a download';

  @override
  String get checkDependencies => 'Check Dependencies';

  @override
  String get checkDependenciesDesc => 'Check yt-dlp, ffmpeg & aria2c status';

  @override
  String get verifyingBinaries => 'Verifying binaries...';

  @override
  String get dependenciesVerified => 'Dependencies verified';

  @override
  String get organizeLibrary => 'Organize Library';

  @override
  String get organizeLibraryDesc =>
      'Sort files by source, move thumbnails, cleanup temp files';

  @override
  String get organizationComplete => 'Organization Complete';

  @override
  String filesMoved(int count) {
    return 'Files moved: $count';
  }

  @override
  String filesDeleted(int count) {
    return 'Temp files deleted: $count';
  }

  @override
  String get noPluginsInstalled => 'No plugins installed';

  @override
  String get pluginEnabled => 'Enabled';

  @override
  String get pluginDisabled => 'Disabled';

  @override
  String get builtIn => 'Built-in';

  @override
  String get mediaPlayer => 'Media Player';

  @override
  String get playbackSpeed => 'Playback Speed';

  @override
  String get volume => 'Volume';

  @override
  String get ok => 'OK';

  @override
  String get confirm => 'Confirm';

  @override
  String get close => 'Close';

  @override
  String get save => 'Save';

  @override
  String get back => 'Back';

  @override
  String get search => 'Search';

  @override
  String get noResults => 'No results found';

  @override
  String get loading => 'Loading...';

  @override
  String get error => 'Error';

  @override
  String get success => 'Success';

  @override
  String get warning => 'Warning';

  @override
  String get librarySection => 'Library';

  @override
  String get sourcesSection => 'Sources';

  @override
  String get mainPage => 'Home';

  @override
  String get allDownloads => 'All downloads';

  @override
  String get downloadStarted => 'Download started';

  @override
  String videosDownloadingCount(int count) {
    return '$count videos downloading';
  }

  @override
  String get videoDownloadingSingular => '1 video downloading';

  @override
  String get expandDownloadingVideos => 'Show downloading videos';

  @override
  String get collapseDownloadingVideos => 'Hide downloading videos';

  @override
  String moreDownloadingVideos(int count) {
    return '+$count';
  }

  @override
  String get searchDownloads => 'Filter titles or URLs';

  @override
  String get searchClear => 'Clear search';

  @override
  String searchMatchCount(int visible, int total) {
    return '$visible / $total';
  }

  @override
  String get clearHistoryConfirm =>
      'Remove all completed, failed, and canceled downloads? Active downloads will remain.';

  @override
  String get refreshLibrary => 'Refresh library';

  @override
  String get yourListIsEmpty => 'Your download list is empty.';

  @override
  String get sortAndView => 'Sort & View';

  @override
  String get sortBy => 'Sort by';

  @override
  String get sortDateNewest => 'Date (newest)';

  @override
  String get sortDateOldest => 'Date (oldest)';

  @override
  String get sortNameAsc => 'Name (A-Z)';

  @override
  String get sortSizeLargest => 'Size (largest)';

  @override
  String get sortVideoCount => 'Video count';

  @override
  String get viewMode => 'View mode';

  @override
  String get viewList => 'List';

  @override
  String get viewDetailed => 'Detailed';

  @override
  String get viewFolders => 'Folders';

  @override
  String get folderUnknownCreator => 'Unknown';

  @override
  String get folderBack => 'Back to folders';

  @override
  String get folderOpenHint => 'Open folder';

  @override
  String folderVideoCount(int count) {
    return '$count videos';
  }

  @override
  String playlistDetected(int count) {
    return 'Playlist detected ($count videos)';
  }

  @override
  String downloadSelected(int count) {
    return 'Download selected ($count)';
  }

  @override
  String startedCountDownloads(int count) {
    return 'Started $count downloads';
  }

  @override
  String get downloadFolder => 'Download folder';

  @override
  String get selectFolder => 'Select folder...';

  @override
  String get organizeBySite => 'Organize by site';

  @override
  String get organizeBySiteDesc => 'Create subfolders like Downloads/YouTube/';

  @override
  String get organizeByCreator => 'Organize by creator';

  @override
  String get organizeByCreatorDesc =>
      'Create subfolders per account (e.g. TikTok/userxxx/, YouTube/channel/)';

  @override
  String get formatLabel => 'Format';

  @override
  String get adultSites => 'Adult sites';

  @override
  String get adultSitesDesc => 'Enable support for age-restricted content';

  @override
  String get doNotDisturb => 'Do not disturb';

  @override
  String get doNotDisturbDesc => 'Silence all app and extension notifications';

  @override
  String get cookiesFromBrowser => 'Cookies from browser';

  @override
  String get extensionApiToken => 'Extension API token';

  @override
  String get localServerPort => 'Local server port';

  @override
  String get backupHistory => 'Backup history';

  @override
  String get restoreHistory => 'Restore history';

  @override
  String get restoreHistoryDesc => 'Import downloads from a backup file';

  @override
  String get cookiesFile => 'Cookies file';

  @override
  String get simultaneousDownloads => 'Simultaneous downloads';

  @override
  String get simultaneousDownloadsDesc => 'Max active downloads at once';

  @override
  String get threadsPerDownload => 'Threads per download';

  @override
  String get threadsPerDownloadDesc =>
      'Parallel connections (fragments) per file';

  @override
  String get maxSpeedMode => 'Max speed mode';

  @override
  String get maxSpeedModeDesc =>
      '64 parallel connections, larger buffers, fast remux (no re-encode)';

  @override
  String get libraryManagement => 'Library management';

  @override
  String get smartOrganization => 'Smart organization';

  @override
  String get smartOrganizationDesc =>
      'Manage auto-sort rules and smart guessing';

  @override
  String get outputFolderNotConfigured => 'Output folder not configured';

  @override
  String get pluginsEmptyHint => 'Plugins extend the functionality of TapLoad';

  @override
  String get statusProcessing => 'Processing';

  @override
  String get statsSubtitle => 'Track your download activity and storage usage';

  @override
  String get statsToday => 'Today';

  @override
  String get downloadActivity => 'Download Activity';

  @override
  String get last7DaysShort => 'Last 7 days';

  @override
  String get sourcesChartTitle => 'Sources';

  @override
  String get sourcesByPlatform => 'By platform';

  @override
  String get shortcutsQuickActions => 'Quick actions';

  @override
  String get noDownloadHistory => 'No download history yet';

  @override
  String get noSourceData => 'No source data yet';

  @override
  String chartDownloadsTooltip(int count, String bytes) {
    return '$count downloads\n$bytes';
  }

  @override
  String get currentAccent => 'Current Accent';

  @override
  String get dataAndHistory => 'Data & History';

  @override
  String get exportHistoryDesc => 'Export your download history to a JSON file';

  @override
  String get saveHistoryBackup => 'Save History Backup';

  @override
  String get tokenCopied => 'Token copied';

  @override
  String get tokenCopiedHint =>
      'Token copied. Paste it in the browser extension.';

  @override
  String get copyToken => 'Copy token';

  @override
  String get portSavedRestart => 'Port saved. Restart the app to apply.';

  @override
  String get historyExported => 'History exported successfully';

  @override
  String get historyRestored => 'History restored successfully';

  @override
  String get generatedOnFirstLaunch => 'Generated on first launch';

  @override
  String serverPortRestartHint(int port) {
    return 'Restart the app after changing. Current: $port';
  }

  @override
  String get torBypassDesc =>
      'Start Tor in the background and route downloads through it (127.0.0.1:9050)';

  @override
  String get torProxyStarting => 'Starting Tor…';

  @override
  String get torProxyReady => 'Tor is ready at 127.0.0.1:9050';

  @override
  String get torProxyExisting =>
      'A Tor proxy is already running at 127.0.0.1:9050';

  @override
  String get torProxyStopped => 'Tor is stopped';

  @override
  String get torProxyFailed => 'Tor is unavailable';

  @override
  String get selectCookiesFile => 'Select cookies.txt';

  @override
  String get clearCookies => 'Clear cookies';

  @override
  String get selectQuality => 'Select Quality';

  @override
  String get unknownSize => 'Unknown size';

  @override
  String get bestQuality => 'Best Quality';

  @override
  String get noLogsAvailable => 'No logs available';

  @override
  String get dropLinksHere => 'Drop links or files here';

  @override
  String get dropLinksHint => 'They will be added to your download queue';

  @override
  String get retryDownload => 'Retry Download';

  @override
  String get restartDownload => 'Restart download';

  @override
  String get copyUrl => 'Copy URL';

  @override
  String get remove => 'Remove';

  @override
  String get urlLabel => 'URL';

  @override
  String get pleaseEnterUrl => 'Please enter a URL';

  @override
  String get enterValidUrl => 'Enter a valid http(s) URL';

  @override
  String get cookiesNoneDefault => 'None (Default)';

  @override
  String get failedFetchQuality => 'Failed to fetch quality options';

  @override
  String get unknown => 'Unknown';

  @override
  String get inspectorId => 'ID';

  @override
  String get storageUsage => 'Storage Usage';

  @override
  String get storageInfoUnavailable => 'Storage info unavailable';

  @override
  String get storageUsed => 'Used';

  @override
  String get storageFree => 'Free';

  @override
  String storageTotalLabel(String size) {
    return 'Total: $size';
  }

  @override
  String get storageFolder => 'Folder';

  @override
  String get storageOtherUsed => 'Other used';

  @override
  String storageFolderOfUsed(String percent) {
    return '$percent% of used';
  }

  @override
  String storageFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
      zero: '0 files',
    );
    return '$_temp0';
  }

  @override
  String get storageTypeVideo => 'Video';

  @override
  String get storageTypeAudio => 'Audio';

  @override
  String get storageTypeOther => 'Other';

  @override
  String get storageTopSubfolders => 'Largest folders';

  @override
  String get storageScanInProgress => 'Scanning folder...';

  @override
  String storageLastScanned(String time) {
    return 'Scanned at $time';
  }

  @override
  String get storageScanCached => 'Cached';

  @override
  String get storageScanError => 'Could not read this folder';

  @override
  String get startingOrganization => 'Starting organization...';

  @override
  String organizationFailed(String error) {
    return 'Organization failed: $error';
  }

  @override
  String thumbnailsOrganized(int count) {
    return 'Thumbnails organized: $count';
  }

  @override
  String foldersCreated(int count) {
    return 'Folders created: $count';
  }

  @override
  String emptyFoldersDeleted(int count) {
    return 'Empty folders deleted: $count';
  }

  @override
  String organizationErrors(int count) {
    return '$count errors occurred';
  }

  @override
  String get nameLabel => 'Name';

  @override
  String get editRule => 'Edit Rule';

  @override
  String get newRule => 'New Rule';

  @override
  String get patternKeywordOrRegex => 'Pattern (Keyword or Regex)';

  @override
  String get regexpPattern => 'RegExp pattern';

  @override
  String get containsText => 'Contains text';

  @override
  String get isRegex => 'Is Regex';

  @override
  String get targetSubfolder => 'Target Subfolder';

  @override
  String get active => 'Active';

  @override
  String get downloadModel => 'Download Model';

  @override
  String get selectPopularModel => 'Select a popular model to pull:';

  @override
  String get ollamaPullNote =>
      'Note: This requires a fast internet connection. Check Ollama logs for progress.';

  @override
  String get smartGuessTitle => 'Smart Guess (AI Curator)';

  @override
  String get smartGuessDesc =>
      'Automatically categorize files based on common patterns or Local AI.';

  @override
  String get aiMode => 'AI Mode';

  @override
  String get aiModeOffline => 'Offline (Heuristic - Fast)';

  @override
  String get aiModeOllama => 'Ollama / LocalAI';

  @override
  String get ollamaApiUrl => 'Ollama API URL';

  @override
  String get modelName => 'Model Name';

  @override
  String get selectOrTypeModel => 'Select from list or type manually';

  @override
  String get refreshModels => 'Refresh Models';

  @override
  String get customRules => 'Custom Rules';

  @override
  String get addRule => 'Add Rule';

  @override
  String get noRulesDefined => 'No rules defined. Add one using the + button.';

  @override
  String get organizeExistingFiles => 'Organize Existing Files';

  @override
  String get organizeExistingFilesDesc =>
      'Scan a folder and organize files using current rules/AI.';

  @override
  String get ollamaMustRun => 'Make sure Ollama is running (`ollama serve`).';

  @override
  String requestingOllamaPull(String model) {
    return 'Requesting Ollama to pull $model... This may take a while.';
  }

  @override
  String organizationCompleteDetail(int scanned, int moved) {
    return 'Organization complete. Scanned $scanned files, moved $moved.';
  }

  @override
  String get toolsSection => 'Tools';

  @override
  String get configurePlugin => 'Configure Plugin';

  @override
  String pluginError(String error) {
    return 'Error: $error';
  }

  @override
  String get setupPreparing => 'Preparing download tools…';

  @override
  String get setupCheckingTools => 'Checking installed tools';

  @override
  String setupDownloading(String name) {
    return 'Downloading $name…';
  }

  @override
  String setupExtracting(String name) {
    return 'Extracting $name…';
  }

  @override
  String setupVerifying(String name) {
    return 'Verifying $name…';
  }

  @override
  String get setupUpdatingYtDlp => 'Updating yt-dlp…';

  @override
  String get setupReady => 'All tools are ready';

  @override
  String get setupFailed => 'Could not install every tool';

  @override
  String get setupRetry => 'Retry';

  @override
  String get setupContinueAnyway => 'Continue anyway';

  @override
  String setupDownloadPercent(int percent) {
    return '$percent%';
  }

  @override
  String get previewSetup => 'Check and repair the download tools';

  @override
  String get previewSetupDesc =>
      'Re-checks yt-dlp, ffmpeg and aria2c and reinstalls what is missing';

  @override
  String get pluginsSectionTitle => 'Download workflow plugins';

  @override
  String get pluginsSectionHint =>
      'These plugins add actions before or after a download completes.';

  @override
  String get browserExtensionsTitle => 'Browser extension';

  @override
  String get browserExtensionsHint =>
      'Send links from the browser to the app. One click prepares the extension and opens the browser page.';

  @override
  String get chromeExtensionTitle => 'Chrome / Edge / Brave';

  @override
  String get chromeExtensionSteps =>
      '1. Click Install. 2. Turn on Developer mode. 3. Load unpacked, then Ctrl+V to paste the path.';

  @override
  String get firefoxExtensionTitle => 'Firefox';

  @override
  String get firefoxExtensionSteps =>
      'Install opens the signed XPI from GitHub. If Firefox blocks it, use Manual install (about:debugging).';

  @override
  String get installInChrome => 'Install in Chrome';

  @override
  String get installInFirefox => 'Install in Firefox';

  @override
  String get downloadExtensionZip => 'Download ZIP';

  @override
  String get firefoxManualInstall => 'Manual install';

  @override
  String get extensionDownloading => 'Preparing extension…';

  @override
  String get extensionDownloadFailed =>
      'Download failed. Check your connection and try again.';

  @override
  String get extensionInstallGuideTitle => 'Extension installation';

  @override
  String get extensionInstallInProgress =>
      'Do not close this window until the download finishes.';

  @override
  String get extensionInstallClose => 'Close';

  @override
  String get extensionInstallRetry => 'Retry';

  @override
  String get extensionStepDownload => 'Download extension files';

  @override
  String get extensionStepDownloadZip => 'Download ZIP to Downloads';

  @override
  String get extensionStepCopyPath => 'Copy install path to clipboard';

  @override
  String get extensionStepOpenBrowser => 'Open browser install page';

  @override
  String get extensionStepLaunchFirefox => 'Launch Firefox installer';

  @override
  String get extensionStepReadyChrome =>
      'Ready! One-time setup: in Chrome turn on Developer mode, click Load unpacked, then Ctrl+V to paste the path.';

  @override
  String get extensionStepReadyZip =>
      'ZIP saved. Extract it if needed, or use Install in Chrome for automatic setup.';

  @override
  String get extensionStepReadyFirefox =>
      'Ready! In about:debugging, click Load Temporary Add-on and select manifest.json (path already copied).';

  @override
  String get extensionStepReadyFirefoxXpi =>
      'Ready! Confirm the add-on install prompt in Firefox; once accepted, it survives browser restarts. Then paste the API token in the extension popup.';

  @override
  String get extensionStepFirefoxFallback =>
      'Could not open XPI directly — using manual install page.';

  @override
  String get extensionStepSkippedBrowser =>
      'Skipped — Firefox opened the installer directly.';

  @override
  String get chromeInstallStarted =>
      'Path copied. In Chrome: Developer mode → Load unpacked → Ctrl+V.';

  @override
  String get firefoxInstallStarted =>
      'Firefox will install the add-on. If blocked, use Manual install.';

  @override
  String extensionPathCopied(String path) {
    return 'Path copied: $path';
  }

  @override
  String get extensionInstallFailed =>
      'Could not open the browser. Try Download ZIP instead.';

  @override
  String get extractingTitle => 'Extracting title...';

  @override
  String get extractingSource => 'Extracting source...';

  @override
  String get extractingSize => 'Extracting size...';

  @override
  String get unknownTitle => 'Unknown title';

  @override
  String get collapseSidebar => 'Collapse sidebar';

  @override
  String get expandSidebar => 'Expand sidebar';

  @override
  String get collapseInspector => 'Collapse inspector';

  @override
  String get expandInspector => 'Expand inspector';

  @override
  String get experimentalXFeedSection => 'Experimental X Feed';

  @override
  String get experimentalXFeedGobird => 'Use gobird (experimental)';

  @override
  String get experimentalXFeedGobirdDesc =>
      'Read-only home feed via bundled gobird. Off by default. Violates X Terms of Service and may risk account suspension.';

  @override
  String get experimentalXFeedWarning =>
      'Warning: gobird uses unofficial private X APIs. You accept all risk. Local DOM feed remains the default fallback.';

  @override
  String get experimentalXFeedConsentTitle => 'Enable experimental gobird?';

  @override
  String get experimentalXFeedConsentBody =>
      'gobird uses unofficial X APIs, may break without notice, and can lead to account suspension or ban. Cookies stay on this PC. Continue only if you accept these risks.';

  @override
  String get experimentalXFeedConsentConfirm => 'I understand — enable';

  @override
  String get gobirdBrowser => 'gobird browser session';

  @override
  String get gobirdBrowserDesc =>
      'Browser logged into X.com for cookie extraction (Chrome or Firefox)';

  @override
  String get gobirdBinaryStatus => 'gobird binary';

  @override
  String gobirdBinaryFound(String version) {
    return 'Found: $version';
  }

  @override
  String get gobirdBinaryMissing =>
      'Not bundled — experimental engine unavailable';

  @override
  String get gobirdDisableNow => 'Disable gobird now';

  @override
  String get playerPrevious => 'Previous';

  @override
  String get playerNext => 'Next';

  @override
  String duplicatesSkipped(int count) {
    return '$count duplicates skipped';
  }

  @override
  String get trayShow => 'Show';

  @override
  String get trayExit => 'Exit';

  @override
  String get needTweetLink => 'Need tweet link';

  @override
  String get openFullscreen => 'Open fullscreen';

  @override
  String get previewUnavailable => 'Preview unavailable';

  @override
  String get sourceYouTube => 'YouTube';

  @override
  String get sourceInstagram => 'Instagram';

  @override
  String get sourceTwitter => 'Twitter';

  @override
  String get sourceTwitch => 'Twitch';

  @override
  String get sourceKick => 'Kick';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageArabic => 'العربية';

  @override
  String get qualityManual => 'Manual';

  @override
  String get qualityManualPlus => 'Manual+';

  @override
  String get notificationDownloadCompleted => 'Download Completed';

  @override
  String get notificationDownloadFailed => 'Download Failed';

  @override
  String get notificationLinkDetected => 'Link Detected';

  @override
  String notificationLinkDetectedBody(String url) {
    return 'Click to download: $url';
  }

  @override
  String get notificationLinksQueuedTitle => 'Links queued';

  @override
  String notificationLinksQueuedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count links queued',
      one: '$count link queued',
    );
    return '$_temp0';
  }

  @override
  String get notificationExtensionConnected => 'Extension Connected';

  @override
  String get notificationExtensionConnectedBody =>
      'Browser extension successfully connected.';

  @override
  String get notificationBatchComplete => 'Batch Download Complete';

  @override
  String notificationBatchCompleteBody(int count, String totalSize) {
    return '$count downloads finished — $totalSize total';
  }

  @override
  String get notificationYtDlpUpdated => 'yt-dlp Updated';

  @override
  String notificationYtDlpUpdatedBody(String version) {
    return 'Updated to $version';
  }

  @override
  String get browseX => 'Browse X';

  @override
  String get browseXHint =>
      'Sign in if needed, then tap Download on any video.';

  @override
  String get mobileLibrary => 'Library';

  @override
  String get shareDownloadStarted => 'Download started from share';

  @override
  String get transferTitle => 'Transfer';

  @override
  String get transferSubtitle => 'Same Wi-Fi. Scan the QR or tap a device.';

  @override
  String get transferPortBusy =>
      'Port 53317 is taken. QR still works; LocalSend inbound on this PC may fail.';

  @override
  String get transferMe => 'This PC';

  @override
  String get transferDevices => 'Devices';

  @override
  String get transferPayload => 'What to send';

  @override
  String get transferSearchCreator => 'Search a creator…';

  @override
  String get transferEntireLibrary => 'Entire library';

  @override
  String get transferClearSelection => 'Clear';

  @override
  String transferSelectedFolders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folders',
      one: '$count folder',
    );
    return '$_temp0';
  }

  @override
  String get transferNoCreatorMatch => 'No creator matches';

  @override
  String get transferNoDevices => 'No device yet — scan the QR on your phone.';

  @override
  String get transferWaitingNetwork => 'Waiting for a LAN address…';

  @override
  String get transferKnown => 'Known device';

  @override
  String get transferSend => 'Send';

  @override
  String get transferOtherFolder => 'Another folder…';

  @override
  String get transferSending => 'Sending…';

  @override
  String get transferPreparing => 'Preparing files…';

  @override
  String get transferCompressing => 'Creating ZIP archive…';

  @override
  String get transferWaitingPeer => 'Waiting for LocalSend to accept…';

  @override
  String get transferNeedPayload => 'Pick a creator or Entire library first.';

  @override
  String get transferErrorHttp =>
      'Can\'t reach the phone. Same Wi-Fi, LocalSend Receive on, encryption on. If it asks for a PIN, enter it.';

  @override
  String get transferErrorBusy => 'The phone is busy with another transfer.';

  @override
  String get transferErrorRejected => 'The phone refused the transfer.';

  @override
  String get transferDone => 'Sent.';

  @override
  String get transferIncomingTitle => 'Incoming transfer';

  @override
  String transferIncomingBody(String alias, int count, String size) {
    return '$alias wants to send $count files ($size)';
  }

  @override
  String get transferAccept => 'Accept';

  @override
  String get transferReject => 'Decline';

  @override
  String get transferPeerPinTitle => 'Device PIN';

  @override
  String get transferPeerPinHint => 'PIN shown on the other device';

  @override
  String get transferTabSend => 'Send';

  @override
  String get transferTabReceive => 'Receive';

  @override
  String get transferDirectIpTitle => 'Direct IP Connection';

  @override
  String get transferDirectIpHint => 'E.g. 192.168.1.122';

  @override
  String get transferDirectIpAction => 'Connect';

  @override
  String get transferScanSubnet => 'Scan network';

  @override
  String get transferScanningSubnet => 'Scanning subnet…';

  @override
  String get transferRetry => 'Retry';

  @override
  String get transferCancel => 'Cancel';

  @override
  String get transferDirectBrowserUrl => 'Web browser link';

  @override
  String get transferCopyLink => 'Copy link';

  @override
  String get transferCopied => 'Copied!';

  @override
  String get transferListeningOn => 'Listening on network';

  @override
  String transferVideosFound(int count) {
    return '$count found';
  }

  @override
  String transferAlreadyTransferred(int count) {
    return '$count already transferred';
  }

  @override
  String transferNewVideos(int count) {
    return '$count new';
  }

  @override
  String transferSendNewOnly(int count) {
    return 'Send $count new videos';
  }

  @override
  String transferSendAll(int count) {
    return 'Send all ($count)';
  }

  @override
  String get transferOnlyNewToggle => 'Send new videos only';

  @override
  String transferFolderBreakdown(int newCount, int alreadyCount) {
    return '$newCount new • $alreadyCount transferred';
  }

  @override
  String get transferForgetDeviceHistory => 'Forget history for this device';

  @override
  String get transferHistoryCleared => 'Transfer history cleared';

  @override
  String get onboardingStart => 'Start';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingDone => 'Done';

  @override
  String get onboardingSkipStep => 'Skip';

  @override
  String get onboardingSkipAll => 'Skip tour';

  @override
  String get onboardingReplay => 'Replay tour';

  @override
  String get onboardingReplayDesc => 'Show the tour again';

  @override
  String get onboardingWelcomeTitle => 'Quick tour';

  @override
  String get onboardingWelcomeBody =>
      'A short walk through the main screens. Skip anytime.';

  @override
  String get onboardingNewDownloadTitle => 'New download';

  @override
  String get onboardingNewDownloadBody =>
      'Paste a URL or send one from the browser extension.';

  @override
  String get onboardingLibraryTitle => 'Library';

  @override
  String get onboardingLibraryBody =>
      'Filter downloads by active, done, or failed.';

  @override
  String get onboardingTopBarTitle => 'Toolbar';

  @override
  String get onboardingTopBarBody =>
      'Search, pause the queue, and retry failed downloads.';

  @override
  String get onboardingFoldersTitle => 'Creator folders';

  @override
  String get onboardingFoldersBody =>
      'Downloads are grouped by channel. Switch list or folders, then sort.';

  @override
  String get onboardingTransferTitle => 'Transfer';

  @override
  String get onboardingTransferBody =>
      'Pick folders, scan the QR, then accept on the other device.';

  @override
  String get onboardingStatsTitle => 'Stats';

  @override
  String get onboardingStatsBody => 'Totals, disk space, and download history.';

  @override
  String get onboardingOutputTitle => 'Output folder';

  @override
  String get onboardingOutputBody => 'Choose where files are saved.';

  @override
  String get onboardingExtensionTitle => 'Browser extension';

  @override
  String get onboardingExtensionBody =>
      'Install the Chrome or Firefox extension to send links here.';

  @override
  String get onboardingReadyTitle => 'Ready';

  @override
  String get onboardingReadyBody => 'Replay the tour from Settings > General.';

  @override
  String get pluginFeaturesTitle => 'App features';

  @override
  String get pluginFeaturesHint =>
      'Turn on only the screens and tools you use. Disabling a feature keeps its code and data intact.';

  @override
  String get pluginRequired => 'Essential';

  @override
  String get pluginActivate => 'Enable feature';

  @override
  String get pluginOpen => 'Open feature';

  @override
  String get pluginInactiveTitle => 'Feature is disabled';

  @override
  String get pluginInactiveBody =>
      'The feature is still available and its data is untouched. You can turn it back on in plugin settings.';

  @override
  String get pluginManage => 'Manage plugins';

  @override
  String get pluginWebRequest =>
      'TapLoad’s website requested this feature. Confirm here to add it to your interface.';

  @override
  String get pluginExternalHint =>
      'This extension is installed in your browser. Use the existing setup steps below.';

  @override
  String get addSheetTitle => 'New download';

  @override
  String addSheetPasteCopiedLink(String url) {
    return 'Paste copied link: $url';
  }

  @override
  String get addSheetModeVideo => 'Video';

  @override
  String get addSheetModeAudioOnly => 'Audio only';

  @override
  String get addSheetBrowserSession => 'Browser session';

  @override
  String get addSheetQualityChosen => 'Selected quality';

  @override
  String addSheetQualityChosenWithSize(String size) {
    return 'Selected quality, $size';
  }

  @override
  String get addSheetStarting => 'Starting…';

  @override
  String get addSheetDownload => 'Download';

  @override
  String get addSheetPreviewUnavailable =>
      'Preview unavailable. The download may still work.';

  @override
  String get addSheetAnalyzing => 'Analyzing link…';

  @override
  String get addSheetUrlHint => 'Paste the video or media link';

  @override
  String get addSheetValidLink => 'Valid link';

  @override
  String get addSheetClear => 'Clear';

  @override
  String get addSheetPaste => 'Paste';

  @override
  String get addSheetInvalidUrl => 'Please enter a valid URL.';

  @override
  String get addSheetUnsupportedUrl => 'Unsupported URL or restricted domain.';

  @override
  String addSheetError(String error) {
    return 'Error: $error';
  }

  @override
  String get addSheetDetailBest => 'Maximum resolution available';

  @override
  String get addSheetDetail1080 => 'High definition';

  @override
  String get addSheetDetail720 => 'Balanced';

  @override
  String get addSheetDetail480 => 'Data saver';

  @override
  String get addSheetDetailAudio => 'Extracted audio, best quality available';

  @override
  String get addSheetReadoutMax => 'Max';

  @override
  String get addSheetUntitledMedia => 'Untitled media';

  @override
  String get sizeUnitKb => 'KB';

  @override
  String get sizeUnitMb => 'MB';

  @override
  String get sizeUnitGb => 'GB';

  @override
  String get archiveMobileTitle => 'TikTok archive';

  @override
  String get archiveMobileFilters => 'Filters';

  @override
  String get archiveMobileReset => 'Reset';

  @override
  String get archiveMobileType => 'Type';

  @override
  String get archiveMobileFilterAll => 'All';

  @override
  String get archiveMobileFilterFavorites => 'Favorites';

  @override
  String get archiveMobileFilterLikes => 'Likes';

  @override
  String get archiveMobileYear => 'Year';

  @override
  String get archiveMobileAllYears => 'All';

  @override
  String get archiveMobileApplyFilters => 'Apply filters';

  @override
  String get archiveMobileBackToVideos => 'Back to videos';

  @override
  String get archiveMobileDownload => 'Download';

  @override
  String get archiveMobileBatchStarted => 'Batch download started';

  @override
  String get archiveMobileSyncTooltip => 'Import or sync';

  @override
  String get archiveMobileBackToLibrary => 'Back to library';

  @override
  String get archiveMobileBatchRunning => 'Batch download in progress';

  @override
  String archiveMobileSkippedVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos skipped',
      one: '$count video skipped',
    );
    return '$_temp0';
  }

  @override
  String get archiveMobileStopBatch => 'Stop batch';

  @override
  String get archiveMobileSyncingCollections => 'Syncing collections';

  @override
  String get archiveMobileSyncWaiting =>
      'Waiting for the browser\'s response. Keep a TikTok page open.';

  @override
  String get archiveMobileChipAll => 'All';

  @override
  String get archiveMobileSearchHint => 'Search for a video or a collection';

  @override
  String get archiveMobileClearSearch => 'Clear search';

  @override
  String archiveMobileVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '$count video',
    );
    return '$_temp0';
  }

  @override
  String get archiveMobileClearSelection => 'Clear selection';

  @override
  String get archiveMobileSelectAll => 'Select all';

  @override
  String get archiveMobileManageCollections => 'Manage collections';

  @override
  String get archiveMobilePlayFullscreen => 'Play videos full screen';

  @override
  String get archiveMobileNoVideos => 'No videos found';

  @override
  String get archiveMobileVideoAdded => 'Video added to the download queue.';

  @override
  String archiveMobileTileLabel(String date) {
    return 'Video $date';
  }

  @override
  String get archiveMobileProgress => 'Progress';

  @override
  String archiveMobileSelectedLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'selected',
      one: 'selected',
    );
    return '$_temp0';
  }

  @override
  String get statsMobileBackToLibrary => 'Back to library';

  @override
  String get statsMobileTotalSinceInstall =>
      'Total downloaded since installation';

  @override
  String get statsMobileActivity => 'Activity';

  @override
  String get statsMobileLast12Weeks => 'Last 12 weeks';

  @override
  String get statsMobileLess => 'Less';

  @override
  String get statsMobileMore => 'More';

  @override
  String get statsMobileBySource => 'Downloads by source';

  @override
  String statsMobileDownloadsSummary(int total, int today) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total downloads',
      one: '$total download',
    );
    return '$_temp0, $today today';
  }

  @override
  String get statsMobileHeatmapLabel => 'Heatmap of downloads per day';

  @override
  String get statsMobileOthers => 'Others';

  @override
  String get statsMobileUnitB => 'B';

  @override
  String get statsMobileUnitKB => 'KB';

  @override
  String get statsMobileUnitMB => 'MB';

  @override
  String get statsMobileUnitGB => 'GB';

  @override
  String get statsMobileUnitTB => 'TB';

  @override
  String get settingsHubEngine => 'yt-dlp engine';

  @override
  String get settingsHubUnavailable => 'Unavailable';

  @override
  String get settingsHubChecking => 'Checking…';

  @override
  String get settingsHubCheckUpdates => 'Check for updates';

  @override
  String get settingsHubAutoUpdate => 'Automatic update';

  @override
  String get settingsHubChannel => 'Update channel';

  @override
  String get settingsHubChannelNightly => 'Nightly';

  @override
  String get settingsHubChannelStable => 'Stable';

  @override
  String get settingsHubUpdateFailed => 'Check failed, try again later.';

  @override
  String get settingsHubUpToDate => 'yt-dlp is up to date';

  @override
  String get settingsHubUpdated => 'yt-dlp updated';

  @override
  String settingsHubUpdateError(String error) {
    return 'Update error: $error';
  }

  @override
  String get settingsHubParallel => 'Parallel downloads';

  @override
  String get settingsHubParallelHint => 'More speed, more heat';

  @override
  String get settingsHubStorage => 'Storage';

  @override
  String settingsHubStorageFree(String free, String total) {
    return '$free free of $total';
  }

  @override
  String get settingsHubWifiOnly => 'Wi-Fi only';

  @override
  String get settingsHubWifiOnlyHint => 'Never start a download on mobile data';

  @override
  String get detailsWifiOnlyHeadline =>
      'Wi-Fi only is on: connect to Wi-Fi, then retry';

  @override
  String get detailsStatusFailed => 'Failed';

  @override
  String get detailsStatusDownloading => 'Downloading';

  @override
  String get detailsStatusExtracting => 'Analyzing link';

  @override
  String get detailsStatusDuplicate => 'Already added';

  @override
  String get detailsDiagnostic => 'Diagnostic';

  @override
  String get detailsStepResolve => 'Resolving link';

  @override
  String get detailsStepReadPage => 'Reading page';

  @override
  String get detailsStepExtractFormats => 'Extracting formats';

  @override
  String get detailsStepDownload => 'Downloading';

  @override
  String get detailsStepMerge => 'Merging audio and video';

  @override
  String get detailsStepFailMerge => 'Merging the file failed';

  @override
  String get detailsStepFailTransfer => 'The transfer was interrupted';

  @override
  String get detailsStepFailNoMedia => 'No accessible media';

  @override
  String detailsEngineUpdated(String status) {
    return 'Engine updated: $status';
  }

  @override
  String detailsYtDlpUpdateSuccess(String status) {
    return 'yt-dlp update succeeded: $status';
  }

  @override
  String detailsEngineUpdateError(String error) {
    return 'Error during update: $error';
  }

  @override
  String get detailsLinkCopied => 'Link copied to clipboard';

  @override
  String get detailsShare => 'Share';

  @override
  String get detailsOpenWith => 'Open with';

  @override
  String get detailsCopyLink => 'Copy link';

  @override
  String get detailsRestart => 'Start over';

  @override
  String get detailsPlayVideo => 'Play video';

  @override
  String get detailsInfoTitle => 'Information';

  @override
  String get detailsInfoSource => 'Source';

  @override
  String get detailsInfoSize => 'Size';

  @override
  String get detailsInfoFile => 'File';

  @override
  String get detailsInfoId => 'Identifier';

  @override
  String get detailsUpdatingEngine => 'Updating engine…';

  @override
  String get detailsRepairAuto => 'Repair automatically';

  @override
  String get detailsSignInBrowser => 'Sign in in the browser';

  @override
  String get detailsAgeSolutions => 'See solutions (18+)';

  @override
  String get detailsTechnicalDetails => 'Technical details';

  @override
  String get detailsNoLogs => 'No logs available.';

  @override
  String get detailsCopyLogs => 'Copy logs';

  @override
  String get detailsLogsCopied => 'Logs copied';

  @override
  String get detailsHeadlineAgeVerification => 'Age verification required';

  @override
  String detailsHeadlineHostRefused(String host) {
    return '$host refused the request';
  }

  @override
  String get detailsHeadlineTooManyRequests =>
      'Too many requests, access limited';

  @override
  String get detailsHeadlinePrivateVideo => 'Private or removed video';

  @override
  String get detailsHeadlineGeoBlocked => 'Content blocked in your country';

  @override
  String get detailsHeadlineCopyright => 'Removed for copyright';

  @override
  String get detailsHeadlineSuspended => 'Account or content suspended';

  @override
  String get detailsHeadlineNoMedia => 'No media in this link';

  @override
  String get detailsHeadlineUnsupportedUrl => 'Link not supported';

  @override
  String get detailsHeadlineUnavailable => 'Content unavailable';

  @override
  String get detailsHeadlineLiveOffline => 'The live stream is offline';

  @override
  String get detailsHeadlineAntiBot => 'Anti-bot protection detected';

  @override
  String get detailsHeadlineNoFormats => 'No accessible format';

  @override
  String get detailsHeadlineLoginRequired => 'Sign-in required';

  @override
  String get detailsHeadlineNetwork => 'Network problem';

  @override
  String get detailsHeadlineFailed => 'The download failed';

  @override
  String downloadCardDeleteConfirm(String title) {
    return 'Delete \"$title\"?';
  }

  @override
  String get downloadCardAgeVerification =>
      'Age verification (18+), see solutions';

  @override
  String get fileDeletedFromDisk =>
      'The file will be deleted from your disk. This can\'t be undone.';

  @override
  String downloadCardFailedMeta(String source) {
    return '$source, failed. See diagnostic';
  }

  @override
  String downloadCardQueuePosition(int position) {
    return 'Position $position in queue';
  }

  @override
  String downloadCardSizeOf(String done, String total) {
    return '$done of $total';
  }

  @override
  String get libraryHeaderArchive => 'TikTok archive';

  @override
  String get libraryHeaderFailed => 'Failed';

  @override
  String get libraryHeaderFolders => 'Folders';

  @override
  String libraryHeaderMoreActive(int count) {
    return '+$count in progress';
  }

  @override
  String get libraryHeaderLiveSpeed => 'Live speed';

  @override
  String libraryHeaderRemaining(String eta) {
    return '$eta left';
  }

  @override
  String get libraryHeaderUnitGBps => 'GB/s';

  @override
  String get libraryHeaderUnitMBps => 'MB/s';

  @override
  String get libraryHeaderUnitKBps => 'KB/s';

  @override
  String get libraryHeaderUnitBps => 'B/s';

  @override
  String clipboardCapsuleCopied(String platform) {
    return 'Link copied, $platform';
  }

  @override
  String get clipboardCapsuleMediaLink => 'Media link';

  @override
  String get clipboardCapsuleDownload => 'Download';

  @override
  String get clipboardCapsuleDismiss => 'Dismiss';

  @override
  String get shellTabLibrary => 'Library';

  @override
  String get shellTabBrowse => 'Browse';

  @override
  String get shellTabSend => 'Send';

  @override
  String get shellTabSettings => 'Settings';

  @override
  String get browserMobileTitle => 'Browser';

  @override
  String get browserMobileBack => 'Back';

  @override
  String get browserMobileForward => 'Forward';

  @override
  String get browserMobileReload => 'Reload';

  @override
  String get browserMobileReadyToDownload => 'Page ready to download';

  @override
  String get browserMobileDownload => 'Download';

  @override
  String get oledKitStepperLess => 'Less';

  @override
  String get oledKitStepperMore => 'More';

  @override
  String oledKitFragmentsReceived(int done, int total) {
    return '$done of $total fragments received';
  }

  @override
  String get settingsTilesNotFound => 'Not found';

  @override
  String get settingsOutputChangeFolderTitle => 'Change folder';

  @override
  String get settingsOutputChangeFolderBody =>
      'Do you want to automatically migrate all your existing videos and thumbnails to this new folder?';

  @override
  String get settingsOutputChangeFolderOnly => 'Only change the folder';

  @override
  String get settingsOutputMigrateFiles => 'Migrate files';

  @override
  String get settingsOutputMigrateLibraryTitle => 'Migrate library';

  @override
  String get settingsOutputMigrateLibraryDesc =>
      'Move all videos and thumbnails to another drive or folder';

  @override
  String get settingsOutputReorganizeTitle => 'Reorganize existing videos';

  @override
  String get settingsOutputReorganizeDesc =>
      'Sort already downloaded videos into subfolders by creator (with preview)';

  @override
  String get settingsSmartRecommendedRules => 'Recommended rules';

  @override
  String settingsSystemYtDlpUpdated(String result) {
    return 'yt-dlp updated: $result';
  }

  @override
  String settingsSystemUpdateError(String error) {
    return 'Update error: $error';
  }

  @override
  String get settingsSystemUpdateEngineTitle => 'Update the yt-dlp engine';

  @override
  String get settingsSystemUpdateEngineDownloading =>
      'Downloading the latest version (nightly)...';

  @override
  String get settingsSystemUpdateEngineDesc =>
      'Check for and install the latest version of yt-dlp';

  @override
  String transferMobileAddFolders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count folders',
      one: 'Add $count folder',
    );
    return '$_temp0';
  }

  @override
  String get transferMobileBroadcastDone =>
      'Discovery signal broadcast on the network';

  @override
  String get transferMobileBroadcastTooltip =>
      'Broadcast a network announcement';

  @override
  String transferMobileBytesOf(String done, String total) {
    return '$done of $total';
  }

  @override
  String get transferMobileCheckAll => 'Select all';

  @override
  String get transferMobileUncheckAll => 'Deselect all';

  @override
  String get transferMobileClearList => 'Clear list';

  @override
  String transferMobileCreatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count creators',
      one: '$count creator',
    );
    return '$_temp0';
  }

  @override
  String get transferMobileDemoNoFiles =>
      'Demo mode: no personal files accessible.';

  @override
  String get transferMobileDemoSendSimulated =>
      'Demo mode: simulated send, no file transmitted.';

  @override
  String get transferMobileDeviceNotFound => 'No device found at this address.';

  @override
  String transferMobileDeviceUnreachable(String address) {
    return 'Device unreachable ($address)';
  }

  @override
  String get transferMobileDiagBusy =>
      'The receiving device is already busy with another transfer.';

  @override
  String get transferMobileDiagChecksumMismatch =>
      'Data integrity error (checksum mismatch).';

  @override
  String get transferMobileDiagCommunication =>
      'Error communicating with the device.';

  @override
  String get transferMobileDiagConnectionRefused =>
      'Connection refused. Open LocalSend on the receiving device and turn on Receive mode.';

  @override
  String get transferMobileDiagPinRequired =>
      'PIN required by the receiving device.';

  @override
  String get transferMobileDiagRejected =>
      'Transfer declined by the user on the receiving device.';

  @override
  String get transferMobileDiagTimeout =>
      'Connection timed out. Check that the receiving device is on and on the same Wi-Fi.';

  @override
  String get transferMobileDiagUnreachable =>
      'Check that LocalSend is open on that device, on the same Wi-Fi network.';

  @override
  String transferMobileFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '$count file',
    );
    return '$_temp0';
  }

  @override
  String transferMobileFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folders',
      one: '$count folder',
    );
    return '$_temp0';
  }

  @override
  String transferMobileFolderPickError(String error) {
    return 'Folder selection error: $error';
  }

  @override
  String get transferMobileFoldersAction => 'Folders…';

  @override
  String get transferMobileVideosAction => 'Videos…';

  @override
  String get transferMobileHeaderReceiving => 'Receiving';

  @override
  String get transferMobileHeaderSending => 'Sending';

  @override
  String get transferMobileIpAddress => 'IP address';

  @override
  String get transferMobileKindDesktop => 'Computer';

  @override
  String get transferMobileKindHeadless => 'Headless';

  @override
  String get transferMobileKindMobile => 'Mobile';

  @override
  String get transferMobileKindServer => 'Server';

  @override
  String get transferMobileKindWeb => 'Browser';

  @override
  String transferMobileLibraryNewOfTotal(
    String library,
    int newest,
    int found,
  ) {
    return '$library ($newest new / $found)';
  }

  @override
  String get transferMobileMarkKnown => 'Mark as known device';

  @override
  String get transferMobileUnmarkKnown => 'Remove from known devices';

  @override
  String transferMobileMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count media items',
      one: '$count media item',
    );
    return '$_temp0';
  }

  @override
  String get transferMobileMediaFallback => 'Media';

  @override
  String transferMobileMediaSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count media items selected',
      one: '$count media item selected',
    );
    return '$_temp0';
  }

  @override
  String transferMobileNameNewCount(String name, int newest) {
    return '$name ($newest new)';
  }

  @override
  String transferMobileNearbyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nearby devices',
      one: '$count nearby device',
      zero: 'No nearby devices',
    );
    return '$_temp0';
  }

  @override
  String transferMobileNewVideosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new videos',
      one: '$count new video',
    );
    return '$_temp0';
  }

  @override
  String get transferMobileNoDataSent => 'no data sent';

  @override
  String get transferMobileNoFolderMatch => 'No folder matches';

  @override
  String get transferMobilePeerPinExplain =>
      'This receiving device protects incoming transfers with a PIN set in its LocalSend settings.\n\nEnter the PIN configured on your phone (or turn off the PIN option in the settings of your phone to send without a code).';

  @override
  String transferMobilePeerPinRequired(String alias) {
    return 'PIN required by $alias';
  }

  @override
  String get transferMobilePinExample => 'E.g. 1234';

  @override
  String get transferMobilePinLabel => 'Security PIN';

  @override
  String transferMobilePortAltActive(int port) {
    return 'Port 53317 is busy. Alternate port $port is active.';
  }

  @override
  String get transferMobilePortDefault => 'Port (default: 53317)';

  @override
  String get transferMobileQrHide => 'Hide QR code';

  @override
  String get transferMobileQrShow => 'Show QR code';

  @override
  String get transferMobileQrShowMobileToMobile =>
      'Show QR code (phone to phone)';

  @override
  String get transferMobileReadyToReceive => 'Ready to receive';

  @override
  String get transferMobileReceiveFiles => 'Receive files';

  @override
  String get transferMobileRefresh => 'Refresh';

  @override
  String get transferMobileRefreshSearch => 'Refresh search';

  @override
  String transferMobileScanFolders(int scanned, int total, int videos) {
    String _temp0 = intl.Intl.pluralLogic(
      videos,
      locale: localeName,
      other: '$videos videos',
      one: '$videos video',
    );
    return 'Folders $scanned / $total ($_temp0)…';
  }

  @override
  String transferMobileScanVideosFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos found…',
      one: '$count video found…',
    );
    return '$_temp0';
  }

  @override
  String get transferMobileSearchDemoMedia => 'Search a demo media item…';

  @override
  String transferMobileSelectedOfTotal(int selected, int total) {
    return '$selected/$total selected';
  }

  @override
  String get transferMobileShowPinQr => 'Show my PIN and QR code';

  @override
  String get transferMobileSimulation => 'simulation';

  @override
  String get transferMobileSubfoldersFilter => 'Filter subfolders…';

  @override
  String transferMobileSubfoldersFoundIn(String name) {
    return 'Folders found in $name';
  }

  @override
  String get transferMobileSubfoldersTitle => 'Select folders';

  @override
  String get transferMobileUpToDate => 'Up to date';

  @override
  String transferMobileUpToDateCount(int count) {
    return 'Up to date ($count)';
  }

  @override
  String transferMobileVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '$count video',
    );
    return '$_temp0';
  }

  @override
  String transferMobileVideosZipped(int count) {
    return '$count videos (bundled in a ZIP)';
  }

  @override
  String get transferMobileVisibleOnLan => 'Visible on the local network';

  @override
  String get transferMobileVisibleOnWifi => 'Visible on the local Wi-Fi';

  @override
  String get transferMobileZipActive => 'ZIP on';

  @override
  String get transferMobileZipArchive => 'Archive as ZIP';

  @override
  String get transferMobileZipEnabled => 'ZIP archive: On';

  @override
  String get transferMobileZipHintLarge =>
      'ZIP is on. For large folders, turning ZIP off speeds up direct sending to the gallery.';

  @override
  String get transferMobileZipHintMulti =>
      'Several files → one ZIP archive (no compression, videos are already compressed)';

  @override
  String get transferMobileZipHintOff =>
      'Files are sent as they are to LocalSend (straight into the gallery)';

  @override
  String get transferMobileZipTooltip =>
      'Bundle several files into a ZIP archive (copy, no compression)';

  @override
  String get detailsStepFailMetered => 'Mobile data in use';

  @override
  String get archiveMobileCollectionLiked => 'Liked videos';

  @override
  String get archiveMobileCollectionUnsortedFavorites => 'Unsorted favorites';

  @override
  String get browserSniffTitle => 'Detected media';

  @override
  String get browserSniffHint =>
      'What this page loaded. Picking one downloads it with your browser session.';

  @override
  String browserSniffCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count media detected',
      one: '1 media detected',
    );
    return '$_temp0';
  }

  @override
  String get browserSniffOpen => 'Streams';

  @override
  String get browserSniffKindHls => 'HLS stream';

  @override
  String get browserSniffKindDash => 'DASH stream';

  @override
  String get browserSniffKindVideo => 'Video file';

  @override
  String get browserSniffKindAudio => 'Audio file';

  @override
  String get browserSniffDrmNote =>
      'Protected (DRM) content is detected but cannot be downloaded.';

  @override
  String get backAgainToExit => 'Press back again to exit';

  @override
  String get archiveHubImport => 'Import your TikTok export';

  @override
  String get archiveHubImportHint => 'Pick the JSON file exported from TikTok.';

  @override
  String get archiveHubPick => 'Choose a file';

  @override
  String get archiveHubOpen => 'Open library';

  @override
  String archiveHubCollections(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count collections',
      one: '$count collection',
    );
    return '$_temp0';
  }

  @override
  String get archiveHubLoading => 'Indexing your library…';

  @override
  String get launchWordmark => 'TapLoad';

  @override
  String get launchContinueAnyway => 'Continue anyway';

  @override
  String get onbSkip => 'Skip';

  @override
  String get onbNext => 'Next';

  @override
  String get onbStart => 'Get started';

  @override
  String get onbPage1Title => 'Paste a link.\nDone.';

  @override
  String get onbPage1Body => 'Share from any app, or tap + to add a download.';

  @override
  String get onbPage2Title => 'Browse.\nWe detect.';

  @override
  String get onbPage2Body =>
      'Open a site in the Web tab. The media it plays shows up, ready to save.';

  @override
  String get onbPage3Title => 'Your library,\noffline.';

  @override
  String get onbPage3Body =>
      'Everything is stored on your phone and plays without a connection.';

  @override
  String get onbPage4Title => 'You\'re set.';

  @override
  String get onbPage4Body => 'Share a link to the app, or tap + to start.';

  @override
  String onbPageLabel(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String etaSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String etaMinutesSeconds(int minutes, int seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String etaHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get archiveCollSearch => 'Search a collection';

  @override
  String get archiveCollEmpty => 'No collection found';

  @override
  String get archiveCollShowVideos => 'View videos';

  @override
  String archiveCollDownloadAll(int count) {
    return 'Download all ($count)';
  }

  @override
  String get archiveCollReset => 'Remove the videos from this collection';

  @override
  String get archiveCollResetTitle => 'Reset the collection';

  @override
  String archiveCollResetBody(int count, String name) {
    return 'Remove the $count videos from “$name”? The videos and their other collections are kept.';
  }

  @override
  String get archiveCollResetConfirm => 'Remove';

  @override
  String archiveCollResetDone(String name) {
    return '“$name” emptied';
  }

  @override
  String get archiveCollDelete => 'Delete the collection';

  @override
  String archiveCollDeleteBody(int count, String name) {
    return 'Permanently delete “$name”? Its $count videos stay on your device but leave this folder.';
  }

  @override
  String get archiveCollDeleteConfirm => 'Delete';

  @override
  String archiveCollDeleteDone(String name) {
    return '“$name” deleted';
  }

  @override
  String get archiveCollClear => 'Reset the whole archive';

  @override
  String get archiveCollClearBody =>
      'Delete all collections, rankings and the local TikTok import? Videos already downloaded are kept.';

  @override
  String get archiveCollClearConfirm => 'Delete everything';

  @override
  String get archiveCollClearDone => 'TikTok archive reset';

  @override
  String get libraryPhaseAnalyzing => 'Analyzing the link…';

  @override
  String get libraryPhaseConnecting => 'Connecting to the server…';

  @override
  String get libraryPhaseFinalizing => 'Finalizing the file…';

  @override
  String get libraryDoneTitle => 'Done';

  @override
  String get libraryDoneAverage => 'on average';

  @override
  String libraryDoneSummary(String size, String time) {
    return '$size in $time';
  }

  @override
  String get alreadyTitle => 'Already in your library';

  @override
  String alreadyBody(String title) {
    return '“$title” was already downloaded, so nothing was transferred. Open it, or replace it with a fresh copy.';
  }

  @override
  String get alreadyOpen => 'Open';

  @override
  String get alreadyReplace => 'Download again';

  @override
  String get alreadyDismiss => 'Close';

  @override
  String get sortFieldDate => 'Date';

  @override
  String get sortFieldName => 'Name';

  @override
  String get sortFieldSize => 'Size';

  @override
  String get moreActions => 'More actions';

  @override
  String get retryFailedAction => 'Retry failed';

  @override
  String retryingFailed(int count) {
    return 'Retrying $count failed download(s)';
  }

  @override
  String get pauseActiveAction => 'Pause active downloads';

  @override
  String get pauseActiveTooltip => 'Pause all active downloads';

  @override
  String get activeDownloadsPaused => 'Active downloads paused';

  @override
  String get startQueueAction => 'Start the queue';

  @override
  String get startQueueTooltip =>
      'Start all waiting, paused and failed downloads';

  @override
  String get queueStarted => 'Queue started';

  @override
  String get clearCompletedAction => 'Clear completed';

  @override
  String get clearCompletedDone => 'Completed downloads deleted';

  @override
  String get clearFailedAction => 'Clear failed';

  @override
  String get clearFailedDone => 'Failed downloads cleared';

  @override
  String get reduceEffects => 'Reduce visual effects';

  @override
  String get reduceEffectsDesc =>
      'Turns off blur and background animations. Smoother on modest PCs.';

  @override
  String get emptyLibraryHint => 'Press Ctrl+N and paste a video link.';

  @override
  String get clearSearchAndFilters => 'Clear search and filters';

  @override
  String get inspectorPlayMedia => 'Play media';

  @override
  String get inspectorSourceUrl => 'Source URL';

  @override
  String get inspectorLocalFile => 'Local file';

  @override
  String get urlCopied => 'URL copied to the clipboard';

  @override
  String get showInFolder => 'Show in folder';

  @override
  String get detailsAction => 'Details';

  @override
  String failedRetryBadge(int count) {
    return '$count failed · Retry';
  }

  @override
  String retryAllFailedTooltip(int count) {
    return 'Retry all failed downloads ($count)';
  }

  @override
  String get ageCheckRequired => 'Age verification required (18+)';

  @override
  String get ageCheckSeeSolutions => 'See solutions (18+)';

  @override
  String clearCompletedConfirm(int count) {
    return 'Delete $count completed download(s)?';
  }

  @override
  String get filesDeletedFromDisk =>
      'Their files will be deleted from your disk. This can\'t be undone.';

  @override
  String get archivePurgeSelect => 'Select';

  @override
  String get archivePurgeSelectTooltip =>
      'Select collections to delete their videos';

  @override
  String archivePurgeSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get archivePurgeAction => 'Delete their videos';

  @override
  String get archivePurgeMenu => 'Delete the downloaded videos';

  @override
  String archivePurgeTitle(int count) {
    return 'Delete the videos of $count collection(s)?';
  }

  @override
  String archivePurgeBody(int videos, int files) {
    return '$videos videos leave the archive and $files downloaded files are permanently deleted from your disk. The collections are removed.';
  }

  @override
  String archivePurgeKept(int count) {
    return '$count videos that are also in a collection you keep are kept.';
  }

  @override
  String archivePurgeDone(int files, int videos) {
    return '$files files deleted, $videos videos removed';
  }

  @override
  String archiveVideoTitle(String date) {
    return 'Video from $date';
  }

  @override
  String get settingsToolsSection => 'Tools';

  @override
  String get transferAddressTooltip =>
      'Your address on this Wi-Fi: other devices connect to it';

  @override
  String get designHeroTitle => 'What are we\ndownloading?';

  @override
  String get designPasteHint => 'Paste a YouTube, TikTok, Instagram, X… link';

  @override
  String get designDownload => 'Download';

  @override
  String get designClipboardFound => 'Link found in the clipboard';

  @override
  String designTodayCaption(String size) {
    return 'downloads · $size';
  }

  @override
  String get designInProgress => 'In progress';

  @override
  String get designPauseAll => 'Pause all';

  @override
  String get designResumeAll => 'Resume all';

  @override
  String designRemaining(String eta) {
    return '$eta left';
  }

  @override
  String get designQueue => 'Queue';

  @override
  String get designSeeAll => 'See all';

  @override
  String designStorageDrive(String drive) {
    return 'Storage · $drive';
  }

  @override
  String designFree(String size) {
    return '$size free';
  }

  @override
  String get designFilterAll => 'All';

  @override
  String get designFilterVideo => 'Video';

  @override
  String get designFilterAudio => 'Audio';

  @override
  String get designFilterImages => 'Images';

  @override
  String get designFailed => 'Failed';

  @override
  String get designNothingActive =>
      'Nothing is downloading. Paste a link to start.';

  @override
  String get designQueueEmpty => 'Nothing waiting';

  @override
  String get designLibraryEmpty => 'Your library is empty for now.';

  @override
  String get designArchivesTab => 'Archives';

  @override
  String get nocturneGreetingMorning => 'Good morning';

  @override
  String get nocturneGreetingAfternoon => 'Good afternoon';

  @override
  String get nocturneGreetingEvening => 'Good evening';

  @override
  String nocturneActiveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads in progress',
      one: '1 download in progress',
      zero: 'No downloads in progress',
    );
    return '$_temp0';
  }

  @override
  String get nocturneNext => 'Up next';

  @override
  String get nocturneRecent => 'Latest downloads';

  @override
  String nocturneSizeOf(String done, String total) {
    return '$done of $total';
  }

  @override
  String get nocturneStatsTitle => 'Your activity';

  @override
  String get nocturneStatDownloads => 'Downloads';

  @override
  String get nocturneStatVolume => 'Downloaded volume';

  @override
  String nocturneLastDays(int count) {
    return 'Last $count days';
  }

  @override
  String get nocturnePerDay => 'Downloads per day';

  @override
  String nocturneDaysShort(int count) {
    return '$count d';
  }

  @override
  String nocturneDaysAgo(int count) {
    return '$count days ago';
  }

  @override
  String get nocturneToday => 'today';

  @override
  String get nocturneBySource => 'By source';

  @override
  String get nocturneByFormat => 'By format';

  @override
  String get nocturneChange => 'Change';

  @override
  String get nocturneFileLayout => 'File layout';

  @override
  String get nocturneTokenSite => 'site';

  @override
  String get nocturneTokenCreator => 'creator';

  @override
  String get nocturneTokenTitle => 'title';

  @override
  String get nocturneAppearanceDesc => 'Pick TapLoad’s design.';

  @override
  String get nocturneToolsDesc => 'The tools that do the downloading.';

  @override
  String get nocturneDecrease => 'Decrease';

  @override
  String get nocturneIncrease => 'Increase';

  @override
  String get nocturneArchiveEyebrow => 'Local archive · TikTok';

  @override
  String nocturneWordVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'videos',
      one: 'video',
    );
    return '$_temp0';
  }

  @override
  String nocturneWordCollections(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'collections',
      one: 'collection',
    );
    return '$_temp0';
  }

  @override
  String nocturneWordFavorites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'favourites',
      one: 'favourite',
    );
    return '$_temp0';
  }

  @override
  String get nocturneSync => 'Sync';

  @override
  String get nocturneSyncing => 'Syncing…';

  @override
  String nocturneStopBatch(int done, int total) {
    return 'Stop · $done/$total';
  }

  @override
  String get nocturneDownloadAll => 'Download all';

  @override
  String get nocturneTabVideos => 'Videos';

  @override
  String get nocturneTabCollections => 'Collections';

  @override
  String get nocturneTabFavorites => 'Favourites';

  @override
  String get nocturneImport => 'Import';

  @override
  String get nocturneArchiveSearch => 'Search a video or a collection…';

  @override
  String get nocturneClear => 'Clear';

  @override
  String nocturneCountVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '1 video',
    );
    return '$_temp0';
  }

  @override
  String get nocturneSelectAll => 'Select all';

  @override
  String nocturneSelectedClear(int count) {
    return '$count selected · Clear';
  }

  @override
  String get nocturneDownloadSelection => 'Download selection';

  @override
  String get nocturneQueued => 'Videos added to the download queue.';

  @override
  String nocturneBatchSkipped(int done, int total, int skipped) {
    return '$done / $total ($skipped skipped)';
  }

  @override
  String get nocturneNoMatch => 'No video matches the active filters';

  @override
  String get nocturneResetFilters => 'Reset filters';

  @override
  String get nocturneFilters => 'Filters';

  @override
  String get nocturneTransferEyebrow => 'Local Wi-Fi';

  @override
  String get nocturneTransferTitle => 'Send to your phone';

  @override
  String get nocturneAllOptions => 'All options';

  @override
  String get nocturneSimpleView => 'Simple view';

  @override
  String get nocturneQrCaption => 'QR code';

  @override
  String get nocturneScanTitle => 'Open TapLoad on your phone and scan';

  @override
  String get nocturnePinLabel => 'PIN code';

  @override
  String get nocturneAddressLabel => 'Address';

  @override
  String get nocturneOnNetwork => 'On this Wi-Fi';

  @override
  String get nocturneNoTransfer => 'Nothing being sent';

  @override
  String get nocturneFilesToSend => 'Files to send';

  @override
  String get nocturneAddFolder => 'Folder…';

  @override
  String get nocturneAddFiles => 'Files…';

  @override
  String get nocturneTotalSelected => 'Total selected';

  @override
  String get nocturneZip => 'Compress as ZIP';

  @override
  String nocturneSendTo(String name) {
    return 'Send to $name';
  }

  @override
  String get nocturneRefreshDevices => 'Look for devices';

  @override
  String get nocturneClassicView => 'Classic view';

  @override
  String get nocturneCardsView => 'Card view';

  @override
  String get nocturneDone => 'Done';

  @override
  String get nocturnePurgeHint => 'Videos shared with a kept collection stay.';

  @override
  String get nocturneAllDownloaded => 'All downloaded';

  @override
  String nocturnePartDownloaded(int percent) {
    return '$percent% downloaded';
  }

  @override
  String studioItems(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString items',
      one: '1 item',
      zero: '0 items',
    );
    return '$_temp0';
  }

  @override
  String studioLiveCount(int count) {
    return '$count in progress';
  }

  @override
  String get studioPasteLink => 'Paste a link';

  @override
  String get studioColState => 'Status';

  @override
  String get studioAutoStart => 'Start automatically';

  @override
  String get studioChange => 'Change';

  @override
  String get studioTools => 'Download tools';

  @override
  String get studioChecking => 'Checking…';

  @override
  String get studioReplay => 'Replay';

  @override
  String get studioDecrease => 'Decrease';

  @override
  String get studioIncrease => 'Increase';

  @override
  String get studioStatsSubtitle =>
      'What you downloaded, from where and from whom.';

  @override
  String get studioStorage => 'Storage';

  @override
  String get studioChartTitle7 => 'Downloads · last 7 days';

  @override
  String get studioChartTitle30 => 'Downloads · last 30 days';

  @override
  String get studioDays7 => '7 d';

  @override
  String get studioDays30 => '30 d';

  @override
  String studioDaysAgo(int count) {
    return '$count d ago';
  }

  @override
  String get studioToday => 'today';

  @override
  String get studioBySource => 'By source';

  @override
  String get studioByFormat => 'By format';

  @override
  String get studioTopCreators => 'Top creators';

  @override
  String get studioPeriod => 'Period';

  @override
  String get studioTransferSubtitle =>
      'Send your files to your phone over local Wi-Fi, no cable, no cloud.';

  @override
  String get studioScanTitle => 'Open TapLoad on your phone and scan.';

  @override
  String get studioQrCode => 'QR code';

  @override
  String get studioPin => 'PIN code';

  @override
  String get studioAddress => 'Address';

  @override
  String get studioFilesToSend => 'Files to send';

  @override
  String get studioSelection => 'Selection';

  @override
  String get studioZip => 'Compress to ZIP';

  @override
  String get studioTarget => 'Recipient';

  @override
  String get studioChoose => 'Choose';

  @override
  String get studioAllOptions => 'All options';

  @override
  String get studioSimpleView => 'Simple view';

  @override
  String get studioTransferIssue => 'The transfer ran into a problem.';

  @override
  String get studioArchiveCap => 'Local archive · TikTok';

  @override
  String get studioArchiveTitle => 'My archive';

  @override
  String get studioSync => 'Sync';

  @override
  String get studioDownloadAll => 'Download all';

  @override
  String studioDownloadAllConfirm(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString videos not downloaded yet will be added to the queue.';
  }

  @override
  String get studioVideos => 'Videos';

  @override
  String get studioCollections => 'Collections';

  @override
  String get studioVideosUnit => 'videos';

  @override
  String get studioCollectionsUnit => 'collections';

  @override
  String get studioFavoritesUnit => 'favorites';

  @override
  String get studioDone => 'Done';

  @override
  String get studioPurgeNote =>
      'Videos shared with a kept collection are kept.';

  @override
  String get studioAllDownloaded => 'All downloaded';

  @override
  String get studioPartDownloaded => 'downloaded';

  @override
  String get studioToDownload => 'To download';

  @override
  String get terminalCommandHint => 'paste a URL';

  @override
  String get terminalEnterKey => 'Enter';

  @override
  String get terminalEnterDownload => 'download';

  @override
  String get terminalHelp => 'help';

  @override
  String get terminalAll => 'all';

  @override
  String get terminalActive => 'running';

  @override
  String get terminalDone => 'done';

  @override
  String get terminalFailed => 'failed';

  @override
  String terminalDesignLine(String id) {
    return 'design $id';
  }

  @override
  String terminalActiveCount(int count) {
    return '$count active';
  }

  @override
  String terminalQueuedCount(int count) {
    return '$count queued';
  }

  @override
  String terminalDownloadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads',
      one: '$count download',
    );
    return '$_temp0';
  }

  @override
  String get terminalLocalArchive => 'local archive';

  @override
  String terminalVideosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '$count video',
    );
    return '$_temp0';
  }

  @override
  String terminalCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count collections',
      one: '$count collection',
    );
    return '$_temp0';
  }

  @override
  String get terminalLocalWifi => 'local Wi-Fi';

  @override
  String get terminalSending => 'sending';

  @override
  String get terminalKeyFilters => 'filter the library';

  @override
  String get terminalKeyTools => 'statistics, transfer, archives';

  @override
  String get terminalKeySearch => 'search';

  @override
  String get terminalFlagLive => '--live';

  @override
  String get terminalFlagRecent => '--recent';

  @override
  String get terminalColState => 'state';

  @override
  String get terminalColTitle => 'title';

  @override
  String get terminalColSource => 'source';

  @override
  String get terminalColFormat => 'format';

  @override
  String get terminalStateOk => 'ok';

  @override
  String get terminalStateErr => 'err';

  @override
  String get terminalStateWait => 'wait';

  @override
  String get terminalStateRun => 'run';

  @override
  String get terminalFlagSummary => '--summary';

  @override
  String get terminalKpiDownloads => 'downloads';

  @override
  String get terminalKpiStorage => 'storage';

  @override
  String get terminalKpiToday => 'today';

  @override
  String get terminalKpiFree => 'free_space';

  @override
  String get terminalPeriod => 'period';

  @override
  String get terminalPeriod7 => '7 d';

  @override
  String get terminalPeriod30 => '30 d';

  @override
  String get terminalPeriod12 => '12 months';

  @override
  String get terminalFlagPeriod => '--period';

  @override
  String get terminalPerDay => 'downloads per day';

  @override
  String get terminalPerMonth => 'downloads per month';

  @override
  String terminalLastDays(int count) {
    return 'last $count days';
  }

  @override
  String terminalLastMonths(int count) {
    return 'last $count months';
  }

  @override
  String terminalDaysAgo(int count) {
    return 'd-$count';
  }

  @override
  String get terminalToday => 'today';

  @override
  String terminalMonthsAgo(int count) {
    return 'm-$count';
  }

  @override
  String get terminalThisMonth => 'this month';

  @override
  String get terminalFlagBySource => '--by source';

  @override
  String get terminalFlagByFormat => '--by format';

  @override
  String get terminalFlagTopCreators => '--top creators';

  @override
  String get terminalSections => 'sections';

  @override
  String get terminalSection => 'section';

  @override
  String get terminalFlagEdit => '--edit';

  @override
  String get terminalChangeFolder => 'change the folder';

  @override
  String get terminalAdjust => 'adjust';

  @override
  String get terminalCheckTools => 'check the tools';

  @override
  String get terminalToolOk => 'ok';

  @override
  String get terminalToolChecking => 'checking…';

  @override
  String get terminalToolMissing => 'missing';

  @override
  String get terminalToolUnchecked => 'not checked';

  @override
  String get terminalConfigComment => 'tapload configuration · edited live';

  @override
  String get terminalCfgAudioOnly => 'audio_only';

  @override
  String get terminalCfgAutoStart => 'auto_start';

  @override
  String get terminalCfgQuality => 'preferred_quality';

  @override
  String get terminalCfgFolder => 'folder';

  @override
  String get terminalCfgDesign => 'design';

  @override
  String get terminalCfgConcurrent => 'simultaneous_downloads';

  @override
  String get terminalCfgReduceEffects => 'reduce_effects';

  @override
  String get terminalChange => 'Change';

  @override
  String get terminalFlagArchive => '--archive';

  @override
  String get terminalTabVideos => 'videos';

  @override
  String get terminalTabCollections => 'collections';

  @override
  String get terminalTabFavorites => 'favorites';

  @override
  String get terminalTabLikes => 'likes';

  @override
  String get terminalFinish => 'done';

  @override
  String get terminalFlagCollections => '--collections';

  @override
  String get terminalFlagVideos => '--videos';

  @override
  String terminalSuggestions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sorting suggestions',
      one: '$count sorting suggestion',
    );
    return '$_temp0';
  }

  @override
  String get terminalReview => 'review';

  @override
  String get terminalPurgeNote =>
      'videos shared with a kept collection are kept';

  @override
  String get terminalSelection => 'selection';

  @override
  String get terminalRightClick => 'right-click';

  @override
  String get terminalActions => 'actions';

  @override
  String terminalDownloadedOf(int done, int total) {
    return '$done / $total videos downloaded';
  }

  @override
  String get terminalDownloadAll => 'Download all';

  @override
  String get terminalAllDownloaded => 'all downloaded';

  @override
  String terminalDownloadedPct(int percent) {
    return '$percent% downloaded';
  }

  @override
  String get terminalToDownload => 'to download';

  @override
  String terminalVidCount(int count) {
    return '$count vid.';
  }

  @override
  String get terminalAllCollections => 'all collections';

  @override
  String terminalDownloadSelection(int count) {
    return 'Download selection ($count)';
  }

  @override
  String get terminalCopyLink => 'Copy link';

  @override
  String get terminalOpenBrowser => 'Open in browser';

  @override
  String terminalApply(int count) {
    return 'Apply ($count)';
  }

  @override
  String get terminalFlagWifi => '--wifi';

  @override
  String get terminalFlagSelect => '--select';

  @override
  String get terminalFlagStatus => '--status';

  @override
  String get terminalFlagPeers => '--devices';

  @override
  String get terminalPin => 'pin';

  @override
  String get terminalAddress => 'address';

  @override
  String get terminalScanHint => 'Open TapLoad on your phone and scan';

  @override
  String get terminalDevice => 'device';

  @override
  String get terminalOnline => 'online';

  @override
  String get terminalBroadcast => 'announce';

  @override
  String get terminalCheckAll => 'check all';

  @override
  String get terminalAddFiles => 'add';

  @override
  String get terminalClearPayload => 'Clear';

  @override
  String get terminalZipKey => 'zip_archive';

  @override
  String get terminalOnlyNewKey => 'only_new';

  @override
  String get terminalTotal => 'total';

  @override
  String get terminalNoTransfer => 'nothing being sent';

  @override
  String get pastilleGreetingMorning => 'Good morning';

  @override
  String get pastilleGreetingEvening => 'Good evening';

  @override
  String pastilleHomeBusy(String greeting) {
    return '$greeting, all running.';
  }

  @override
  String pastilleHomeIdle(String greeting) {
    return '$greeting, all quiet.';
  }

  @override
  String pastilleOneOf(int index, int total) {
    return '$index of $total';
  }

  @override
  String get pastilleQuickLink => 'Quick link';

  @override
  String pastilleClipboard(String url) {
    return 'Clipboard: $url';
  }

  @override
  String get pastilleAdded => 'Added ✓';

  @override
  String get pastilleSpeed => 'Speed';

  @override
  String get pastilleStorage => 'Storage';

  @override
  String pastilleActivity(String month) {
    return 'Activity · $month';
  }

  @override
  String pastilleTodayCount(int count) {
    return '$count today';
  }

  @override
  String get pastilleThisMonth => 'this month';

  @override
  String pastilleNext(String title) {
    return 'Next: $title';
  }

  @override
  String get pastilleRecent => 'Recent';

  @override
  String pastilleTotal(int count) {
    return '$count in total';
  }

  @override
  String get pastilleAllLibrary => 'Whole library';

  @override
  String get pastilleNothingYet => 'Nothing finished yet';

  @override
  String get pastilleLibraryTitle => 'Your whole library.';

  @override
  String get pastilleStatsTitle => 'Your activity, in dots.';

  @override
  String get pastilleDownloads => 'Downloads';

  @override
  String get pastilleSinceStart => 'since the start';

  @override
  String get pastilleVolume => 'Volume';

  @override
  String get pastilleDownloadedTotal => 'downloaded in total';

  @override
  String get pastilleLast7 => 'last 7 days';

  @override
  String get pastilleLast30 => 'last 30 days';

  @override
  String get pastilleDownloadsWord => 'downloads';

  @override
  String pastilleChartTitle(String period) {
    return 'Downloads · $period';
  }

  @override
  String get pastillePeriod7 => '7 d';

  @override
  String get pastillePeriod30 => '30 d';

  @override
  String pastilleDaysAgo(int days) {
    return 'd-$days';
  }

  @override
  String get pastilleTodayShort => 'today';

  @override
  String get pastilleByFormat => 'By format';

  @override
  String get pastilleBySource => 'By source';

  @override
  String get pastilleSettingsEyebrow => 'settings';

  @override
  String get pastilleMoreSettings => 'More settings';

  @override
  String get pastilleChange => 'Change';

  @override
  String get pastilleAppDesign => 'App design';

  @override
  String get pastilleConcurrentLess => 'One fewer simultaneous download';

  @override
  String get pastilleConcurrentMore => 'One more simultaneous download';

  @override
  String get pastilleReduceEffects => 'Reduce effects';

  @override
  String get pastilleSystemTools => 'System · tools';

  @override
  String get pastilleToolReady => 'ready';

  @override
  String get pastilleToolChecking => 'checking…';

  @override
  String get pastilleToolUnchecked => 'not checked';

  @override
  String get pastilleRepair => 'Check and repair';

  @override
  String get pastilleArchiveEyebrow => 'TikTok archives';

  @override
  String get pastilleArchiveTitle => 'Your archive, sorted.';

  @override
  String get pastilleSync => 'Sync';

  @override
  String get pastilleDownloadAll => 'Download all';

  @override
  String pastilleBatchStop(int done, int total) {
    return '$done / $total · Stop';
  }

  @override
  String get pastilleDemoDownload => 'Demo mode: download simulated.';

  @override
  String get pastilleArchiveVideos => 'Videos';

  @override
  String get pastilleArchiveCollections => 'Collections';

  @override
  String get pastilleArchiveFavorites => 'Favorites';

  @override
  String get pastilleDone => 'Done';

  @override
  String get pastilleMoreActions => 'More actions';

  @override
  String get pastilleDetailedView => 'Detailed collections view';

  @override
  String get pastilleInArchive => 'in the archive';

  @override
  String get pastilleByTheme => 'sorted by theme';

  @override
  String get pastilleKeptOnTikTok => 'saved on TikTok';

  @override
  String get pastilleVideosLabel => 'videos in the archive';

  @override
  String get pastilleFavoritesLabel => 'favorites';

  @override
  String get pastilleVideosText =>
      'Every video of your archive, sorted by collection. Open the Collections tab to choose what to keep on this PC.';

  @override
  String get pastilleFavoritesText =>
      'The videos you saved as favorites on TikTok. “Download all” fetches them with the rest of the archive.';

  @override
  String get pastilleLocalArchive => 'Local archive';

  @override
  String pastilleLikes(int count) {
    return '$count likes';
  }

  @override
  String get pastilleSharedKept => 'Videos shared with a kept collection stay.';

  @override
  String get pastilleNoCollections => 'No collections found';

  @override
  String get pastilleAllDownloaded => 'All downloaded';

  @override
  String pastillePercentDownloaded(int percent) {
    return '$percent% downloaded';
  }

  @override
  String get pastilleToDownload => 'To download';

  @override
  String get pastilleVideosWord => 'videos';

  @override
  String get pastilleOneDotTen => '1 dot = 10 videos';

  @override
  String get pastilleSeeCollections => 'See collections';

  @override
  String get pastilleArchiveSearch => 'Search a video or a collection…';

  @override
  String pastilleVideoCount(int count) {
    return '$count videos';
  }

  @override
  String get pastilleSelectAll => 'Select all';

  @override
  String pastilleClearSelection(int count) {
    return '$count selected · Clear';
  }

  @override
  String pastilleBatchProgress(int done, int total) {
    return 'Running ($done/$total)';
  }

  @override
  String get pastilleDownloadSelection => 'Download selection';

  @override
  String get pastilleQueued => 'Videos added to the download queue.';

  @override
  String get pastilleNoVideoMatch => 'No video matches the active filters';

  @override
  String get pastilleResetFilters => 'Reset filters';

  @override
  String get pastilleTransferEyebrow => 'transfer over local Wi-Fi';

  @override
  String get pastilleTransferTitle => 'Send to your phone.';

  @override
  String get pastilleConnection => 'Connection';

  @override
  String get pastilleQrCode => 'QR code';

  @override
  String get pastillePinCode => 'PIN code';

  @override
  String get pastilleScanHint => 'Open TapLoad on your phone and scan.';

  @override
  String get pastilleTransferInFlight => 'Transfer in progress';

  @override
  String pastilleTo(String name) {
    return 'to $name';
  }

  @override
  String get pastilleLocalWifi => 'Local Wi-Fi';

  @override
  String get pastilleNoTransfer => 'No transfer in progress';

  @override
  String get pastilleConnectedDevice => 'Connected device';

  @override
  String get pastilleConnected => 'connected';

  @override
  String get pastilleNoDevice => 'no device chosen';

  @override
  String get pastilleFilesToSend => 'Files to send';

  @override
  String get pastilleCreator => 'Creator';

  @override
  String get pastilleFolder => 'Folder';

  @override
  String get pastilleFile => 'File';

  @override
  String get pastilleAddFiles => 'Add files';

  @override
  String get pastilleAddFolder => 'Add a folder';

  @override
  String get pastilleSelection => 'Selection';

  @override
  String get pastilleZip => 'Compress to ZIP';

  @override
  String get pastilleMoreOptions => 'More options';

  @override
  String get porcelaineSpace => 'Space';

  @override
  String get porcelaineSettingsTab => 'Settings';

  @override
  String get porcelaineEdit => 'Edit';

  @override
  String get porcelaineDone => 'Done';

  @override
  String get porcelaineReset => 'Reset';

  @override
  String get porcelaineAddWidget => 'Add a widget';

  @override
  String get porcelaineGoodMorning => 'Hello.';

  @override
  String get porcelaineGoodEvening => 'Good evening.';

  @override
  String get porcelaineIdle => 'nothing downloading';

  @override
  String porcelaineActiveNow(int count, String speed) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads running',
      one: '1 download running',
    );
    return '$_temp0, $speed';
  }

  @override
  String get porcelaineEditHint =>
      'Drag a card to move it · pull the corner to resize it';

  @override
  String get porcelaineQuickLink => 'Quick link';

  @override
  String get porcelaineSpeed => 'Speed';

  @override
  String get porcelaineStorage => 'Storage';

  @override
  String get porcelaineRecent => 'Recent';

  @override
  String get porcelaineDescActive => 'Progress of what is downloading.';

  @override
  String get porcelaineDescPaste => 'Paste and start in one click.';

  @override
  String get porcelaineDescSpeed => 'Live speed and its history.';

  @override
  String get porcelaineDescStorage => 'Free space and what fills it.';

  @override
  String get porcelaineDescRecent => 'Your latest downloads.';

  @override
  String get porcelaineDescQueue => 'What starts next.';

  @override
  String get porcelaineSizeSmall => 'Small';

  @override
  String get porcelaineSizeMedium => 'Medium';

  @override
  String get porcelaineSizeLarge => 'Large';

  @override
  String get porcelaineSizeSmallShort => 'S';

  @override
  String get porcelaineSizeMediumShort => 'M';

  @override
  String get porcelaineSizeLargeShort => 'L';

  @override
  String porcelaineSizeLabel(String size) {
    return 'Size $size';
  }

  @override
  String get porcelaineMoveBack => 'Move back';

  @override
  String get porcelaineMoveForward => 'Move forward';

  @override
  String porcelaineRemoveWidget(String name) {
    return 'Remove the $name widget';
  }

  @override
  String porcelaineWidgetOptions(String name) {
    return '$name widget options';
  }

  @override
  String get porcelaineResizeHint => 'Pull to resize';

  @override
  String porcelaineRemoved(String name) {
    return '“$name” removed';
  }

  @override
  String get porcelaineCatalogHint =>
      'It lands at the end of your space, at its suggested size.';

  @override
  String get porcelaineAlreadyThere => 'Already in your space';

  @override
  String porcelaineAddAt(String size) {
    return 'Add · $size';
  }

  @override
  String get porcelaineEmptyTitle => 'Your space is empty';

  @override
  String get porcelaineEmptyBody =>
      'Add the widgets you need: progress, quick link, speed, storage…';

  @override
  String get porcelainePaste => 'Paste';

  @override
  String get porcelainePasteAndDownload => 'Paste and download';

  @override
  String get porcelainePasteHint => 'Paste a link…';

  @override
  String get porcelaineAdded => 'Added ✓';

  @override
  String get porcelaineAddedShort => 'Added';

  @override
  String porcelaineClipboard(String url) {
    return 'Clipboard: $url';
  }

  @override
  String get porcelaineClipboardTitle => 'Link in the clipboard';

  @override
  String get porcelaineClipboardNone => 'No link in the clipboard';

  @override
  String get porcelaineFormatAuto => 'Auto';

  @override
  String get porcelaineFormatAudio => 'Audio only';

  @override
  String get porcelaineMoreOptions => 'More options…';

  @override
  String porcelaineSpeedNow(String unit) {
    return '$unit right now';
  }

  @override
  String get porcelainePeak => 'Peak';

  @override
  String get porcelaineAverage => 'Average';

  @override
  String porcelaineFreeUnit(String unit) {
    return '$unit free';
  }

  @override
  String get porcelaineHeaviest => 'Largest';

  @override
  String get porcelaineFreeUp => 'Free up space';

  @override
  String get porcelaineWholeLibrary => 'Whole library';

  @override
  String get porcelaineWaiting => 'waiting';

  @override
  String get porcelaineStatsDownloads => 'Downloads';

  @override
  String get porcelaineStatsVolume => 'Downloaded volume';

  @override
  String get porcelaineStatsDownloadsUnit => 'downloads';

  @override
  String porcelaineStatsChartTitle(String period) {
    return 'Downloads · $period';
  }

  @override
  String get porcelaineLast30Days => 'Last 30 days';

  @override
  String porcelaineDaysShort(int days) {
    return '$days d';
  }

  @override
  String porcelaineDaysAgo(int days) {
    return '$days d ago';
  }

  @override
  String get porcelaineTodayAxis => 'today';

  @override
  String get porcelaineBySource => 'By source';

  @override
  String get porcelaineByFormat => 'By format';

  @override
  String get porcelaineTopCreators => 'Top creators';

  @override
  String get porcelaineSettingsGeneralDesc => 'How TapLoad behaves day to day.';

  @override
  String get porcelaineAutoStart => 'Start automatically';

  @override
  String get porcelaineChange => 'Change';

  @override
  String get porcelaineParallelDownloads => 'Simultaneous downloads';

  @override
  String get porcelaineOneLess => 'One less';

  @override
  String get porcelaineOneMore => 'One more';

  @override
  String get porcelaineReduceEffects => 'Reduce effects';

  @override
  String get porcelaineReduceEffectsHint =>
      'Fewer animations, handy on a modest PC.';

  @override
  String porcelaineDesignActive(String name) {
    return '$name active';
  }

  @override
  String get porcelaineToolReady => 'Ready';

  @override
  String get porcelaineToolChecking => 'Checking…';

  @override
  String get porcelaineToolUnchecked => 'Not checked';

  @override
  String get porcelaineTransferTitle => 'To your phone';

  @override
  String get porcelaineTransferSubtitle =>
      'Over local Wi-Fi, no cable, no cloud.';

  @override
  String get porcelaineSimpleView => 'Simple view';

  @override
  String get porcelaineConnection => 'Connection';

  @override
  String get porcelaineScanTitle => 'Open TapLoad on your phone and scan';

  @override
  String get porcelaineScanHint => 'Or type the PIN and the address by hand.';

  @override
  String get porcelaineQrCode => 'QR code';

  @override
  String get porcelainePinCode => 'PIN code';

  @override
  String get porcelaineAddress => 'Address';

  @override
  String get porcelaineConnectedDevice => 'Connected device';

  @override
  String get porcelaineConnected => 'Connected';

  @override
  String get porcelaineTransferInProgress => 'Transfer in progress';

  @override
  String porcelaineToDevice(String name) {
    return 'to $name';
  }

  @override
  String get porcelaineFilesToSend => 'Files to send';

  @override
  String porcelaineVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '1 video',
    );
    return '$_temp0';
  }

  @override
  String get porcelaineCompressZip => 'Compress as ZIP';

  @override
  String get porcelaineSelectedTotal => 'Selected total';

  @override
  String get porcelaineNearbyDevices => 'Nearby devices';

  @override
  String get porcelaineRecipient => 'Recipient';

  @override
  String get porcelaineSearchDevices => 'Search';

  @override
  String get porcelaineAllTransferTools => 'All tools';

  @override
  String get porcelaineLocalArchive => 'Local archive';

  @override
  String get porcelaineArchiveVideos => 'videos';

  @override
  String get porcelaineArchiveCollections => 'collections';

  @override
  String get porcelaineArchiveFavorites => 'favorites';

  @override
  String get porcelaineArchiveVideosTab => 'Videos';

  @override
  String get porcelaineArchiveCollectionsTab => 'Collections';

  @override
  String get porcelaineArchiveFavoritesTab => 'Favorites';

  @override
  String get porcelaineArchiveKeptHint =>
      'Videos shared with a collection you keep are kept.';

  @override
  String get porcelaineSync => 'Sync';

  @override
  String porcelaineDownloadSelection(int count) {
    return 'Download ($count)';
  }

  @override
  String get porcelaineDownloadSelectionNone => 'Download selection';

  @override
  String get porcelaineSelectFirst => 'Tick videos in the list first.';

  @override
  String get signalStatsVolume => 'Downloaded volume';

  @override
  String signalStatsLastDays(int count) {
    return 'Last $count days';
  }

  @override
  String signalStatsPeriodDays(int count) {
    return '$count d';
  }

  @override
  String signalStatsDaysAgo(int count) {
    return '$count d ago';
  }

  @override
  String get signalStatsTodayAxis => 'today';

  @override
  String get signalStatsByFormat => 'By format';

  @override
  String get signalStatsInVideo => 'video';

  @override
  String get signalStatsTopCreators => 'Top creators';

  @override
  String get signalStatsNoCreators => 'No creators yet.';

  @override
  String get signalSettingsGeneralHint => 'What TapLoad does by default.';

  @override
  String get signalSettingsChange => 'Change';

  @override
  String get signalSettingsDesignTitle => 'Appearance · design';

  @override
  String signalSettingsCurrentDesign(String name) {
    return 'Current: $name';
  }

  @override
  String get signalSettingsToolsTitle => 'System · tools';

  @override
  String get signalSettingsLess => 'One fewer';

  @override
  String get signalSettingsMore => 'One more';

  @override
  String get signalArchiveLocal => 'Local archive';

  @override
  String signalArchiveDownloaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos already downloaded',
      one: '$count video already downloaded',
      zero: 'Nothing downloaded yet',
    );
    return '$_temp0';
  }

  @override
  String get signalArchiveVideosTab => 'Videos';

  @override
  String get signalArchiveCollectionsTab => 'Collections';

  @override
  String get signalArchiveSync => 'Sync';

  @override
  String get signalArchiveDownloadAll => 'Download all';

  @override
  String signalArchiveConfirmAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Download $count videos?',
      one: 'Download $count video?',
    );
    return '$_temp0';
  }

  @override
  String get signalArchiveConfirmAllBody =>
      'Those not downloaded yet join the queue.';

  @override
  String get signalArchiveAllDone => 'All downloaded';

  @override
  String get signalArchiveNotDownloaded => 'Not downloaded';

  @override
  String get signalArchiveSharedKept =>
      'Videos shared with a kept collection stay.';

  @override
  String get signalArchiveCardView => 'Back to cards';

  @override
  String get signalArchiveDownloadSelection => 'Download selection';

  @override
  String get signalTransferWifi => 'On the local Wi-Fi';

  @override
  String get signalTransferTitle => 'Send to your phone';

  @override
  String get signalTransferScanHint => 'Open TapLoad on your phone and scan.';

  @override
  String get signalTransferCode => 'Or type the code';

  @override
  String get signalTransferTarget => 'Destination';

  @override
  String get signalTransferReachable => 'Reachable';

  @override
  String get signalTransferFiles => 'Files to send';

  @override
  String get signalTransferTotal => 'Selected total';

  @override
  String get signalTransferInProgress => 'Transfer in progress';

  @override
  String signalTransferTo(String name) {
    return 'to $name';
  }

  @override
  String get signalTransferPickDevice => 'Pick the device in the Devices list.';

  @override
  String porcelaineSelectedCollections(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
      zero: 'Nothing selected',
    );
    return '$_temp0';
  }

  @override
  String get porcelaineNotDownloadedYet => 'Not downloaded yet';

  @override
  String get terminalEmptyTitle => 'nothing downloaded yet';

  @override
  String get terminalEmptyBody =>
      'Paste a link in the command bar above, or start a new download.';

  @override
  String terminalNoMatch(String query) {
    return 'grep: \"$query\": no matching line';
  }

  @override
  String get terminalNoMatchFilters => 'no line matches the filters';

  @override
  String get terminalLoading => 'reading the library…';

  @override
  String get terminalLoadError => 'could not read the library';

  @override
  String terminalFailedSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count failed downloads',
      one: '$count failed download',
    );
    return '$_temp0';
  }

  @override
  String get terminalFinished => 'done';

  @override
  String terminalFinishedIn(String size, String duration) {
    return '$size in $duration';
  }

  @override
  String get terminalStatsEmpty => 'no statistics yet';

  @override
  String get terminalStatsEmptyBody =>
      'Numbers show up after your first finished download.';

  @override
  String get terminalNoPeers => 'no device found on this network';

  @override
  String get terminalArchiveEmpty => 'no archive imported';

  @override
  String get terminalArchiveEmptyBody =>
      'Import your TikTok data export to browse your favorites, likes and collections.';

  @override
  String get pastilleEmptyTitle => 'Nothing here, yet.';

  @override
  String get pastilleEmptyBody =>
      'Paste a YouTube, TikTok, Instagram or X link: every download fills this grid, dot by dot.';

  @override
  String pastilleNoResultsTitle(String query) {
    return 'No results for “$query”';
  }

  @override
  String get pastilleNoResultsFilters => 'No download matches these filters';

  @override
  String get pastilleNoResultsBody =>
      'Check the spelling or widen the filters.';

  @override
  String get pastilleLoadErrorTitle => 'The library could not load.';

  @override
  String get pastilleLoadErrorBody =>
      'Your files are still on disk. Try again in a moment.';

  @override
  String pastilleRetryFailed(int count) {
    return 'Retry failed ($count)';
  }

  @override
  String get pastilleLoading => 'Loading the library…';

  @override
  String get pastilleFinished => 'Done';

  @override
  String pastilleFailedIdle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads failed',
      one: 'One download failed',
    );
    return '$_temp0';
  }

  @override
  String get pastilleStatsEmptyTitle => 'No dots yet.';

  @override
  String get pastilleStatsEmptyBody =>
      'Every finished download adds a bar here, day after day.';

  @override
  String get studioEmptyTitle => 'Your library is empty.';

  @override
  String get studioEmptyBody =>
      'Copy a video link, then paste it here. Ctrl+N also starts a new download.';

  @override
  String studioNoResultsFor(String query) {
    return 'Nothing matches “$query”.';
  }

  @override
  String get studioNoResultsHint => 'Check the spelling or remove a filter.';

  @override
  String get studioLoadErrorTitle => 'The library couldn’t be loaded.';

  @override
  String get studioLoadErrorBody =>
      'Your files are untouched. Try again in a moment.';

  @override
  String studioFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads failed',
      one: '1 download failed',
    );
    return '$_temp0';
  }

  @override
  String studioRetryFailed(int count) {
    return 'Retry failed ($count)';
  }

  @override
  String get studioNoDevicesTitle => 'No device nearby';

  @override
  String get studioNoStatsTitle => 'No stats yet';

  @override
  String get studioNoStatsBody =>
      'They’ll show up here after your first download.';

  @override
  String get nocturneEmptyTitle => 'Your library is waiting';

  @override
  String get nocturneEmptyBody =>
      'Paste a YouTube, TikTok, Instagram or X link: TapLoad downloads it and keeps it here.';

  @override
  String get nocturneNoResultsTitle => 'No results';

  @override
  String nocturneNoResultsQuery(String query) {
    return 'Nothing matches “$query” with these filters.';
  }

  @override
  String get nocturneNoResultsFilters => 'Nothing matches the active filters.';

  @override
  String get nocturneClearSearchFilters => 'Clear search and filters';

  @override
  String get nocturneLoadErrorTitle => 'The library could not be loaded';

  @override
  String get nocturneLoadErrorBody =>
      'Your files are safe. Try again in a moment.';

  @override
  String nocturneFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads failed',
      one: '1 download failed',
    );
    return '$_temp0';
  }

  @override
  String get nocturneStatsEmptyTitle => 'No statistics yet';

  @override
  String get nocturneStatsEmptyBody =>
      'Your numbers will show up here after your first download.';

  @override
  String get nocturneArchiveEmptyTitle => 'No archive imported yet';

  @override
  String get nocturneArchiveEmptyBody =>
      'Import the JSON export of your TikTok favorites or sync your collections through the extension. Nothing downloads without you.';

  @override
  String get nocturneArchiveImportJson => 'Choose a JSON file';

  @override
  String get nocturneArchiveSyncHint =>
      'To sync, open TikTok in a browser with the extension installed, then come back here.';

  @override
  String get porcelaineEmptyLibTitle =>
      'Your space is waiting for its first link.';

  @override
  String get porcelaineEmptyLibBody =>
      'Paste a video, music or image link: your widgets fill up as downloads finish.';

  @override
  String get porcelaineNoResultsTitle => 'Nothing matches.';

  @override
  String porcelaineNoResultsQuery(String query) {
    return 'No download for “$query”.';
  }

  @override
  String get porcelaineNoResultsFilters => 'No download matches these filters.';

  @override
  String get porcelaineLoadingLibrary => 'Loading your library…';

  @override
  String get porcelaineLoadErrorTitle => 'The library could not open.';

  @override
  String get porcelaineLoadErrorBody =>
      'Your files are safe on disk. Try again in a moment.';

  @override
  String porcelaineFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads failed',
      one: '1 download failed',
    );
    return '$_temp0';
  }

  @override
  String porcelaineRetryFailedCount(int count) {
    return 'Retry failed ($count)';
  }

  @override
  String get porcelaineNothingActiveTitle => 'Nothing running';

  @override
  String get porcelaineUnavailable => 'Unavailable right now';

  @override
  String get signalEmptyTitle => 'Your first download starts here.';

  @override
  String get signalEmptyBody =>
      'Copy a YouTube, TikTok, Instagram or X link and paste it above: the video lands here, ready to watch.';

  @override
  String get signalEmptyAction => 'Paste a link';

  @override
  String get signalLoadErrorTitle => 'The library could not load.';

  @override
  String get signalLoadErrorBody =>
      'Your files are still on disk. Try again to read the list.';

  @override
  String get signalNoResultsTitle => 'No results';

  @override
  String signalNoResultsQuery(String query) {
    return 'Nothing matches “$query”.';
  }

  @override
  String get signalNoResultsFilters => 'Nothing matches these filters.';

  @override
  String get signalClearFilters => 'Clear search and filters';

  @override
  String signalFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads failed',
      one: '$count download failed',
    );
    return '$_temp0';
  }

  @override
  String signalRetryFailed(int count) {
    return 'Retry failed ($count)';
  }

  @override
  String get signalStatsEmptyTitle => 'No stats yet.';

  @override
  String get signalStatsEmptyBody =>
      'Your volumes, sources and creators will show here after your first download.';

  @override
  String get signalTransferNoDevicesHint =>
      'Open TapLoad on the phone, on the same Wi-Fi, or look for it on the network.';

  @override
  String get signalArchiveEmptyTitle => 'No archive imported yet.';

  @override
  String get signalArchiveEmptyBody =>
      'Import the JSON export of your TikTok favorites: your collections and liked videos show up here, ready to download.';

  @override
  String get signalArchiveImport => 'Choose a JSON file';

  @override
  String get signalArchiveSyncHint =>
      'Sync goes through the extension, in a browser open on TikTok.';

  @override
  String get archiveDeskIntro =>
      'Import your TikTok favorites list, find a video by collection or search, then download it when you need it. This page never downloads anything on its own.';

  @override
  String get archiveDeskImportTitle => 'Import a TikTok export';

  @override
  String get archiveDeskImportBody =>
      'Choose the JSON file exported from TikTok to load your favorites and likes.';

  @override
  String get archiveDeskPickJson => 'Choose a JSON file';

  @override
  String get archiveDeskSyncTitle => 'Sync collections';

  @override
  String get archiveDeskSyncConnected =>
      'The extension fetches the videos of your collections from an open TikTok page.';

  @override
  String get archiveDeskSyncDisconnected =>
      'Open TikTok in a browser where the TapLoad extension is installed, then come back here.';

  @override
  String get archiveDeskSyncing => 'Syncing…';

  @override
  String get archiveDeskSyncAction => 'Sync my collections';

  @override
  String get archiveDeskSyncManual =>
      'Sync is manual. To refresh your collections, keep TikTok open in the browser and run it again here.';

  @override
  String terminalLogInit(String id) {
    return 'Initialized download $id';
  }

  @override
  String get terminalLogStarted => 'Download started…';

  @override
  String get terminalLogDone => 'Download completed.';

  @override
  String get terminalLogCanceled => 'Download canceled.';

  @override
  String get terminalClearFilters => 'clear';

  @override
  String get terminalFeedNavigate => 'next video';

  @override
  String get terminalArchiveIndexing =>
      'reading and indexing the TikTok catalog…';

  @override
  String get terminalArchiveIndexingNote =>
      'runs in the background, the app stays usable';

  @override
  String get terminalExtensionOnline => 'extension connected';

  @override
  String get terminalExtensionOffline => 'extension not connected';

  @override
  String get nocturneBadgeFavorite => 'Favorite';

  @override
  String get nocturneBadgeLike => 'Like';

  @override
  String get nocturneOpenInBrowser => 'Open in browser';

  @override
  String get nocturneLinkCopied => 'Link copied';

  @override
  String nocturneDemoClip(String film, int number) {
    return '$film · clip $number';
  }

  @override
  String get nocturneAllCollections => 'All collections';

  @override
  String nocturneDownloadStarted(String id) {
    return 'Download started: $id';
  }

  @override
  String nocturneFolderDownloading(int count) {
    return 'Downloading the folder’s $count videos…';
  }

  @override
  String get nocturneShowCovers => 'Show covers';

  @override
  String get nocturneShowFolders => 'Show folders';

  @override
  String get nocturneSyncIncomplete =>
      'Sync incomplete. The last reliable state is kept.';

  @override
  String nocturneSyncIncompleteReason(String reason) {
    return 'Sync incomplete: $reason';
  }

  @override
  String nocturneSuggestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count classification suggestions to review',
      one: '1 classification suggestion to review',
    );
    return '$_temp0';
  }

  @override
  String nocturneSuggestionsReview(int count) {
    return 'Review ($count)';
  }

  @override
  String get nocturneSuggestionsApplying => 'Sorting…';

  @override
  String get nocturneSuggestionsTitle => 'Review the suggestions';

  @override
  String get nocturneSuggestionsHint =>
      'Tick the videos to file. Nothing changes until you apply.';

  @override
  String nocturneSuggestionVideo(String id) {
    return 'Video $id';
  }

  @override
  String get nocturneReasonPartial => 'Incomplete sync result';

  @override
  String get nocturneReasonDate => 'Date close to confirmed videos';

  @override
  String get nocturneReasonImported => 'Old mapping file';

  @override
  String get nocturneReasonOther => 'Old classification to check';

  @override
  String nocturneSuggestionsSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
    );
    return '$_temp0';
  }

  @override
  String get nocturneSuggestionsApply => 'Apply';

  @override
  String nocturneSuggestionsApplied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suggestions added to the collections.',
      one: '1 suggestion added to the collections.',
    );
    return '$_temp0';
  }

  @override
  String nocturneSuggestionsFailed(String error) {
    return 'Couldn’t apply these suggestions: $error';
  }

  @override
  String get nocturneClose => 'Close';

  @override
  String get nocturneArchiveLoadingHint =>
      'Reading in the background: the app stays usable.';

  @override
  String nocturneLogInit(String id) {
    return 'Download prepared: $id';
  }

  @override
  String get nocturneLogStarted => 'Download started…';

  @override
  String get nocturneLogCompleted => 'Download completed.';

  @override
  String get nocturneLogCanceled => 'Download canceled.';

  @override
  String get signalArchiveFavorite => 'Favorite';

  @override
  String get signalArchiveLiked => 'Liked';

  @override
  String get signalArchiveOpenInBrowser => 'Open in the browser';

  @override
  String get signalArchiveSearchCollection => 'Search collections';

  @override
  String get signalArchiveAllCollections => 'All collections';

  @override
  String get signalArchiveResetMenu => 'Remove the videos from this collection';

  @override
  String get signalArchiveResetTitle => 'Reset the collection';

  @override
  String signalArchiveResetBody(int count, String name) {
    return 'Remove the $count videos from “$name”? The videos and their other collections are kept.';
  }

  @override
  String get signalArchiveResetAction => 'Reset';

  @override
  String signalArchiveResetDone(String name) {
    return 'Removed the collection from “$name”. The videos are kept.';
  }

  @override
  String get signalArchiveDeleteMenu => 'Delete permanently';

  @override
  String get signalArchiveDeleteTitle => 'Delete the collection';

  @override
  String signalArchiveDeleteBody(int count, String name) {
    return 'Delete the collection “$name” permanently? Its $count videos stay on disk but no longer belong to it.';
  }

  @override
  String signalArchiveDeleteDone(String name) {
    return 'Collection “$name” deleted.';
  }

  @override
  String get pastilleArcFilters => 'Filters';

  @override
  String get pastilleArcClear => 'Clear';

  @override
  String get pastilleArcType => 'Video type';

  @override
  String get pastilleArcAll => 'All';

  @override
  String get pastilleArcLikes => 'Likes';

  @override
  String get pastilleArcYear => 'Year';

  @override
  String pastilleArcCollections(int count) {
    return 'Collections ($count)';
  }

  @override
  String get pastilleArcCollectionSearch => 'Search a collection';

  @override
  String get pastilleArcFavoriteTag => 'Favorite';

  @override
  String get pastilleArcLikeTag => 'Like';

  @override
  String get pastilleArcCopyLink => 'Copy link';

  @override
  String get pastilleArcLinkCopied => 'Link copied';

  @override
  String get pastilleArcOpenBrowser => 'Open in browser';

  @override
  String pastilleArcDemoClip(String film, int number) {
    return '$film · clip $number';
  }

  @override
  String get pastilleArcAllCollections => 'All collections';

  @override
  String get pastilleArcRemoveFromCollection =>
      'Remove the videos from this collection';

  @override
  String get pastilleArcResetTitle => 'Reset the collection';

  @override
  String pastilleArcResetBody(int count, String name) {
    return 'Remove the $count videos from “$name”? The videos and their other collections are kept.';
  }

  @override
  String get pastilleArcResetAction => 'Reset';

  @override
  String pastilleArcResetDone(String name) {
    return '“$name” is cleared. The videos are kept.';
  }

  @override
  String get pastilleArcDeleteMenu => 'Delete permanently';

  @override
  String get pastilleArcDeleteTitle => 'Delete the collection';

  @override
  String pastilleArcDeleteBody(String name, int count) {
    return 'Delete the collection “$name” for good? The $count videos stay on your disk but leave this folder.';
  }

  @override
  String pastilleArcDeleteDone(String name) {
    return 'Collection “$name” deleted.';
  }

  @override
  String get pastilleArcPlayFeed => 'Play the videos full screen, vertically';

  @override
  String pastilleArcDownloadAll(int count) {
    return 'Download all ($count)';
  }

  @override
  String pastilleArcDownloadingFolder(int count) {
    return 'Downloading the $count videos of this folder…';
  }

  @override
  String pastilleArcDownloadStarted(String id) {
    return 'Download started: $id';
  }

  @override
  String get pastilleArcEmptyCollection => 'No video in this collection';

  @override
  String get studioArchiveAllCollections => 'All collections';

  @override
  String studioArchiveBatchRunning(int done, int total) {
    return 'Running ($done/$total)';
  }

  @override
  String get studioArchiveDemo => 'Demo mode: download simulated.';

  @override
  String get studioArchiveFavorite => 'Favorite';

  @override
  String get studioArchiveLike => 'Like';

  @override
  String get studioArchiveCopyLink => 'Copy link';

  @override
  String get studioArchiveLinkCopied => 'Link copied';

  @override
  String get studioArchiveOpenBrowser => 'Open in browser';

  @override
  String get studioArchiveShowPosters => 'Show thumbnails';

  @override
  String get studioArchiveShowFolders => 'Show folders';

  @override
  String get studioArchiveSyncIncomplete =>
      'Sync incomplete. The last reliable state is kept.';

  @override
  String studioArchiveSyncIncompleteWhy(String error) {
    return 'Sync incomplete: $error';
  }

  @override
  String studioArchiveDeclared(int count, int total) {
    return '$count videos synced out of $total declared';
  }

  @override
  String studioArchiveSuggestions(int count) {
    return '$count sorting suggestions to review';
  }

  @override
  String studioArchiveReview(int count) {
    return 'Review the $count suggestions';
  }

  @override
  String get studioArchiveApplying => 'Sorting…';

  @override
  String get studioArchiveReviewTitle => 'Review the suggestions';

  @override
  String get studioArchiveReviewHint =>
      'Tick the videos to sort. Nothing changes until you apply.';

  @override
  String get studioArchiveReasonPartial => 'Incomplete sync result';

  @override
  String get studioArchiveReasonDate => 'Date close to confirmed videos';

  @override
  String get studioArchiveReasonMapping => 'Old mapping file';

  @override
  String get studioArchiveReasonOther => 'Old sorting to check';

  @override
  String studioArchiveSuggestionVideo(String id) {
    return 'Video $id';
  }

  @override
  String get studioArchiveApply => 'Apply';

  @override
  String studioArchiveApplied(int count) {
    return '$count suggestions added to the collections.';
  }

  @override
  String studioArchiveApplyFailed(String error) {
    return 'Could not apply these suggestions: $error';
  }

  @override
  String studioArchiveFolderQueued(int count) {
    return 'Downloading the folder’s $count videos…';
  }

  @override
  String get studioArchiveEmptyCollection => 'No video in this collection';

  @override
  String get porcelaineArchiveFavorite => 'Favorite';

  @override
  String get porcelaineArchiveLike => 'Like';

  @override
  String get porcelaineCopyLink => 'Copy link';

  @override
  String get porcelaineLinkCopied => 'Link copied';

  @override
  String get porcelaineOpenInBrowser => 'Open in browser';

  @override
  String porcelaineDemoExcerpt(String film, int n) {
    return '$film · excerpt $n';
  }

  @override
  String get porcelaineClear => 'Clear';

  @override
  String get porcelaineAllCollections => 'All collections';

  @override
  String get porcelaineCollectionEmpty => 'No videos in this collection';

  @override
  String porcelaineDownloadingFolder(int count) {
    return 'Downloading the folder\'s $count videos…';
  }

  @override
  String porcelaineSuggestionsBanner(int count) {
    return '$count sorting suggestions to review';
  }

  @override
  String porcelaineSuggestionsReview(int count) {
    return 'Review the $count suggestions';
  }

  @override
  String get porcelaineSuggestionsApplying => 'Sorting…';

  @override
  String get porcelaineSuggestionsTitle => 'Review suggestions';

  @override
  String get porcelaineSuggestionsHint =>
      'Tick the videos to file. Nothing changes until you apply.';

  @override
  String porcelaineSuggestionVideo(String id) {
    return 'Video $id';
  }

  @override
  String get porcelaineSuggestionPartial => 'Incomplete sync result';

  @override
  String get porcelaineSuggestionDate => 'Date close to confirmed videos';

  @override
  String get porcelaineSuggestionMapping => 'Old mapping file';

  @override
  String get porcelaineSuggestionOther => 'Old classification to check';

  @override
  String porcelaineSuggestionsSelected(int count) {
    return '$count selected';
  }

  @override
  String get porcelaineSuggestionsApply => 'Apply';

  @override
  String porcelaineSuggestionsDone(int count) {
    return '$count suggestions added to collections.';
  }

  @override
  String porcelaineSuggestionsFailed(String error) {
    return 'Could not apply these suggestions: $error';
  }

  @override
  String porcelaineEta(String eta) {
    return 'ETA $eta';
  }

  @override
  String porcelaineLogInit(String id) {
    return 'Download set up: $id';
  }

  @override
  String get porcelaineLogStarted => 'Download started…';

  @override
  String porcelaineLogStep(String step) {
    return 'Step: $step';
  }

  @override
  String porcelaineLogSpeed(String speed) {
    return 'Speed: $speed';
  }

  @override
  String porcelaineLogError(String error) {
    return 'Error: $error';
  }

  @override
  String get porcelaineLogDone => 'Download completed.';

  @override
  String get porcelaineLogCanceled => 'Download canceled.';

  @override
  String designLogInit(String id) {
    return 'Download prepared: $id';
  }

  @override
  String get designLogStarted => 'Download started…';

  @override
  String get designLogCompleted => 'Download completed.';

  @override
  String get designLogCanceled => 'Download canceled.';

  @override
  String get vitrineListLabel => 'Available designs';

  @override
  String get vitrinePreviewLabel => 'Preview';

  @override
  String get vitrineCurrentBadge => 'Current';

  @override
  String vitrineApply(String name) {
    return 'Use $name';
  }

  @override
  String get vitrineApplyCurrent => 'Current design';

  @override
  String get vitrineColors => 'Colors';

  @override
  String get vitrineFont => 'Type';

  @override
  String get vitrineNav => 'Navigation';

  @override
  String get vitrineChipDark => 'Dark';

  @override
  String get vitrineChipLight => 'Light';

  @override
  String get vitrineSignalShort => 'Dark and vivid, in bento blocks.';

  @override
  String get vitrineSignalLong =>
      'A dashboard of blocks on a near-black ground, with a single chartreuse accent for what matters: the link to paste and what is downloading.';

  @override
  String get vitrineSignalChip2 => 'Top tabs';

  @override
  String get vitrineSignalChip3 => 'Energetic';

  @override
  String get vitrineSignalNav => 'Top tabs';

  @override
  String get vitrinePorcelaineShort => 'Light and calm, in widgets.';

  @override
  String get vitrinePorcelaineLong =>
      'A space of white widgets on a porcelain ground that you arrange your way. Cobalt blue is only for actions.';

  @override
  String get vitrinePorcelaineChip2 => 'Centre dock';

  @override
  String get vitrinePorcelaineChip3 => 'Serene';

  @override
  String get vitrinePorcelaineNav => 'Centred dock';

  @override
  String get vitrinePastilleShort => 'Playful, pastel tiles.';

  @override
  String get vitrinePastilleLong =>
      'Big soft-coloured tiles and giant numbers: every piece of information has its own pastille. The most playful of the eight.';

  @override
  String get vitrinePastilleChip2 => 'Bottom dock';

  @override
  String get vitrinePastilleChip3 => 'Playful';

  @override
  String get vitrinePastilleNav => 'Bottom dock';

  @override
  String get vitrineStudioShort => 'Editorial, paper and ink.';

  @override
  String get vitrineStudioLong =>
      'A magazine layout: paper, black ink, fine rules and a red recording dot. Your library reads like a table.';

  @override
  String get vitrineStudioChip2 => 'Sidebar';

  @override
  String get vitrineStudioChip3 => 'Understated';

  @override
  String get vitrineStudioNav => 'Text sidebar';

  @override
  String get vitrineTerminalShort => 'Keyboard-first, green phosphor.';

  @override
  String get vitrineTerminalLong =>
      'Everything is driven from the keyboard, like a console: each action has its key, text is monospaced and phosphor green marks what is running.';

  @override
  String get vitrineTerminalChip2 => 'Shortcuts';

  @override
  String get vitrineTerminalChip3 => 'Technical';

  @override
  String get vitrineTerminalNav => 'Key bar';

  @override
  String get vitrineNocturneShort => 'Deep night, rings.';

  @override
  String get vitrineNocturneLong =>
      'A soothing night blue, soft light and progress rings. Made for long evening sessions.';

  @override
  String get vitrineNocturneChip2 => 'Icon rail';

  @override
  String get vitrineNocturneChip3 => 'Gentle';

  @override
  String get vitrineNocturneNav => 'Icon rail';

  @override
  String get vitrineOledShort =>
      'Absolute black, only what is alive lights up.';

  @override
  String get vitrineOledLong =>
      'A 0% brightness ground: on an OLED screen these pixels are off. Only what is alive lights up, in dot-matrix numbers and one vivid colour.';

  @override
  String get vitrineOledChip1 => 'Pure black';

  @override
  String get vitrineOledChip2 => 'Text navigation';

  @override
  String get vitrineOledChip3 => 'Minimal';

  @override
  String get vitrineOledNav => 'Text links at the top';

  @override
  String get vitrineIosShort => 'Liquid Glass: living glass over your videos.';

  @override
  String get vitrineIosLong =>
      'Floating glass panels that take on the colour of your thumbnails, XXL titles, capsule controls and progress rings. Dark by default, light if your system is.';

  @override
  String get vitrineIosChip1 => 'Liquid Glass';

  @override
  String get vitrineIosChip2 => 'Dark or light';

  @override
  String get vitrineIosChip3 => 'Floating bar';

  @override
  String get vitrineIosNav => 'Sidebar';

  @override
  String get oledNavHome => 'Home';

  @override
  String get oledMainNavigation => 'Main navigation';

  @override
  String get oledFreeWord => 'free';

  @override
  String get oledPasteHint => 'Paste a YouTube, TikTok, Instagram, X link…';

  @override
  String oledActiveOf(int index, int count) {
    return 'In progress · $index of $count';
  }

  @override
  String oledEtaLeft(String eta) {
    return '$eta left';
  }

  @override
  String get oledNext => 'Up next';

  @override
  String oledDaysShort(int days) {
    return '$days d';
  }

  @override
  String get oledStatsEmptyTitle => 'Nothing has lit up yet';

  @override
  String get oledStatsEmptyBody =>
      'Your figures appear here after your first download.';

  @override
  String oledDownloadsInDays(int count, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'downloads',
      one: 'download',
    );
    return '$_temp0 in $days days';
  }

  @override
  String oledDownloadsInAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'downloads',
      one: 'download',
    );
    return '$_temp0 in all';
  }

  @override
  String oledTodayCount(int count) {
    return '$count today';
  }

  @override
  String get oledVolume => 'Volume';

  @override
  String get oledSuccess => 'Success';

  @override
  String get oledFree => 'Free';

  @override
  String oledLastDays(int days) {
    return 'Last $days days';
  }

  @override
  String oledPerDot(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1 dot = $count downloads',
      one: '1 dot = 1 download',
    );
    return '$_temp0';
  }

  @override
  String oledHistogramLabel(int days, int count) {
    return 'Downloads per day over $days days, $count in all';
  }

  @override
  String get oledTodayWord => 'today';

  @override
  String get oledSources => 'Sources';

  @override
  String get oledSpaceUsed => 'Space used';

  @override
  String oledWordVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'videos',
      one: 'video',
    );
    return '$_temp0';
  }

  @override
  String oledWordCollections(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'collections',
      one: 'collection',
    );
    return '$_temp0';
  }

  @override
  String oledWordFavorites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'favourites',
      one: 'favourite',
    );
    return '$_temp0';
  }

  @override
  String get oledSync => 'Sync';

  @override
  String get oledSyncing => 'Syncing…';

  @override
  String get oledImportExport => 'Import an export';

  @override
  String get oledTabVideos => 'Videos';

  @override
  String get oledTabCollections => 'Collections';

  @override
  String get oledTabFavorites => 'Favourites';

  @override
  String get oledSelectAll => 'Select all';

  @override
  String oledSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
    );
    return '$_temp0';
  }

  @override
  String get oledDownloadSelection => 'Download selection';

  @override
  String get oledQueued => 'Added to the downloads';

  @override
  String get oledStop => 'Stop';

  @override
  String get oledAllOptions => 'All options';

  @override
  String get oledSimpleView => 'Simple view';

  @override
  String get oledThisPc => 'this PC';

  @override
  String get oledRefreshDevices => 'Look for devices';

  @override
  String get oledPairingCode => 'Pairing code';

  @override
  String get oledPairingHint => 'Enter this code in TapLoad on your phone.';

  @override
  String oledSendToDevice(String name) {
    return 'To send to $name';
  }

  @override
  String get oledSendNoDevice => 'To send';

  @override
  String oledVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '1 video',
    );
    return '$_temp0';
  }

  @override
  String get oledChooseFiles => 'Choose files';

  @override
  String get oledSettingsSections => 'Settings sections';

  @override
  String get oledLeadGeneral => 'What TapLoad does by default.';

  @override
  String get oledLeadOutput =>
      'Where files go, their format and how they are sorted.';

  @override
  String get oledLeadAppearance => 'The design, the language and the look.';

  @override
  String get oledLeadPerformance =>
      'Simultaneous downloads, speed and effects.';

  @override
  String get oledLeadSystem => 'Engines, dependencies and library upkeep.';

  @override
  String get oledLeadPlugins => 'Turn the app’s features on or off.';

  @override
  String get oledLeadAdvanced => 'Cookies, clipboard, history and experiments.';

  @override
  String get oledLeadOrganizer =>
      'Rules that sort your downloads into folders.';

  @override
  String get iosFailures => 'Failures';

  @override
  String get iosTools => 'Tools';

  @override
  String get iosRecent => 'Recent';

  @override
  String get iosEmptyTitle => 'Nothing here yet';

  @override
  String get iosEmptyBody =>
      'Paste a link from YouTube, TikTok, X or anywhere else: your videos, music and pictures will line up here.';

  @override
  String get iosNoResultsTitle => 'No match';

  @override
  String get iosNoResultsFilters => 'No download matches these filters.';

  @override
  String iosNoResultsQuery(String query) {
    return 'Nothing matches “$query”.';
  }

  @override
  String get iosClearFilters => 'Clear search and filters';

  @override
  String get iosClearSearch => 'Clear search';

  @override
  String get iosLoadErrorTitle => 'The library could not be read';

  @override
  String get iosLoadErrorBody =>
      'Your files are untouched. Try reading it again.';

  @override
  String iosFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads failed',
      one: '1 download failed',
    );
    return '$_temp0';
  }

  @override
  String iosEtaLeft(String eta) {
    return '$eta left';
  }

  @override
  String get iosWeek => 'Week';

  @override
  String get iosMonth => 'Month';

  @override
  String get iosStatsEmptyTitle => 'No statistics yet';

  @override
  String get iosStatsEmptyBody =>
      'Your first download will draw the bars, the rings and the storage here.';

  @override
  String iosDownloadsWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'downloads',
      one: 'download',
    );
    return '$_temp0';
  }

  @override
  String get iosVsBefore => 'vs the period before';

  @override
  String iosBarsLabel(int days, int today) {
    return 'Downloads per day over $days days, $today today';
  }

  @override
  String get iosSuccess => 'Success';

  @override
  String get iosSpaceUsed => 'Space used';

  @override
  String get iosStorage => 'Storage';

  @override
  String iosFreeLeft(String free) {
    return '$free free';
  }

  @override
  String get iosTransferHint =>
      'Devices on the same Wi-Fi · click a device to send it the selection';

  @override
  String get iosThisPc => 'This PC';

  @override
  String iosSending(int percent) {
    return 'Sending… $percent %';
  }

  @override
  String get iosSelected => 'Selected';

  @override
  String get iosAvailable => 'Available';

  @override
  String get iosSent => 'Sent';

  @override
  String get iosRemove => 'Remove';

  @override
  String get iosPairingCode => 'Pairing code';

  @override
  String get iosCopy => 'Copy';

  @override
  String get iosCopied => 'Code copied.';

  @override
  String get iosChooseFiles => 'Choose files…';

  @override
  String iosCollectionFigures(int count, int downloaded) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '1 video',
    );
    return '$_temp0 · $downloaded downloaded';
  }

  @override
  String iosInCollection(String name) {
    return 'In $name';
  }

  @override
  String iosSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
    );
    return '$_temp0';
  }

  @override
  String get iosClearSelection => 'Clear selection';

  @override
  String iosSelectVideo(String date) {
    return 'Select $date';
  }

  @override
  String get iosDownloadsGroup => 'Downloads';

  @override
  String get iosNotifications => 'Notifications';

  @override
  String get iosNotificationsDesc => 'Tells you when each download finishes';

  @override
  String get iosQualityDesc => 'Used when nothing is specified';

  @override
  String get iosAutoStartOn => 'New links start as soon as they are added.';

  @override
  String get iosAutoStartOff =>
      'New links wait in the queue until you start them.';

  @override
  String get iosOutputGroup => 'Output folder';

  @override
  String get iosAuto => 'Auto';

  @override
  String get iosTint => 'Tint';

  @override
  String get iosTintBlue => 'Blue';

  @override
  String get iosTintPurple => 'Purple';

  @override
  String get iosTintPink => 'Pink';

  @override
  String get iosTintOrange => 'Orange';

  @override
  String get iosTintGreen => 'Green';

  @override
  String get iosTintGraphite => 'Graphite';

  @override
  String get iosChangeDesign => 'Change design';

  @override
  String iosDesignCount(int count) {
    return '$count interface styles';
  }

  @override
  String get iosLight => 'Light';

  @override
  String get iosDark => 'Dark';

  @override
  String pairingInviteTitle(String browser) {
    return 'A $browser extension is asking to control TapLoad';
  }

  @override
  String pairingInviteBody(String code) {
    return 'Is the code shown in the extension $code?';
  }

  @override
  String get pairingInviteHint =>
      'Click the TapLoad icon in the browser toolbar to see the code.';

  @override
  String get pairingAllow => 'Allow';

  @override
  String get pairingDeny => 'Deny';

  @override
  String get pairingAlwaysDeny => 'Always deny';

  @override
  String get pairedBrowsersTitle => 'Paired browsers';

  @override
  String get pairedBrowsersEmpty =>
      'No paired browser. Install the extension and click its icon to pair it.';

  @override
  String pairedBrowsersPairedOn(String date) {
    return 'Paired on $date';
  }

  @override
  String pairedBrowsersLastSeen(String date) {
    return 'Last seen: $date';
  }

  @override
  String get pairedBrowsersNeverSeen => 'Never connected';

  @override
  String get revokeBrowser => 'Revoke';

  @override
  String revokeBrowserConfirm(String browser) {
    return 'Revoke access for $browser? It will have to be paired again.';
  }

  @override
  String get revokeAll => 'Revoke all';

  @override
  String get revokeAllConfirm => 'Revoke access for all paired browsers?';

  @override
  String get blockedOriginsTitle => 'Blocked origins';

  @override
  String get unblockOrigin => 'Unblock';

  @override
  String get manualTokenAdvanced => 'Advanced: manual token';

  @override
  String get unknownBrowser => 'Browser';

  @override
  String get archiveAccountDefaultName => 'My account';

  @override
  String archiveAccountDefaultNameN(int n) {
    return 'Account $n';
  }

  @override
  String get archiveAccountRename => 'Rename account';

  @override
  String get archiveAccountDelete => 'Delete account';

  @override
  String get archiveAccountNew => 'New account';

  @override
  String get archiveAccountNameLabel => 'Account name';

  @override
  String get archiveAccountSwitch => 'Switch account';

  @override
  String archiveAccountDeleteConfirm(String name, int count) {
    return 'Delete \"$name\" and its $count videos? This cannot be undone.';
  }

  @override
  String get archiveAccountPromptTitle => 'Which account is this archive from?';

  @override
  String archiveAccountPromptBodyHandle(String handle) {
    return 'The file says @$handle, which matches none of your accounts.';
  }

  @override
  String get archiveAccountPromptBodyNoHandle =>
      'The file does not say which TikTok account it belongs to.';

  @override
  String get archiveAccountNameEmpty => 'Give the account a name.';

  @override
  String get archiveAccountNameTaken => 'An account already has this name.';

  @override
  String get archiveAccountLastOne => 'The last account cannot be deleted.';

  @override
  String get archiveAccountUnavailable =>
      'Accounts are not available right now.';

  @override
  String archiveAccountForgetHandle(String handle) {
    return 'Forget @$handle';
  }

  @override
  String archiveUnavailableTotal(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString unavailable';
  }

  @override
  String archiveUnavailableDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString deleted';
  }

  @override
  String archiveUnavailablePrivate(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString private';
  }

  @override
  String archiveUnavailableChecking(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Checking $doneString/$totalString';
  }

  @override
  String get settingsDocs => 'Docs';

  @override
  String docsStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps',
      one: '$count step',
    );
    return '$_temp0';
  }

  @override
  String docsStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get docsPrevious => 'Previous';

  @override
  String get docsNext => 'Next';

  @override
  String get docsDone => 'Done';

  @override
  String get docsAllTutorials => 'All tutorials';

  @override
  String get docsCategoryExtension => 'Browser extension';

  @override
  String get docsCategoryTiktok => 'TikTok';

  @override
  String get docsCategoryDevices => 'Devices';

  @override
  String get docsCategoryAdvanced => 'Advanced';

  @override
  String get oledLeadDocs => 'Short guides to the trickier features.';

  @override
  String get docsPairTitle => 'Pair the extension';

  @override
  String get docsPairSummary =>
      'Link your browser to TapLoad with a 4-digit code.';

  @override
  String get docsPair1Title => 'Read the code in the extension';

  @override
  String get docsPair1Body =>
      'Click the TapLoad icon in your browser. It shows a 4-digit code and waits for your approval.';

  @override
  String get docsPair2Title => 'Compare it in TapLoad';

  @override
  String get docsPair2Body =>
      'TapLoad shows the same request. Check that both codes match, leading zeros included.';

  @override
  String get docsPair3Title => 'Allow the browser';

  @override
  String get docsPair3Body =>
      'Click Allow. Deny pauses new requests for 10 minutes. Always deny blocks that browser until you choose Unblock in the Browser extension settings. A request expires after 2 minutes.';

  @override
  String get docsPair4Title => 'Find and remove browsers';

  @override
  String get docsPair4Body =>
      'Settings › Plugins › Browser extension lists every paired browser. Revoke disconnects it at once, and that browser can ask again after 10 minutes.';

  @override
  String get docsPairScenePending => 'Waiting for approval in the app';

  @override
  String get docsPairSceneCodeLabel => 'Comparison code';

  @override
  String get docsInstallTitle => 'Install the extension';

  @override
  String get docsInstallSummary =>
      'Add TapLoad to Chrome, Edge, Brave or Firefox.';

  @override
  String get docsInstall1Title => 'Pick your browser';

  @override
  String get docsInstall1Body =>
      'Open Settings › Plugins › Browser extension, then click Install in Chrome (also for Edge and Brave) or Install in Firefox.';

  @override
  String get docsInstall2Title => 'Let TapLoad prepare it';

  @override
  String get docsInstall2Body =>
      'A window downloads the files, copies their path and opens the browser\'s install page. Keep it open until it finishes.';

  @override
  String get docsInstall3Title => 'Load the extension';

  @override
  String get docsInstall3Body =>
      'Chrome, Edge, Brave: turn on Developer mode, choose Load unpacked, then paste the path with Ctrl+V. Firefox: confirm the add-on.';

  @override
  String get docsInstall4Title => 'Pin the icon';

  @override
  String get docsInstall4Body =>
      'Pin TapLoad in the browser\'s extensions menu. You will click it to pair the browser: see the next tutorial.';

  @override
  String get docsInstallSceneDevMode => 'Developer mode';

  @override
  String get docsInstallSceneLoad => 'Load unpacked';

  @override
  String get docsInstallSceneExtensions => 'Extensions';

  @override
  String get docsPanelTitle => 'Use the video panel';

  @override
  String get docsPanelSummary =>
      'Select videos on X or TikTok and send them to TapLoad.';

  @override
  String get docsPanel1Title => 'Open the panel';

  @override
  String get docsPanel1Body =>
      'On a page with videos, open the extension popup and choose Open video panel. It lists the videos found on the page.';

  @override
  String get docsPanel2Title => 'Select videos';

  @override
  String get docsPanel2Body =>
      'Click a card to select it, Shift+click to select a range, or drag across cards. On a touch screen, long-press then drag.';

  @override
  String get docsPanel3Title => 'Send and follow';

  @override
  String get docsPanel3Body =>
      'Choose Send selection. The panel then follows the TapLoad queue live: progress, speed, time left, with cancel and retry.';

  @override
  String get docsPanel4Title => 'Like and bookmark on X';

  @override
  String get docsPanel4Body =>
      'X cards have Like and Bookmark buttons. They use your own x.com session, ask for a one-time confirmation, and need a signed-in x.com tab open.';

  @override
  String get docsPanelSceneOpen => 'Open video panel';

  @override
  String get docsPanelSceneSend => 'Send selection';

  @override
  String get docsTiktokImportTitle => 'Import a TikTok archive';

  @override
  String get docsTiktokImportSummary =>
      'Load your favorites and likes from TikTok\'s JSON export.';

  @override
  String get docsTiktokImport1Title => 'Request your data from TikTok';

  @override
  String get docsTiktokImport1Body =>
      'In TikTok, request your data as a JSON file (Settings › Account › Download your data). TikTok tells you when it is ready.';

  @override
  String get docsTiktokImport2Title => 'Import the file in Archives';

  @override
  String get docsTiktokImport2Body =>
      'In TapLoad, open Archives and choose Import your TikTok export, then pick the JSON file. Your favorites and likes load.';

  @override
  String get docsTiktokImport3Title => 'Choose the account';

  @override
  String get docsTiktokImport3Body =>
      'If the file matches none of your accounts, TapLoad asks which account it comes from. Pick one or create a new account.';

  @override
  String get docsTiktokAccountsTitle => 'Manage several accounts';

  @override
  String get docsTiktokAccountsSummary =>
      'Keep one archive per TikTok account.';

  @override
  String get docsTiktokAccounts1Title => 'The account bar';

  @override
  String get docsTiktokAccounts1Body =>
      'At the top of Archives, the bar shows which account\'s archive is on screen. With one account, tap its name to rename it.';

  @override
  String get docsTiktokAccounts2Title => 'Switch accounts';

  @override
  String get docsTiktokAccounts2Body =>
      'From two accounts on, the name becomes a selector: pick an account to show its archive.';

  @override
  String get docsTiktokAccounts3Title => 'Rename, delete, add';

  @override
  String get docsTiktokAccounts3Body =>
      'The same menu has Rename account, Delete account (permanent, with a confirmation) and New account.';

  @override
  String get docsTiktokAccounts4Title => 'Forget the handle';

  @override
  String get docsTiktokAccounts4Body =>
      'If an account is tied to the wrong TikTok handle, or you renamed it on TikTok, Forget @handle detaches it. The next import or sync ties it again.';

  @override
  String get docsTiktokSyncTitle => 'Sync your collections';

  @override
  String get docsTiktokSyncSummary =>
      'Refresh your TikTok collections from the browser.';

  @override
  String get docsTiktokSync1Title => 'Keep TikTok open';

  @override
  String get docsTiktokSync1Body =>
      'Open tiktok.com in a browser where the TapLoad extension is paired, signed in to your TikTok account.';

  @override
  String get docsTiktokSync2Title => 'Pick the account';

  @override
  String get docsTiktokSync2Body =>
      'In Archives, select the account to update in the account bar. The sync is bound to the account on screen when you start it.';

  @override
  String get docsTiktokSync3Title => 'Start the sync';

  @override
  String get docsTiktokSync3Body =>
      'Press Sync my collections. The extension fetches your collections\' videos from the open TikTok page. Syncing is manual: run it again to refresh.';

  @override
  String get docsTiktokSync4Title => 'If it is refused';

  @override
  String get docsTiktokSync4Body =>
      'TapLoad refuses the sync when the browser is signed in to a different TikTok account than the selected one. Switch account in TapLoad, or sign in to the right one on TikTok.';

  @override
  String get docsTiktokSceneDownloadData => 'Download your data';

  @override
  String get docsTransferTitle => 'Send to another device';

  @override
  String get docsTransferSummary =>
      'Move your library between PC and phone over Wi-Fi.';

  @override
  String get docsTransfer1Title => 'Same Wi-Fi';

  @override
  String get docsTransfer1Body =>
      'Put both devices on the same Wi-Fi. On the other one, open TapLoad or LocalSend in Receive mode.';

  @override
  String get docsTransfer2Title => 'Find the device';

  @override
  String get docsTransfer2Body =>
      'Scan the QR code with the other device, or tap it in the Devices list. Not showing up? Use Connect by IP and type its address.';

  @override
  String get docsTransfer3Title => 'Choose what to send';

  @override
  String get docsTransfer3Body =>
      'Under What to send, pick one or more creators, or the whole library. Turn on the new-only option to skip what the device already has.';

  @override
  String get docsTransfer4Title => 'Send, then accept';

  @override
  String get docsTransfer4Body =>
      'Press Send. On the other device, accept the incoming transfer. If it asks for a PIN, enter it.';

  @override
  String get docsTorTitle => 'Route downloads through Tor';

  @override
  String get docsTorSummary =>
      'Send your downloads through the bundled Tor, on Windows.';

  @override
  String get docsTor1Title => 'Turn on the proxy';

  @override
  String get docsTor1Body =>
      'Open Settings › Advanced and switch on Use Proxy. TapLoad starts the Tor it ships with, in the background.';

  @override
  String get docsTor2Title => 'Wait for Tor to be ready';

  @override
  String get docsTor2Body =>
      'The first start can take a few minutes. The line under the switch goes from Starting Tor… to Tor is ready at 127.0.0.1:9050. If a Tor is already running there, TapLoad uses it and never stops it.';

  @override
  String get docsTor3Title => 'If Tor is unavailable';

  @override
  String get docsTor3Body =>
      'With Tor on but unreachable, downloads fail instead of going out without the proxy, so your connection is never exposed by mistake. Switch it off or restart Tor, then retry.';

  @override
  String get docsSmartTitle => 'Sort downloads automatically';

  @override
  String get docsSmartSummary =>
      'Rules move finished downloads into the right folder.';

  @override
  String get docsSmart1Title => 'Open Smart organization';

  @override
  String get docsSmart1Body =>
      'Settings › Smart organization lists your custom rules. Add one with the + button.';

  @override
  String get docsSmart2Title => 'Write a rule';

  @override
  String get docsSmart2Body =>
      'Give it a name, a keyword (or a regex) and a target subfolder (pick it with the folder button). You can turn a rule off without deleting it.';

  @override
  String get docsSmart3Title => 'What happens when a download ends';

  @override
  String get docsSmart3Body =>
      'When a download finishes, TapLoad tests your active rules on its title and file name. The first match moves the file to that rule\'s folder.';

  @override
  String get docsSmart4Title => 'Smart guess and existing files';

  @override
  String get docsSmart4Body =>
      'Turn on Smart Guess to sort files that match no rule into category folders such as music, series or tutorials. Organize existing files scans a folder with your rules.';

  @override
  String get docsSmartSceneRuleName => 'Podcasts';
}
