// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class L10nFa extends L10n {
  L10nFa([String locale = 'fa']) : super(locale);

  @override
  String get appName => 'گنج';

  @override
  String get tributeLine => 'به پاس گنجور';

  @override
  String get offline => 'اتصال به گنجور برقرار نشد';

  @override
  String get retry => 'تلاش دوباره';

  @override
  String get cancel => 'انصراف';

  @override
  String get delete => 'حذف';

  @override
  String get save => 'ذخیره';

  @override
  String get close => 'بستن';

  @override
  String get more => 'بیشتر';

  @override
  String get less => 'کمتر';

  @override
  String get moreResults => 'نتایج بیشتر';

  @override
  String get moreResultsFailed => 'نتایج بیشتر دریافت نشد — تلاش دوباره';

  @override
  String get play => 'پخش';

  @override
  String get pause => 'توقف';

  @override
  String get stop => 'توقف';

  @override
  String get download => 'بارگیری';

  @override
  String get copied => 'رونوشت شد';

  @override
  String get wordMeaning => 'معنی';

  @override
  String get meaningNotFound => 'این واژه در فرهنگ لغت یافت نشد.';

  @override
  String get meaningOffline => 'فرهنگ لغت به اینترنت نیاز دارد.';

  @override
  String get meaningSource => 'ویکی‌واژهٔ فارسی (CC BY-SA)';

  @override
  String get notFoundPage => 'این صفحه پیدا نشد';

  @override
  String get backHome => 'بازگشت به خانه';

  @override
  String get poemNotFound => 'این شعر پیدا نشد';

  @override
  String get nothingHere => 'موردی نیست';

  @override
  String get notLoaded => 'دریافت نشد';

  @override
  String get aiBadge => 'هوش مصنوعی';

  @override
  String get invalidLink => 'پیوند نامعتبر است';

  @override
  String get linkFailed => 'باز کردن پیوند ممکن نشد';

  @override
  String get openOnGanjoor => 'مشاهده در گنجور';

  @override
  String beytN(String n) {
    return 'بیت $n';
  }

  @override
  String nOfM(String n, String m) {
    return '$n از $m';
  }

  @override
  String diedYear(String year) {
    return 'د. $year';
  }

  @override
  String get langArabic => 'عربی';

  @override
  String get langTurkish => 'ترکی';

  @override
  String get langKurdish => 'کردی';

  @override
  String get langMazandarani => 'مازندرانی';

  @override
  String get langGilaki => 'گیلکی';

  @override
  String get langIsfahani => 'اصفهانی';

  @override
  String get faalTitle => 'فال حافظ';

  @override
  String get faalInvocation =>
      'ای حافظ شیرازی، تو محرم هر رازی؛\nتو را به خدا و به شاخ نباتت قسم می‌دهم\nکه هر چه صلاح و مصلحت می‌بینی برایم آشکار سازی.';

  @override
  String get faalIntention => 'با نیت قلبی، فال خود را بگشایید.';

  @override
  String get faalOpen => 'گشودن فال';

  @override
  String get searchPoems => 'جستجو در اشعار';

  @override
  String get offlineLibrary => 'کتابخانهٔ آفلاین';

  @override
  String get menu => 'منو';

  @override
  String get randomPoem => 'شعر تصادفی';

  @override
  String get metres => 'وزن‌ها';

  @override
  String get bookmarksAndNotes => 'نشان‌ها و یادداشت‌ها';

  @override
  String get settingsAndAbout => 'تنظیمات و درباره';

  @override
  String get seedRefresh => 'فهرست به‌روز شاعران دریافت نشد — تلاش دوباره';

  @override
  String get searchPoet => 'جستجوی شاعر';

  @override
  String get homeSearchHint => 'جستجوی سخنور، کتاب یا شعر';

  @override
  String get birthplaceMap => 'نقشهٔ خاستگاه سخنوران';

  @override
  String get bookShelf => 'قفسهٔ کتاب‌ها';

  @override
  String get openPoet => 'آثار';

  @override
  String get translate => 'ترجمه';

  @override
  String get translateBeyt => 'ترجمهٔ بیت';

  @override
  String get machineTranslation => 'ترجمهٔ ماشینی';

  @override
  String get machineTranslationOfMeaning => 'ترجمهٔ ماشینیِ معنی بیت';

  @override
  String get modelTitle => 'بارگیری مدل ترجمه';

  @override
  String modelBody(String size) {
    return 'برای ترجمه روی همین دستگاه، مدل ترجمه (حدود $size برای هر زبان) یک بار بارگیری می‌شود؛ پس از آن بی‌اینترنت هم کار می‌کند.';
  }

  @override
  String get modelDownloading => 'در حال بارگیری مدل ترجمه…';

  @override
  String get modelFailed => 'بارگیری مدل ترجمه ناموفق بود';

  @override
  String get translateFailed => 'ترجمه ممکن نشد';

  @override
  String get openInGoogleTranslate => 'باز کردن در Google Translate';

  @override
  String get translateTo => 'زبان ترجمه';

  @override
  String get removeModel => 'حذف مدل ترجمه از دستگاه';

  @override
  String get modelRemoved => 'مدل ترجمه حذف شد';

  @override
  String get translateInBrowser => 'روی رایانه، ترجمه در Google Translate باز می‌شود';

  @override
  String packReady(String name) {
    return '$name برای خواندن آفلاین آماده است';
  }

  @override
  String packFailed(String name) {
    return 'بارگیری $name ناموفق بود';
  }

  @override
  String packRemoveTitle(String name) {
    return 'حذف $name از دستگاه؟';
  }

  @override
  String get packRemoveBody => 'برای خواندن آفلاین دوباره باید بارگیری شود. نشان‌ها و یادداشت‌ها می‌مانند.';

  @override
  String packRemoveFailed(String name) {
    return 'حذف $name ممکن نشد';
  }

  @override
  String listingRecitations(String name) {
    return 'در حال فهرست‌کردن خوانش‌های $name…';
  }

  @override
  String recitationsOf(String name) {
    return 'خوانش‌های $name';
  }

  @override
  String recitationPlan(String count, String size) {
    return '$count خوانش، حدود $size. بارگیری یکی‌یکی انجام می‌شود.';
  }

  @override
  String jobProgress(String name, String done, String total) {
    return '$name: $done از $total';
  }

  @override
  String get downloadStopped => 'بارگیری متوقف شد؛ با بارگیری دوباره از همان‌جا ادامه می‌یابد';

  @override
  String get downloadDiscarded => 'بارگیری لغو و پاک شد';

  @override
  String get discardDownload => 'لغو و پاک کردن';

  @override
  String get pauseDownload => 'توقف بارگیری';

  @override
  String get resumeDownload => 'ادامهٔ بارگیری';

  @override
  String get voicePaused => 'دریافت صدا نیمه‌کاره مانده؛ برای ادامه بزنید';

  @override
  String recitationsDownloaded(String name) {
    return 'خوانش‌های $name بارگیری شد';
  }

  @override
  String get recitationsFailed => 'بارگیری خوانش‌ها ناموفق بود';

  @override
  String get poetsTab => 'شاعران';

  @override
  String get recitationsTab => 'خوانش‌ها';

  @override
  String installedSummary(String count, String size) {
    return '$count شاعر روی دستگاه ($size فشرده)';
  }

  @override
  String get onDevice => 'روی دستگاه';

  @override
  String get removeFromDevice => 'حذف از دستگاه';

  @override
  String get allCenturies => 'همهٔ سده‌ها';

  @override
  String get mapStartsOnAll => 'باز شدن نقشهٔ سخنوران روی همهٔ سده‌ها';

  @override
  String get updateAvailable => 'نسخهٔ تازه موجود است';

  @override
  String get update => 'به‌روزرسانی';

  @override
  String get downloadAllRecitations => 'بارگیری همهٔ خوانش‌ها';

  @override
  String get downloadForReading => 'بارگیری برای خواندن آفلاین';

  @override
  String get noRecitationsYet => 'هنوز خوانشی بارگیری نشده است';

  @override
  String recitationsSummary(String count, String size) {
    return '$count خوانش، $size';
  }

  @override
  String get searchMetre => 'جستجوی وزن (مثلاً مفاعیلن)';

  @override
  String hemistichCount(String count) {
    return '$count مصرع';
  }

  @override
  String get sameMetre => 'هم‌وزن‌ها';

  @override
  String get sameMetreRhyme => 'هم‌وزن و هم‌قافیه';

  @override
  String rhymeIs(String rhyme) {
    return 'قافیه: $rhyme';
  }

  @override
  String poemCount(String count) {
    return '$count شعر';
  }

  @override
  String get downloadFailed => 'بارگیری ناموفق بود';

  @override
  String get downloadForListening => 'بارگیری برای شنیدن آفلاین';

  @override
  String get playFailed => 'پخش ممکن نشد';

  @override
  String get audioNeedsMediaPack =>
      'پخش خوانش روی این نسخهٔ ویندوز (N) به «Media Feature Pack» رایگان مایکروسافت نیاز دارد.';

  @override
  String get howToInstall => 'راهنمای نصب';

  @override
  String get audioNeedsMpv => 'پخش خوانش روی لینوکس به libmpv نیاز دارد؛ برای نمونه: sudo apt install libmpv2';

  @override
  String get speed => 'سرعت';

  @override
  String get notInSync => 'بدون همگامی با متن';

  @override
  String recitationsCount(String count) {
    return 'خوانش‌ها ($count)';
  }

  @override
  String get autoScrollOff => 'پیمایش خودکار خاموش';

  @override
  String get autoScrollOn => 'پیمایش خودکار روشن';

  @override
  String get note => 'یادداشت';

  @override
  String get noteHint => 'یادداشت شما برای این بیت';

  @override
  String get lineNotRead => 'در این خوانش این خط خوانده نشده است';

  @override
  String get bookmark => 'نشان‌گذاری';

  @override
  String get findInPoem => 'جستجو در شعر';

  @override
  String get meanings => 'معنی ابیات';

  @override
  String get zoomIn => 'بزرگ‌نمایی';

  @override
  String get zoomOut => 'کوچک‌نمایی';

  @override
  String get switchTheme => 'تغییر پوسته';

  @override
  String get copyPoem => 'رونوشت شعر';

  @override
  String get share => 'هم‌رسانی';

  @override
  String get findInThisPoem => 'جستجو در این شعر';

  @override
  String get metre => 'وزن';

  @override
  String get rhyme => 'قافیه';

  @override
  String get summary => 'چکیده';

  @override
  String get playFromBeyt => 'پخش از این بیت';

  @override
  String get unbookmarkBeyt => 'حذف نشان بیت';

  @override
  String get bookmarkBeyt => 'نشان‌گذاری بیت';

  @override
  String get copyBeyt => 'رونوشت بیت';

  @override
  String get shareBeyt => 'هم‌رسانی بیت';

  @override
  String meaningPrefix(String text) {
    return 'معنی: $text';
  }

  @override
  String get bookmarked => 'نشان‌دار';

  @override
  String get hasNote => 'یادداشت دارد';

  @override
  String get beytOptions => 'گزینه‌های بیت';

  @override
  String get relatedPanel => 'اشعار هم‌وزن و هم‌قافیه';

  @override
  String get quotedPanel => 'نقل‌قول‌ها و استقبال‌ها';

  @override
  String get imagesPanel => 'تصاویر نسخه‌های خطی';

  @override
  String get songsPanel => 'آهنگ‌ها';

  @override
  String get commentsPanel => 'حاشیه‌ها';

  @override
  String get search => 'جستجو';

  @override
  String get searchWords => 'واژه';

  @override
  String get searchMeaning => 'معنا';

  @override
  String get meaningHint => 'به زبان خودتان بپرسید؛ مثلاً: شعری دربارهٔ بی‌وفایی دنیا';

  @override
  String soundAlikeNote(String term) {
    return 'برای «$term» با همین املا چیزی نبود؛ این نتیجه‌ها با حروف هم‌آوا (مانند س و ص و ث) یافت شد.';
  }

  @override
  String get meaningTip =>
      'با «واژه‌ها» همان واژه‌ها در شعرها جسته می‌شود. با «معنا» می‌توانید به زبان خودتان بپرسید، مثلاً «شعری برای دلتنگی در غربت».';

  @override
  String get searchByMeaningInstead => 'با معنا بجویید';

  @override
  String semanticScope(String scope) {
    return 'نتایج محدود به: $scope';
  }

  @override
  String get semanticGlobal => 'جستجوی سراسری';

  @override
  String get semanticResting => 'جستجوی معنایی اکنون در دسترس نیست؛ کمی بعد دوباره امتحان کنید';

  @override
  String get semanticOffline => 'جستجوی معنایی به اینترنت نیاز دارد';

  @override
  String get semanticCredit => 'با جستجوی معنایی گنجور';

  @override
  String get clear => 'پاک کردن';

  @override
  String get tajikScript => 'خط تاجیکی (سیریلیک)';

  @override
  String get tajikScriptNote => 'متن تاجیکی ابیات از گنجور تاجیکی (tj.ganjoor.net)، برای شعرهایی که دارند';

  @override
  String get tajikOff => 'خاموش';

  @override
  String get tajikBelow => 'زیر بیت‌ها';

  @override
  String get tajikOnly => 'فقط تاجیکی';

  @override
  String get noTajikText => 'این شعر در گنجور تاجیکی متن ندارد.';

  @override
  String get home => 'خانه';

  @override
  String get poetLabel => 'شاعر: ';

  @override
  String get allPoets => 'همهٔ شاعران';

  @override
  String get offlineResults => 'نتایج آفلاین — فقط از مجموعه‌های بارگیری‌شده';

  @override
  String get nothingFound => 'چیزی یافت نشد';

  @override
  String resultCount(String count) {
    return '$count نتیجه';
  }

  @override
  String get clearFailed => 'پاک‌کردن ممکن نشد';

  @override
  String get cacheCleared => 'حافظهٔ موقت پاک شد';

  @override
  String get display => 'نمایش';

  @override
  String get themeSystem => 'خودکار';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تیره';

  @override
  String get language => 'زبان برنامه';

  @override
  String get verseTextSize => 'اندازهٔ متن شعر';

  @override
  String get showMeaningsDefault => 'نمایش معنی ابیات به‌طور پیش‌فرض';

  @override
  String get useIranNastaliq => 'استفاده از قلم ایران‌نستعلیق (اگر نصب است)';

  @override
  String get iranNastaliqNote => 'در غیر این صورت نستعلیق نوتو به کار می‌رود';

  @override
  String get storage => 'حافظه';

  @override
  String get cacheSize => 'حافظهٔ موقت صفحه‌های خوانده‌شده';

  @override
  String get clearCache => 'پاک‌کردن حافظهٔ موقت';

  @override
  String get clearCacheNote => 'مجموعه‌های بارگیری‌شده، خوانش‌ها و نشان‌ها دست نمی‌خورند';

  @override
  String get about => 'درباره';

  @override
  String get aboutText =>
      'گنج نرم‌افزاری آزاد و رایگان برای خواندن و شنیدن شعر پارسی است و به پاس «گنجور» ساخته شده است. شعرها، خوانش‌ها، معنی ابیات و تصاویر از گنجور (ganjoor.net) و به همت بنیان‌گذار آن، حمیدرضا محمدی، و صدها داوطلب فراهم آمده است؛ خوانش‌ها از آنِ خوانندگانشان است. گنج وابسته به گنجور نیست.';

  @override
  String get madeBy => 'طراحی و ساخت: امین اکبری';

  @override
  String get ganjoor => 'گنجور';

  @override
  String get sourceCode => 'کد منبع (GPL-3.0)';

  @override
  String get licenses => 'پروانه‌ها';

  @override
  String versionN(String version) {
    return 'نسخهٔ $version';
  }

  @override
  String appUpdateAvailable(String version) {
    return 'نسخهٔ تازهٔ گنج آمده است: $version';
  }

  @override
  String appUpdateInSettings(String version) {
    return 'نسخهٔ تازه: $version';
  }

  @override
  String get backupCopied => 'پشتیبان در حافظهٔ موقت رونوشت شد';

  @override
  String get backupSubject => 'پشتیبان گنج';

  @override
  String get importBackup => 'ورود از پشتیبان';

  @override
  String get pasteBackup => 'متن پشتیبان را اینجا بچسبانید';

  @override
  String get importAction => 'ورود';

  @override
  String itemsImported(String count) {
    return '$count مورد وارد شد';
  }

  @override
  String get backupInvalid => 'متن پشتیبان معتبر نیست';

  @override
  String get exportBackup => 'پشتیبان‌گیری';

  @override
  String get bookmarksTab => 'نشان‌ها';

  @override
  String get historyTab => 'تاریخچه';

  @override
  String get notesTab => 'یادداشت‌ها';

  @override
  String get userDataFailed => 'خواندن داده‌ها ممکن نشد';

  @override
  String get noBookmarks => 'هنوز نشانی نگذاشته‌اید';

  @override
  String get noHistory => 'هنوز شعری نخوانده‌اید';

  @override
  String get noNotes => 'هنوز یادداشتی ننوشته‌اید';

  @override
  String get shahnamehWorld => 'جهان شاهنامه';

  @override
  String get shBannerSubtitle => 'نامبردگان، تبارنامه‌ها، گاه‌شمار داستان‌ها و نقشه';

  @override
  String get shTimeline => 'گاه‌شمار';

  @override
  String get shMap => 'نقشه';

  @override
  String get shPeople => 'نامبردگان';

  @override
  String get shTrees => 'تبارنامه‌ها';

  @override
  String get shSearchPeople => 'جستجوی نامبردگان…';

  @override
  String get shMajorFigures => 'نامداران';

  @override
  String get shOthers => 'دیگران';

  @override
  String get shList => 'فهرست';

  @override
  String get shNetwork => 'شبکه';

  @override
  String get shAliases => 'نام‌های دیگر';

  @override
  String get shAppearsIn => 'حضور در داستان‌ها';

  @override
  String get shRelatives => 'خویشاوندان';

  @override
  String get shTies => 'وابستگی‌های غیرخویشاوندی';

  @override
  String get shTaggedPoems => 'اشعار برچسب‌خورده';

  @override
  String get shPlaces => 'جای‌ها';

  @override
  String shEvidence(String n) {
    return 'مستند ($n)';
  }

  @override
  String shGenerations(String n) {
    return 'با فاصلهٔ $n نسل';
  }

  @override
  String get shFamilyTree => 'تبارنامه';

  @override
  String get shShowNetwork => 'نمایش در شبکه';

  @override
  String get shWholeNetwork => 'همهٔ شبکه';

  @override
  String get shOneStep => 'پیوندهای نزدیک';

  @override
  String get shTwoSteps => 'دو گام';

  @override
  String get shPassing => 'یادکرد گذرا';

  @override
  String get shTakesPart => 'در داستان حضور دارد';

  @override
  String get shNoTies => 'پیوندی ثبت نشده است';

  @override
  String get shStoryOrder => 'ترتیب داستان‌ها';

  @override
  String get shStories => 'داستان‌ها';

  @override
  String get shRiver => 'رود زمان';

  @override
  String get shAddPerson => 'افزودن شخصیت';

  @override
  String get shRead => 'خواندن';

  @override
  String get shShowOnMap => 'روی نقشه';

  @override
  String get shListen => 'شنیدن';

  @override
  String get shPodcasts => 'پادکست‌های شاهنامه';

  @override
  String get shPodcastsTitle => 'پادکست‌های این داستان';

  @override
  String get shPodcastFailed => 'فهرست قسمت‌ها بار نشد.';

  @override
  String get shPodcastNote => 'از خوراک عمومی خودِ هر پادکست پخش می‌شود.';

  @override
  String get shPodcastPage => 'صفحهٔ پادکست';

  @override
  String poemPodcastsCount(String count) {
    return 'پادکست‌ها ($count)';
  }

  @override
  String get bookAudio => 'بارگیری خوانش‌ها';

  @override
  String get bookAudioTop => 'بهترین خوانش هر شعر';

  @override
  String get bookAudioAll => 'همهٔ خوانش‌ها';

  @override
  String get bookAudioByReciter => 'به تفکیک خواننده';

  @override
  String bookAudioSummary(String poems, String size) {
    return '$poems شعر · $size';
  }

  @override
  String get bookAudioNone => 'در این بخش خوانشی نیست.';

  @override
  String get bookAudioBusy => 'بارگیری دیگری در جریان است.';

  @override
  String get bookAudioSomeFailed => 'برخی خوانش‌ها بارگیری نشد';

  @override
  String get shOnTimeline => 'در گاه‌شمار';

  @override
  String get shAllAges => 'همهٔ دوران‌ها';

  @override
  String get shAllStories => 'همهٔ داستان‌ها';

  @override
  String get shGanjoorOnly => 'فقط برچسب‌های گنجور';

  @override
  String get shTilesNeedInternet => 'نقشهٔ زمینه به اینترنت نیاز دارد';

  @override
  String get shMythic => 'جای سنتی و افسانه‌ای';

  @override
  String get shApprox => 'جای تقریبی';

  @override
  String get shStoriesHere => 'داستان‌های این‌جا';

  @override
  String get shFromGanjoor => 'از گنجور';

  @override
  String get shAnyPersonTree => 'تبارنامهٔ هر کس';

  @override
  String shSections(String n) {
    return '$n بخش';
  }

  @override
  String get shDataCredit =>
      'نامبردگان، پیوندها و برچسب‌ها از گنجور (بسیاری پیشنهاد هوش مصنوعی و تأییدشدهٔ داوطلبان گنجور)؛ دوران‌ها، داستان‌ها، جای‌ها و نام‌های انگلیسی را هوش مصنوعی برای گنج نوشته و هنوز بازبینی نشده است.';

  @override
  String get shKin => 'خویشاوندی';

  @override
  String get shConflict => 'دشمنی';

  @override
  String get shService => 'خدمت';

  @override
  String get shAlliance => 'همراهی';

  @override
  String get shCouldNotLoad => 'این بخش بارگیری نشد';

  @override
  String get shNoResults => 'کسی پیدا نشد';

  @override
  String get shStory => 'داستان';

  @override
  String get shRoute => 'مسیر';

  @override
  String get shRegion => 'سرزمین';

  @override
  String shPeopleCount(String n) {
    return '$n نفر';
  }

  @override
  String get shGanjAi => 'هوش مصنوعی · گنج';

  @override
  String get shGanjAiNote => 'نوشتهٔ هوش مصنوعی برای گنج؛ از گنجور نیست و هنوز بازبینی نشده است.';

  @override
  String get shReport => 'گزارش خطا';

  @override
  String get shReportWhat => 'چه چیزی نادرست است؟';

  @override
  String get shAiTagsNote => 'برچسب‌ها را هوش مصنوعی گنجور پیشنهاد داده و داوطلبان گنجور تأیید کرده‌اند.';

  @override
  String shReportCopied(String email) {
    return 'برنامهٔ ایمیلی پیدا نشد؛ متن گزارش رونوشت شد. لطفاً آن را به $email بفرستید.';
  }

  @override
  String get shHide => 'پنهان کردن';

  @override
  String get shFocusHere => 'مرکز شبکه شود';

  @override
  String get shOpen => 'باز کردن';

  @override
  String get shZoomIn => 'بزرگ‌نمایی';

  @override
  String get shZoomOut => 'کوچک‌نمایی';

  @override
  String get shShowAll => 'نمایش همه';

  @override
  String get shHidden => 'پنهان‌شده‌ها';

  @override
  String get shExpand => 'نمایش شاخه';

  @override
  String get shCollapse => 'بستن شاخه';

  @override
  String shTiesCount(String n) {
    return '$n پیوند';
  }

  @override
  String get shLegend => 'راهنما';

  @override
  String get shLegendParent => 'پدر یا مادر و فرزند';

  @override
  String get shLegendAncestor => 'نیا و نواده، با چند نسل فاصله';

  @override
  String get shLegendSpouse => 'همسران';

  @override
  String get shLegendSibling => 'خواهر و برادر، بی‌پدر و مادرِ شناخته';

  @override
  String get shLegendRoot => 'کسی که تبارنامه‌اش را می‌بینید';

  @override
  String get shLegendAges => 'رنگ قاب: دورانی که نخستین بار در آن می‌آید';

  @override
  String get shLegendBranch => 'شاخهٔ بسته (+) یا باز (−)؛ برای باز و بسته کردن بزنید';

  @override
  String get shLegendFocus => 'کسی که شبکه بر گرد او است';

  @override
  String get shLegendSize => 'گوی بزرگ‌تر: نامدارتر';

  @override
  String get shLegendLines => 'خط پیوسته: خویشاوندی و دشمنی؛ خط‌چین: خدمت؛ نقطه‌چین: همراهی';

  @override
  String get literaryDevices => 'آرایه‌های ادبی';

  @override
  String get literaryCorpusNote =>
      'بخشی از این آرایه‌ها از «پیکرهٔ متن ادبی فارسی» (MIT) به گنجور آمده و تبدیل آن ممکن است خطا داشته باشد.';

  @override
  String get literaryUncertain => 'نامطمئن';

  @override
  String get wordFrequency => 'بسامد واژگان';

  @override
  String wordTotals(String total, String unique) {
    return '$total واژه، $unique واژهٔ یکتا';
  }

  @override
  String get findWord => 'جستجوی واژه';

  @override
  String get moreWords => 'بیشتر';

  @override
  String get searchThisWord => 'جستجوی این واژه در اشعار';

  @override
  String get excludePoet => 'حذف آثار این شاعر از نتایج';

  @override
  String get excludedPoets => 'بدون:';

  @override
  String get textKind => 'گونهٔ متن';

  @override
  String get textKindAll => 'همهٔ گونه‌ها';

  @override
  String get textKindVerse => 'شعر سنتی';

  @override
  String get textKindProse => 'نثر';

  @override
  String get textKindFree => 'شعر نیمایی و آزاد';

  @override
  String get paperSources => 'منابع کاغذی';

  @override
  String get manuscript => 'نسخهٔ خطی';

  @override
  String get printedEdition => 'کتاب چاپی';

  @override
  String get textSource => 'منبع متن گنجور';

  @override
  String get voiceRowTitle => 'خوانش ماشینی';

  @override
  String get voiceGetOnce => 'دریافت یک‌بارهٔ صدا';

  @override
  String get voiceWasCorrupt => 'صدا خراب بود؛ دوباره دریافت کنید';

  @override
  String get voiceChecking => '…';

  @override
  String voiceDownloading(String p) {
    return 'دریافت صدا… ٪$p';
  }

  @override
  String get voiceFailedOffline => 'دریافت نشد؛ اینترنت را بررسی کنید';

  @override
  String get voiceFailedSpace => 'جای کافی روی دستگاه نیست';

  @override
  String get voiceFailedChecksum => 'فایل صدا سالم نرسید';

  @override
  String get voiceOnDevice => 'صدای گنج، روی همین دستگاه';

  @override
  String get voiceImproved => 'خوانش ماشینی بهتر شد';

  @override
  String voicePreparing(String done, String total) {
    return 'آماده‌سازی… $done از $total بیت';
  }

  @override
  String get voicePrepareFailed => 'خواندن ممکن نشد';

  @override
  String voiceConsentBody(String size) {
    return 'این صدا شعر را روی همین دستگاه می‌خواند. یک بار دریافت می‌شود ($size) و از تنظیمات پاک‌شدنی است.';
  }

  @override
  String get voiceConsentBodyChoice =>
      'این صدا شعر را روی همین دستگاه می‌خواند. یک بار دریافت می‌شود و از تنظیمات پاک‌شدنی است.';

  @override
  String get voiceGet => 'دریافت';

  @override
  String voiceRemove(String size) {
    return 'پاک کردن صدای گنج ($size)';
  }

  @override
  String get voiceFast => 'سریع';

  @override
  String get voiceQuality => 'باکیفیت';

  @override
  String get voiceFastNote => 'سریع‌تر روی بیشتر گوشی‌ها';

  @override
  String get voiceQualityNote => 'صدای روشن‌تر؛ گوشی‌های کندتر بیشتر آماده می‌کنند';

  @override
  String voiceRemoveVariant(String variant, String size) {
    return 'پاک کردن صدای گنج — $variant ($size)';
  }
}
