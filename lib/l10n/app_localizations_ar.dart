// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'TapLoad';

  @override
  String get downloads => 'التنزيلات';

  @override
  String get statistics => 'الإحصائيات';

  @override
  String get settings => 'الإعدادات';

  @override
  String get appearance => 'المظهر';

  @override
  String get plugins => 'الإضافات';

  @override
  String get newDownload => 'تنزيل جديد';

  @override
  String get pasteUrl => 'الصق الرابط هنا';

  @override
  String get xCdnUrlRejected =>
      'الصق رابط التغريدة (x.com/.../status/...) وليس ملف الفيديو.';

  @override
  String get unsupportedDownloadUrl =>
      'هذه الصفحة ليست فيديو قابل للتنزيل (دعوة أو موقع غير مدعوم).';

  @override
  String get startDownload => 'بدء التنزيل';

  @override
  String get cancel => 'إلغاء';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get delete => 'حذف';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get resume => 'استئناف';

  @override
  String get openFile => 'فتح الملف';

  @override
  String get openFolder => 'فتح المجلد';

  @override
  String get clearHistory => 'مسح السجل';

  @override
  String get selectAll => 'تحديد الكل';

  @override
  String get deselectAll => 'إلغاء تحديد الكل';

  @override
  String get statusQueued => 'في الانتظار';

  @override
  String get statusDownloading => 'جاري التنزيل';

  @override
  String get statusCompleted => 'مكتمل';

  @override
  String get statusFailed => 'فشل';

  @override
  String get statusCanceled => 'تم الإلغاء';

  @override
  String get statusPaused => 'متوقف مؤقتاً';

  @override
  String get statusExtracting => 'جاري الاستخراج';

  @override
  String get statusDuplicate => 'مكرر';

  @override
  String get sidebarAll => 'الكل';

  @override
  String get sidebarActive => 'النشطة';

  @override
  String get sidebarCompleted => 'المكتملة';

  @override
  String get sidebarFailed => 'الفاشلة';

  @override
  String get sidebarBySource => 'حسب المصدر';

  @override
  String get settingsGeneral => 'عام';

  @override
  String get settingsOutput => 'الإخراج';

  @override
  String get settingsAdvanced => 'متقدم';

  @override
  String get settingsPerformance => 'الأداء';

  @override
  String get settingsSystem => 'النظام';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsPlugins => 'الإضافات';

  @override
  String get audioOnly => 'صوت فقط';

  @override
  String get audioOnlyDesc => 'استخراج الصوت فقط (MP3) من الفيديوهات';

  @override
  String get autoStart => 'بدء تلقائي';

  @override
  String get autoStartDesc => 'بدء التنزيلات فوراً عند إضافتها';

  @override
  String get preferredQuality => 'الجودة المفضلة';

  @override
  String get maxConcurrent => 'الحد الأقصى للتنزيلات المتزامنة';

  @override
  String get outputFolder => 'مجلد الإخراج';

  @override
  String get chooseFolder => 'اختيار مجلد';

  @override
  String get useCookies => 'استخدام ملفات تعريف الارتباط';

  @override
  String get useCookiesDesc =>
      'استخدام ملفات تعريف الارتباط من المتصفح للمصادقة';

  @override
  String get useProxy => 'استخدام وكيل';

  @override
  String get useProxyDesc => 'توجيه التنزيلات عبر خادم وكيل';

  @override
  String get minimizeToTray => 'تصغير إلى شريط المهام';

  @override
  String get minimizeToTrayDesc => 'تصغير إلى شريط النظام بدلاً من الإغلاق';

  @override
  String get autoStartApp => 'بدء مع ويندوز';

  @override
  String get autoStartAppDesc => 'تشغيل التطبيق عند بدء النظام';

  @override
  String get autoUpdateYtDlp => 'تحديث تلقائي yt-dlp';

  @override
  String get autoUpdateYtDlpDesc => 'التحقق من تحديثات yt-dlp عند بدء التشغيل';

  @override
  String get showNotifications => 'الإشعارات';

  @override
  String get showNotificationsDesc => 'إشعارات سطح المكتب للتنزيلات';

  @override
  String get clipboardMonitor => 'مراقبة الحافظة';

  @override
  String get clipboardMonitorDesc => 'الكشف التلقائي عن الروابط من الحافظة';

  @override
  String get language => 'اللغة';

  @override
  String get languageDesc => 'اختر لغتك المفضلة';

  @override
  String get theme => 'السمة';

  @override
  String get themeDesc => 'اختيار سمة التطبيق';

  @override
  String get accentColor => 'لون التمييز';

  @override
  String get accentColorDesc => 'تخصيص لون التمييز';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get systemMode => 'النظام';

  @override
  String get totalDownloads => 'إجمالي التنزيلات';

  @override
  String get downloadsToday => 'تنزيلات اليوم';

  @override
  String get totalData => 'إجمالي البيانات';

  @override
  String get freeSpace => 'المساحة المتاحة';

  @override
  String get last7Days => 'النشاط (آخر 7 أيام)';

  @override
  String get sourceDistribution => 'توزيع المصادر';

  @override
  String get keyboardShortcuts => 'اختصارات لوحة المفاتيح';

  @override
  String get newDownloadShortcut => 'تنزيل جديد';

  @override
  String get settingsShortcut => 'فتح الإعدادات';

  @override
  String get dashboardShortcut => 'لوحة المعلومات';

  @override
  String get minimizeShortcut => 'تصغير';

  @override
  String get inspector => 'المفتش';

  @override
  String get title => 'العنوان';

  @override
  String get status => 'الحالة';

  @override
  String get progress => 'التقدم';

  @override
  String get logs => 'السجلات';

  @override
  String get selectDownload => 'اختر تنزيلاً';

  @override
  String get checkDependencies => 'فحص المتطلبات';

  @override
  String get checkDependenciesDesc => 'فحص حالة yt-dlp و ffmpeg و aria2c';

  @override
  String get verifyingBinaries => 'جاري التحقق من الملفات...';

  @override
  String get dependenciesVerified => 'تم التحقق من المتطلبات';

  @override
  String get organizeLibrary => 'تنظيم المكتبة';

  @override
  String get organizeLibraryDesc =>
      'ترتيب الملفات حسب المصدر، نقل الصور المصغرة، تنظيف الملفات المؤقتة';

  @override
  String get organizationComplete => 'اكتمل التنظيم';

  @override
  String filesMoved(int count) {
    return 'الملفات المنقولة: $count';
  }

  @override
  String filesDeleted(int count) {
    return 'الملفات المؤقتة المحذوفة: $count';
  }

  @override
  String get noPluginsInstalled => 'لا توجد إضافات مثبتة';

  @override
  String get pluginEnabled => 'مفعّلة';

  @override
  String get pluginDisabled => 'معطّلة';

  @override
  String get builtIn => 'مدمجة';

  @override
  String get mediaPlayer => 'مشغل الوسائط';

  @override
  String get playbackSpeed => 'سرعة التشغيل';

  @override
  String get volume => 'مستوى الصوت';

  @override
  String get ok => 'موافق';

  @override
  String get confirm => 'تأكيد';

  @override
  String get close => 'إغلاق';

  @override
  String get save => 'حفظ';

  @override
  String get back => 'رجوع';

  @override
  String get search => 'بحث';

  @override
  String get noResults => 'لم يتم العثور على نتائج';

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get error => 'خطأ';

  @override
  String get success => 'نجاح';

  @override
  String get warning => 'تحذير';

  @override
  String get librarySection => 'المكتبة';

  @override
  String get sourcesSection => 'المصادر';

  @override
  String get mainPage => 'الرئيسية';

  @override
  String get allDownloads => 'كل التنزيلات';

  @override
  String get downloadStarted => 'بدأ التنزيل';

  @override
  String videosDownloadingCount(int count) {
    return '$count فيديوهات قيد التنزيل';
  }

  @override
  String get videoDownloadingSingular => 'فيديو واحد قيد التنزيل';

  @override
  String get expandDownloadingVideos => 'إظهار الفيديوهات قيد التنزيل';

  @override
  String get collapseDownloadingVideos => 'إخفاء الفيديوهات قيد التنزيل';

  @override
  String moreDownloadingVideos(int count) {
    return '+$count';
  }

  @override
  String get searchDownloads => 'تصفية العناوين أو الروابط';

  @override
  String get searchClear => 'مسح البحث';

  @override
  String searchMatchCount(int visible, int total) {
    return '$visible / $total';
  }

  @override
  String get clearHistoryConfirm =>
      'هل تريد حذف التنزيلات المكتملة والفاشلة والملغاة؟ ستبقى التنزيلات النشطة.';

  @override
  String get refreshLibrary => 'تحديث المكتبة';

  @override
  String get yourListIsEmpty => 'قائمة التنزيلات فارغة.';

  @override
  String get sortAndView => 'الترتيب والعرض';

  @override
  String get sortBy => 'ترتيب حسب';

  @override
  String get sortDateNewest => 'التاريخ (الأحدث)';

  @override
  String get sortDateOldest => 'التاريخ (الأقدم)';

  @override
  String get sortNameAsc => 'الاسم (أ-ي)';

  @override
  String get sortSizeLargest => 'الحجم (الأكبر)';

  @override
  String get sortVideoCount => 'عدد الفيديوهات';

  @override
  String get viewMode => 'وضع العرض';

  @override
  String get viewList => 'قائمة';

  @override
  String get viewDetailed => 'مفصل';

  @override
  String get viewFolders => 'مجلدات';

  @override
  String get folderUnknownCreator => 'غير معروف';

  @override
  String get folderBack => 'العودة إلى المجلدات';

  @override
  String get folderOpenHint => 'فتح المجلد';

  @override
  String folderVideoCount(int count) {
    return '$count فيديو';
  }

  @override
  String playlistDetected(int count) {
    return 'تم اكتشاف قائمة تشغيل ($count فيديو)';
  }

  @override
  String downloadSelected(int count) {
    return 'تنزيل المحدد ($count)';
  }

  @override
  String startedCountDownloads(int count) {
    return 'بدأ $count تنزيلات';
  }

  @override
  String get downloadFolder => 'مجلد التنزيل';

  @override
  String get selectFolder => 'اختر مجلداً...';

  @override
  String get organizeBySite => 'تنظيم حسب الموقع';

  @override
  String get organizeBySiteDesc => 'إنشاء مجلدات فرعية مثل Downloads/YouTube/';

  @override
  String get organizeByCreator => 'تنظيم حسب المنشئ';

  @override
  String get organizeByCreatorDesc =>
      'إنشاء مجلدات فرعية لكل حساب (مثل TikTok/userxxx/)';

  @override
  String get formatLabel => 'الصيغة';

  @override
  String get adultSites => 'مواقع للبالغين';

  @override
  String get adultSitesDesc => 'تفعيل المحتوى المقيد بالعمر';

  @override
  String get doNotDisturb => 'عدم الإزعاج';

  @override
  String get doNotDisturbDesc => 'كتم إشعارات التطبيق والإضافة';

  @override
  String get cookiesFromBrowser => 'ملفات تعريف الارتباط من المتصفح';

  @override
  String get extensionApiToken => 'رمز API للإضافة';

  @override
  String get localServerPort => 'منفذ الخادم المحلي';

  @override
  String get backupHistory => 'نسخ السجل احتياطياً';

  @override
  String get restoreHistory => 'استعادة السجل';

  @override
  String get restoreHistoryDesc => 'استيراد التنزيلات من ملف نسخ احتياطي';

  @override
  String get cookiesFile => 'ملف ملفات تعريف الارتباط';

  @override
  String get simultaneousDownloads => 'التنزيلات المتزامنة';

  @override
  String get simultaneousDownloadsDesc => 'الحد الأقصى للتنزيلات النشطة';

  @override
  String get threadsPerDownload => 'المسارات لكل تنزيل';

  @override
  String get threadsPerDownloadDesc => 'الاتصالات المتوازية لكل ملف';

  @override
  String get maxSpeedMode => 'وضع السرعة القصوى';

  @override
  String get maxSpeedModeDesc => '64 اتصالاً متوازياً، مخازن أكبر، remux سريع';

  @override
  String get libraryManagement => 'إدارة المكتبة';

  @override
  String get smartOrganization => 'تنظيم ذكي';

  @override
  String get smartOrganizationDesc => 'قواعد الفرز التلقائي والتخمين الذكي';

  @override
  String get outputFolderNotConfigured => 'مجلد الإخراج غير مهيأ';

  @override
  String get pluginsEmptyHint => 'تضيف الإضافات وظائف إلى TapLoad';

  @override
  String get statusProcessing => 'معالجة';

  @override
  String get statsSubtitle => 'تتبع نشاط التنزيل واستخدام التخزين';

  @override
  String get statsToday => 'اليوم';

  @override
  String get downloadActivity => 'نشاط التنزيل';

  @override
  String get last7DaysShort => 'آخر 7 أيام';

  @override
  String get sourcesChartTitle => 'المصادر';

  @override
  String get sourcesByPlatform => 'حسب المنصة';

  @override
  String get shortcutsQuickActions => 'إجراءات سريعة';

  @override
  String get noDownloadHistory => 'لا يوجد سجل تنزيلات بعد';

  @override
  String get noSourceData => 'لا توجد بيانات مصادر';

  @override
  String chartDownloadsTooltip(int count, String bytes) {
    return '$count تنزيلات\n$bytes';
  }

  @override
  String get currentAccent => 'اللون الحالي';

  @override
  String get dataAndHistory => 'البيانات والسجل';

  @override
  String get exportHistoryDesc => 'تصدير سجل التنزيلات إلى ملف JSON';

  @override
  String get saveHistoryBackup => 'حفظ نسخة السجل';

  @override
  String get tokenCopied => 'تم نسخ الرمز';

  @override
  String get tokenCopiedHint => 'تم نسخ الرمز. الصقه في إضافة المتصفح.';

  @override
  String get copyToken => 'نسخ الرمز';

  @override
  String get portSavedRestart => 'تم حفظ المنفذ. أعد تشغيل التطبيق للتطبيق.';

  @override
  String get historyExported => 'تم تصدير السجل بنجاح';

  @override
  String get historyRestored => 'تمت استعادة السجل بنجاح';

  @override
  String get generatedOnFirstLaunch => 'يُنشأ عند أول تشغيل';

  @override
  String serverPortRestartHint(int port) {
    return 'أعد تشغيل التطبيق بعد التغيير. الحالي: $port';
  }

  @override
  String get torBypassDesc =>
      'شغّل Tor في الخلفية ومرّر التنزيلات عبره (127.0.0.1:9050)';

  @override
  String get torProxyStarting => 'جارٍ تشغيل Tor…';

  @override
  String get torProxyReady => 'Tor جاهز على 127.0.0.1:9050';

  @override
  String get torProxyExisting => 'وكيل Tor يعمل بالفعل على 127.0.0.1:9050';

  @override
  String get torProxyStopped => 'Tor متوقف';

  @override
  String get torProxyFailed => 'Tor غير متاح';

  @override
  String get selectCookiesFile => 'اختر cookies.txt';

  @override
  String get clearCookies => 'مسح ملفات تعريف الارتباط';

  @override
  String get selectQuality => 'اختر الجودة';

  @override
  String get unknownSize => 'حجم غير معروف';

  @override
  String get bestQuality => 'أفضل جودة';

  @override
  String get noLogsAvailable => 'لا توجد سجلات';

  @override
  String get dropLinksHere => 'أسقط الروابط أو الملفات هنا';

  @override
  String get dropLinksHint => 'ستُضاف إلى قائمة التنزيل';

  @override
  String get retryDownload => 'إعادة التنزيل';

  @override
  String get restartDownload => 'إعادة تشغيل التنزيل';

  @override
  String get copyUrl => 'نسخ الرابط';

  @override
  String get remove => 'إزالة';

  @override
  String get urlLabel => 'الرابط';

  @override
  String get pleaseEnterUrl => 'يرجى إدخال رابط';

  @override
  String get enterValidUrl => 'أدخل رابط http(s) صالحاً';

  @override
  String get cookiesNoneDefault => 'بدون (افتراضي)';

  @override
  String get failedFetchQuality => 'تعذر جلب خيارات الجودة';

  @override
  String get unknown => 'غير معروف';

  @override
  String get inspectorId => 'المعرف';

  @override
  String get storageUsage => 'استخدام التخزين';

  @override
  String get storageInfoUnavailable => 'معلومات التخزين غير متاحة';

  @override
  String get storageUsed => 'مستخدم';

  @override
  String get storageFree => 'متاح';

  @override
  String storageTotalLabel(String size) {
    return 'الإجمالي: $size';
  }

  @override
  String get storageFolder => 'المجلد';

  @override
  String get storageOtherUsed => 'مستخدم آخر';

  @override
  String storageFolderOfUsed(String percent) {
    return '$percent% من المستخدم';
  }

  @override
  String storageFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملفات',
      one: 'ملف واحد',
      zero: '0 ملف',
    );
    return '$_temp0';
  }

  @override
  String get storageTypeVideo => 'فيديو';

  @override
  String get storageTypeAudio => 'صوت';

  @override
  String get storageTypeOther => 'أخرى';

  @override
  String get storageTopSubfolders => 'أكبر المجلدات';

  @override
  String get storageScanInProgress => 'جارٍ تحليل المجلد...';

  @override
  String storageLastScanned(String time) {
    return 'تم التحليل الساعة $time';
  }

  @override
  String get storageScanCached => 'مخزّن مؤقتاً';

  @override
  String get storageScanError => 'تعذر قراءة هذا المجلد';

  @override
  String get startingOrganization => 'بدء التنظيم...';

  @override
  String organizationFailed(String error) {
    return 'فشل التنظيم: $error';
  }

  @override
  String thumbnailsOrganized(int count) {
    return 'الصور المصغرة المنظمة: $count';
  }

  @override
  String foldersCreated(int count) {
    return 'المجلدات المنشأة: $count';
  }

  @override
  String emptyFoldersDeleted(int count) {
    return 'المجلدات الفارغة المحذوفة: $count';
  }

  @override
  String organizationErrors(int count) {
    return 'حدثت $count أخطاء';
  }

  @override
  String get nameLabel => 'الاسم';

  @override
  String get editRule => 'تعديل القاعدة';

  @override
  String get newRule => 'قاعدة جديدة';

  @override
  String get patternKeywordOrRegex => 'النمط (كلمة أو تعبير نمطي)';

  @override
  String get regexpPattern => 'نمط RegExp';

  @override
  String get containsText => 'يحتوي النص';

  @override
  String get isRegex => 'تعبير نمطي';

  @override
  String get targetSubfolder => 'المجلد الفرعي الهدف';

  @override
  String get active => 'نشط';

  @override
  String get downloadModel => 'تنزيل نموذج';

  @override
  String get selectPopularModel => 'اختر نموذجاً شائعاً:';

  @override
  String get ollamaPullNote =>
      'ملاحظة: يلزم اتصال سريع. راجع سجلات Ollama للمتابعة.';

  @override
  String get smartGuessTitle => 'تخمين ذكي (الذكاء الاصطناعي)';

  @override
  String get smartGuessDesc =>
      'يصنّف الملفات تلقائياً حسب الأنماط أو الذكاء الاصطناعي المحلي.';

  @override
  String get aiMode => 'وضع الذكاء الاصطناعي';

  @override
  String get aiModeOffline => 'دون اتصال (سريع)';

  @override
  String get aiModeOllama => 'Ollama / LocalAI';

  @override
  String get ollamaApiUrl => 'عنوان API لـ Ollama';

  @override
  String get modelName => 'اسم النموذج';

  @override
  String get selectOrTypeModel => 'اختر من القائمة أو اكتب يدوياً';

  @override
  String get refreshModels => 'تحديث النماذج';

  @override
  String get customRules => 'قواعد مخصصة';

  @override
  String get addRule => 'إضافة قاعدة';

  @override
  String get noRulesDefined => 'لا توجد قواعد. أضف واحدة بزر +.';

  @override
  String get organizeExistingFiles => 'تنظيم الملفات الحالية';

  @override
  String get organizeExistingFilesDesc =>
      'افحص مجلداً ونظّم الملفات بالقواعد أو الذكاء الاصطناعي.';

  @override
  String get ollamaMustRun => 'تأكد من تشغيل Ollama (`ollama serve`).';

  @override
  String requestingOllamaPull(String model) {
    return 'جاري سحب النموذج $model عبر Ollama... قد يستغرق ذلك وقتاً.';
  }

  @override
  String organizationCompleteDetail(int scanned, int moved) {
    return 'اكتمل التنظيم. تم فحص $scanned ملفاً ونقل $moved.';
  }

  @override
  String get toolsSection => 'أدوات';

  @override
  String get configurePlugin => 'إعداد الإضافة';

  @override
  String pluginError(String error) {
    return 'خطأ: $error';
  }

  @override
  String get setupPreparing => 'جارٍ تجهيز أدوات التنزيل…';

  @override
  String get setupCheckingTools => 'التحقق من الأدوات المثبتة';

  @override
  String setupDownloading(String name) {
    return 'جارٍ تنزيل $name…';
  }

  @override
  String setupExtracting(String name) {
    return 'جارٍ استخراج $name…';
  }

  @override
  String setupVerifying(String name) {
    return 'جارٍ التحقق من $name…';
  }

  @override
  String get setupUpdatingYtDlp => 'جارٍ تحديث yt-dlp…';

  @override
  String get setupReady => 'كل الأدوات جاهزة';

  @override
  String get setupFailed => 'تعذر تثبيت كل الأدوات';

  @override
  String get setupRetry => 'إعادة المحاولة';

  @override
  String get setupContinueAnyway => 'المتابعة على أي حال';

  @override
  String setupDownloadPercent(int percent) {
    return '$percent%';
  }

  @override
  String get previewSetup => 'التحقق من أدوات التنزيل وإصلاحها';

  @override
  String get previewSetupDesc =>
      'يعيد فحص yt-dlp وffmpeg وaria2c ويثبّت ما ينقص';

  @override
  String get pluginsSectionTitle => 'إضافات سير التنزيل';

  @override
  String get pluginsSectionHint =>
      'تضيف هذه الإضافات إجراءات قبل التنزيل أو بعد اكتماله.';

  @override
  String get browserExtensionsTitle => 'إضافة المتصفح';

  @override
  String get browserExtensionsHint =>
      'أرسل الروابط من المتصفح إلى التطبيق. نقرة واحدة تجهّز الإضافة وتفتح صفحة المتصفح.';

  @override
  String get chromeExtensionTitle => 'Chrome / Edge / Brave';

  @override
  String get chromeExtensionSteps =>
      '1. انقر تثبيت. 2. فعّل وضع المطوّر. 3. تحميل غير مضغوط ثم Ctrl+V للصق المسار.';

  @override
  String get firefoxExtensionTitle => 'Firefox';

  @override
  String get firefoxExtensionSteps =>
      'التثبيت يفتح XPI من GitHub. إذا منع Firefox ذلك، استخدم التثبيت اليدوي (about:debugging).';

  @override
  String get installInChrome => 'تثبيت في Chrome';

  @override
  String get installInFirefox => 'تثبيت في Firefox';

  @override
  String get downloadExtensionZip => 'تنزيل ZIP';

  @override
  String get firefoxManualInstall => 'تثبيت يدوي';

  @override
  String get extensionDownloading => 'جاري تحضير الإضافة…';

  @override
  String get extensionDownloadFailed =>
      'فشل التنزيل. تحقق من الاتصال وحاول مجددا.';

  @override
  String get extensionInstallGuideTitle => 'تثبيت الإضافة';

  @override
  String get extensionInstallInProgress =>
      'لا تغلق هذه النافذة قبل انتهاء التنزيل.';

  @override
  String get extensionInstallClose => 'إغلاق';

  @override
  String get extensionInstallRetry => 'إعادة المحاولة';

  @override
  String get extensionStepDownload => 'تنزيل ملفات الإضافة';

  @override
  String get extensionStepDownloadZip => 'تنزيل ZIP إلى مجلد التنزيلات';

  @override
  String get extensionStepCopyPath => 'نسخ مسار التثبيت';

  @override
  String get extensionStepOpenBrowser => 'فتح صفحة التثبيت في المتصفح';

  @override
  String get extensionStepLaunchFirefox => 'تشغيل مثبت Firefox';

  @override
  String get extensionStepReadyChrome =>
      'جاهز! إعداد لمرة واحدة: في Chrome، وضع المطوّر → تحميل غير مضغوط → Ctrl+V.';

  @override
  String get extensionStepReadyZip =>
      'تم حفظ ZIP. فكّه إذا لزم، أو استخدم التثبيت في Chrome للإعداد التلقائي.';

  @override
  String get extensionStepReadyFirefox =>
      'جاهز! في about:debugging، حمّل manifest.json (المسار منسوخ).';

  @override
  String get extensionStepReadyFirefoxXpi =>
      'جاهز! أكّد تثبيت الإضافة في Firefox؛ وبعد قبولها ستبقى بعد إعادة تشغيل المتصفح. ثم الصق رمز API في الإضافة.';

  @override
  String get extensionStepFirefoxFallback =>
      'تعذر فتح XPI — فتح صفحة التثبيت اليدوي.';

  @override
  String get extensionStepSkippedBrowser =>
      'تم التخطي — Firefox فتح المثبت مباشرة.';

  @override
  String get chromeInstallStarted =>
      'تم نسخ المسار. في Chrome: وضع المطوّر → تحميل غير مضغوط → Ctrl+V.';

  @override
  String get firefoxInstallStarted =>
      'سيثبت Firefox الإضافة. إذا تم الحظر، استخدم التثبيت اليدوي.';

  @override
  String extensionPathCopied(String path) {
    return 'تم نسخ المسار: $path';
  }

  @override
  String get extensionInstallFailed => 'تعذر فتح المتصفح. جرّب تنزيل ZIP.';

  @override
  String get extractingTitle => 'جارٍ استخراج العنوان...';

  @override
  String get extractingSource => 'جارٍ استخراج المصدر...';

  @override
  String get extractingSize => 'جارٍ استخراج الحجم...';

  @override
  String get unknownTitle => 'عنوان غير معروف';

  @override
  String get collapseSidebar => 'طي الشريط الجانبي';

  @override
  String get expandSidebar => 'توسيع الشريط الجانبي';

  @override
  String get collapseInspector => 'طي المفتش';

  @override
  String get expandInspector => 'توسيع المفتش';

  @override
  String get experimentalXFeedSection => 'خلاصة X التجريبية';

  @override
  String get experimentalXFeedGobird => 'استخدام gobird (تجريبي)';

  @override
  String get experimentalXFeedGobirdDesc =>
      'خلاصة الصفحة الرئيسية للقراءة فقط عبر gobird المضمّن. معطّل افتراضيًا. يخالف شروط خدمة X وقد يعرّض الحساب للإيقاف.';

  @override
  String get experimentalXFeedWarning =>
      'تحذير: يستخدم gobird واجهات X خاصة غير رسمية. أنت تتحمّل كل المخاطر. تبقى خلاصة DOM المحلية هي الاحتياطي الافتراضي.';

  @override
  String get experimentalXFeedConsentTitle => 'تفعيل gobird التجريبي؟';

  @override
  String get experimentalXFeedConsentBody =>
      'يستخدم gobird واجهات X غير رسمية، وقد يتوقف دون إشعار، وقد يؤدي إلى إيقاف أو حظر الحساب. تبقى ملفات تعريف الارتباط على هذا الجهاز. تابع فقط إذا قبلت هذه المخاطر.';

  @override
  String get experimentalXFeedConsentConfirm => 'أفهم — تفعيل';

  @override
  String get gobirdBrowser => 'جلسة متصفح gobird';

  @override
  String get gobirdBrowserDesc =>
      'المتصفح المسجّل في X.com لاستخراج ملفات تعريف الارتباط (Chrome أو Firefox)';

  @override
  String get gobirdBinaryStatus => 'ثنائي gobird';

  @override
  String gobirdBinaryFound(String version) {
    return 'موجود: $version';
  }

  @override
  String get gobirdBinaryMissing => 'غير مضمّن — المحرك التجريبي غير متاح';

  @override
  String get gobirdDisableNow => 'إيقاف gobird الآن';

  @override
  String get playerPrevious => 'السابق';

  @override
  String get playerNext => 'التالي';

  @override
  String duplicatesSkipped(int count) {
    return 'تم تخطي $count من العناصر المكررة';
  }

  @override
  String get trayShow => 'إظهار';

  @override
  String get trayExit => 'خروج';

  @override
  String get needTweetLink => 'يلزم رابط التغريدة';

  @override
  String get openFullscreen => 'فتح بملء الشاشة';

  @override
  String get previewUnavailable => 'المعاينة غير متاحة';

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
  String get qualityManual => 'يدوي';

  @override
  String get qualityManualPlus => 'يدوي+';

  @override
  String get notificationDownloadCompleted => 'اكتمل التنزيل';

  @override
  String get notificationDownloadFailed => 'فشل التنزيل';

  @override
  String get notificationLinkDetected => 'تم اكتشاف رابط';

  @override
  String notificationLinkDetectedBody(String url) {
    return 'انقر للتنزيل: $url';
  }

  @override
  String get notificationLinksQueuedTitle => 'روابط في قائمة الانتظار';

  @override
  String notificationLinksQueuedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روابط في قائمة الانتظار',
      one: 'رابط واحد في قائمة الانتظار',
    );
    return '$_temp0';
  }

  @override
  String get notificationExtensionConnected => 'تم توصيل الإضافة';

  @override
  String get notificationExtensionConnectedBody =>
      'تم توصيل إضافة المتصفح بنجاح.';

  @override
  String get notificationBatchComplete => 'اكتمل التنزيل المجمع';

  @override
  String notificationBatchCompleteBody(int count, String totalSize) {
    return 'اكتمل $count من التنزيلات — $totalSize إجماليًا';
  }

  @override
  String get notificationYtDlpUpdated => 'تم تحديث yt-dlp';

  @override
  String notificationYtDlpUpdatedBody(String version) {
    return 'تم التحديث إلى $version';
  }

  @override
  String get browseX => 'تصفح X';

  @override
  String get browseXHint => 'سجّل الدخول إن لزم، ثم اضغط تنزيل على أي فيديو.';

  @override
  String get mobileLibrary => 'المكتبة';

  @override
  String get shareDownloadStarted => 'بدأ التنزيل من المشاركة';

  @override
  String get transferTitle => 'نقل';

  @override
  String get transferSubtitle => 'نفس Wi-Fi. امسح رمز QR أو اضغط على جهاز.';

  @override
  String get transferPortBusy =>
      'المنفذ 53317 مشغول. رمز QR يعمل؛ قد يفشل LocalSend نحو هذا الجهاز.';

  @override
  String get transferMe => 'هذا الجهاز';

  @override
  String get transferDevices => 'الأجهزة';

  @override
  String get transferPayload => 'ما الذي يُرسل';

  @override
  String get transferSearchCreator => 'ابحث عن منشئ…';

  @override
  String get transferEntireLibrary => 'المكتبة بالكامل';

  @override
  String get transferClearSelection => 'مسح';

  @override
  String transferSelectedFolders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجلدات',
      one: '$count مجلد',
    );
    return '$_temp0';
  }

  @override
  String get transferNoCreatorMatch => 'لا نتيجة';

  @override
  String get transferNoDevices => 'لا جهاز بعد — امسح رمز QR على الهاتف.';

  @override
  String get transferWaitingNetwork => 'بانتظار عنوان الشبكة…';

  @override
  String get transferKnown => 'جهاز معروف';

  @override
  String get transferSend => 'إرسال';

  @override
  String get transferOtherFolder => 'مجلد آخر…';

  @override
  String get transferSending => 'جارٍ الإرسال…';

  @override
  String get transferPreparing => 'جارٍ تجهيز الملفات…';

  @override
  String get transferCompressing => 'جارٍ إنشاء أرشيف ZIP…';

  @override
  String get transferWaitingPeer => 'في انتظار قبول LocalSend…';

  @override
  String get transferNeedPayload => 'اختر منشئًا أو المكتبة بالكامل أولًا.';

  @override
  String get transferErrorHttp =>
      'تعذر الوصول للهاتف. نفس Wi-Fi ووضع استقبال LocalSend.';

  @override
  String get transferErrorBusy => 'الهاتف مشغول بنقل آخر.';

  @override
  String get transferErrorRejected => 'رفض الهاتف النقل.';

  @override
  String get transferDone => 'تم الإرسال.';

  @override
  String get transferIncomingTitle => 'نقل وارد';

  @override
  String transferIncomingBody(String alias, int count, String size) {
    return '$alias يريد إرسال $count ملفات ($size)';
  }

  @override
  String get transferAccept => 'قبول';

  @override
  String get transferReject => 'رفض';

  @override
  String get transferPeerPinTitle => 'رمز الجهاز';

  @override
  String get transferPeerPinHint => 'الرمز الظاهر على الجهاز الآخر';

  @override
  String get transferTabSend => 'إرسال';

  @override
  String get transferTabReceive => 'استقبال';

  @override
  String get transferDirectIpTitle => 'الاتصال عبر IP';

  @override
  String get transferDirectIpHint => 'مثال: 192.168.1.122';

  @override
  String get transferDirectIpAction => 'اتصال';

  @override
  String get transferScanSubnet => 'مسح الشبكة';

  @override
  String get transferScanningSubnet => 'جاري المسح…';

  @override
  String get transferRetry => 'إعادة المحاولة';

  @override
  String get transferCancel => 'إلغاء';

  @override
  String get transferDirectBrowserUrl => 'رابط المتصفح';

  @override
  String get transferCopyLink => 'نسخ الرابط';

  @override
  String get transferCopied => 'تم النسخ!';

  @override
  String get transferListeningOn => 'جاهز على الشبكة';

  @override
  String transferVideosFound(int count) {
    return '$count موجودة';
  }

  @override
  String transferAlreadyTransferred(int count) {
    return '$count تم نقلها مسبقاً';
  }

  @override
  String transferNewVideos(int count) {
    return '$count جديدة';
  }

  @override
  String transferSendNewOnly(int count) {
    return 'إرسال $count فيديو جديد';
  }

  @override
  String transferSendAll(int count) {
    return 'إرسال الكل ($count)';
  }

  @override
  String get transferOnlyNewToggle => 'إرسال الفيديوهات الجديدة فقط';

  @override
  String transferFolderBreakdown(int newCount, int alreadyCount) {
    return '$newCount جديدة • $alreadyCount منقولة';
  }

  @override
  String get transferForgetDeviceHistory => 'نسيان سجل هذا الجهاز';

  @override
  String get transferHistoryCleared => 'تم مسح سجل النقل';

  @override
  String get onboardingStart => 'ابدأ';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingDone => 'تم';

  @override
  String get onboardingSkipStep => 'تخطي';

  @override
  String get onboardingSkipAll => 'تخطي الجولة';

  @override
  String get onboardingReplay => 'إعادة الجولة';

  @override
  String get onboardingReplayDesc => 'عرض الجولة مرة أخرى';

  @override
  String get onboardingWelcomeTitle => 'جولة سريعة';

  @override
  String get onboardingWelcomeBody =>
      'نظرة قصيرة على الشاشات الرئيسية. يمكنك التخطي في أي وقت.';

  @override
  String get onboardingNewDownloadTitle => 'تنزيل جديد';

  @override
  String get onboardingNewDownloadBody =>
      'الصق رابطاً أو أرسله من إضافة المتصفح.';

  @override
  String get onboardingLibraryTitle => 'المكتبة';

  @override
  String get onboardingLibraryBody =>
      'صفّ التنزيلات حسب النشط أو المكتمل أو الفاشل.';

  @override
  String get onboardingTopBarTitle => 'شريط الأدوات';

  @override
  String get onboardingTopBarBody =>
      'ابحث وأوقف الطابور وأعد المحاولات الفاشلة.';

  @override
  String get onboardingFoldersTitle => 'مجلدات المنشئين';

  @override
  String get onboardingFoldersBody =>
      'تُجمّع التنزيلات حسب القناة. بدّل القائمة أو المجلدات ثم رتّب.';

  @override
  String get onboardingTransferTitle => 'النقل';

  @override
  String get onboardingTransferBody =>
      'اختر المجلدات وامسح رمز QR ثم اقبل على الجهاز الآخر.';

  @override
  String get onboardingStatsTitle => 'الإحصاءات';

  @override
  String get onboardingStatsBody => 'الإجماليات ومساحة القرص وسجل التنزيلات.';

  @override
  String get onboardingOutputTitle => 'مجلد الإخراج';

  @override
  String get onboardingOutputBody => 'اختر مكان حفظ الملفات.';

  @override
  String get onboardingExtensionTitle => 'إضافة المتصفح';

  @override
  String get onboardingExtensionBody =>
      'ثبّت إضافة كروم أو فايرفوكس لإرسال الروابط إلى هنا.';

  @override
  String get onboardingReadyTitle => 'جاهز';

  @override
  String get onboardingReadyBody => 'أعد الجولة من الإعدادات > عام.';

  @override
  String get pluginFeaturesTitle => 'ميزات التطبيق';

  @override
  String get pluginFeaturesHint =>
      'فعّل الشاشات والأدوات التي تستخدمها فقط. تعطيل الميزة لا يحذفها ولا يحذف بياناتها.';

  @override
  String get pluginRequired => 'أساسي';

  @override
  String get pluginActivate => 'تفعيل الميزة';

  @override
  String get pluginOpen => 'فتح الميزة';

  @override
  String get pluginInactiveTitle => 'الميزة معطّلة';

  @override
  String get pluginInactiveBody =>
      'لا تزال الميزة متاحة وبياناتها محفوظة. يمكنك إعادة تفعيلها من إعدادات الإضافات.';

  @override
  String get pluginManage => 'إدارة الإضافات';

  @override
  String get pluginWebRequest =>
      'طلب موقع TapLoad هذه الميزة. أكّد هنا لإضافتها إلى واجهتك.';

  @override
  String get pluginExternalHint =>
      'تُثبّت هذه الإضافة في المتصفح. اتبع خطوات الإعداد الموجودة أدناه.';

  @override
  String get addSheetTitle => 'تنزيل جديد';

  @override
  String addSheetPasteCopiedLink(String url) {
    return 'لصق الرابط المنسوخ: $url';
  }

  @override
  String get addSheetModeVideo => 'فيديو';

  @override
  String get addSheetModeAudioOnly => 'صوت فقط';

  @override
  String get addSheetBrowserSession => 'جلسة المتصفح';

  @override
  String get addSheetQualityChosen => 'الجودة المختارة';

  @override
  String addSheetQualityChosenWithSize(String size) {
    return 'الجودة المختارة، $size';
  }

  @override
  String get addSheetStarting => 'جارٍ البدء…';

  @override
  String get addSheetDownload => 'تنزيل';

  @override
  String get addSheetPreviewUnavailable =>
      'المعاينة غير متاحة. قد ينجح التنزيل مع ذلك.';

  @override
  String get addSheetAnalyzing => 'جارٍ تحليل الرابط…';

  @override
  String get addSheetUrlHint => 'الصق رابط الفيديو أو الوسائط';

  @override
  String get addSheetValidLink => 'رابط صالح';

  @override
  String get addSheetClear => 'مسح';

  @override
  String get addSheetPaste => 'لصق';

  @override
  String get addSheetInvalidUrl => 'يرجى إدخال رابط صالح.';

  @override
  String get addSheetUnsupportedUrl => 'الرابط غير مدعوم أو النطاق مقيّد.';

  @override
  String addSheetError(String error) {
    return 'خطأ: $error';
  }

  @override
  String get addSheetDetailBest => 'أعلى دقة متاحة';

  @override
  String get addSheetDetail1080 => 'دقة عالية';

  @override
  String get addSheetDetail720 => 'متوازن';

  @override
  String get addSheetDetail480 => 'موفّر للبيانات';

  @override
  String get addSheetDetailAudio => 'صوت مستخرج بأفضل جودة متاحة';

  @override
  String get addSheetReadoutMax => 'الأقصى';

  @override
  String get addSheetUntitledMedia => 'وسائط بلا عنوان';

  @override
  String get sizeUnitKb => 'ك.ب';

  @override
  String get sizeUnitMb => 'م.ب';

  @override
  String get sizeUnitGb => 'ج.ب';

  @override
  String get archiveMobileTitle => 'أرشيف تيك توك';

  @override
  String get archiveMobileFilters => 'عوامل التصفية';

  @override
  String get archiveMobileReset => 'إعادة تعيين';

  @override
  String get archiveMobileType => 'النوع';

  @override
  String get archiveMobileFilterAll => 'الكل';

  @override
  String get archiveMobileFilterFavorites => 'المفضلة';

  @override
  String get archiveMobileFilterLikes => 'الإعجابات';

  @override
  String get archiveMobileYear => 'السنة';

  @override
  String get archiveMobileAllYears => 'الكل';

  @override
  String get archiveMobileApplyFilters => 'تطبيق عوامل التصفية';

  @override
  String get archiveMobileBackToVideos => 'العودة إلى الفيديوهات';

  @override
  String get archiveMobileDownload => 'تنزيل';

  @override
  String get archiveMobileBatchStarted => 'بدأ تنزيل الدفعة';

  @override
  String get archiveMobileSyncTooltip => 'استيراد أو مزامنة';

  @override
  String get archiveMobileBackToLibrary => 'العودة إلى المكتبة';

  @override
  String get archiveMobileBatchRunning => 'تنزيل الدفعة قيد التنفيذ';

  @override
  String archiveMobileSkippedVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فيديو متجاوز',
      many: '$count فيديو متجاوز',
      few: '$count فيديوهات متجاوزة',
      two: 'فيديوان متجاوزان',
      one: 'فيديو واحد متجاوز',
      zero: '$count فيديو متجاوز',
    );
    return '$_temp0';
  }

  @override
  String get archiveMobileStopBatch => 'إيقاف الدفعة';

  @override
  String get archiveMobileSyncingCollections => 'مزامنة المجموعات';

  @override
  String get archiveMobileSyncWaiting =>
      'في انتظار استجابة المتصفح. أبقِ صفحة تيك توك مفتوحة.';

  @override
  String get archiveMobileChipAll => 'الكل';

  @override
  String get archiveMobileSearchHint => 'ابحث عن فيديو أو مجموعة';

  @override
  String get archiveMobileClearSearch => 'مسح البحث';

  @override
  String archiveMobileVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فيديو',
      many: '$count فيديو',
      few: '$count فيديوهات',
      two: 'فيديوان',
      one: 'فيديو واحد',
      zero: '$count فيديو',
    );
    return '$_temp0';
  }

  @override
  String get archiveMobileClearSelection => 'مسح التحديد';

  @override
  String get archiveMobileSelectAll => 'تحديد الكل';

  @override
  String get archiveMobileManageCollections => 'إدارة المجموعات';

  @override
  String get archiveMobilePlayFullscreen => 'تشغيل الفيديوهات بملء الشاشة';

  @override
  String get archiveMobileNoVideos => 'لم يتم العثور على أي فيديو';

  @override
  String get archiveMobileVideoAdded => 'تمت إضافة الفيديو إلى قائمة التنزيل.';

  @override
  String archiveMobileTileLabel(String date) {
    return 'فيديو $date';
  }

  @override
  String get archiveMobileProgress => 'التقدم';

  @override
  String archiveMobileSelectedLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'محدد',
      one: 'محدد',
    );
    return '$_temp0';
  }

  @override
  String get statsMobileBackToLibrary => 'العودة إلى المكتبة';

  @override
  String get statsMobileTotalSinceInstall => 'إجمالي ما تم تنزيله منذ التثبيت';

  @override
  String get statsMobileActivity => 'النشاط';

  @override
  String get statsMobileLast12Weeks => 'آخر 12 أسبوعًا';

  @override
  String get statsMobileLess => 'أقل';

  @override
  String get statsMobileMore => 'أكثر';

  @override
  String get statsMobileBySource => 'التنزيلات حسب المصدر';

  @override
  String statsMobileDownloadsSummary(int total, int today) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total تنزيل',
      many: '$total تنزيلًا',
      few: '$total تنزيلات',
      two: 'تنزيلان',
      one: 'تنزيل واحد',
      zero: '$total تنزيل',
    );
    return '$_temp0، $today اليوم';
  }

  @override
  String get statsMobileHeatmapLabel => 'خريطة حرارية للتنزيلات اليومية';

  @override
  String get statsMobileOthers => 'أخرى';

  @override
  String get statsMobileUnitB => 'بايت';

  @override
  String get statsMobileUnitKB => 'ك.ب';

  @override
  String get statsMobileUnitMB => 'م.ب';

  @override
  String get statsMobileUnitGB => 'ج.ب';

  @override
  String get statsMobileUnitTB => 'ت.ب';

  @override
  String get settingsHubEngine => 'محرك yt-dlp';

  @override
  String get settingsHubUnavailable => 'غير متاح';

  @override
  String get settingsHubChecking => 'جارٍ التحقق…';

  @override
  String get settingsHubCheckUpdates => 'التحقق من التحديثات';

  @override
  String get settingsHubAutoUpdate => 'التحديث التلقائي';

  @override
  String get settingsHubChannel => 'قناة التحديث';

  @override
  String get settingsHubChannelNightly => 'ليلي';

  @override
  String get settingsHubChannelStable => 'مستقر';

  @override
  String get settingsHubUpdateFailed => 'تعذّر التحقق، حاول لاحقًا.';

  @override
  String get settingsHubUpToDate => 'yt-dlp محدّث بالفعل';

  @override
  String get settingsHubUpdated => 'تم تحديث yt-dlp';

  @override
  String settingsHubUpdateError(String error) {
    return 'خطأ في التحديث: $error';
  }

  @override
  String get settingsHubParallel => 'التنزيلات المتوازية';

  @override
  String get settingsHubParallelHint => 'سرعة أكبر وحرارة أعلى';

  @override
  String get settingsHubStorage => 'التخزين';

  @override
  String settingsHubStorageFree(String free, String total) {
    return '$free متاح من $total';
  }

  @override
  String get settingsHubWifiOnly => 'الواي فاي فقط';

  @override
  String get settingsHubWifiOnlyHint => 'عدم بدء أي تنزيل عبر بيانات الجوال';

  @override
  String get detailsWifiOnlyHeadline =>
      'خيار الواي فاي فقط مفعّل: اتصل بالواي فاي ثم أعد المحاولة';

  @override
  String get detailsStatusFailed => 'فشل';

  @override
  String get detailsStatusDownloading => 'جارٍ التنزيل';

  @override
  String get detailsStatusExtracting => 'جارٍ تحليل الرابط';

  @override
  String get detailsStatusDuplicate => 'مضاف مسبقًا';

  @override
  String get detailsDiagnostic => 'التشخيص';

  @override
  String get detailsStepResolve => 'تحليل الرابط';

  @override
  String get detailsStepReadPage => 'قراءة الصفحة';

  @override
  String get detailsStepExtractFormats => 'استخراج الصيغ';

  @override
  String get detailsStepDownload => 'التنزيل';

  @override
  String get detailsStepMerge => 'دمج الصوت والفيديو';

  @override
  String get detailsStepFailMerge => 'فشل تجميع الملف';

  @override
  String get detailsStepFailTransfer => 'تم قطع النقل';

  @override
  String get detailsStepFailNoMedia => 'لا توجد وسائط متاحة';

  @override
  String detailsEngineUpdated(String status) {
    return 'تم تحديث المحرك: $status';
  }

  @override
  String detailsYtDlpUpdateSuccess(String status) {
    return 'نجح تحديث yt-dlp: $status';
  }

  @override
  String detailsEngineUpdateError(String error) {
    return 'حدث خطأ أثناء التحديث: $error';
  }

  @override
  String get detailsLinkCopied => 'تم نسخ الرابط إلى الحافظة';

  @override
  String get detailsShare => 'مشاركة';

  @override
  String get detailsOpenWith => 'فتح باستخدام';

  @override
  String get detailsCopyLink => 'نسخ الرابط';

  @override
  String get detailsRestart => 'إعادة البدء';

  @override
  String get detailsPlayVideo => 'تشغيل الفيديو';

  @override
  String get detailsInfoTitle => 'المعلومات';

  @override
  String get detailsInfoSource => 'المصدر';

  @override
  String get detailsInfoSize => 'الحجم';

  @override
  String get detailsInfoFile => 'الملف';

  @override
  String get detailsInfoId => 'المعرّف';

  @override
  String get detailsUpdatingEngine => 'جارٍ تحديث المحرك…';

  @override
  String get detailsRepairAuto => 'إصلاح تلقائي';

  @override
  String get detailsSignInBrowser => 'تسجيل الدخول في المتصفح';

  @override
  String get detailsAgeSolutions => 'عرض الحلول (+18)';

  @override
  String get detailsTechnicalDetails => 'التفاصيل التقنية';

  @override
  String get detailsNoLogs => 'لا يوجد سجل متاح.';

  @override
  String get detailsCopyLogs => 'نسخ السجلات';

  @override
  String get detailsLogsCopied => 'تم نسخ السجلات';

  @override
  String get detailsHeadlineAgeVerification => 'التحقق من العمر مطلوب';

  @override
  String detailsHeadlineHostRefused(String host) {
    return 'رفض $host الطلب';
  }

  @override
  String get detailsHeadlineTooManyRequests => 'طلبات كثيرة جدًا، الوصول مقيّد';

  @override
  String get detailsHeadlinePrivateVideo => 'فيديو خاص أو محذوف';

  @override
  String get detailsHeadlineGeoBlocked => 'المحتوى محظور في بلدك';

  @override
  String get detailsHeadlineCopyright => 'تمت إزالته بسبب حقوق النشر';

  @override
  String get detailsHeadlineSuspended => 'الحساب أو المحتوى معلّق';

  @override
  String get detailsHeadlineNoMedia => 'لا توجد وسائط في هذا الرابط';

  @override
  String get detailsHeadlineUnsupportedUrl => 'الرابط غير مدعوم';

  @override
  String get detailsHeadlineUnavailable => 'المحتوى غير متاح';

  @override
  String get detailsHeadlineLiveOffline => 'البث المباشر غير متصل';

  @override
  String get detailsHeadlineAntiBot => 'تم اكتشاف حماية ضد الروبوتات';

  @override
  String get detailsHeadlineNoFormats => 'لا توجد صيغة متاحة';

  @override
  String get detailsHeadlineLoginRequired => 'تسجيل الدخول مطلوب';

  @override
  String get detailsHeadlineNetwork => 'مشكلة في الشبكة';

  @override
  String get detailsHeadlineFailed => 'فشل التنزيل';

  @override
  String downloadCardDeleteConfirm(String title) {
    return 'هل تريد حذف \"$title\"؟';
  }

  @override
  String get downloadCardAgeVerification => 'التحقق من العمر (+18)، عرض الحلول';

  @override
  String get fileDeletedFromDisk =>
      'سيُحذف الملف من القرص نهائيًا. لا يمكن التراجع عن ذلك.';

  @override
  String downloadCardFailedMeta(String source) {
    return '$source، فشل. عرض التشخيص';
  }

  @override
  String downloadCardQueuePosition(int position) {
    return 'الموضع $position في قائمة الانتظار';
  }

  @override
  String downloadCardSizeOf(String done, String total) {
    return '$done من $total';
  }

  @override
  String get libraryHeaderArchive => 'أرشيف TikTok';

  @override
  String get libraryHeaderFailed => 'الفاشلة';

  @override
  String get libraryHeaderFolders => 'المجلدات';

  @override
  String libraryHeaderMoreActive(int count) {
    return '+$count قيد التنفيذ';
  }

  @override
  String get libraryHeaderLiveSpeed => 'السرعة المباشرة';

  @override
  String libraryHeaderRemaining(String eta) {
    return 'المتبقي $eta';
  }

  @override
  String get libraryHeaderUnitGBps => 'جيجابايت/ث';

  @override
  String get libraryHeaderUnitMBps => 'ميجابايت/ث';

  @override
  String get libraryHeaderUnitKBps => 'كيلوبايت/ث';

  @override
  String get libraryHeaderUnitBps => 'بايت/ث';

  @override
  String clipboardCapsuleCopied(String platform) {
    return 'تم نسخ الرابط، $platform';
  }

  @override
  String get clipboardCapsuleMediaLink => 'رابط وسائط';

  @override
  String get clipboardCapsuleDownload => 'تنزيل';

  @override
  String get clipboardCapsuleDismiss => 'تجاهل';

  @override
  String get shellTabLibrary => 'المكتبة';

  @override
  String get shellTabBrowse => 'تصفح';

  @override
  String get shellTabSend => 'إرسال';

  @override
  String get shellTabSettings => 'الإعدادات';

  @override
  String get browserMobileTitle => 'المتصفح';

  @override
  String get browserMobileBack => 'السابق';

  @override
  String get browserMobileForward => 'التالي';

  @override
  String get browserMobileReload => 'إعادة التحميل';

  @override
  String get browserMobileReadyToDownload => 'الصفحة جاهزة للتنزيل';

  @override
  String get browserMobileDownload => 'تنزيل';

  @override
  String get oledKitStepperLess => 'أقل';

  @override
  String get oledKitStepperMore => 'أكثر';

  @override
  String oledKitFragmentsReceived(int done, int total) {
    return 'تم استلام $done من $total جزءًا';
  }

  @override
  String get settingsTilesNotFound => 'غير موجود';

  @override
  String get settingsOutputChangeFolderTitle => 'تغيير المجلد';

  @override
  String get settingsOutputChangeFolderBody =>
      'هل تريد نقل جميع مقاطع الفيديو والصور المصغرة الحالية تلقائيًا إلى هذا المجلد الجديد؟';

  @override
  String get settingsOutputChangeFolderOnly => 'تغيير المجلد فقط';

  @override
  String get settingsOutputMigrateFiles => 'نقل الملفات';

  @override
  String get settingsOutputMigrateLibraryTitle => 'نقل المكتبة';

  @override
  String get settingsOutputMigrateLibraryDesc =>
      'نقل جميع مقاطع الفيديو والصور المصغرة إلى قرص أو مجلد آخر';

  @override
  String get settingsOutputReorganizeTitle =>
      'إعادة تنظيم مقاطع الفيديو الحالية';

  @override
  String get settingsOutputReorganizeDesc =>
      'ترتيب مقاطع الفيديو التي تم تنزيلها في مجلدات فرعية حسب صانع المحتوى (مع محاكاة)';

  @override
  String get settingsSmartRecommendedRules => 'القواعد الموصى بها';

  @override
  String settingsSystemYtDlpUpdated(String result) {
    return 'تم تحديث yt-dlp: $result';
  }

  @override
  String settingsSystemUpdateError(String error) {
    return 'خطأ في التحديث: $error';
  }

  @override
  String get settingsSystemUpdateEngineTitle => 'تحديث محرك yt-dlp';

  @override
  String get settingsSystemUpdateEngineDownloading =>
      'جارٍ تنزيل أحدث إصدار (nightly)...';

  @override
  String get settingsSystemUpdateEngineDesc =>
      'التحقق من أحدث إصدار من yt-dlp وتثبيته';

  @override
  String transferMobileAddFolders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إضافة $count مجلدات',
      two: 'إضافة مجلدين',
      one: 'إضافة مجلد واحد',
    );
    return '$_temp0';
  }

  @override
  String get transferMobileBroadcastDone => 'تم بث إشارة الاكتشاف على الشبكة';

  @override
  String get transferMobileBroadcastTooltip => 'بث إعلان على الشبكة';

  @override
  String transferMobileBytesOf(String done, String total) {
    return '$done من $total';
  }

  @override
  String get transferMobileCheckAll => 'تحديد الكل';

  @override
  String get transferMobileUncheckAll => 'إلغاء تحديد الكل';

  @override
  String get transferMobileClearList => 'مسح القائمة';

  @override
  String transferMobileCreatorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صنّاع محتوى',
      two: 'صانعا محتوى',
      one: 'صانع محتوى واحد',
    );
    return '$_temp0';
  }

  @override
  String get transferMobileDemoNoFiles =>
      'وضع العرض التجريبي: لا يمكن الوصول إلى أي ملف شخصي.';

  @override
  String get transferMobileDemoSendSimulated =>
      'وضع العرض التجريبي: إرسال محاكى، لم يُنقل أي ملف.';

  @override
  String get transferMobileDeviceNotFound =>
      'لم يتم العثور على جهاز في هذا العنوان.';

  @override
  String transferMobileDeviceUnreachable(String address) {
    return 'تعذّر الوصول إلى الجهاز ($address)';
  }

  @override
  String get transferMobileDiagBusy => 'الجهاز المستقبِل مشغول بنقل آخر.';

  @override
  String get transferMobileDiagChecksumMismatch =>
      'خطأ في سلامة البيانات (عدم تطابق المجموع الاختباري).';

  @override
  String get transferMobileDiagCommunication => 'خطأ في الاتصال بالجهاز.';

  @override
  String get transferMobileDiagConnectionRefused =>
      'تم رفض الاتصال. افتح LocalSend على الجهاز المستقبِل وفعّل وضع الاستقبال.';

  @override
  String get transferMobileDiagPinRequired => 'الجهاز المستقبِل يتطلب رمز PIN.';

  @override
  String get transferMobileDiagRejected =>
      'رفض المستخدم النقل على الجهاز المستقبِل.';

  @override
  String get transferMobileDiagTimeout =>
      'انتهت مهلة الاتصال. تأكد من أن الجهاز المستقبِل يعمل وأنه على شبكة Wi-Fi نفسها.';

  @override
  String get transferMobileDiagUnreachable =>
      'تأكد من أن LocalSend مفتوح على هذا الجهاز وأنه على شبكة Wi-Fi نفسها.';

  @override
  String transferMobileFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملفات',
      two: 'ملفان',
      one: 'ملف واحد',
    );
    return '$_temp0';
  }

  @override
  String transferMobileFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجلدات',
      two: 'مجلدان',
      one: 'مجلد واحد',
    );
    return '$_temp0';
  }

  @override
  String transferMobileFolderPickError(String error) {
    return 'خطأ في اختيار المجلد: $error';
  }

  @override
  String get transferMobileFoldersAction => 'المجلدات...';

  @override
  String get transferMobileVideosAction => 'مقاطع الفيديو...';

  @override
  String get transferMobileHeaderReceiving => 'الاستقبال';

  @override
  String get transferMobileHeaderSending => 'الإرسال';

  @override
  String get transferMobileIpAddress => 'عنوان IP';

  @override
  String get transferMobileKindDesktop => 'حاسوب';

  @override
  String get transferMobileKindHeadless => 'بدون شاشة';

  @override
  String get transferMobileKindMobile => 'هاتف';

  @override
  String get transferMobileKindServer => 'خادم';

  @override
  String get transferMobileKindWeb => 'متصفح';

  @override
  String transferMobileLibraryNewOfTotal(
    String library,
    int newest,
    int found,
  ) {
    return '$library ($newest جديد / $found)';
  }

  @override
  String get transferMobileMarkKnown => 'وضع علامة كجهاز معروف';

  @override
  String get transferMobileUnmarkKnown => 'إزالة من الأجهزة المعروفة';

  @override
  String transferMobileMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملفات وسائط',
      two: 'ملفا وسائط',
      one: 'ملف وسائط واحد',
    );
    return '$_temp0';
  }

  @override
  String get transferMobileMediaFallback => 'وسائط';

  @override
  String transferMobileMediaSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count ملفات وسائط',
      two: 'تم تحديد ملفي وسائط',
      one: 'تم تحديد ملف وسائط واحد',
    );
    return '$_temp0';
  }

  @override
  String transferMobileNameNewCount(String name, int newest) {
    return '$name ($newest جديد)';
  }

  @override
  String transferMobileNearbyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أجهزة قريبة',
      two: 'جهازان قريبان',
      one: 'جهاز واحد قريب',
      zero: 'لا توجد أجهزة قريبة',
    );
    return '$_temp0';
  }

  @override
  String transferMobileNewVideosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فيديوهات جديدة',
      two: 'فيديوان جديدان',
      one: 'فيديو جديد واحد',
    );
    return '$_temp0';
  }

  @override
  String get transferMobileNoDataSent => 'لم تُرسل أي بيانات';

  @override
  String get transferMobileNoFolderMatch => 'لا يوجد مجلد مطابق';

  @override
  String get transferMobilePeerPinExplain =>
      'يحمي هذا الجهاز المستقبِل عمليات الاستقبال برمز PIN محدد في إعدادات LocalSend الخاصة به.\n\nأدخل رمز PIN المضبوط على هاتفك (أو عطّل خيار PIN في إعدادات هاتفك للإرسال بدون رمز).';

  @override
  String transferMobilePeerPinRequired(String alias) {
    return 'رمز PIN مطلوب من $alias';
  }

  @override
  String get transferMobilePinExample => 'مثال: 1234';

  @override
  String get transferMobilePinLabel => 'رمز PIN الأمني';

  @override
  String transferMobilePortAltActive(int port) {
    return 'المنفذ 53317 مشغول. المنفذ البديل $port نشط.';
  }

  @override
  String get transferMobilePortDefault => 'المنفذ (الافتراضي: 53317)';

  @override
  String get transferMobileQrHide => 'إخفاء رمز QR';

  @override
  String get transferMobileQrShow => 'إظهار رمز QR';

  @override
  String get transferMobileQrShowMobileToMobile =>
      'إظهار رمز QR (من هاتف إلى هاتف)';

  @override
  String get transferMobileReadyToReceive => 'جاهز للاستقبال';

  @override
  String get transferMobileReceiveFiles => 'استقبال الملفات';

  @override
  String get transferMobileRefresh => 'تحديث';

  @override
  String get transferMobileRefreshSearch => 'تحديث البحث';

  @override
  String transferMobileScanFolders(int scanned, int total, int videos) {
    String _temp0 = intl.Intl.pluralLogic(
      videos,
      locale: localeName,
      other: '$videos فيديوهات',
      two: 'فيديوان',
      one: 'فيديو واحد',
    );
    return 'المجلدات $scanned / $total ($_temp0)...';
  }

  @override
  String transferMobileScanVideosFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم العثور على $count فيديوهات...',
      two: 'تم العثور على فيديوين...',
      one: 'تم العثور على فيديو واحد...',
    );
    return '$_temp0';
  }

  @override
  String get transferMobileSearchDemoMedia => 'ابحث عن ملف وسائط تجريبي...';

  @override
  String transferMobileSelectedOfTotal(int selected, int total) {
    return '$selected/$total محددة';
  }

  @override
  String get transferMobileShowPinQr => 'إظهار رمز PIN ورمز QR الخاصين بي';

  @override
  String get transferMobileSimulation => 'محاكاة';

  @override
  String get transferMobileSubfoldersFilter => 'تصفية المجلدات الفرعية...';

  @override
  String transferMobileSubfoldersFoundIn(String name) {
    return 'المجلدات الموجودة في $name';
  }

  @override
  String get transferMobileSubfoldersTitle => 'اختيار المجلدات';

  @override
  String get transferMobileUpToDate => 'محدّث';

  @override
  String transferMobileUpToDateCount(int count) {
    return 'محدّث ($count)';
  }

  @override
  String transferMobileVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فيديوهات',
      two: 'فيديوان',
      one: 'فيديو واحد',
    );
    return '$_temp0';
  }

  @override
  String transferMobileVideosZipped(int count) {
    return '$count فيديوهات (مجمّعة في ZIP)';
  }

  @override
  String get transferMobileVisibleOnLan => 'مرئي على الشبكة المحلية';

  @override
  String get transferMobileVisibleOnWifi => 'مرئي على شبكة Wi-Fi المحلية';

  @override
  String get transferMobileZipActive => 'ZIP مفعّل';

  @override
  String get transferMobileZipArchive => 'أرشفة بصيغة ZIP';

  @override
  String get transferMobileZipEnabled => 'أرشيف ZIP: مفعّل';

  @override
  String get transferMobileZipHintLarge =>
      'ZIP مفعّل. مع المجلدات الكبيرة، يؤدي تعطيل ZIP إلى تسريع الإرسال المباشر إلى المعرض.';

  @override
  String get transferMobileZipHintMulti =>
      'عدة ملفات إلى أرشيف ZIP واحد (بدون ضغط، مقاطع الفيديو مضغوطة أصلًا)';

  @override
  String get transferMobileZipHintOff =>
      'تُرسل الملفات كما هي إلى LocalSend (مباشرة إلى المعرض)';

  @override
  String get transferMobileZipTooltip =>
      'تجميع عدة ملفات في أرشيف ZIP واحد (نسخ، بدون ضغط)';

  @override
  String get detailsStepFailMetered => 'يتم استخدام بيانات الجوال';

  @override
  String get archiveMobileCollectionLiked => 'الفيديوهات المعجب بها';

  @override
  String get archiveMobileCollectionUnsortedFavorites => 'المفضلة غير المصنفة';

  @override
  String get browserSniffTitle => 'الوسائط المكتشفة';

  @override
  String get browserSniffHint =>
      'ما حمّلته هذه الصفحة. اختيار أحدها يحمّله بجلسة متصفحك.';

  @override
  String browserSniffCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم اكتشاف $count وسائط',
      two: 'تم اكتشاف وسيطين',
      one: 'تم اكتشاف وسيط واحد',
    );
    return '$_temp0';
  }

  @override
  String get browserSniffOpen => 'التدفقات';

  @override
  String get browserSniffKindHls => 'تدفق HLS';

  @override
  String get browserSniffKindDash => 'تدفق DASH';

  @override
  String get browserSniffKindVideo => 'ملف فيديو';

  @override
  String get browserSniffKindAudio => 'ملف صوتي';

  @override
  String get browserSniffDrmNote =>
      'يتم اكتشاف المحتوى المحمي (DRM) لكن لا يمكن تنزيله.';

  @override
  String get backAgainToExit => 'اضغط رجوع مرة أخرى للخروج';

  @override
  String get archiveHubImport => 'استيراد ملف TikTok';

  @override
  String get archiveHubImportHint => 'اختر ملف JSON المُصدَّر من TikTok.';

  @override
  String get archiveHubPick => 'اختيار ملف';

  @override
  String get archiveHubOpen => 'فتح المكتبة';

  @override
  String archiveHubCollections(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعات',
      two: 'مجموعتان',
      one: 'مجموعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get archiveHubLoading => 'جارٍ فهرسة مكتبتك…';

  @override
  String get launchWordmark => 'TapLoad';

  @override
  String get launchContinueAnyway => 'المتابعة على أي حال';

  @override
  String get onbSkip => 'تخطي';

  @override
  String get onbNext => 'التالي';

  @override
  String get onbStart => 'ابدأ';

  @override
  String get onbPage1Title => 'الصق رابطًا.\nوانتهى الأمر.';

  @override
  String get onbPage1Body => 'شارك من أي تطبيق، أو المس + لإضافة تنزيل.';

  @override
  String get onbPage2Title => 'تصفّح.\nونحن نكتشف.';

  @override
  String get onbPage2Body =>
      'افتح موقعًا في تبويب الويب. تظهر الوسائط التي يشغّلها جاهزة للحفظ.';

  @override
  String get onbPage3Title => 'مكتبتك،\nبدون إنترنت.';

  @override
  String get onbPage3Body => 'كل شيء مخزّن على هاتفك ويعمل بدون اتصال.';

  @override
  String get onbPage4Title => 'كل شيء جاهز.';

  @override
  String get onbPage4Body => 'شارك رابطًا مع التطبيق، أو المس + للبدء.';

  @override
  String onbPageLabel(int current, int total) {
    return 'الصفحة $current من $total';
  }

  @override
  String etaSeconds(int seconds) {
    return '$seconds ث';
  }

  @override
  String etaMinutesSeconds(int minutes, int seconds) {
    return '$minutes د $seconds ث';
  }

  @override
  String etaHoursMinutes(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get archiveCollSearch => 'ابحث عن مجموعة';

  @override
  String get archiveCollEmpty => 'لم يتم العثور على مجموعة';

  @override
  String get archiveCollShowVideos => 'عرض الفيديوهات';

  @override
  String archiveCollDownloadAll(int count) {
    return 'تنزيل الكل ($count)';
  }

  @override
  String get archiveCollReset => 'إزالة الفيديوهات من هذه المجموعة';

  @override
  String get archiveCollResetTitle => 'إعادة تعيين المجموعة';

  @override
  String archiveCollResetBody(int count, String name) {
    return 'إزالة $count فيديو من «$name»؟ تبقى الفيديوهات ومجموعاتها الأخرى.';
  }

  @override
  String get archiveCollResetConfirm => 'إزالة';

  @override
  String archiveCollResetDone(String name) {
    return 'تم إفراغ «$name»';
  }

  @override
  String get archiveCollDelete => 'حذف المجموعة';

  @override
  String archiveCollDeleteBody(int count, String name) {
    return 'حذف «$name» نهائيًا؟ تبقى فيديوهاتها ($count) على جهازك لكنها تغادر هذا المجلد.';
  }

  @override
  String get archiveCollDeleteConfirm => 'حذف';

  @override
  String archiveCollDeleteDone(String name) {
    return 'تم حذف «$name»';
  }

  @override
  String get archiveCollClear => 'إعادة تعيين الأرشيف بالكامل';

  @override
  String get archiveCollClearBody =>
      'حذف كل المجموعات والتصنيفات واستيراد TikTok المحلي؟ تبقى الفيديوهات التي تم تنزيلها.';

  @override
  String get archiveCollClearConfirm => 'حذف الكل';

  @override
  String get archiveCollClearDone => 'تمت إعادة تعيين أرشيف TikTok';

  @override
  String get libraryPhaseAnalyzing => 'جارٍ تحليل الرابط…';

  @override
  String get libraryPhaseConnecting => 'جارٍ الاتصال بالخادم…';

  @override
  String get libraryPhaseFinalizing => 'جارٍ إنهاء الملف…';

  @override
  String get libraryDoneTitle => 'اكتمل';

  @override
  String get libraryDoneAverage => 'في المتوسط';

  @override
  String libraryDoneSummary(String size, String time) {
    return '$size خلال $time';
  }

  @override
  String get alreadyTitle => 'موجود بالفعل في مكتبتك';

  @override
  String alreadyBody(String title) {
    return '«$title» تم تنزيله من قبل، لذلك لم يُنقل شيء. افتحه أو استبدله بنسخة جديدة.';
  }

  @override
  String get alreadyOpen => 'فتح';

  @override
  String get alreadyReplace => 'تنزيل مرة أخرى';

  @override
  String get alreadyDismiss => 'إغلاق';

  @override
  String get sortFieldDate => 'التاريخ';

  @override
  String get sortFieldName => 'الاسم';

  @override
  String get sortFieldSize => 'الحجم';

  @override
  String get moreActions => 'مزيد من الإجراءات';

  @override
  String get retryFailedAction => 'إعادة محاولة الفاشلة';

  @override
  String retryingFailed(int count) {
    return 'إعادة محاولة $count من التنزيلات الفاشلة';
  }

  @override
  String get pauseActiveAction => 'إيقاف التنزيلات النشطة مؤقتًا';

  @override
  String get pauseActiveTooltip => 'إيقاف كل التنزيلات النشطة مؤقتًا';

  @override
  String get activeDownloadsPaused => 'تم إيقاف التنزيلات النشطة مؤقتًا';

  @override
  String get startQueueAction => 'بدء قائمة الانتظار';

  @override
  String get startQueueTooltip => 'بدء التنزيلات المنتظرة والمتوقفة والفاشلة';

  @override
  String get queueStarted => 'بدأت قائمة الانتظار';

  @override
  String get clearCompletedAction => 'مسح المكتملة';

  @override
  String get clearCompletedDone => 'تم حذف التنزيلات المكتملة';

  @override
  String get clearFailedAction => 'مسح الفاشلة';

  @override
  String get clearFailedDone => 'تم مسح التنزيلات الفاشلة';

  @override
  String get reduceEffects => 'تقليل المؤثرات المرئية';

  @override
  String get reduceEffectsDesc =>
      'يعطّل التمويه والرسوم المتحركة في الخلفية. أكثر سلاسة على الأجهزة المتواضعة.';

  @override
  String get emptyLibraryHint => 'اضغط Ctrl+N والصق رابط فيديو.';

  @override
  String get clearSearchAndFilters => 'مسح البحث والمرشحات';

  @override
  String get inspectorPlayMedia => 'تشغيل الوسائط';

  @override
  String get inspectorSourceUrl => 'رابط المصدر';

  @override
  String get inspectorLocalFile => 'الملف المحلي';

  @override
  String get urlCopied => 'تم نسخ الرابط إلى الحافظة';

  @override
  String get showInFolder => 'إظهار في المجلد';

  @override
  String get detailsAction => 'التفاصيل';

  @override
  String failedRetryBadge(int count) {
    return '$count فاشلة · إعادة المحاولة';
  }

  @override
  String retryAllFailedTooltip(int count) {
    return 'إعادة محاولة كل التنزيلات الفاشلة ($count)';
  }

  @override
  String get ageCheckRequired => 'مطلوب التحقق من العمر (+18)';

  @override
  String get ageCheckSeeSolutions => 'عرض الحلول (+18)';

  @override
  String clearCompletedConfirm(int count) {
    return 'حذف $count من التنزيلات المكتملة؟';
  }

  @override
  String get filesDeletedFromDisk =>
      'ستُحذف ملفاتها من القرص نهائيًا. لا يمكن التراجع عن ذلك.';

  @override
  String get archivePurgeSelect => 'تحديد';

  @override
  String get archivePurgeSelectTooltip => 'حدد مجموعات لحذف فيديوهاتها';

  @override
  String archivePurgeSelectedCount(int count) {
    return '$count محددة';
  }

  @override
  String get archivePurgeAction => 'حذف فيديوهاتها';

  @override
  String get archivePurgeMenu => 'حذف الفيديوهات المنزّلة';

  @override
  String archivePurgeTitle(int count) {
    return 'حذف فيديوهات $count من المجموعات؟';
  }

  @override
  String archivePurgeBody(int videos, int files) {
    return 'ستخرج $videos فيديو من الأرشيف وستُحذف $files ملفات منزّلة نهائيًا من القرص. وستُزال المجموعات.';
  }

  @override
  String archivePurgeKept(int count) {
    return 'سيتم الاحتفاظ بـ $count فيديو موجودة أيضًا في مجموعة تحتفظ بها.';
  }

  @override
  String archivePurgeDone(int files, int videos) {
    return 'حُذفت $files ملفات وأُزيلت $videos فيديو';
  }

  @override
  String archiveVideoTitle(String date) {
    return 'فيديو بتاريخ $date';
  }

  @override
  String get settingsToolsSection => 'الأدوات';

  @override
  String get transferAddressTooltip =>
      'عنوانك على شبكة Wi-Fi هذه: تتصل به الأجهزة الأخرى';

  @override
  String get designHeroTitle => 'ماذا\nسنحمّل؟';

  @override
  String get designPasteHint =>
      'الصق رابط YouTube أو TikTok أو Instagram أو X…';

  @override
  String get designDownload => 'تحميل';

  @override
  String get designClipboardFound => 'تم العثور على رابط في الحافظة';

  @override
  String designTodayCaption(String size) {
    return 'تنزيلات · $size';
  }

  @override
  String get designInProgress => 'قيد التنزيل';

  @override
  String get designPauseAll => 'إيقاف الكل مؤقتًا';

  @override
  String get designResumeAll => 'استئناف الكل';

  @override
  String designRemaining(String eta) {
    return 'متبقٍ $eta';
  }

  @override
  String get designQueue => 'قائمة الانتظار';

  @override
  String get designSeeAll => 'عرض الكل';

  @override
  String designStorageDrive(String drive) {
    return 'التخزين · $drive';
  }

  @override
  String designFree(String size) {
    return '$size متاحة';
  }

  @override
  String get designFilterAll => 'الكل';

  @override
  String get designFilterVideo => 'فيديو';

  @override
  String get designFilterAudio => 'صوت';

  @override
  String get designFilterImages => 'صور';

  @override
  String get designFailed => 'فشل';

  @override
  String get designNothingActive => 'لا يوجد تنزيل الآن. الصق رابطًا للبدء.';

  @override
  String get designQueueEmpty => 'لا شيء في الانتظار';

  @override
  String get designLibraryEmpty => 'مكتبتك فارغة حاليًا.';

  @override
  String get designArchivesTab => 'الأرشيف';

  @override
  String get nocturneGreetingMorning => 'صباح الخير';

  @override
  String get nocturneGreetingAfternoon => 'طاب يومك';

  @override
  String get nocturneGreetingEvening => 'مساء الخير';

  @override
  String nocturneActiveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تنزيل جارٍ',
      many: '$count تنزيلًا جاريًا',
      few: '$count تنزيلات جارية',
      two: 'تنزيلان جاريان',
      one: 'تنزيل واحد جارٍ',
      zero: 'لا توجد تنزيلات جارية',
    );
    return '$_temp0';
  }

  @override
  String get nocturneNext => 'التالي';

  @override
  String get nocturneRecent => 'آخر التنزيلات';

  @override
  String nocturneSizeOf(String done, String total) {
    return '$done من $total';
  }

  @override
  String get nocturneStatsTitle => 'نشاطك';

  @override
  String get nocturneStatDownloads => 'التنزيلات';

  @override
  String get nocturneStatVolume => 'الحجم المُنزَّل';

  @override
  String nocturneLastDays(int count) {
    return 'آخر $count يومًا';
  }

  @override
  String get nocturnePerDay => 'التنزيلات في اليوم';

  @override
  String nocturneDaysShort(int count) {
    return '$count ي';
  }

  @override
  String nocturneDaysAgo(int count) {
    return 'قبل $count يومًا';
  }

  @override
  String get nocturneToday => 'اليوم';

  @override
  String get nocturneBySource => 'حسب المصدر';

  @override
  String get nocturneByFormat => 'حسب الصيغة';

  @override
  String get nocturneChange => 'تغيير';

  @override
  String get nocturneFileLayout => 'ترتيب الملفات';

  @override
  String get nocturneTokenSite => 'الموقع';

  @override
  String get nocturneTokenCreator => 'المنشئ';

  @override
  String get nocturneTokenTitle => 'العنوان';

  @override
  String get nocturneAppearanceDesc => 'اختر تصميم TapLoad.';

  @override
  String get nocturneToolsDesc => 'الأدوات التي تُجري التنزيلات.';

  @override
  String get nocturneDecrease => 'إنقاص';

  @override
  String get nocturneIncrease => 'زيادة';

  @override
  String get nocturneArchiveEyebrow => 'أرشيف محلي · TikTok';

  @override
  String nocturneWordVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فيديوهات',
      one: 'فيديو',
    );
    return '$_temp0';
  }

  @override
  String nocturneWordCollections(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مجموعات',
      one: 'مجموعة',
    );
    return '$_temp0';
  }

  @override
  String nocturneWordFavorites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مفضلات',
      one: 'مفضلة',
    );
    return '$_temp0';
  }

  @override
  String get nocturneSync => 'مزامنة';

  @override
  String get nocturneSyncing => 'جارٍ المزامنة…';

  @override
  String nocturneStopBatch(int done, int total) {
    return 'إيقاف · $done/$total';
  }

  @override
  String get nocturneDownloadAll => 'تنزيل الكل';

  @override
  String get nocturneTabVideos => 'الفيديوهات';

  @override
  String get nocturneTabCollections => 'المجموعات';

  @override
  String get nocturneTabFavorites => 'المفضلة';

  @override
  String get nocturneImport => 'استيراد';

  @override
  String get nocturneArchiveSearch => 'ابحث عن فيديو أو مجموعة…';

  @override
  String get nocturneClear => 'مسح';

  @override
  String nocturneCountVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فيديو',
      one: 'فيديو واحد',
    );
    return '$_temp0';
  }

  @override
  String get nocturneSelectAll => 'تحديد الكل';

  @override
  String nocturneSelectedClear(int count) {
    return '$count محددة · مسح';
  }

  @override
  String get nocturneDownloadSelection => 'تنزيل المحدد';

  @override
  String get nocturneQueued => 'أُضيفت الفيديوهات إلى قائمة التنزيل.';

  @override
  String nocturneBatchSkipped(int done, int total, int skipped) {
    return '$done / $total ($skipped متجاهلة)';
  }

  @override
  String get nocturneNoMatch => 'لا يوجد فيديو يطابق عوامل التصفية';

  @override
  String get nocturneResetFilters => 'إعادة ضبط عوامل التصفية';

  @override
  String get nocturneFilters => 'عوامل التصفية';

  @override
  String get nocturneTransferEyebrow => 'شبكة Wi-Fi محلية';

  @override
  String get nocturneTransferTitle => 'أرسل إلى هاتفك';

  @override
  String get nocturneAllOptions => 'كل الخيارات';

  @override
  String get nocturneSimpleView => 'عرض مبسّط';

  @override
  String get nocturneQrCaption => 'رمز QR';

  @override
  String get nocturneScanTitle => 'افتح TapLoad على هاتفك وامسح الرمز';

  @override
  String get nocturnePinLabel => 'رمز PIN';

  @override
  String get nocturneAddressLabel => 'العنوان';

  @override
  String get nocturneOnNetwork => 'على شبكة Wi-Fi هذه';

  @override
  String get nocturneNoTransfer => 'لا يوجد إرسال جارٍ';

  @override
  String get nocturneFilesToSend => 'الملفات المراد إرسالها';

  @override
  String get nocturneAddFolder => 'مجلد…';

  @override
  String get nocturneAddFiles => 'ملفات…';

  @override
  String get nocturneTotalSelected => 'إجمالي المحدد';

  @override
  String get nocturneZip => 'ضغط بصيغة ZIP';

  @override
  String nocturneSendTo(String name) {
    return 'إرسال إلى $name';
  }

  @override
  String get nocturneRefreshDevices => 'البحث عن الأجهزة';

  @override
  String get nocturneClassicView => 'العرض الكلاسيكي';

  @override
  String get nocturneCardsView => 'عرض البطاقات';

  @override
  String get nocturneDone => 'إنهاء';

  @override
  String get nocturnePurgeHint =>
      'تُحفظ الفيديوهات المشتركة مع مجموعة محتفَظ بها.';

  @override
  String get nocturneAllDownloaded => 'تم تنزيل الكل';

  @override
  String nocturnePartDownloaded(int percent) {
    return 'تم تنزيل $percent٪';
  }

  @override
  String studioItems(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString عنصر',
      many: '$countString عنصرًا',
      few: '$countString عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: 'لا عناصر',
    );
    return '$_temp0';
  }

  @override
  String studioLiveCount(int count) {
    return '$count قيد التنزيل';
  }

  @override
  String get studioPasteLink => 'الصق رابطًا';

  @override
  String get studioColState => 'الحالة';

  @override
  String get studioAutoStart => 'البدء تلقائيًا';

  @override
  String get studioChange => 'تغيير';

  @override
  String get studioTools => 'أدوات التنزيل';

  @override
  String get studioChecking => 'جارٍ التحقق…';

  @override
  String get studioReplay => 'إعادة';

  @override
  String get studioDecrease => 'إنقاص';

  @override
  String get studioIncrease => 'زيادة';

  @override
  String get studioStatsSubtitle => 'ما نزّلته، ومن أين، ولمن.';

  @override
  String get studioStorage => 'التخزين';

  @override
  String get studioChartTitle7 => 'التنزيلات · آخر 7 أيام';

  @override
  String get studioChartTitle30 => 'التنزيلات · آخر 30 يومًا';

  @override
  String get studioDays7 => '7 أيام';

  @override
  String get studioDays30 => '30 يومًا';

  @override
  String studioDaysAgo(int count) {
    return 'قبل $count يومًا';
  }

  @override
  String get studioToday => 'اليوم';

  @override
  String get studioBySource => 'حسب المصدر';

  @override
  String get studioByFormat => 'حسب الصيغة';

  @override
  String get studioTopCreators => 'أبرز صنّاع المحتوى';

  @override
  String get studioPeriod => 'الفترة';

  @override
  String get studioTransferSubtitle =>
      'أرسل ملفاتك إلى هاتفك عبر شبكة Wi-Fi المحلية، بلا كابل ولا سحابة.';

  @override
  String get studioScanTitle => 'افتح TapLoad على هاتفك وامسح الرمز.';

  @override
  String get studioQrCode => 'رمز QR';

  @override
  String get studioPin => 'رمز PIN';

  @override
  String get studioAddress => 'العنوان';

  @override
  String get studioFilesToSend => 'ملفات للإرسال';

  @override
  String get studioSelection => 'التحديد';

  @override
  String get studioZip => 'ضغط بصيغة ZIP';

  @override
  String get studioTarget => 'المستلم';

  @override
  String get studioChoose => 'اختيار';

  @override
  String get studioAllOptions => 'كل الخيارات';

  @override
  String get studioSimpleView => 'العرض البسيط';

  @override
  String get studioTransferIssue => 'واجه النقل مشكلة.';

  @override
  String get studioArchiveCap => 'أرشيف محلي · TikTok';

  @override
  String get studioArchiveTitle => 'أرشيفي';

  @override
  String get studioSync => 'مزامنة';

  @override
  String get studioDownloadAll => 'تنزيل الكل';

  @override
  String studioDownloadAllConfirm(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ستُضاف $countString من مقاطع الفيديو غير المنزّلة بعد إلى قائمة الانتظار.';
  }

  @override
  String get studioVideos => 'الفيديوهات';

  @override
  String get studioCollections => 'المجموعات';

  @override
  String get studioVideosUnit => 'فيديو';

  @override
  String get studioCollectionsUnit => 'مجموعة';

  @override
  String get studioFavoritesUnit => 'مفضلة';

  @override
  String get studioDone => 'تم';

  @override
  String get studioPurgeNote =>
      'تُحفظ مقاطع الفيديو المشتركة مع مجموعة محفوظة.';

  @override
  String get studioAllDownloaded => 'تم تنزيل الكل';

  @override
  String get studioPartDownloaded => 'تم تنزيله';

  @override
  String get studioToDownload => 'للتنزيل';

  @override
  String get terminalCommandHint => 'الصق رابطًا';

  @override
  String get terminalEnterKey => 'Enter';

  @override
  String get terminalEnterDownload => 'تنزيل';

  @override
  String get terminalHelp => 'مساعدة';

  @override
  String get terminalAll => 'الكل';

  @override
  String get terminalActive => 'جارية';

  @override
  String get terminalDone => 'مكتملة';

  @override
  String get terminalFailed => 'فاشلة';

  @override
  String terminalDesignLine(String id) {
    return 'التصميم $id';
  }

  @override
  String terminalActiveCount(int count) {
    return '$count نشطة';
  }

  @override
  String terminalQueuedCount(int count) {
    return '$count في الانتظار';
  }

  @override
  String terminalDownloadsCount(int count) {
    return '$count تنزيلات';
  }

  @override
  String get terminalLocalArchive => 'أرشيف محلي';

  @override
  String terminalVideosCount(int count) {
    return '$count فيديو';
  }

  @override
  String terminalCollectionsCount(int count) {
    return '$count مجموعات';
  }

  @override
  String get terminalLocalWifi => 'Wi-Fi محلي';

  @override
  String get terminalSending => 'جارٍ الإرسال';

  @override
  String get terminalKeyFilters => 'تصفية المكتبة';

  @override
  String get terminalKeyTools => 'الإحصائيات، النقل، الأرشيف';

  @override
  String get terminalKeySearch => 'بحث';

  @override
  String get terminalFlagLive => '--live';

  @override
  String get terminalFlagRecent => '--recent';

  @override
  String get terminalColState => 'الحالة';

  @override
  String get terminalColTitle => 'العنوان';

  @override
  String get terminalColSource => 'المصدر';

  @override
  String get terminalColFormat => 'الصيغة';

  @override
  String get terminalStateOk => 'تم';

  @override
  String get terminalStateErr => 'خطأ';

  @override
  String get terminalStateWait => 'انتظار';

  @override
  String get terminalStateRun => 'تشغيل';

  @override
  String get terminalFlagSummary => '--summary';

  @override
  String get terminalKpiDownloads => 'التنزيلات';

  @override
  String get terminalKpiStorage => 'التخزين';

  @override
  String get terminalKpiToday => 'اليوم';

  @override
  String get terminalKpiFree => 'المساحة_الحرة';

  @override
  String get terminalPeriod => 'الفترة';

  @override
  String get terminalPeriod7 => '7 أيام';

  @override
  String get terminalPeriod30 => '30 يومًا';

  @override
  String get terminalPeriod12 => '12 شهرًا';

  @override
  String get terminalFlagPeriod => '--period';

  @override
  String get terminalPerDay => 'التنزيلات يوميًا';

  @override
  String get terminalPerMonth => 'التنزيلات شهريًا';

  @override
  String terminalLastDays(int count) {
    return 'آخر $count يومًا';
  }

  @override
  String terminalLastMonths(int count) {
    return 'آخر $count شهرًا';
  }

  @override
  String terminalDaysAgo(int count) {
    return 'ي-$count';
  }

  @override
  String get terminalToday => 'اليوم';

  @override
  String terminalMonthsAgo(int count) {
    return 'ش-$count';
  }

  @override
  String get terminalThisMonth => 'هذا الشهر';

  @override
  String get terminalFlagBySource => '--by source';

  @override
  String get terminalFlagByFormat => '--by format';

  @override
  String get terminalFlagTopCreators => '--top creators';

  @override
  String get terminalSections => 'الأقسام';

  @override
  String get terminalSection => 'قسم';

  @override
  String get terminalFlagEdit => '--edit';

  @override
  String get terminalChangeFolder => 'تغيير المجلد';

  @override
  String get terminalAdjust => 'ضبط';

  @override
  String get terminalCheckTools => 'فحص الأدوات';

  @override
  String get terminalToolOk => 'جاهز';

  @override
  String get terminalToolChecking => 'جارٍ الفحص…';

  @override
  String get terminalToolMissing => 'مفقود';

  @override
  String get terminalToolUnchecked => 'لم يُفحص';

  @override
  String get terminalConfigComment => 'إعدادات tapload · تُعدَّل مباشرة';

  @override
  String get terminalCfgAudioOnly => 'صوت_فقط';

  @override
  String get terminalCfgAutoStart => 'بدء_تلقائي';

  @override
  String get terminalCfgQuality => 'الجودة_المفضلة';

  @override
  String get terminalCfgFolder => 'المجلد';

  @override
  String get terminalCfgDesign => 'التصميم';

  @override
  String get terminalCfgConcurrent => 'تنزيلات_متزامنة';

  @override
  String get terminalCfgReduceEffects => 'تقليل_المؤثرات';

  @override
  String get terminalChange => 'تغيير';

  @override
  String get terminalFlagArchive => '--archive';

  @override
  String get terminalTabVideos => 'فيديوهات';

  @override
  String get terminalTabCollections => 'مجموعات';

  @override
  String get terminalTabFavorites => 'المفضلة';

  @override
  String get terminalTabLikes => 'الإعجابات';

  @override
  String get terminalFinish => 'إنهاء';

  @override
  String get terminalFlagCollections => '--collections';

  @override
  String get terminalFlagVideos => '--videos';

  @override
  String terminalSuggestions(int count) {
    return '$count اقتراحات تصنيف';
  }

  @override
  String get terminalReview => 'مراجعة';

  @override
  String get terminalPurgeNote => 'تُحفظ الفيديوهات المشتركة مع مجموعة محفوظة';

  @override
  String get terminalSelection => 'تحديد';

  @override
  String get terminalRightClick => 'نقر يمين';

  @override
  String get terminalActions => 'إجراءات';

  @override
  String terminalDownloadedOf(int done, int total) {
    return 'تم تنزيل $done / $total فيديو';
  }

  @override
  String get terminalDownloadAll => 'تنزيل الكل';

  @override
  String get terminalAllDownloaded => 'تم تنزيل الكل';

  @override
  String terminalDownloadedPct(int percent) {
    return 'تم تنزيل $percent%';
  }

  @override
  String get terminalToDownload => 'للتنزيل';

  @override
  String terminalVidCount(int count) {
    return '$count فيديو';
  }

  @override
  String get terminalAllCollections => 'كل المجموعات';

  @override
  String terminalDownloadSelection(int count) {
    return 'تنزيل المحدد ($count)';
  }

  @override
  String get terminalCopyLink => 'نسخ الرابط';

  @override
  String get terminalOpenBrowser => 'فتح في المتصفح';

  @override
  String terminalApply(int count) {
    return 'تطبيق ($count)';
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
  String get terminalPin => 'رمز PIN';

  @override
  String get terminalAddress => 'العنوان';

  @override
  String get terminalScanHint => 'افتح TapLoad على هاتفك وامسح الرمز';

  @override
  String get terminalDevice => 'الجهاز';

  @override
  String get terminalOnline => 'متصل';

  @override
  String get terminalBroadcast => 'إعلان';

  @override
  String get terminalCheckAll => 'تحديد الكل';

  @override
  String get terminalAddFiles => 'إضافة';

  @override
  String get terminalClearPayload => 'إفراغ';

  @override
  String get terminalZipKey => 'ضغط_zip';

  @override
  String get terminalOnlyNewKey => 'الجديدة_فقط';

  @override
  String get terminalTotal => 'المجموع';

  @override
  String get terminalNoTransfer => 'لا يوجد إرسال جارٍ';

  @override
  String get pastilleGreetingMorning => 'صباح الخير';

  @override
  String get pastilleGreetingEvening => 'مساء الخير';

  @override
  String pastilleHomeBusy(String greeting) {
    return '$greeting، كل شيء يعمل.';
  }

  @override
  String pastilleHomeIdle(String greeting) {
    return '$greeting، كل شيء هادئ.';
  }

  @override
  String pastilleOneOf(int index, int total) {
    return '$index من $total';
  }

  @override
  String get pastilleQuickLink => 'رابط سريع';

  @override
  String pastilleClipboard(String url) {
    return 'الحافظة: $url';
  }

  @override
  String get pastilleAdded => 'أُضيف ✓';

  @override
  String get pastilleSpeed => 'السرعة';

  @override
  String get pastilleStorage => 'التخزين';

  @override
  String pastilleActivity(String month) {
    return 'النشاط · $month';
  }

  @override
  String pastilleTodayCount(int count) {
    return '$count اليوم';
  }

  @override
  String get pastilleThisMonth => 'هذا الشهر';

  @override
  String pastilleNext(String title) {
    return 'التالي: $title';
  }

  @override
  String get pastilleRecent => 'الأحدث';

  @override
  String pastilleTotal(int count) {
    return '$count إجمالاً';
  }

  @override
  String get pastilleAllLibrary => 'المكتبة كاملة';

  @override
  String get pastilleNothingYet => 'لا شيء مكتمل بعد';

  @override
  String get pastilleLibraryTitle => 'مكتبتك كاملة.';

  @override
  String get pastilleStatsTitle => 'نشاطك، في نقاط.';

  @override
  String get pastilleDownloads => 'التنزيلات';

  @override
  String get pastilleSinceStart => 'منذ البداية';

  @override
  String get pastilleVolume => 'الحجم';

  @override
  String get pastilleDownloadedTotal => 'تم تنزيلها إجمالاً';

  @override
  String get pastilleLast7 => 'آخر 7 أيام';

  @override
  String get pastilleLast30 => 'آخر 30 يومًا';

  @override
  String get pastilleDownloadsWord => 'تنزيلات';

  @override
  String pastilleChartTitle(String period) {
    return 'التنزيلات · $period';
  }

  @override
  String get pastillePeriod7 => '7 أيام';

  @override
  String get pastillePeriod30 => '30 يومًا';

  @override
  String pastilleDaysAgo(int days) {
    return 'ي-$days';
  }

  @override
  String get pastilleTodayShort => 'اليوم';

  @override
  String get pastilleByFormat => 'حسب الصيغة';

  @override
  String get pastilleBySource => 'حسب المصدر';

  @override
  String get pastilleSettingsEyebrow => 'الإعدادات';

  @override
  String get pastilleMoreSettings => 'إعدادات أخرى';

  @override
  String get pastilleChange => 'تغيير';

  @override
  String get pastilleAppDesign => 'تصميم التطبيق';

  @override
  String get pastilleConcurrentLess => 'تنزيل متزامن أقل';

  @override
  String get pastilleConcurrentMore => 'تنزيل متزامن إضافي';

  @override
  String get pastilleReduceEffects => 'تقليل التأثيرات';

  @override
  String get pastilleSystemTools => 'النظام · الأدوات';

  @override
  String get pastilleToolReady => 'جاهز';

  @override
  String get pastilleToolChecking => 'جارٍ التحقق…';

  @override
  String get pastilleToolUnchecked => 'لم يتم التحقق';

  @override
  String get pastilleRepair => 'تحقق وأصلح';

  @override
  String get pastilleArchiveEyebrow => 'أرشيف TikTok';

  @override
  String get pastilleArchiveTitle => 'أرشيفك، مرتب.';

  @override
  String get pastilleSync => 'مزامنة';

  @override
  String get pastilleDownloadAll => 'تنزيل الكل';

  @override
  String pastilleBatchStop(int done, int total) {
    return '$done / $total · إيقاف';
  }

  @override
  String get pastilleDemoDownload => 'وضع العرض: تنزيل محاكى.';

  @override
  String get pastilleArchiveVideos => 'الفيديوهات';

  @override
  String get pastilleArchiveCollections => 'المجموعات';

  @override
  String get pastilleArchiveFavorites => 'المفضلة';

  @override
  String get pastilleDone => 'إنهاء';

  @override
  String get pastilleMoreActions => 'إجراءات أخرى';

  @override
  String get pastilleDetailedView => 'عرض مفصل للمجموعات';

  @override
  String get pastilleInArchive => 'في الأرشيف';

  @override
  String get pastilleByTheme => 'مرتبة حسب الموضوع';

  @override
  String get pastilleKeptOnTikTok => 'محفوظة على TikTok';

  @override
  String get pastilleVideosLabel => 'فيديو في الأرشيف';

  @override
  String get pastilleFavoritesLabel => 'مفضلة';

  @override
  String get pastilleVideosText =>
      'كل فيديوهات أرشيفك مرتبة حسب المجموعة. افتح تبويب المجموعات لتختار ما تحتفظ به على هذا الحاسوب.';

  @override
  String get pastilleFavoritesText =>
      'الفيديوهات التي أضفتها إلى المفضلة على TikTok. «تنزيل الكل» يجلبها مع بقية الأرشيف.';

  @override
  String get pastilleLocalArchive => 'الأرشيف المحلي';

  @override
  String pastilleLikes(int count) {
    return '$count إعجاب';
  }

  @override
  String get pastilleSharedKept => 'الفيديوهات المشتركة مع مجموعة محفوظة تبقى.';

  @override
  String get pastilleNoCollections => 'لم يتم العثور على مجموعات';

  @override
  String get pastilleAllDownloaded => 'تم تنزيل الكل';

  @override
  String pastillePercentDownloaded(int percent) {
    return 'تم تنزيل $percent٪';
  }

  @override
  String get pastilleToDownload => 'للتنزيل';

  @override
  String get pastilleVideosWord => 'فيديو';

  @override
  String get pastilleOneDotTen => 'نقطة = 10 فيديوهات';

  @override
  String get pastilleSeeCollections => 'عرض المجموعات';

  @override
  String get pastilleArchiveSearch => 'ابحث عن فيديو أو مجموعة…';

  @override
  String pastilleVideoCount(int count) {
    return '$count فيديو';
  }

  @override
  String get pastilleSelectAll => 'تحديد الكل';

  @override
  String pastilleClearSelection(int count) {
    return '$count محدد · مسح';
  }

  @override
  String pastilleBatchProgress(int done, int total) {
    return 'قيد التنفيذ ($done/$total)';
  }

  @override
  String get pastilleDownloadSelection => 'تنزيل المحدد';

  @override
  String get pastilleQueued => 'أُضيفت الفيديوهات إلى قائمة التنزيل.';

  @override
  String get pastilleNoVideoMatch => 'لا يوجد فيديو يطابق عوامل التصفية';

  @override
  String get pastilleResetFilters => 'إعادة ضبط عوامل التصفية';

  @override
  String get pastilleTransferEyebrow => 'النقل عبر شبكة Wi-Fi المحلية';

  @override
  String get pastilleTransferTitle => 'أرسل إلى هاتفك.';

  @override
  String get pastilleConnection => 'الاتصال';

  @override
  String get pastilleQrCode => 'رمز QR';

  @override
  String get pastillePinCode => 'رمز PIN';

  @override
  String get pastilleScanHint => 'افتح TapLoad على هاتفك وامسح الرمز.';

  @override
  String get pastilleTransferInFlight => 'نقل جارٍ';

  @override
  String pastilleTo(String name) {
    return 'إلى $name';
  }

  @override
  String get pastilleLocalWifi => 'Wi-Fi محلي';

  @override
  String get pastilleNoTransfer => 'لا يوجد نقل جارٍ';

  @override
  String get pastilleConnectedDevice => 'الجهاز المتصل';

  @override
  String get pastilleConnected => 'متصل';

  @override
  String get pastilleNoDevice => 'لم يتم اختيار جهاز';

  @override
  String get pastilleFilesToSend => 'ملفات للإرسال';

  @override
  String get pastilleCreator => 'منشئ';

  @override
  String get pastilleFolder => 'مجلد';

  @override
  String get pastilleFile => 'ملف';

  @override
  String get pastilleAddFiles => 'إضافة ملفات';

  @override
  String get pastilleAddFolder => 'إضافة مجلد';

  @override
  String get pastilleSelection => 'التحديد';

  @override
  String get pastilleZip => 'ضغط بصيغة ZIP';

  @override
  String get pastilleMoreOptions => 'خيارات أخرى';

  @override
  String get porcelaineSpace => 'المساحة';

  @override
  String get porcelaineSettingsTab => 'الإعدادات';

  @override
  String get porcelaineEdit => 'تعديل';

  @override
  String get porcelaineDone => 'تم';

  @override
  String get porcelaineReset => 'إعادة التعيين';

  @override
  String get porcelaineAddWidget => 'إضافة أداة';

  @override
  String get porcelaineGoodMorning => 'مرحبًا.';

  @override
  String get porcelaineGoodEvening => 'مساء الخير.';

  @override
  String get porcelaineIdle => 'لا شيء قيد التنزيل';

  @override
  String porcelaineActiveNow(int count, String speed) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تنزيل جارٍ',
      few: '$count تنزيلات جارية',
      two: 'تنزيلان جاريان',
      one: 'تنزيل واحد جارٍ',
    );
    return '$_temp0، $speed';
  }

  @override
  String get porcelaineEditHint =>
      'اسحب بطاقة لنقلها · اسحب الزاوية لتغيير حجمها';

  @override
  String get porcelaineQuickLink => 'رابط سريع';

  @override
  String get porcelaineSpeed => 'السرعة';

  @override
  String get porcelaineStorage => 'التخزين';

  @override
  String get porcelaineRecent => 'الأحدث';

  @override
  String get porcelaineDescActive => 'تقدّم ما يجري تنزيله.';

  @override
  String get porcelaineDescPaste => 'الصق وابدأ بنقرة واحدة.';

  @override
  String get porcelaineDescSpeed => 'السرعة المباشرة وسجلّها.';

  @override
  String get porcelaineDescStorage => 'المساحة الحرة وما يملؤها.';

  @override
  String get porcelaineDescRecent => 'أحدث تنزيلاتك.';

  @override
  String get porcelaineDescQueue => 'ما سيبدأ بعد ذلك.';

  @override
  String get porcelaineSizeSmall => 'صغير';

  @override
  String get porcelaineSizeMedium => 'متوسط';

  @override
  String get porcelaineSizeLarge => 'كبير';

  @override
  String get porcelaineSizeSmallShort => 'ص';

  @override
  String get porcelaineSizeMediumShort => 'م';

  @override
  String get porcelaineSizeLargeShort => 'ك';

  @override
  String porcelaineSizeLabel(String size) {
    return 'الحجم $size';
  }

  @override
  String get porcelaineMoveBack => 'نقل إلى الخلف';

  @override
  String get porcelaineMoveForward => 'نقل إلى الأمام';

  @override
  String porcelaineRemoveWidget(String name) {
    return 'إزالة أداة $name';
  }

  @override
  String porcelaineWidgetOptions(String name) {
    return 'خيارات أداة $name';
  }

  @override
  String get porcelaineResizeHint => 'اسحب لتغيير الحجم';

  @override
  String porcelaineRemoved(String name) {
    return 'تمت إزالة «$name»';
  }

  @override
  String get porcelaineCatalogHint => 'تُضاف في نهاية مساحتك بحجمها المقترح.';

  @override
  String get porcelaineAlreadyThere => 'موجودة في مساحتك';

  @override
  String porcelaineAddAt(String size) {
    return 'إضافة · $size';
  }

  @override
  String get porcelaineEmptyTitle => 'مساحتك فارغة';

  @override
  String get porcelaineEmptyBody =>
      'أضف الأدوات التي تحتاجها: التقدّم، الرابط السريع، السرعة، التخزين…';

  @override
  String get porcelainePaste => 'لصق';

  @override
  String get porcelainePasteAndDownload => 'لصق وتنزيل';

  @override
  String get porcelainePasteHint => 'الصق رابطًا…';

  @override
  String get porcelaineAdded => 'تمت الإضافة ✓';

  @override
  String get porcelaineAddedShort => 'أُضيف';

  @override
  String porcelaineClipboard(String url) {
    return 'الحافظة: $url';
  }

  @override
  String get porcelaineClipboardTitle => 'رابط في الحافظة';

  @override
  String get porcelaineClipboardNone => 'لا يوجد رابط في الحافظة';

  @override
  String get porcelaineFormatAuto => 'تلقائي';

  @override
  String get porcelaineFormatAudio => 'صوت فقط';

  @override
  String get porcelaineMoreOptions => 'خيارات أخرى…';

  @override
  String porcelaineSpeedNow(String unit) {
    return '$unit الآن';
  }

  @override
  String get porcelainePeak => 'الذروة';

  @override
  String get porcelaineAverage => 'المتوسط';

  @override
  String porcelaineFreeUnit(String unit) {
    return '$unit متاحة';
  }

  @override
  String get porcelaineHeaviest => 'الأكبر حجمًا';

  @override
  String get porcelaineFreeUp => 'تحرير مساحة';

  @override
  String get porcelaineWholeLibrary => 'المكتبة كاملة';

  @override
  String get porcelaineWaiting => 'في الانتظار';

  @override
  String get porcelaineStatsDownloads => 'التنزيلات';

  @override
  String get porcelaineStatsVolume => 'الحجم المُنزَّل';

  @override
  String get porcelaineStatsDownloadsUnit => 'تنزيلات';

  @override
  String porcelaineStatsChartTitle(String period) {
    return 'التنزيلات · $period';
  }

  @override
  String get porcelaineLast30Days => 'آخر 30 يومًا';

  @override
  String porcelaineDaysShort(int days) {
    return '$days ي';
  }

  @override
  String porcelaineDaysAgo(int days) {
    return 'قبل $days ي';
  }

  @override
  String get porcelaineTodayAxis => 'اليوم';

  @override
  String get porcelaineBySource => 'حسب المصدر';

  @override
  String get porcelaineByFormat => 'حسب الصيغة';

  @override
  String get porcelaineTopCreators => 'أبرز المبدعين';

  @override
  String get porcelaineSettingsGeneralDesc => 'سلوك TapLoad اليومي.';

  @override
  String get porcelaineAutoStart => 'البدء تلقائيًا';

  @override
  String get porcelaineChange => 'تغيير';

  @override
  String get porcelaineParallelDownloads => 'التنزيلات المتزامنة';

  @override
  String get porcelaineOneLess => 'واحد أقل';

  @override
  String get porcelaineOneMore => 'واحد أكثر';

  @override
  String get porcelaineReduceEffects => 'تقليل المؤثرات';

  @override
  String get porcelaineReduceEffectsHint =>
      'رسوم متحركة أقل، مفيد على حاسوب متواضع.';

  @override
  String porcelaineDesignActive(String name) {
    return '$name مُفعَّل';
  }

  @override
  String get porcelaineToolReady => 'جاهز';

  @override
  String get porcelaineToolChecking => 'جارٍ التحقق…';

  @override
  String get porcelaineToolUnchecked => 'لم يُتحقق منه';

  @override
  String get porcelaineTransferTitle => 'إلى هاتفك';

  @override
  String get porcelaineTransferSubtitle =>
      'عبر شبكة Wi-Fi المحلية، بلا كابل ولا سحابة.';

  @override
  String get porcelaineSimpleView => 'العرض البسيط';

  @override
  String get porcelaineConnection => 'الاتصال';

  @override
  String get porcelaineScanTitle => 'افتح TapLoad على هاتفك وامسح الرمز';

  @override
  String get porcelaineScanHint => 'أو أدخل الرمز والعنوان يدويًا.';

  @override
  String get porcelaineQrCode => 'رمز QR';

  @override
  String get porcelainePinCode => 'رمز PIN';

  @override
  String get porcelaineAddress => 'العنوان';

  @override
  String get porcelaineConnectedDevice => 'الجهاز المتصل';

  @override
  String get porcelaineConnected => 'متصل';

  @override
  String get porcelaineTransferInProgress => 'نقل جارٍ';

  @override
  String porcelaineToDevice(String name) {
    return 'إلى $name';
  }

  @override
  String get porcelaineFilesToSend => 'الملفات المراد إرسالها';

  @override
  String porcelaineVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فيديو',
      few: '$count فيديوهات',
      two: 'فيديوهان',
      one: 'فيديو واحد',
    );
    return '$_temp0';
  }

  @override
  String get porcelaineCompressZip => 'ضغط بصيغة ZIP';

  @override
  String get porcelaineSelectedTotal => 'إجمالي المحدد';

  @override
  String get porcelaineNearbyDevices => 'الأجهزة القريبة';

  @override
  String get porcelaineRecipient => 'المستلم';

  @override
  String get porcelaineSearchDevices => 'بحث';

  @override
  String get porcelaineAllTransferTools => 'كل الأدوات';

  @override
  String get porcelaineLocalArchive => 'أرشيف محلي';

  @override
  String get porcelaineArchiveVideos => 'فيديو';

  @override
  String get porcelaineArchiveCollections => 'مجموعة';

  @override
  String get porcelaineArchiveFavorites => 'مفضلة';

  @override
  String get porcelaineArchiveVideosTab => 'الفيديوهات';

  @override
  String get porcelaineArchiveCollectionsTab => 'المجموعات';

  @override
  String get porcelaineArchiveFavoritesTab => 'المفضلة';

  @override
  String get porcelaineArchiveKeptHint =>
      'تُحفظ الفيديوهات المشتركة مع مجموعة محتفَظ بها.';

  @override
  String get porcelaineSync => 'مزامنة';

  @override
  String porcelaineDownloadSelection(int count) {
    return 'تنزيل ($count)';
  }

  @override
  String get porcelaineDownloadSelectionNone => 'تنزيل المحدد';

  @override
  String get porcelaineSelectFirst => 'حدد فيديوهات في القائمة أولًا.';

  @override
  String get signalStatsVolume => 'الحجم المُنزَّل';

  @override
  String signalStatsLastDays(int count) {
    return 'آخر $count يومًا';
  }

  @override
  String signalStatsPeriodDays(int count) {
    return '$count ي';
  }

  @override
  String signalStatsDaysAgo(int count) {
    return 'قبل $count يومًا';
  }

  @override
  String get signalStatsTodayAxis => 'اليوم';

  @override
  String get signalStatsByFormat => 'حسب الصيغة';

  @override
  String get signalStatsInVideo => 'فيديو';

  @override
  String get signalStatsTopCreators => 'أبرز صنّاع المحتوى';

  @override
  String get signalStatsNoCreators => 'لا يوجد صنّاع محتوى بعد.';

  @override
  String get signalSettingsGeneralHint => 'ما يفعله TapLoad افتراضيًا.';

  @override
  String get signalSettingsChange => 'تغيير';

  @override
  String get signalSettingsDesignTitle => 'المظهر · التصميم';

  @override
  String signalSettingsCurrentDesign(String name) {
    return 'الحالي: $name';
  }

  @override
  String get signalSettingsToolsTitle => 'النظام · الأدوات';

  @override
  String get signalSettingsLess => 'واحد أقل';

  @override
  String get signalSettingsMore => 'واحد أكثر';

  @override
  String get signalArchiveLocal => 'أرشيف محلي';

  @override
  String signalArchiveDownloaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تنزيل $count فيديو',
      many: 'تم تنزيل $count فيديو',
      few: 'تم تنزيل $count فيديوهات',
      two: 'تم تنزيل فيديوين',
      one: 'تم تنزيل فيديو واحد',
      zero: 'لم يُنزَّل شيء بعد',
    );
    return '$_temp0';
  }

  @override
  String get signalArchiveVideosTab => 'الفيديوهات';

  @override
  String get signalArchiveCollectionsTab => 'المجموعات';

  @override
  String get signalArchiveSync => 'مزامنة';

  @override
  String get signalArchiveDownloadAll => 'تنزيل الكل';

  @override
  String signalArchiveConfirmAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تنزيل $count فيديو؟',
      many: 'تنزيل $count فيديو؟',
      few: 'تنزيل $count فيديوهات؟',
      two: 'تنزيل فيديوين؟',
      one: 'تنزيل فيديو واحد؟',
    );
    return '$_temp0';
  }

  @override
  String get signalArchiveConfirmAllBody =>
      'تنضم الفيديوهات غير المُنزَّلة بعد إلى قائمة الانتظار.';

  @override
  String get signalArchiveAllDone => 'تم تنزيل الكل';

  @override
  String get signalArchiveNotDownloaded => 'غير مُنزَّلة';

  @override
  String get signalArchiveSharedKept =>
      'تبقى الفيديوهات المشتركة مع مجموعة محفوظة.';

  @override
  String get signalArchiveCardView => 'العودة إلى البطاقات';

  @override
  String get signalArchiveDownloadSelection => 'تنزيل المحدد';

  @override
  String get signalTransferWifi => 'على شبكة Wi-Fi المحلية';

  @override
  String get signalTransferTitle => 'الإرسال إلى الهاتف';

  @override
  String get signalTransferScanHint => 'افتح TapLoad على هاتفك وامسح الرمز.';

  @override
  String get signalTransferCode => 'أو أدخل الرمز';

  @override
  String get signalTransferTarget => 'الوجهة';

  @override
  String get signalTransferReachable => 'متاح';

  @override
  String get signalTransferFiles => 'الملفات المراد إرسالها';

  @override
  String get signalTransferTotal => 'إجمالي المحدد';

  @override
  String get signalTransferInProgress => 'نقل جارٍ';

  @override
  String signalTransferTo(String name) {
    return 'إلى $name';
  }

  @override
  String get signalTransferPickDevice => 'اختر الجهاز من قائمة الأجهزة.';

  @override
  String porcelaineSelectedCollections(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعة محددة',
      few: '$count مجموعات محددة',
      two: 'مجموعتان محددتان',
      one: 'مجموعة واحدة محددة',
      zero: 'لا شيء محدد',
    );
    return '$_temp0';
  }

  @override
  String get porcelaineNotDownloadedYet => 'لم تُنزَّل بعد';

  @override
  String get terminalEmptyTitle => 'لم يُنزَّل شيء بعد';

  @override
  String get terminalEmptyBody =>
      'الصق رابطًا في شريط الأوامر بالأعلى، أو ابدأ تنزيلًا جديدًا.';

  @override
  String terminalNoMatch(String query) {
    return 'grep: «$query»: لا يوجد سطر مطابق';
  }

  @override
  String get terminalNoMatchFilters => 'لا يوجد سطر يطابق عوامل التصفية';

  @override
  String get terminalLoading => 'جارٍ قراءة المكتبة…';

  @override
  String get terminalLoadError => 'تعذّرت قراءة المكتبة';

  @override
  String terminalFailedSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تنزيل فاشل',
      many: '$count تنزيلًا فاشلًا',
      few: '$count تنزيلات فاشلة',
      two: 'تنزيلان فاشلان',
      one: 'تنزيل واحد فاشل',
      zero: 'لا تنزيلات فاشلة',
    );
    return '$_temp0';
  }

  @override
  String get terminalFinished => 'اكتمل';

  @override
  String terminalFinishedIn(String size, String duration) {
    return '$size في $duration';
  }

  @override
  String get terminalStatsEmpty => 'لا توجد إحصاءات بعد';

  @override
  String get terminalStatsEmptyBody => 'تظهر الأرقام بعد اكتمال أول تنزيل لك.';

  @override
  String get terminalNoPeers => 'لم يُعثر على أي جهاز في هذه الشبكة';

  @override
  String get terminalArchiveEmpty => 'لم تُستورد أي أرشيفات';

  @override
  String get terminalArchiveEmptyBody =>
      'استورد ملف بيانات TikTok لتصفّح المفضلة والإعجابات والمجموعات.';

  @override
  String get pastilleEmptyTitle => 'لا شيء هنا بعد.';

  @override
  String get pastilleEmptyBody =>
      'الصق رابطًا من YouTube أو TikTok أو Instagram أو X: كل تنزيل يملأ هذه الشبكة، نقطة بعد نقطة.';

  @override
  String pastilleNoResultsTitle(String query) {
    return 'لا نتائج لـ «$query»';
  }

  @override
  String get pastilleNoResultsFilters => 'لا يوجد تنزيل يطابق هذه الفلاتر';

  @override
  String get pastilleNoResultsBody => 'تحقّق من الإملاء أو وسّع الفلاتر.';

  @override
  String get pastilleLoadErrorTitle => 'تعذّر تحميل المكتبة.';

  @override
  String get pastilleLoadErrorBody =>
      'ملفاتك ما زالت على القرص. حاول مجددًا بعد قليل.';

  @override
  String pastilleRetryFailed(int count) {
    return 'إعادة المحاولة للفاشلة ($count)';
  }

  @override
  String get pastilleLoading => 'جارٍ تحميل المكتبة…';

  @override
  String get pastilleFinished => 'اكتمل';

  @override
  String pastilleFailedIdle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فشل $count تنزيلًا',
      few: 'فشلت $count تنزيلات',
      two: 'فشل تنزيلان',
      one: 'فشل تنزيل واحد',
    );
    return '$_temp0';
  }

  @override
  String get pastilleStatsEmptyTitle => 'لا نقاط بعد.';

  @override
  String get pastilleStatsEmptyBody =>
      'كل تنزيل مكتمل يضيف عمودًا هنا، يومًا بعد يوم.';

  @override
  String get studioEmptyTitle => 'مكتبتك فارغة.';

  @override
  String get studioEmptyBody =>
      'انسخ رابط فيديو ثم الصقه هنا. يبدأ Ctrl+N أيضًا تنزيلًا جديدًا.';

  @override
  String studioNoResultsFor(String query) {
    return 'لا شيء يطابق «$query».';
  }

  @override
  String get studioNoResultsHint => 'تحقق من الإملاء أو أزل عامل تصفية.';

  @override
  String get studioLoadErrorTitle => 'تعذّر تحميل المكتبة.';

  @override
  String get studioLoadErrorBody => 'لم تُمسّ ملفاتك. حاول مجددًا بعد لحظة.';

  @override
  String studioFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فشل $count تنزيلًا',
      few: 'فشلت $count تنزيلات',
      two: 'فشل تنزيلان',
      one: 'فشل تنزيل واحد',
    );
    return '$_temp0';
  }

  @override
  String studioRetryFailed(int count) {
    return 'إعادة محاولة الفاشلة ($count)';
  }

  @override
  String get studioNoDevicesTitle => 'لا يوجد جهاز قريب';

  @override
  String get studioNoStatsTitle => 'لا توجد إحصاءات بعد';

  @override
  String get studioNoStatsBody => 'ستظهر هنا بعد أول تنزيل لك.';

  @override
  String get nocturneEmptyTitle => 'مكتبتك في انتظارك';

  @override
  String get nocturneEmptyBody =>
      'الصق رابطًا من YouTube أو TikTok أو Instagram أو X: يقوم TapLoad بتنزيله وحفظه هنا.';

  @override
  String get nocturneNoResultsTitle => 'لا توجد نتائج';

  @override
  String nocturneNoResultsQuery(String query) {
    return 'لا شيء يطابق «$query» مع عوامل التصفية هذه.';
  }

  @override
  String get nocturneNoResultsFilters => 'لا شيء يطابق عوامل التصفية النشطة.';

  @override
  String get nocturneClearSearchFilters => 'مسح البحث وعوامل التصفية';

  @override
  String get nocturneLoadErrorTitle => 'تعذّر تحميل المكتبة';

  @override
  String get nocturneLoadErrorBody => 'ملفاتك سليمة. أعد المحاولة بعد لحظة.';

  @override
  String nocturneFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فشل $count تنزيل',
      few: 'فشلت $count تنزيلات',
      two: 'فشل تنزيلان',
      one: 'فشل تنزيل واحد',
    );
    return '$_temp0';
  }

  @override
  String get nocturneStatsEmptyTitle => 'لا توجد إحصاءات بعد';

  @override
  String get nocturneStatsEmptyBody => 'ستظهر أرقامك هنا بعد أول تنزيل.';

  @override
  String get nocturneArchiveEmptyTitle => 'لم يتم استيراد أي أرشيف بعد';

  @override
  String get nocturneArchiveEmptyBody =>
      'استورد ملف JSON لمفضلاتك على TikTok أو زامن مجموعاتك عبر الإضافة. لا يُنزَّل شيء دون موافقتك.';

  @override
  String get nocturneArchiveImportJson => 'اختر ملف JSON';

  @override
  String get nocturneArchiveSyncHint =>
      'للمزامنة، افتح TikTok في متصفح مثبّت عليه الإضافة، ثم عد إلى هنا.';

  @override
  String get porcelaineEmptyLibTitle => 'مساحتك تنتظر أول رابط.';

  @override
  String get porcelaineEmptyLibBody =>
      'الصق رابط فيديو أو موسيقى أو صورة: تمتلئ أدواتك مع انتهاء التنزيلات.';

  @override
  String get porcelaineNoResultsTitle => 'لا شيء مطابق.';

  @override
  String porcelaineNoResultsQuery(String query) {
    return 'لا يوجد تنزيل لـ «$query».';
  }

  @override
  String get porcelaineNoResultsFilters => 'لا يوجد تنزيل يطابق هذه المرشحات.';

  @override
  String get porcelaineLoadingLibrary => 'جارٍ تحميل مكتبتك…';

  @override
  String get porcelaineLoadErrorTitle => 'تعذّر فتح المكتبة.';

  @override
  String get porcelaineLoadErrorBody =>
      'ملفاتك سليمة على القرص. أعد المحاولة بعد قليل.';

  @override
  String porcelaineFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فشل $count تنزيل',
      few: 'فشلت $count تنزيلات',
      two: 'فشل تنزيلان',
      one: 'فشل تنزيل واحد',
    );
    return '$_temp0';
  }

  @override
  String porcelaineRetryFailedCount(int count) {
    return 'إعادة المحاولات الفاشلة ($count)';
  }

  @override
  String get porcelaineNothingActiveTitle => 'لا شيء قيد التنزيل';

  @override
  String get porcelaineUnavailable => 'غير متاح حاليًا';

  @override
  String get signalEmptyTitle => 'أول تنزيل لك يبدأ من هنا.';

  @override
  String get signalEmptyBody =>
      'انسخ رابطًا من يوتيوب أو تيك توك أو إنستغرام أو X والصقه في الأعلى: يصل الفيديو إلى هنا جاهزًا للمشاهدة.';

  @override
  String get signalEmptyAction => 'الصق رابطًا';

  @override
  String get signalLoadErrorTitle => 'تعذّر تحميل المكتبة.';

  @override
  String get signalLoadErrorBody =>
      'ملفاتك لا تزال على القرص. أعد المحاولة لقراءة القائمة.';

  @override
  String get signalNoResultsTitle => 'لا توجد نتائج';

  @override
  String signalNoResultsQuery(String query) {
    return 'لا شيء يطابق «$query».';
  }

  @override
  String get signalNoResultsFilters => 'لا شيء يطابق هذه المرشحات.';

  @override
  String get signalClearFilters => 'مسح البحث والمرشحات';

  @override
  String signalFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فشل $count تنزيل',
      few: 'فشلت $count تنزيلات',
      two: 'فشل تنزيلان',
      one: 'فشل تنزيل واحد',
    );
    return '$_temp0';
  }

  @override
  String signalRetryFailed(int count) {
    return 'إعادة محاولة الفاشلة ($count)';
  }

  @override
  String get signalStatsEmptyTitle => 'لا توجد إحصائيات بعد.';

  @override
  String get signalStatsEmptyBody =>
      'ستظهر هنا الأحجام والمصادر والمنشئون بعد أول تنزيل لك.';

  @override
  String get signalTransferNoDevicesHint =>
      'افتح TapLoad على الهاتف على شبكة Wi-Fi نفسها، أو ابحث عنه في الشبكة.';

  @override
  String get signalArchiveEmptyTitle => 'لم يتم استيراد أي أرشيف بعد.';

  @override
  String get signalArchiveEmptyBody =>
      'استورد ملف JSON لمفضلات تيك توك: تظهر مجموعاتك والفيديوهات التي أعجبتك هنا جاهزة للتنزيل.';

  @override
  String get signalArchiveImport => 'اختر ملف JSON';

  @override
  String get signalArchiveSyncHint =>
      'تتم المزامنة عبر الإضافة في متصفح مفتوح على تيك توك.';

  @override
  String get archiveDeskIntro =>
      'استورد قائمة مفضلاتك في TikTok، وابحث عن مقطع حسب المجموعة أو بالبحث، ثم نزّله متى احتجت إليه. هذه الصفحة لا تنزّل أي شيء بمفردها.';

  @override
  String get archiveDeskImportTitle => 'استيراد تصدير TikTok';

  @override
  String get archiveDeskImportBody =>
      'اختر ملف JSON المُصدَّر من TikTok لتحميل مفضلاتك وإعجاباتك.';

  @override
  String get archiveDeskPickJson => 'اختر ملف JSON';

  @override
  String get archiveDeskSyncTitle => 'مزامنة المجموعات';

  @override
  String get archiveDeskSyncConnected =>
      'تجلب الإضافة مقاطع مجموعاتك من صفحة TikTok مفتوحة.';

  @override
  String get archiveDeskSyncDisconnected =>
      'افتح TikTok في متصفح مثبّت فيه امتداد TapLoad، ثم عُد إلى هنا.';

  @override
  String get archiveDeskSyncing => 'جارٍ المزامنة…';

  @override
  String get archiveDeskSyncAction => 'مزامنة مجموعاتي';

  @override
  String get archiveDeskSyncManual =>
      'المزامنة يدوية. لتحديث مجموعاتك، أبقِ TikTok مفتوحًا في المتصفح وأعد تشغيلها من هنا.';

  @override
  String terminalLogInit(String id) {
    return 'تمت تهيئة التنزيل $id';
  }

  @override
  String get terminalLogStarted => 'بدأ التنزيل…';

  @override
  String get terminalLogDone => 'اكتمل التنزيل.';

  @override
  String get terminalLogCanceled => 'أُلغي التنزيل.';

  @override
  String get terminalClearFilters => 'مسح';

  @override
  String get terminalFeedNavigate => 'الفيديو التالي';

  @override
  String get terminalArchiveIndexing => 'جارٍ قراءة كتالوج TikTok وفهرسته…';

  @override
  String get terminalArchiveIndexingNote =>
      'يعمل في الخلفية، ويبقى التطبيق قابلًا للاستخدام';

  @override
  String get terminalExtensionOnline => 'الإضافة متصلة';

  @override
  String get terminalExtensionOffline => 'الإضافة غير متصلة';

  @override
  String get nocturneBadgeFavorite => 'مفضّل';

  @override
  String get nocturneBadgeLike => 'إعجاب';

  @override
  String get nocturneOpenInBrowser => 'فتح في المتصفح';

  @override
  String get nocturneLinkCopied => 'تم نسخ الرابط';

  @override
  String nocturneDemoClip(String film, int number) {
    return '$film · مقطع $number';
  }

  @override
  String get nocturneAllCollections => 'كل المجموعات';

  @override
  String nocturneDownloadStarted(String id) {
    return 'بدأ التنزيل: $id';
  }

  @override
  String nocturneFolderDownloading(int count) {
    return 'جارٍ تنزيل $count مقاطع من المجلد…';
  }

  @override
  String get nocturneShowCovers => 'عرض الأغلفة';

  @override
  String get nocturneShowFolders => 'عرض المجلدات';

  @override
  String get nocturneSyncIncomplete =>
      'مزامنة غير مكتملة. تم الاحتفاظ بآخر حالة موثوقة.';

  @override
  String nocturneSyncIncompleteReason(String reason) {
    return 'مزامنة غير مكتملة: $reason';
  }

  @override
  String nocturneSuggestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اقتراحات تصنيف للمراجعة',
      one: 'اقتراح تصنيف واحد للمراجعة',
    );
    return '$_temp0';
  }

  @override
  String nocturneSuggestionsReview(int count) {
    return 'مراجعة ($count)';
  }

  @override
  String get nocturneSuggestionsApplying => 'جارٍ التصنيف…';

  @override
  String get nocturneSuggestionsTitle => 'مراجعة الاقتراحات';

  @override
  String get nocturneSuggestionsHint =>
      'حدّد المقاطع المراد ترتيبها. لا يتغيّر شيء قبل التطبيق.';

  @override
  String nocturneSuggestionVideo(String id) {
    return 'مقطع $id';
  }

  @override
  String get nocturneReasonPartial => 'نتيجة مزامنة غير مكتملة';

  @override
  String get nocturneReasonDate => 'تاريخ قريب من المقاطع المؤكدة';

  @override
  String get nocturneReasonImported => 'ملف مطابقة قديم';

  @override
  String get nocturneReasonOther => 'تصنيف قديم للتحقق';

  @override
  String nocturneSuggestionsSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محددة',
      one: '1 محدد',
    );
    return '$_temp0';
  }

  @override
  String get nocturneSuggestionsApply => 'تطبيق';

  @override
  String nocturneSuggestionsApplied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُضيفت $count اقتراحات إلى المجموعات.',
      one: 'أُضيف اقتراح واحد إلى المجموعات.',
    );
    return '$_temp0';
  }

  @override
  String nocturneSuggestionsFailed(String error) {
    return 'تعذّر تطبيق هذه الاقتراحات: $error';
  }

  @override
  String get nocturneClose => 'إغلاق';

  @override
  String get nocturneArchiveLoadingHint =>
      'تتم القراءة في الخلفية: يبقى التطبيق قابلًا للاستخدام.';

  @override
  String nocturneLogInit(String id) {
    return 'تم تجهيز التنزيل: $id';
  }

  @override
  String get nocturneLogStarted => 'بدأ التنزيل…';

  @override
  String get nocturneLogCompleted => 'اكتمل التنزيل.';

  @override
  String get nocturneLogCanceled => 'أُلغي التنزيل.';

  @override
  String get signalArchiveFavorite => 'مفضّلة';

  @override
  String get signalArchiveLiked => 'أعجبني';

  @override
  String get signalArchiveOpenInBrowser => 'فتح في المتصفح';

  @override
  String get signalArchiveSearchCollection => 'البحث عن مجموعة';

  @override
  String get signalArchiveAllCollections => 'كل المجموعات';

  @override
  String get signalArchiveResetMenu => 'إزالة الفيديوهات من هذه المجموعة';

  @override
  String get signalArchiveResetTitle => 'إعادة تعيين المجموعة';

  @override
  String signalArchiveResetBody(int count, String name) {
    return 'إزالة $count فيديو من «$name»؟ تُحفظ الفيديوهات وتصنيفاتها الأخرى.';
  }

  @override
  String get signalArchiveResetAction => 'إعادة تعيين';

  @override
  String signalArchiveResetDone(String name) {
    return 'أُزيل تصنيف «$name». تُحفظ الفيديوهات.';
  }

  @override
  String get signalArchiveDeleteMenu => 'حذف نهائي';

  @override
  String get signalArchiveDeleteTitle => 'حذف المجموعة';

  @override
  String signalArchiveDeleteBody(int count, String name) {
    return 'حذف المجموعة «$name» نهائيًا؟ تبقى فيديوهاتها ($count) على القرص لكنها لن تنتمي إليها بعد الآن.';
  }

  @override
  String signalArchiveDeleteDone(String name) {
    return 'حُذفت المجموعة «$name».';
  }

  @override
  String get pastilleArcFilters => 'المرشحات';

  @override
  String get pastilleArcClear => 'مسح';

  @override
  String get pastilleArcType => 'نوع الفيديو';

  @override
  String get pastilleArcAll => 'الكل';

  @override
  String get pastilleArcLikes => 'الإعجابات';

  @override
  String get pastilleArcYear => 'السنة';

  @override
  String pastilleArcCollections(int count) {
    return 'المجموعات ($count)';
  }

  @override
  String get pastilleArcCollectionSearch => 'ابحث عن مجموعة';

  @override
  String get pastilleArcFavoriteTag => 'مفضلة';

  @override
  String get pastilleArcLikeTag => 'إعجاب';

  @override
  String get pastilleArcCopyLink => 'نسخ الرابط';

  @override
  String get pastilleArcLinkCopied => 'تم نسخ الرابط';

  @override
  String get pastilleArcOpenBrowser => 'فتح في المتصفح';

  @override
  String pastilleArcDemoClip(String film, int number) {
    return '$film · مقطع $number';
  }

  @override
  String get pastilleArcAllCollections => 'كل المجموعات';

  @override
  String get pastilleArcRemoveFromCollection =>
      'إزالة الفيديوهات من هذه المجموعة';

  @override
  String get pastilleArcResetTitle => 'إعادة تعيين المجموعة';

  @override
  String pastilleArcResetBody(int count, String name) {
    return 'إزالة $count فيديو من «$name»؟ ستبقى الفيديوهات وتصنيفاتها الأخرى.';
  }

  @override
  String get pastilleArcResetAction => 'إعادة تعيين';

  @override
  String pastilleArcResetDone(String name) {
    return 'أُزيل التصنيف من «$name». الفيديوهات محفوظة.';
  }

  @override
  String get pastilleArcDeleteMenu => 'حذف نهائي';

  @override
  String get pastilleArcDeleteTitle => 'حذف المجموعة';

  @override
  String pastilleArcDeleteBody(String name, int count) {
    return 'حذف المجموعة «$name» نهائيًا؟ لن تُحذف الفيديوهات الـ$count من القرص لكنها لن تبقى في هذا المجلد.';
  }

  @override
  String pastilleArcDeleteDone(String name) {
    return 'حُذفت المجموعة «$name».';
  }

  @override
  String get pastilleArcPlayFeed => 'تشغيل الفيديوهات بملء الشاشة عموديًا';

  @override
  String pastilleArcDownloadAll(int count) {
    return 'تنزيل الكل ($count)';
  }

  @override
  String pastilleArcDownloadingFolder(int count) {
    return 'جارٍ تنزيل $count فيديو من المجلد…';
  }

  @override
  String pastilleArcDownloadStarted(String id) {
    return 'بدأ التنزيل: $id';
  }

  @override
  String get pastilleArcEmptyCollection => 'لا يوجد فيديو في هذه المجموعة';

  @override
  String get studioArchiveAllCollections => 'كل المجموعات';

  @override
  String studioArchiveBatchRunning(int done, int total) {
    return 'قيد التنفيذ ($done/$total)';
  }

  @override
  String get studioArchiveDemo => 'وضع العرض: تنزيل محاكى.';

  @override
  String get studioArchiveFavorite => 'مفضلة';

  @override
  String get studioArchiveLike => 'إعجاب';

  @override
  String get studioArchiveCopyLink => 'نسخ الرابط';

  @override
  String get studioArchiveLinkCopied => 'تم نسخ الرابط';

  @override
  String get studioArchiveOpenBrowser => 'فتح في المتصفح';

  @override
  String get studioArchiveShowPosters => 'عرض الصور المصغرة';

  @override
  String get studioArchiveShowFolders => 'عرض المجلدات';

  @override
  String get studioArchiveSyncIncomplete =>
      'المزامنة غير مكتملة. تم الاحتفاظ بآخر حالة موثوقة.';

  @override
  String studioArchiveSyncIncompleteWhy(String error) {
    return 'المزامنة غير مكتملة: $error';
  }

  @override
  String studioArchiveDeclared(int count, int total) {
    return 'تمت مزامنة $count من أصل $total فيديو';
  }

  @override
  String studioArchiveSuggestions(int count) {
    return '$count اقتراحات تصنيف للمراجعة';
  }

  @override
  String studioArchiveReview(int count) {
    return 'مراجعة $count اقتراحات';
  }

  @override
  String get studioArchiveApplying => 'جارٍ التصنيف…';

  @override
  String get studioArchiveReviewTitle => 'مراجعة الاقتراحات';

  @override
  String get studioArchiveReviewHint =>
      'حدد الفيديوهات المراد ترتيبها. لا شيء يتغير قبل التأكيد.';

  @override
  String get studioArchiveReasonPartial => 'نتيجة مزامنة غير مكتملة';

  @override
  String get studioArchiveReasonDate => 'تاريخ قريب من الفيديوهات المؤكدة';

  @override
  String get studioArchiveReasonMapping => 'ملف مطابقة قديم';

  @override
  String get studioArchiveReasonOther => 'تصنيف قديم للتحقق';

  @override
  String studioArchiveSuggestionVideo(String id) {
    return 'فيديو $id';
  }

  @override
  String get studioArchiveApply => 'تطبيق';

  @override
  String studioArchiveApplied(int count) {
    return 'تمت إضافة $count اقتراحات إلى المجموعات.';
  }

  @override
  String studioArchiveApplyFailed(String error) {
    return 'تعذر تطبيق هذه الاقتراحات: $error';
  }

  @override
  String studioArchiveFolderQueued(int count) {
    return 'جارٍ تنزيل $count فيديو من المجلد…';
  }

  @override
  String get studioArchiveEmptyCollection => 'لا يوجد فيديو في هذه المجموعة';

  @override
  String get porcelaineArchiveFavorite => 'مفضّلة';

  @override
  String get porcelaineArchiveLike => 'إعجاب';

  @override
  String get porcelaineCopyLink => 'نسخ الرابط';

  @override
  String get porcelaineLinkCopied => 'تم نسخ الرابط';

  @override
  String get porcelaineOpenInBrowser => 'فتح في المتصفح';

  @override
  String porcelaineDemoExcerpt(String film, int n) {
    return '$film · مقتطف $n';
  }

  @override
  String get porcelaineClear => 'مسح';

  @override
  String get porcelaineAllCollections => 'كل المجموعات';

  @override
  String get porcelaineCollectionEmpty => 'لا توجد فيديوهات في هذه المجموعة';

  @override
  String porcelaineDownloadingFolder(int count) {
    return 'جارٍ تنزيل $count فيديو من المجلد…';
  }

  @override
  String porcelaineSuggestionsBanner(int count) {
    return '$count اقتراحات تصنيف للمراجعة';
  }

  @override
  String porcelaineSuggestionsReview(int count) {
    return 'مراجعة $count اقتراحات';
  }

  @override
  String get porcelaineSuggestionsApplying => 'جارٍ التصنيف…';

  @override
  String get porcelaineSuggestionsTitle => 'مراجعة الاقتراحات';

  @override
  String get porcelaineSuggestionsHint =>
      'حدّد الفيديوهات المراد ترتيبها. لا يتغيّر شيء قبل التأكيد.';

  @override
  String porcelaineSuggestionVideo(String id) {
    return 'فيديو $id';
  }

  @override
  String get porcelaineSuggestionPartial => 'نتيجة مزامنة غير مكتملة';

  @override
  String get porcelaineSuggestionDate => 'تاريخ قريب من الفيديوهات المؤكدة';

  @override
  String get porcelaineSuggestionMapping => 'ملف تطابق قديم';

  @override
  String get porcelaineSuggestionOther => 'تصنيف قديم للتحقق';

  @override
  String porcelaineSuggestionsSelected(int count) {
    return '$count محددة';
  }

  @override
  String get porcelaineSuggestionsApply => 'تطبيق';

  @override
  String porcelaineSuggestionsDone(int count) {
    return 'أُضيفت $count اقتراحات إلى المجموعات.';
  }

  @override
  String porcelaineSuggestionsFailed(String error) {
    return 'تعذّر تطبيق هذه الاقتراحات: $error';
  }

  @override
  String porcelaineEta(String eta) {
    return 'متبقٍ $eta';
  }

  @override
  String porcelaineLogInit(String id) {
    return 'تم تجهيز التنزيل: $id';
  }

  @override
  String get porcelaineLogStarted => 'بدأ التنزيل…';

  @override
  String porcelaineLogStep(String step) {
    return 'المرحلة: $step';
  }

  @override
  String porcelaineLogSpeed(String speed) {
    return 'السرعة: $speed';
  }

  @override
  String porcelaineLogError(String error) {
    return 'خطأ: $error';
  }

  @override
  String get porcelaineLogDone => 'اكتمل التنزيل.';

  @override
  String get porcelaineLogCanceled => 'أُلغي التنزيل.';

  @override
  String designLogInit(String id) {
    return 'تم تجهيز التنزيل: $id';
  }

  @override
  String get designLogStarted => 'بدأ التنزيل…';

  @override
  String get designLogCompleted => 'اكتمل التنزيل.';

  @override
  String get designLogCanceled => 'أُلغي التنزيل.';

  @override
  String get vitrineListLabel => 'التصاميم المتاحة';

  @override
  String get vitrinePreviewLabel => 'معاينة';

  @override
  String get vitrineCurrentBadge => 'الحالي';

  @override
  String vitrineApply(String name) {
    return 'استخدام $name';
  }

  @override
  String get vitrineApplyCurrent => 'التصميم الحالي';

  @override
  String get vitrineColors => 'الألوان';

  @override
  String get vitrineFont => 'الخط';

  @override
  String get vitrineNav => 'التنقل';

  @override
  String get vitrineChipDark => 'داكن';

  @override
  String get vitrineChipLight => 'فاتح';

  @override
  String get vitrineSignalShort => 'داكن وحيوي، في مربعات.';

  @override
  String get vitrineSignalLong =>
      'لوحة تحكم من مربعات على خلفية شبه سوداء، مع لون مميز واحد أخضر مصفرّ لما يهم: الرابط الذي تلصقه وما يجري تنزيله.';

  @override
  String get vitrineSignalChip2 => 'علامات تبويب في الأعلى';

  @override
  String get vitrineSignalChip3 => 'نشيط';

  @override
  String get vitrineSignalNav => 'علامات تبويب في الأعلى';

  @override
  String get vitrinePorcelaineShort => 'فاتح وهادئ، في أدوات.';

  @override
  String get vitrinePorcelaineLong =>
      'مساحة من الأدوات البيضاء على خلفية بلون الخزف، ترتّبها على طريقتك. الأزرق الكوبالتي مخصّص للإجراءات فقط.';

  @override
  String get vitrinePorcelaineChip2 => 'شريط مركزي';

  @override
  String get vitrinePorcelaineChip3 => 'هادئ';

  @override
  String get vitrinePorcelaineNav => 'شريط في الوسط';

  @override
  String get vitrinePastilleShort => 'مرح، مربعات بألوان الباستيل.';

  @override
  String get vitrinePastilleLong =>
      'مربعات كبيرة بألوان ناعمة وأرقام ضخمة: لكل معلومة قرصها الخاص. الأكثر مرحًا بين التصاميم الثمانية.';

  @override
  String get vitrinePastilleChip2 => 'شريط في الأسفل';

  @override
  String get vitrinePastilleChip3 => 'مرح';

  @override
  String get vitrinePastilleNav => 'شريط في الأسفل';

  @override
  String get vitrineStudioShort => 'تحريري، ورق وحبر.';

  @override
  String get vitrineStudioLong =>
      'تخطيط مجلة: ورق وحبر أسود وخطوط رفيعة ونقطة تسجيل حمراء. تُقرأ مكتبتك كجدول.';

  @override
  String get vitrineStudioChip2 => 'شريط جانبي';

  @override
  String get vitrineStudioChip3 => 'رصين';

  @override
  String get vitrineStudioNav => 'شريط جانبي نصي';

  @override
  String get vitrineTerminalShort => 'بلوحة المفاتيح، فوسفور أخضر.';

  @override
  String get vitrineTerminalLong =>
      'كل شيء يُدار من لوحة المفاتيح مثل وحدة التحكم: لكل إجراء مفتاحه، والنص بخط ثابت العرض، والأخضر الفوسفوري يشير إلى ما يعمل.';

  @override
  String get vitrineTerminalChip2 => 'اختصارات';

  @override
  String get vitrineTerminalChip3 => 'تقني';

  @override
  String get vitrineTerminalNav => 'شريط المفاتيح';

  @override
  String get vitrineNocturneShort => 'ليل عميق، حلقات.';

  @override
  String get vitrineNocturneLong =>
      'أزرق ليلي مريح وضوء ناعم وحلقات تقدّم. مصمّم لجلسات المساء الطويلة.';

  @override
  String get vitrineNocturneChip2 => 'شريط أيقونات';

  @override
  String get vitrineNocturneChip3 => 'ناعم';

  @override
  String get vitrineNocturneNav => 'شريط أيقونات';

  @override
  String get vitrineOledShort => 'أسود مطلق، لا يضيء إلا ما هو حي.';

  @override
  String get vitrineOledLong =>
      'خلفية بسطوع 0٪: على شاشة OLED تكون هذه البكسلات مطفأة. لا يضيء إلا ما هو حي، بأرقام نقطية ولون زاهٍ واحد.';

  @override
  String get vitrineOledChip1 => 'أسود خالص';

  @override
  String get vitrineOledChip2 => 'تنقّل نصي';

  @override
  String get vitrineOledChip3 => 'بسيط';

  @override
  String get vitrineOledNav => 'روابط نصية في الأعلى';

  @override
  String get vitrineIosShort => 'Liquid Glass: زجاج حي فوق فيديوهاتك.';

  @override
  String get vitrineIosLong =>
      'ألواح زجاجية عائمة تأخذ لون صورك المصغّرة، وعناوين كبيرة جدًا، وأزرار على شكل كبسولة، وحلقات تقدّم. داكن افتراضيًا، وفاتح إذا كان نظامك كذلك.';

  @override
  String get vitrineIosChip1 => 'Liquid Glass';

  @override
  String get vitrineIosChip2 => 'داكن أو فاتح';

  @override
  String get vitrineIosChip3 => 'شريط عائم';

  @override
  String get vitrineIosNav => 'شريط جانبي';

  @override
  String get oledNavHome => 'الرئيسية';

  @override
  String get oledMainNavigation => 'التنقل الرئيسي';

  @override
  String get oledFreeWord => 'متاحة';

  @override
  String get oledPasteHint => 'الصق رابط YouTube أو TikTok أو Instagram أو X…';

  @override
  String oledActiveOf(int index, int count) {
    return 'قيد التنزيل · $index من $count';
  }

  @override
  String oledEtaLeft(String eta) {
    return 'متبقٍ $eta';
  }

  @override
  String get oledNext => 'التالي';

  @override
  String oledDaysShort(int days) {
    return '$days ي';
  }

  @override
  String get oledStatsEmptyTitle => 'لم يُضئ شيء بعد';

  @override
  String get oledStatsEmptyBody => 'ستظهر أرقامك هنا بعد أول تنزيل.';

  @override
  String oledDownloadsInDays(int count, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تنزيلات',
      one: 'تنزيل',
    );
    return '$_temp0 خلال $days يومًا';
  }

  @override
  String oledDownloadsInAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تنزيلات',
      one: 'تنزيل',
    );
    return '$_temp0 إجمالًا';
  }

  @override
  String oledTodayCount(int count) {
    return '$count اليوم';
  }

  @override
  String get oledVolume => 'الحجم';

  @override
  String get oledSuccess => 'النجاح';

  @override
  String get oledFree => 'المتاح';

  @override
  String oledLastDays(int days) {
    return 'آخر $days يومًا';
  }

  @override
  String oledPerDot(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نقطة = $count تنزيلات',
      one: 'نقطة = تنزيل واحد',
    );
    return '$_temp0';
  }

  @override
  String oledHistogramLabel(int days, int count) {
    return 'التنزيلات يوميًا خلال $days يومًا، $count إجمالًا';
  }

  @override
  String get oledTodayWord => 'اليوم';

  @override
  String get oledSources => 'المصادر';

  @override
  String get oledSpaceUsed => 'المساحة المستخدمة';

  @override
  String oledWordVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فيديوهات',
      one: 'فيديو',
    );
    return '$_temp0';
  }

  @override
  String oledWordCollections(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مجموعات',
      one: 'مجموعة',
    );
    return '$_temp0';
  }

  @override
  String oledWordFavorites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مفضّلات',
      one: 'مفضّل',
    );
    return '$_temp0';
  }

  @override
  String get oledSync => 'مزامنة';

  @override
  String get oledSyncing => 'جارٍ المزامنة…';

  @override
  String get oledImportExport => 'استيراد ملف تصدير';

  @override
  String get oledTabVideos => 'الفيديوهات';

  @override
  String get oledTabCollections => 'المجموعات';

  @override
  String get oledTabFavorites => 'المفضّلة';

  @override
  String get oledSelectAll => 'تحديد الكل';

  @override
  String oledSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count',
      one: 'تم تحديد 1',
    );
    return '$_temp0';
  }

  @override
  String get oledDownloadSelection => 'تنزيل المحدد';

  @override
  String get oledQueued => 'أُضيف إلى التنزيلات';

  @override
  String get oledStop => 'إيقاف';

  @override
  String get oledAllOptions => 'كل الخيارات';

  @override
  String get oledSimpleView => 'عرض مبسّط';

  @override
  String get oledThisPc => 'هذا الحاسوب';

  @override
  String get oledRefreshDevices => 'البحث عن الأجهزة';

  @override
  String get oledPairingCode => 'رمز الاقتران';

  @override
  String get oledPairingHint => 'أدخل هذا الرمز في TapLoad على هاتفك.';

  @override
  String oledSendToDevice(String name) {
    return 'للإرسال إلى $name';
  }

  @override
  String get oledSendNoDevice => 'للإرسال';

  @override
  String oledVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فيديو',
      one: 'فيديو واحد',
    );
    return '$_temp0';
  }

  @override
  String get oledChooseFiles => 'اختيار ملفات';

  @override
  String get oledSettingsSections => 'أقسام الإعدادات';

  @override
  String get oledLeadGeneral => 'ما يفعله TapLoad افتراضيًا.';

  @override
  String get oledLeadOutput => 'أين تُحفظ الملفات وصيغتها وطريقة ترتيبها.';

  @override
  String get oledLeadAppearance => 'التصميم واللغة والمظهر.';

  @override
  String get oledLeadPerformance => 'التنزيلات المتزامنة والسرعة والمؤثرات.';

  @override
  String get oledLeadSystem => 'المحركات والتبعيات وصيانة المكتبة.';

  @override
  String get oledLeadPlugins => 'فعّل ميزات التطبيق أو أوقفها.';

  @override
  String get oledLeadAdvanced =>
      'ملفات تعريف الارتباط والحافظة والسجل والتجارب.';

  @override
  String get oledLeadOrganizer => 'قواعد ترتّب تنزيلاتك في مجلدات.';

  @override
  String get iosFailures => 'الإخفاقات';

  @override
  String get iosTools => 'الأدوات';

  @override
  String get iosRecent => 'الأحدث';

  @override
  String get iosEmptyTitle => 'لا شيء هنا بعد';

  @override
  String get iosEmptyBody =>
      'الصق رابطًا من يوتيوب أو تيك توك أو إكس أو غيرها: ستصطف فيديوهاتك وموسيقاك وصورك هنا.';

  @override
  String get iosNoResultsTitle => 'لا نتائج';

  @override
  String get iosNoResultsFilters => 'لا يوجد تنزيل يطابق هذه المرشحات.';

  @override
  String iosNoResultsQuery(String query) {
    return 'لا شيء يطابق «$query».';
  }

  @override
  String get iosClearFilters => 'مسح البحث والمرشحات';

  @override
  String get iosClearSearch => 'مسح البحث';

  @override
  String get iosLoadErrorTitle => 'تعذّرت قراءة المكتبة';

  @override
  String get iosLoadErrorBody => 'ملفاتك لم تُمس. حاول قراءتها مجددًا.';

  @override
  String iosFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فشل $count تنزيلات',
      one: 'فشل تنزيل واحد',
    );
    return '$_temp0';
  }

  @override
  String iosEtaLeft(String eta) {
    return 'يتبقى $eta';
  }

  @override
  String get iosWeek => 'أسبوع';

  @override
  String get iosMonth => 'شهر';

  @override
  String get iosStatsEmptyTitle => 'لا إحصاءات بعد';

  @override
  String get iosStatsEmptyBody =>
      'سيرسم تنزيلك الأول الأعمدة والحلقات والتخزين هنا.';

  @override
  String iosDownloadsWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تنزيلات',
      one: 'تنزيل',
    );
    return '$_temp0';
  }

  @override
  String get iosVsBefore => 'مقارنة بالفترة السابقة';

  @override
  String iosBarsLabel(int days, int today) {
    return 'التنزيلات يوميًا خلال $days يومًا، $today اليوم';
  }

  @override
  String get iosSuccess => 'النجاح';

  @override
  String get iosSpaceUsed => 'المساحة المستخدمة';

  @override
  String get iosStorage => 'التخزين';

  @override
  String iosFreeLeft(String free) {
    return '$free متاحة';
  }

  @override
  String get iosTransferHint =>
      'الأجهزة على شبكة Wi-Fi نفسها · انقر على جهاز لإرسال التحديد إليه';

  @override
  String get iosThisPc => 'هذا الحاسوب';

  @override
  String iosSending(int percent) {
    return 'جارٍ الإرسال… $percent٪';
  }

  @override
  String get iosSelected => 'محدد';

  @override
  String get iosAvailable => 'متاح';

  @override
  String get iosSent => 'أُرسل';

  @override
  String get iosRemove => 'إزالة';

  @override
  String get iosPairingCode => 'رمز الاقتران';

  @override
  String get iosCopy => 'نسخ';

  @override
  String get iosCopied => 'تم نسخ الرمز.';

  @override
  String get iosChooseFiles => 'اختر ملفات…';

  @override
  String iosCollectionFigures(int count, int downloaded) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فيديوهات',
      one: 'فيديو واحد',
    );
    return '$_temp0 · $downloaded منزّلة';
  }

  @override
  String iosInCollection(String name) {
    return 'في $name';
  }

  @override
  String iosSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محددة',
      one: 'واحد محدد',
    );
    return '$_temp0';
  }

  @override
  String get iosClearSelection => 'إلغاء التحديد';

  @override
  String iosSelectVideo(String date) {
    return 'تحديد $date';
  }

  @override
  String get iosDownloadsGroup => 'التنزيلات';

  @override
  String get iosNotifications => 'الإشعارات';

  @override
  String get iosNotificationsDesc => 'ينبّهك عند انتهاء كل تنزيل';

  @override
  String get iosQualityDesc => 'تُستخدم عندما لا يُحدَّد شيء';

  @override
  String get iosAutoStartOn => 'تبدأ الروابط الجديدة فور إضافتها.';

  @override
  String get iosAutoStartOff => 'تنتظر الروابط الجديدة في الطابور حتى تبدأها.';

  @override
  String get iosOutputGroup => 'مجلد الحفظ';

  @override
  String get iosAuto => 'تلقائي';

  @override
  String get iosTint => 'اللون';

  @override
  String get iosTintBlue => 'أزرق';

  @override
  String get iosTintPurple => 'بنفسجي';

  @override
  String get iosTintPink => 'وردي';

  @override
  String get iosTintOrange => 'برتقالي';

  @override
  String get iosTintGreen => 'أخضر';

  @override
  String get iosTintGraphite => 'غرافيت';

  @override
  String get iosChangeDesign => 'تغيير التصميم';

  @override
  String iosDesignCount(int count) {
    return '$count أنماط للواجهة';
  }

  @override
  String get iosLight => 'فاتح';

  @override
  String get iosDark => 'داكن';

  @override
  String pairingInviteTitle(String browser) {
    return 'إضافة من $browser تطلب التحكم في TapLoad';
  }

  @override
  String pairingInviteBody(String code) {
    return 'هل الرمز الظاهر في الإضافة هو $code؟';
  }

  @override
  String get pairingInviteHint =>
      'انقر على أيقونة TapLoad في شريط أدوات المتصفح لعرض الرمز.';

  @override
  String get pairingAllow => 'سماح';

  @override
  String get pairingDeny => 'رفض';

  @override
  String get pairingAlwaysDeny => 'الرفض دائمًا';

  @override
  String get pairedBrowsersTitle => 'المتصفحات المقترنة';

  @override
  String get pairedBrowsersEmpty =>
      'لا يوجد متصفح مقترن. ثبّت الإضافة وانقر على أيقونتها للاقتران.';

  @override
  String pairedBrowsersPairedOn(String date) {
    return 'تم الاقتران في $date';
  }

  @override
  String pairedBrowsersLastSeen(String date) {
    return 'آخر اتصال: $date';
  }

  @override
  String get pairedBrowsersNeverSeen => 'لم يتصل أبدًا';

  @override
  String get revokeBrowser => 'إبطال';

  @override
  String revokeBrowserConfirm(String browser) {
    return 'إبطال وصول $browser؟ سيلزم اقترانه من جديد.';
  }

  @override
  String get revokeAll => 'إبطال الكل';

  @override
  String get revokeAllConfirm => 'إبطال وصول جميع المتصفحات المقترنة؟';

  @override
  String get blockedOriginsTitle => 'المصادر المحظورة';

  @override
  String get unblockOrigin => 'إلغاء الحظر';

  @override
  String get manualTokenAdvanced => 'متقدم: الرمز اليدوي';

  @override
  String get unknownBrowser => 'متصفح';

  @override
  String get archiveAccountDefaultName => 'حسابي';

  @override
  String archiveAccountDefaultNameN(int n) {
    return 'حساب $n';
  }

  @override
  String get archiveAccountRename => 'إعادة تسمية الحساب';

  @override
  String get archiveAccountDelete => 'حذف الحساب';

  @override
  String get archiveAccountNew => 'حساب جديد';

  @override
  String get archiveAccountNameLabel => 'اسم الحساب';

  @override
  String get archiveAccountSwitch => 'تبديل الحساب';

  @override
  String archiveAccountDeleteConfirm(String name, int count) {
    return 'حذف «$name» وفيديوهاته الـ $count؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get archiveAccountPromptTitle => 'من أي حساب هذا الأرشيف؟';

  @override
  String archiveAccountPromptBodyHandle(String handle) {
    return 'يشير الملف إلى @$handle الذي لا يطابق أيًا من حساباتك.';
  }

  @override
  String get archiveAccountPromptBodyNoHandle =>
      'لا يذكر الملف الحساب الذي ينتمي إليه على تيك توك.';

  @override
  String get archiveAccountNameEmpty => 'أعطِ الحساب اسمًا.';

  @override
  String get archiveAccountNameTaken => 'يوجد حساب بهذا الاسم بالفعل.';

  @override
  String get archiveAccountLastOne => 'لا يمكن حذف الحساب الأخير.';

  @override
  String get archiveAccountUnavailable => 'الحسابات غير متاحة حاليًا.';

  @override
  String archiveAccountForgetHandle(String handle) {
    return 'نسيان @$handle';
  }

  @override
  String archiveUnavailableTotal(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString غير متاح';
  }

  @override
  String archiveUnavailableDeleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString محذوفة';
  }

  @override
  String archiveUnavailablePrivate(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString خاصة';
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

    return 'جارٍ التحقق $doneString/$totalString';
  }

  @override
  String get settingsDocs => 'الدليل';

  @override
  String docsStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطوة',
      many: '$count خطوة',
      few: '$count خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
    );
    return '$_temp0';
  }

  @override
  String docsStepOf(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get docsPrevious => 'السابق';

  @override
  String get docsNext => 'التالي';

  @override
  String get docsDone => 'إنهاء';

  @override
  String get docsAllTutorials => 'كل الدروس';

  @override
  String get docsCategoryExtension => 'إضافة المتصفح';

  @override
  String get docsCategoryTiktok => 'تيك توك';

  @override
  String get docsCategoryDevices => 'الأجهزة';

  @override
  String get docsCategoryAdvanced => 'متقدم';

  @override
  String get oledLeadDocs => 'أدلة قصيرة للميزات الأقل وضوحًا.';

  @override
  String get docsPairTitle => 'اقتران الإضافة';

  @override
  String get docsPairSummary => 'اربط متصفحك بـ TapLoad برمز من 4 أرقام.';

  @override
  String get docsPair1Title => 'اقرأ الرمز في الإضافة';

  @override
  String get docsPair1Body =>
      'انقر على أيقونة TapLoad في المتصفح. يظهر رمز من 4 أرقام بانتظار موافقتك.';

  @override
  String get docsPair2Title => 'قارنه في TapLoad';

  @override
  String get docsPair2Body =>
      'يعرض TapLoad الطلب نفسه. تأكد أن الرمزين متطابقان، بما في ذلك الأصفار في البداية.';

  @override
  String get docsPair3Title => 'اسمح للمتصفح';

  @override
  String get docsPair3Body =>
      'انقر على «سماح». «رفض» يوقف الطلبات 10 دقائق. «الرفض دائمًا» يحظر ذلك المتصفح إلى أن تختار «إلغاء الحظر» في إعدادات إضافة المتصفح. ينتهي الطلب بعد دقيقتين.';

  @override
  String get docsPair4Title => 'اعثر على المتصفحات وأزلها';

  @override
  String get docsPair4Body =>
      'الإعدادات › الإضافات › إضافة المتصفح تعرض كل متصفح مقترن. «إبطال» يقطع الاتصال فورًا، ويمكن لذلك المتصفح أن يطلب الإقران من جديد بعد 10 دقائق.';

  @override
  String get docsPairScenePending => 'بانتظار الموافقة في التطبيق';

  @override
  String get docsPairSceneCodeLabel => 'رمز المقارنة';

  @override
  String get docsInstallTitle => 'تثبيت الإضافة';

  @override
  String get docsInstallSummary =>
      'أضف TapLoad إلى Chrome أو Edge أو Brave أو Firefox.';

  @override
  String get docsInstall1Title => 'اختر متصفحك';

  @override
  String get docsInstall1Body =>
      'افتح الإعدادات › الإضافات › إضافة المتصفح، ثم انقر «تثبيت في Chrome» (ينطبق أيضًا على Edge وBrave) أو «تثبيت في Firefox».';

  @override
  String get docsInstall2Title => 'دع TapLoad يجهّزها';

  @override
  String get docsInstall2Body =>
      'تنزّل نافذة الملفات وتنسخ مسارها وتفتح صفحة التثبيت في المتصفح. أبقها مفتوحة حتى تنتهي.';

  @override
  String get docsInstall3Title => 'حمّل الإضافة';

  @override
  String get docsInstall3Body =>
      'في Chrome وEdge وBrave: فعّل وضع المطوّر، واختر «تحميل إضافة غير مضغوطة»، ثم الصق المسار بـ Ctrl+V. في Firefox: أكّد إضافة الوحدة.';

  @override
  String get docsInstall4Title => 'ثبّت الأيقونة';

  @override
  String get docsInstall4Body =>
      'ثبّت TapLoad في قائمة إضافات المتصفح. ستنقر عليها لإقران المتصفح: راجع الدرس التالي.';

  @override
  String get docsInstallSceneDevMode => 'وضع المطوّر';

  @override
  String get docsInstallSceneLoad => 'تحميل إضافة غير مضغوطة';

  @override
  String get docsInstallSceneExtensions => 'الإضافات';

  @override
  String get docsPanelTitle => 'استخدام لوحة الفيديو';

  @override
  String get docsPanelSummary =>
      'حدّد فيديوهات على X أو تيك توك وأرسلها إلى TapLoad.';

  @override
  String get docsPanel1Title => 'افتح اللوحة';

  @override
  String get docsPanel1Body =>
      'في صفحة تحتوي على فيديوهات، افتح نافذة الإضافة واختر «فتح لوحة الفيديو». تعرض اللوحة الفيديوهات الموجودة في الصفحة.';

  @override
  String get docsPanel2Title => 'حدّد الفيديوهات';

  @override
  String get docsPanel2Body =>
      'انقر على بطاقة لتحديدها، أو Shift+نقر لتحديد نطاق، أو اسحب فوق عدة بطاقات. على شاشة اللمس اضغط مطولًا ثم اسحب.';

  @override
  String get docsPanel3Title => 'أرسل وتابع';

  @override
  String get docsPanel3Body =>
      'اختر «إرسال المحدد». ثم تتابع اللوحة قائمة TapLoad مباشرة: التقدّم والسرعة والوقت المتبقي مع الإلغاء وإعادة المحاولة.';

  @override
  String get docsPanel4Title => 'إعجاب ومفضلة على X';

  @override
  String get docsPanel4Body =>
      'تحتوي بطاقات X على زرَّي الإعجاب والمفضلة. يستخدمان جلسة x.com الخاصة بك، ويطلبان تأكيدًا لمرة واحدة، ويتطلبان علامة تبويب x.com مفتوحة ومسجّلة الدخول.';

  @override
  String get docsPanelSceneOpen => 'فتح لوحة الفيديو';

  @override
  String get docsPanelSceneSend => 'إرسال المحدد';

  @override
  String get docsTiktokImportTitle => 'استيراد أرشيف تيك توك';

  @override
  String get docsTiktokImportSummary =>
      'حمّل مفضلاتك وإعجاباتك من ملف JSON الذي يصدّره تيك توك.';

  @override
  String get docsTiktokImport1Title => 'اطلب بياناتك من تيك توك';

  @override
  String get docsTiktokImport1Body =>
      'في تيك توك، اطلب بياناتك بصيغة JSON (الإعدادات › الحساب › تنزيل بياناتك). يخبرك تيك توك عندما يصبح الملف جاهزًا.';

  @override
  String get docsTiktokImport2Title => 'استورد الملف في الأرشيف';

  @override
  String get docsTiktokImport2Body =>
      'في TapLoad افتح الأرشيف واختر «استيراد ملف تيك توك»، ثم اختر ملف JSON. تُحمَّل مفضلاتك وإعجاباتك.';

  @override
  String get docsTiktokImport3Title => 'اختر الحساب';

  @override
  String get docsTiktokImport3Body =>
      'إذا لم يطابق الملف أيًّا من حساباتك، يسأل TapLoad عن الحساب الذي يعود إليه. اختر حسابًا أو أنشئ حسابًا جديدًا.';

  @override
  String get docsTiktokAccountsTitle => 'إدارة عدة حسابات';

  @override
  String get docsTiktokAccountsSummary => 'احتفظ بأرشيف لكل حساب تيك توك.';

  @override
  String get docsTiktokAccounts1Title => 'شريط الحساب';

  @override
  String get docsTiktokAccounts1Body =>
      'في أعلى الأرشيف يبيّن الشريط الحساب الذي يُعرض أرشيفه. مع حساب واحد، المس اسمه لتغييره.';

  @override
  String get docsTiktokAccounts2Title => 'انتقل بين الحسابات';

  @override
  String get docsTiktokAccounts2Body =>
      'بدءًا من حسابين يصبح الاسم محدِّدًا: اختر حسابًا لعرض أرشيفه.';

  @override
  String get docsTiktokAccounts3Title => 'أعد التسمية واحذف وأضف';

  @override
  String get docsTiktokAccounts3Body =>
      'تضم القائمة نفسها إعادة تسمية الحساب وحذف الحساب (نهائي مع تأكيد) وحسابًا جديدًا.';

  @override
  String get docsTiktokAccounts4Title => 'نسيان المعرّف';

  @override
  String get docsTiktokAccounts4Body =>
      'إذا ارتبط حساب بمعرّف تيك توك خاطئ، أو غيّرت معرّفه على تيك توك، فإن «نسيان @المعرّف» يفصله. يربطه الاستيراد أو المزامنة التالية من جديد.';

  @override
  String get docsTiktokSyncTitle => 'مزامنة المجموعات';

  @override
  String get docsTiktokSyncSummary => 'حدّث مجموعات تيك توك من المتصفح.';

  @override
  String get docsTiktokSync1Title => 'أبقِ تيك توك مفتوحًا';

  @override
  String get docsTiktokSync1Body =>
      'افتح tiktok.com في متصفح تم فيه إقران إضافة TapLoad، وسجّل الدخول إلى حسابك على تيك توك.';

  @override
  String get docsTiktokSync2Title => 'اختر الحساب';

  @override
  String get docsTiktokSync2Body =>
      'في الأرشيف اختر من الشريط الحساب المراد تحديثه. ترتبط المزامنة بالحساب المعروض عند بدئها.';

  @override
  String get docsTiktokSync3Title => 'ابدأ المزامنة';

  @override
  String get docsTiktokSync3Body =>
      'اضغط «مزامنة مجموعاتي». تجلب الإضافة فيديوهات مجموعاتك من صفحة تيك توك المفتوحة. المزامنة يدوية: أعد تشغيلها للتحديث.';

  @override
  String get docsTiktokSync4Title => 'إذا رُفضت';

  @override
  String get docsTiktokSync4Body =>
      'يرفض TapLoad المزامنة عندما يكون المتصفح مسجّلًا بحساب تيك توك مختلف عن الحساب المحدد. بدّل الحساب في TapLoad، أو سجّل الدخول إلى الحساب الصحيح على تيك توك.';

  @override
  String get docsTiktokSceneDownloadData => 'تنزيل بياناتك';

  @override
  String get docsTransferTitle => 'الإرسال إلى جهاز آخر';

  @override
  String get docsTransferSummary =>
      'انقل مكتبتك بين الحاسوب والهاتف عبر Wi-Fi.';

  @override
  String get docsTransfer1Title => 'شبكة Wi-Fi نفسها';

  @override
  String get docsTransfer1Body =>
      'ضع الجهازين على شبكة Wi-Fi نفسها. على الجهاز الآخر افتح TapLoad أو LocalSend في وضع الاستقبال.';

  @override
  String get docsTransfer2Title => 'اعثر على الجهاز';

  @override
  String get docsTransfer2Body =>
      'امسح رمز QR بالجهاز الآخر، أو المس الجهاز في قائمة الأجهزة. لا يظهر؟ استخدم الاتصال عبر IP واكتب عنوانه.';

  @override
  String get docsTransfer3Title => 'اختر ما تريد إرساله';

  @override
  String get docsTransfer3Body =>
      'ضمن «ما الذي يُرسل» اختر منشئًا أو أكثر، أو المكتبة بالكامل. فعّل خيار الجديد فقط لتجاوز ما لدى الجهاز.';

  @override
  String get docsTransfer4Title => 'أرسل ثم اقبل';

  @override
  String get docsTransfer4Body =>
      'اضغط «إرسال». على الجهاز الآخر اقبل النقل الوارد. إذا طلب رمز PIN فأدخله.';

  @override
  String get docsTorTitle => 'المرور عبر Tor';

  @override
  String get docsTorSummary => 'مرّر تنزيلاتك عبر Tor المدمج، على Windows.';

  @override
  String get docsTor1Title => 'فعّل الوكيل';

  @override
  String get docsTor1Body =>
      'افتح الإعدادات › متقدم وفعّل «استخدام وكيل». يشغّل TapLoad في الخلفية Tor المرفق معه.';

  @override
  String get docsTor2Title => 'انتظر حتى يصبح Tor جاهزًا';

  @override
  String get docsTor2Body =>
      'قد يستغرق التشغيل الأول بضع دقائق. ينتقل السطر تحت المفتاح من «جارٍ تشغيل Tor…» إلى «Tor جاهز على 127.0.0.1:9050». إذا كان Tor يعمل أصلًا على هذا المنفذ فإن TapLoad يستخدمه ولا يوقفه أبدًا.';

  @override
  String get docsTor3Title => 'إذا لم يكن Tor متاحًا';

  @override
  String get docsTor3Body =>
      'عند تفعيل Tor مع تعذّر الوصول إليه تفشل التنزيلات بدل أن تخرج بلا وكيل، فلا ينكشف اتصالك عن طريق الخطأ. أوقف المفتاح أو أعد تشغيل Tor ثم أعد المحاولة.';

  @override
  String get docsSmartTitle => 'فرز التنزيلات تلقائيًا';

  @override
  String get docsSmartSummary =>
      'قواعد تنقل التنزيلات المكتملة إلى المجلد المناسب.';

  @override
  String get docsSmart1Title => 'افتح التنظيم الذكي';

  @override
  String get docsSmart1Body =>
      'الإعدادات › تنظيم ذكي تعرض قواعدك المخصصة. أضف قاعدة بزر +.';

  @override
  String get docsSmart2Title => 'اكتب قاعدة';

  @override
  String get docsSmart2Body =>
      'أعطها اسمًا وكلمة مفتاحية (أو تعبيرًا نمطيًا) ومجلدًا فرعيًا هدفًا (اخترْه بزر المجلد). يمكنك إيقاف قاعدة دون حذفها.';

  @override
  String get docsSmart3Title => 'ما يحدث عند انتهاء التنزيل';

  @override
  String get docsSmart3Body =>
      'عند انتهاء التنزيل يختبر TapLoad قواعدك المفعّلة على عنوانه واسم ملفه. أول قاعدة مطابقة تنقل الملف إلى مجلدها.';

  @override
  String get docsSmart4Title => 'التخمين الذكي والملفات الحالية';

  @override
  String get docsSmart4Body =>
      'فعّل التخمين الذكي لفرز الملفات التي لا تطابق أي قاعدة في مجلدات فئات مثل الموسيقى والمسلسلات والدروس. «تنظيم الملفات الحالية» يفحص مجلدًا بقواعدك.';

  @override
  String get docsSmartSceneRuleName => 'بودكاست';
}
