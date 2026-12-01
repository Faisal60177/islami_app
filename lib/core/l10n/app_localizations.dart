import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('fr'),
    Locale('id'),
    Locale('ms'),
    Locale('ru'),
    Locale('tr'),
    Locale('ur'),
  ];

  /// No description provided for @fajr.
  ///
  /// In en, this message translates to:
  /// **'Fajr'**
  String get fajr;

  /// No description provided for @dhuhr.
  ///
  /// In en, this message translates to:
  /// **'Dhuhr'**
  String get dhuhr;

  /// No description provided for @asr.
  ///
  /// In en, this message translates to:
  /// **'Asr'**
  String get asr;

  /// No description provided for @maghrib.
  ///
  /// In en, this message translates to:
  /// **'Maghrib'**
  String get maghrib;

  /// No description provided for @isha.
  ///
  /// In en, this message translates to:
  /// **'Isha'**
  String get isha;

  /// No description provided for @sunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get sunrise;

  /// No description provided for @sunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get sunset;

  /// No description provided for @noon.
  ///
  /// In en, this message translates to:
  /// **'Noon'**
  String get noon;

  /// No description provided for @tahajjud.
  ///
  /// In en, this message translates to:
  /// **'Tahajjud'**
  String get tahajjud;

  /// No description provided for @ishraq.
  ///
  /// In en, this message translates to:
  /// **'Ishraq'**
  String get ishraq;

  /// No description provided for @chasht.
  ///
  /// In en, this message translates to:
  /// **'Chasht'**
  String get chasht;

  /// No description provided for @zawal.
  ///
  /// In en, this message translates to:
  /// **'Zawal'**
  String get zawal;

  /// No description provided for @awabin.
  ///
  /// In en, this message translates to:
  /// **'Awabin'**
  String get awabin;

  /// No description provided for @iftar.
  ///
  /// In en, this message translates to:
  /// **'Iftar'**
  String get iftar;

  /// No description provided for @sahri.
  ///
  /// In en, this message translates to:
  /// **'Sahri End'**
  String get sahri;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @tools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tools;

  /// No description provided for @quran.
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get quran;

  /// No description provided for @duas.
  ///
  /// In en, this message translates to:
  /// **'duas'**
  String get duas;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'menu'**
  String get menu;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get logout;

  /// No description provided for @prayerTimes.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get prayerTimes;

  /// No description provided for @salatPrayers.
  ///
  /// In en, this message translates to:
  /// **'Salat Prayers'**
  String get salatPrayers;

  /// No description provided for @prohibitedTimes.
  ///
  /// In en, this message translates to:
  /// **'Prohibited Times'**
  String get prohibitedTimes;

  /// No description provided for @sawmTimes.
  ///
  /// In en, this message translates to:
  /// **'Sawm Times'**
  String get sawmTimes;

  /// No description provided for @nafalPrayers.
  ///
  /// In en, this message translates to:
  /// **'Nafal Prayers'**
  String get nafalPrayers;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get now;

  /// No description provided for @prohibited.
  ///
  /// In en, this message translates to:
  /// **'Prohibited'**
  String get prohibited;

  /// No description provided for @locating.
  ///
  /// In en, this message translates to:
  /// **'Locating...'**
  String get locating;

  /// No description provided for @permissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Permission denied'**
  String get permissionDenied;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @yourToolkit.
  ///
  /// In en, this message translates to:
  /// **'Your Islamic Toolkit'**
  String get yourToolkit;

  /// No description provided for @knowledge.
  ///
  /// In en, this message translates to:
  /// **'Knowledge'**
  String get knowledge;

  /// No description provided for @learnExplore.
  ///
  /// In en, this message translates to:
  /// **'Learn & Explore'**
  String get learnExplore;

  /// No description provided for @amal.
  ///
  /// In en, this message translates to:
  /// **'Amal'**
  String get amal;

  /// No description provided for @worshipReflect.
  ///
  /// In en, this message translates to:
  /// **'Worship & Reflect'**
  String get worshipReflect;

  /// No description provided for @utilities.
  ///
  /// In en, this message translates to:
  /// **'Utilities & More'**
  String get utilities;

  /// No description provided for @tasbih.
  ///
  /// In en, this message translates to:
  /// **'Tasbih'**
  String get tasbih;

  /// No description provided for @inspiration.
  ///
  /// In en, this message translates to:
  /// **'Inspiration'**
  String get inspiration;

  /// No description provided for @qibla.
  ///
  /// In en, this message translates to:
  /// **'Qibla'**
  String get qibla;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @masail.
  ///
  /// In en, this message translates to:
  /// **'Masail'**
  String get masail;

  /// No description provided for @locationUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Location updated successfully'**
  String get locationUpdatedSuccessfully;

  /// No description provided for @locationSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Location saved successfully'**
  String get locationSavedSuccessfully;

  /// No description provided for @setUpLocation.
  ///
  /// In en, this message translates to:
  /// **'Set Up Location'**
  String get setUpLocation;

  /// No description provided for @findCityForPrayerTimes.
  ///
  /// In en, this message translates to:
  /// **'Find your city for prayer times'**
  String get findCityForPrayerTimes;

  /// No description provided for @searchYourCity.
  ///
  /// In en, this message translates to:
  /// **'Search your city...'**
  String get searchYourCity;

  /// No description provided for @currentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current Location'**
  String get currentLocation;

  /// No description provided for @useCurrentLocationGps.
  ///
  /// In en, this message translates to:
  /// **'Use Current Location (GPS)'**
  String get useCurrentLocationGps;

  /// No description provided for @detectingYourLocation.
  ///
  /// In en, this message translates to:
  /// **'Detecting your location...'**
  String get detectingYourLocation;

  /// No description provided for @locationPermissionDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Location Permission Denied'**
  String get locationPermissionDeniedTitle;

  /// No description provided for @enableGpsPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'Please enable GPS permission in your device settings.'**
  String get enableGpsPermissionDesc;

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'result'**
  String get result;

  /// No description provided for @found.
  ///
  /// In en, this message translates to:
  /// **'found'**
  String get found;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @tafsir.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get tafsir;

  /// No description provided for @tilawat.
  ///
  /// In en, this message translates to:
  /// **'Tilawat'**
  String get tilawat;

  /// No description provided for @alarm.
  ///
  /// In en, this message translates to:
  /// **'Alarm'**
  String get alarm;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// No description provided for @bookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get bookmark;

  /// No description provided for @searchDuas.
  ///
  /// In en, this message translates to:
  /// **'Search duas...'**
  String get searchDuas;

  /// No description provided for @noBookmarkYet.
  ///
  /// In en, this message translates to:
  /// **'No Bookmark yet'**
  String get noBookmarkYet;

  /// No description provided for @noBookmarkDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark icon on any dua to save it here'**
  String get noBookmarkDesc;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// No description provided for @tryDifferentSearch.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term'**
  String get tryDifferentSearch;

  /// No description provided for @noFavoritesYet.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get noFavoritesYet;

  /// No description provided for @noFavoritesDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on any dua to save it here'**
  String get noFavoritesDesc;

  /// No description provided for @loadingDuas.
  ///
  /// In en, this message translates to:
  /// **'Loading duas...'**
  String get loadingDuas;

  /// No description provided for @noDuasFound.
  ///
  /// In en, this message translates to:
  /// **'No duas found'**
  String get noDuasFound;

  /// No description provided for @noDuasInCategory.
  ///
  /// In en, this message translates to:
  /// **'No duas in this category'**
  String get noDuasInCategory;

  /// No description provided for @noCategoriesFound.
  ///
  /// In en, this message translates to:
  /// **'No categories found'**
  String get noCategoriesFound;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @addedToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Added to Favorites'**
  String get addedToFavorites;

  /// No description provided for @removedFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Removed from Favorites'**
  String get removedFromFavorites;

  /// No description provided for @addedToBookmarked.
  ///
  /// In en, this message translates to:
  /// **'Added to Bookmarked'**
  String get addedToBookmarked;

  /// No description provided for @removedFromBookmark.
  ///
  /// In en, this message translates to:
  /// **'Removed from Bookmark'**
  String get removedFromBookmark;

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get reference;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @sharing.
  ///
  /// In en, this message translates to:
  /// **'Sharing…'**
  String get sharing;

  /// No description provided for @unfavorite.
  ///
  /// In en, this message translates to:
  /// **'Unfavorite'**
  String get unfavorite;

  /// No description provided for @removeBookmark.
  ///
  /// In en, this message translates to:
  /// **'Remove Bookmark'**
  String get removeBookmark;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @copyDua.
  ///
  /// In en, this message translates to:
  /// **'Copy Dua'**
  String get copyDua;

  /// No description provided for @shareDua.
  ///
  /// In en, this message translates to:
  /// **'Share Dua'**
  String get shareDua;

  /// No description provided for @transliteration.
  ///
  /// In en, this message translates to:
  /// **'Transliteration'**
  String get transliteration;

  /// No description provided for @translation.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get translation;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @referenceLabel.
  ///
  /// In en, this message translates to:
  /// **'REFERENCE'**
  String get referenceLabel;

  /// No description provided for @playingRecitation.
  ///
  /// In en, this message translates to:
  /// **'Playing recitation…'**
  String get playingRecitation;

  /// No description provided for @listenToRecitation.
  ///
  /// In en, this message translates to:
  /// **'Listen to recitation'**
  String get listenToRecitation;

  /// No description provided for @duasAdhkar.
  ///
  /// In en, this message translates to:
  /// **'duas & Adhkar'**
  String get duasAdhkar;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @searchDuasHint.
  ///
  /// In en, this message translates to:
  /// **'Search duas...'**
  String get searchDuasHint;

  /// No description provided for @menuTitle.
  ///
  /// In en, this message translates to:
  /// **'menu'**
  String get menuTitle;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get info;

  /// No description provided for @session.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get session;

  /// No description provided for @profileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View & edit your profile'**
  String get profileSubtitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'App preferences & configuration'**
  String get settingsSubtitle;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @contactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get help from our team'**
  String get contactSubtitle;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get shareApp;

  /// No description provided for @shareSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Spread the good'**
  String get shareSubtitle;

  /// No description provided for @rateUs.
  ///
  /// In en, this message translates to:
  /// **'Rate Us'**
  String get rateUs;

  /// No description provided for @rateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your review means a lot'**
  String get rateSubtitle;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get aboutApp;

  /// No description provided for @aboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See what\'s new'**
  String get aboutSubtitle;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @signOutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'End your current session'**
  String get signOutSubtitle;

  /// No description provided for @assalamuAlaikum.
  ///
  /// In en, this message translates to:
  /// **'Assalamu Alaikum,'**
  String get assalamuAlaikum;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcome;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync progress'**
  String get signInSubtitle;

  /// No description provided for @activeBadge.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeBadge;

  /// No description provided for @quoteHardship.
  ///
  /// In en, this message translates to:
  /// **'\"Indeed, with hardship comes ease.\"'**
  String get quoteHardship;

  /// No description provided for @quoteHardshipRef.
  ///
  /// In en, this message translates to:
  /// **'— Quran 94:5'**
  String get quoteHardshipRef;

  /// No description provided for @muslimUser.
  ///
  /// In en, this message translates to:
  /// **'Muslim User'**
  String get muslimUser;

  /// No description provided for @locationSection.
  ///
  /// In en, this message translates to:
  /// **'LOCATION'**
  String get locationSection;

  /// No description provided for @hijriSection.
  ///
  /// In en, this message translates to:
  /// **'HIJRI CALENDAR'**
  String get hijriSection;

  /// No description provided for @languageSection.
  ///
  /// In en, this message translates to:
  /// **'LANGUAGE'**
  String get languageSection;

  /// No description provided for @appearanceSection.
  ///
  /// In en, this message translates to:
  /// **'APPEARANCE'**
  String get appearanceSection;

  /// No description provided for @notificationsSection.
  ///
  /// In en, this message translates to:
  /// **'NOTIFICATIONS'**
  String get notificationsSection;

  /// No description provided for @displaySection.
  ///
  /// In en, this message translates to:
  /// **'DISPLAY'**
  String get displaySection;

  /// No description provided for @sessionSection.
  ///
  /// In en, this message translates to:
  /// **'SESSION'**
  String get sessionSection;

  /// No description provided for @locationTitle.
  ///
  /// In en, this message translates to:
  /// **'Prayer Location'**
  String get locationTitle;

  /// No description provided for @locationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set your city for accurate times'**
  String get locationSubtitle;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Islamic App'**
  String get appName;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version 2.5.0'**
  String get version;

  /// No description provided for @quotePatience.
  ///
  /// In en, this message translates to:
  /// **'\"And seek help through patience and prayer.\"'**
  String get quotePatience;

  /// No description provided for @quotePatienceRef.
  ///
  /// In en, this message translates to:
  /// **'— Quran 2:45'**
  String get quotePatienceRef;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunday;

  /// No description provided for @january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// No description provided for @february.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get february;

  /// No description provided for @march.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get march;

  /// No description provided for @april.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get april;

  /// No description provided for @mayMonth.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get mayMonth;

  /// No description provided for @june.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get june;

  /// No description provided for @july.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get july;

  /// No description provided for @august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// No description provided for @september.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get september;

  /// No description provided for @october.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get october;

  /// No description provided for @november.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get november;

  /// No description provided for @december.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get december;

  /// No description provided for @hijriAh.
  ///
  /// In en, this message translates to:
  /// **'AH'**
  String get hijriAh;

  /// No description provided for @hijriMonth1.
  ///
  /// In en, this message translates to:
  /// **'Muharram'**
  String get hijriMonth1;

  /// No description provided for @hijriMonth2.
  ///
  /// In en, this message translates to:
  /// **'Safar'**
  String get hijriMonth2;

  /// No description provided for @hijriMonth3.
  ///
  /// In en, this message translates to:
  /// **'Rabi\' al-Awwal'**
  String get hijriMonth3;

  /// No description provided for @hijriMonth4.
  ///
  /// In en, this message translates to:
  /// **'Rabi\' al-Thani'**
  String get hijriMonth4;

  /// No description provided for @hijriMonth5.
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Awwal'**
  String get hijriMonth5;

  /// No description provided for @hijriMonth6.
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Thani'**
  String get hijriMonth6;

  /// No description provided for @hijriMonth7.
  ///
  /// In en, this message translates to:
  /// **'Rajab'**
  String get hijriMonth7;

  /// No description provided for @hijriMonth8.
  ///
  /// In en, this message translates to:
  /// **'Sha\'ban'**
  String get hijriMonth8;

  /// No description provided for @hijriMonth9.
  ///
  /// In en, this message translates to:
  /// **'Ramadan'**
  String get hijriMonth9;

  /// No description provided for @hijriMonth10.
  ///
  /// In en, this message translates to:
  /// **'Shawwal'**
  String get hijriMonth10;

  /// No description provided for @hijriMonth11.
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Qi\'dah'**
  String get hijriMonth11;

  /// No description provided for @hijriMonth12.
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Hijjah'**
  String get hijriMonth12;

  /// No description provided for @setAlarm.
  ///
  /// In en, this message translates to:
  /// **'Set Alarm'**
  String get setAlarm;

  /// No description provided for @farzPrayers.
  ///
  /// In en, this message translates to:
  /// **'Farz Prayers'**
  String get farzPrayers;

  /// No description provided for @exactTime.
  ///
  /// In en, this message translates to:
  /// **'Exact Time'**
  String get exactTime;

  /// No description provided for @prayerAlarm.
  ///
  /// In en, this message translates to:
  /// **'Prayer Alarm'**
  String get prayerAlarm;

  /// No description provided for @alarmOn.
  ///
  /// In en, this message translates to:
  /// **'Alarm On'**
  String get alarmOn;

  /// No description provided for @alarmOff.
  ///
  /// In en, this message translates to:
  /// **'Alarm Off'**
  String get alarmOff;

  /// No description provided for @prayerNotification.
  ///
  /// In en, this message translates to:
  /// **'Prayer Notification'**
  String get prayerNotification;

  /// No description provided for @waqtStartNotice.
  ///
  /// In en, this message translates to:
  /// **'Waqt Start Notice'**
  String get waqtStartNotice;

  /// No description provided for @timeAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Time Adjustment'**
  String get timeAdjustment;

  /// No description provided for @repeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeat;

  /// No description provided for @everyday.
  ///
  /// In en, this message translates to:
  /// **'Everyday'**
  String get everyday;

  /// No description provided for @customDays.
  ///
  /// In en, this message translates to:
  /// **'Custom days'**
  String get customDays;

  /// No description provided for @alarmSound.
  ///
  /// In en, this message translates to:
  /// **'Alarm Sound'**
  String get alarmSound;

  /// No description provided for @silentVibrate.
  ///
  /// In en, this message translates to:
  /// **'Silent/vibrate'**
  String get silentVibrate;

  /// No description provided for @longBeep.
  ///
  /// In en, this message translates to:
  /// **'Long Beep'**
  String get longBeep;

  /// No description provided for @adhanMakka.
  ///
  /// In en, this message translates to:
  /// **'Adhan Makka'**
  String get adhanMakka;

  /// No description provided for @vibration.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get vibration;

  /// No description provided for @vibrateWithAlarm.
  ///
  /// In en, this message translates to:
  /// **'Vibrate with Alarm'**
  String get vibrateWithAlarm;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{value} min'**
  String minutesShort(String value);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'fr',
    'id',
    'ms',
    'ru',
    'tr',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'id':
      return AppLocalizationsId();
    case 'ms':
      return AppLocalizationsMs();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
