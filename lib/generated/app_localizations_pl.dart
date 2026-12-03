// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get aboutContactSubscription => 'O subskrypcji kontaktu';

  @override
  String get aboutLabels => 'O etykietach';

  @override
  String get aboutPhoneSubscriptionRules => 'O regułach subskrypcji telefonu';

  @override
  String get aboutSmsFilter => 'O filtrowaniu SMS';

  @override
  String get aboutSmsSubscriptionRules => 'O regułach subskrypcji SMS';

  @override
  String get aboutSubtitle => 'Wersja aplikacji i informacje prawne';

  @override
  String get aboutTitle => 'O aplikacji';

  @override
  String get action => 'Akcja';

  @override
  String get actionAll => 'Wszystkie';

  @override
  String get actionAllow => 'Zezwól';

  @override
  String get actionBlock => 'Blokuj';

  @override
  String get actionFilterTitle => 'Filtruj według typu akcji';

  @override
  String get actionFilterTooltip => 'Filtr akcji';

  @override
  String get actionNone => 'Brak akcji';

  @override
  String get actionSilence => 'Wycisz';

  @override
  String actionTag(Object actionType) {
    return 'Akcja: $actionType';
  }

  @override
  String get actionType => 'Typ akcji';

  @override
  String get actionUnknown => 'Nieznane';

  @override
  String get add => 'Dodaj';

  @override
  String get addAllowedBlockedRule => 'Dodaj regułę zezwolenia/blokowania';

  @override
  String get addAllowSubscription => 'Dodaj subskrypcję zezwolenia';

  @override
  String get addBlockSubscription => 'Dodaj subskrypcję blokowania';

  @override
  String get addContactButton => 'Dodaj kontakt';

  @override
  String addContactFailed(Object error) {
    return 'Nie udało się dodać kontaktu: $error';
  }

  @override
  String get addedToFavorites => 'Dodano do ulubionych';

  @override
  String get addLabel => 'Dodaj etykietę';

  @override
  String get addLabelButton => 'Dodaj etykietę';

  @override
  String addLabelFailed(Object error) {
    return 'Nie udało się dodać etykiety: $error';
  }

  @override
  String get addName => 'Dodaj nazwę';

  @override
  String get addNoneSubscription => 'Dodaj subskrypcję braku akcji';

  @override
  String get addPhoneMark => 'Dodaj znacznik telefonu';

  @override
  String get addPhoneNumberRule => 'Dodaj regułę numeru telefonu';

  @override
  String get addPlugin => 'Dodaj wtyczkę';

  @override
  String get addPluginFailed => 'Nie udało się dodać wtyczki';

  @override
  String addPluginFailedWithError(Object error) {
    return 'Nie udało się dodać wtyczki: $error';
  }

  @override
  String get addPluginFromLocalFile => 'Dodaj wtyczkę z pliku lokalnego';

  @override
  String get addPluginFromUrl => 'Dodaj wtyczkę z adresu URL';

  @override
  String get addRegexRule => 'Dodaj regułę wyrażenia regularnego';

  @override
  String get addRule => 'Dodaj regułę';

  @override
  String addRuleFailed(Object error) {
    return 'Nie udało się dodać reguły: $error';
  }

  @override
  String get addRuleTooltip => 'Dodaj regułę';

  @override
  String get addSilenceSubscription => 'Dodaj subskrypcję wyciszenia';

  @override
  String get addSmsFilterRule => 'Dodaj regułę filtrowania SMS';

  @override
  String get addSmsRule => 'Dodaj regułę SMS';

  @override
  String get addSmsSubscription => 'Dodaj subskrypcję SMS';

  @override
  String get addSubscription => 'Dodaj subskrypcję';

  @override
  String get addSubscriptionButton => 'Dodaj subskrypcję';

  @override
  String addSubscriptionFailed(Object error) {
    return 'Nie udało się dodać subskrypcji: $error';
  }

  @override
  String get addSubscriptionTooltip => 'Dodaj subskrypcję';

  @override
  String get addToBlacklist => 'Dodaj do czarnej listy';

  @override
  String get addToFavorites => 'Dodaj do ulubionych';

  @override
  String get addToRules => 'Dodaj do reguł';

  @override
  String get addToWhitelist => 'Dodaj do białej listy';

  @override
  String get agent => 'Agent';

  @override
  String get all => 'Wszystkie';

  @override
  String get allCallsTab => 'Wszystkie';

  @override
  String get allow => 'Zezwól';

  @override
  String get allowAllAllowRules => 'Włącz wszystkie reguły zezwoleń';

  @override
  String get allowAllAllowRulesDesc =>
      'Główny przełącznik do stosowania wszystkich skonfigurowanych reguł zezwoleń';

  @override
  String get allowAllBlacklistedNumbers =>
      'Zezwól na wszystkie numery z czarnej listy';

  @override
  String get allowAllBlockRules => 'Włącz wszystkie reguły blokowania';

  @override
  String get allowAllBlockRulesDesc =>
      'Główny przełącznik do stosowania wszystkich skonfigurowanych reguł blokowania';

  @override
  String get allowAllowedNumbers => 'Zezwól na wszystkie zatwierdzone numery';

  @override
  String get allowAllowedNumbersDesc =>
      'Zezwalaj na wszystkie połączenia przychodzące z numerów z Twojej białej listy';

  @override
  String get allowBlock => 'Zezwól/Blokuj';

  @override
  String get allowBlockedNumbers => 'Wstrzymaj blokowanie z czarnej listy';

  @override
  String get allowBlockedNumbersDesc =>
      'Tymczasowo zezwalaj na połączenia z numerów z Twojej czarnej listy';

  @override
  String get allowedBlockedRule => 'Reguła zezwolenia/blokowania';

  @override
  String get allowedBlockedRuleEditDialogTitle =>
      'Edytuj regułę zezwolenia/blokowania';

  @override
  String get allowedBlockedRuleManagement =>
      'Zarządzanie regułami zezwolenia/blokowania';

  @override
  String get allowNonExceededNumbers =>
      'Zezwól na numery, które nie przekroczyły limitu';

  @override
  String get allowNonExceededNumbersDescription =>
      'Automatycznie zezwalaj na numery, które nie przekraczają progu liczby';

  @override
  String get allowRegexAllowRules =>
      'Włącz reguły zezwoleń z wyrażeniami regularnymi';

  @override
  String get allowRegexAllowRulesDesc =>
      'Włącz dopasowywanie wzorców wyrażeń regularnych dla reguł zezwoleń';

  @override
  String get allowRegexAllowRulesDescription =>
      'Włącz reguły zezwoleń oparte na wyrażeniach regularnych';

  @override
  String get allowRegexBlockRules =>
      'Włącz reguły blokowania z wyrażeniami regularnymi';

  @override
  String get allowRegexBlockRulesDesc =>
      'Włącz dopasowywanie wzorców wyrażeń regularnych dla reguł blokowania';

  @override
  String get allowRegexBlockRulesDescription =>
      'Włącz reguły blokowania oparte na wyrażeniach regularnych';

  @override
  String get allowRule => 'Reguła zezwolenia';

  @override
  String get allowRules => 'Reguły zezwoleń';

  @override
  String get allPermissionsGranted => 'Wszystkie uprawnienia przyznane';

  @override
  String get allSettingsCompleted => 'Wszystkie ustawienia zakończone.';

  @override
  String allUpdateSuccess(Object count) {
    return 'Wszystkie aktualizacje zakończone ($count reguł)';
  }

  @override
  String get answerThenHangup => 'Odbierz i rozłącz się';

  @override
  String get applicationSoftware => 'Oprogramowanie aplikacyjne';

  @override
  String get apply => 'Zastosuj';

  @override
  String get appName => 'Twoje Połączenie Twoja Zasada';

  @override
  String get authorizationFailedCheckCredentialsMessage =>
      'Autoryzacja nie powiodła się: Sprawdź identyfikator klienta i klucz';

  @override
  String get authorizationFailedMessage => 'Autoryzacja nie powiodła się';

  @override
  String get authorizationSuccessMessage => 'Autoryzacja zakończona pomyślnie';

  @override
  String get authorizeLoginButton => 'Autoryzuj logowanie';

  @override
  String get automotiveIndustry => 'Przemysł motoryzacyjny';

  @override
  String get autoSyncLabel => 'Automatyczna synchronizacja';

  @override
  String get autoUpdate => 'Automatyczna aktualizacja';

  @override
  String get autoUpdateDescription =>
      'Ustaw interwały automatycznej aktualizacji subskrypcji lub aktualizuj ręcznie';

  @override
  String get autoUpdateSettings => 'Ustawienia automatycznej aktualizacji';

  @override
  String get autoUpdateSubtitle =>
      'Zarządzaj automatycznymi aktualizacjami reguł i wtyczek';

  @override
  String get autoUpdateTitle => 'Automatyczna aktualizacja';

  @override
  String get avatarBorderColor => 'Kolor obramowania awatara';

  @override
  String get avatarBorderSize => 'Rozmiar obramowania awatara';

  @override
  String get avatarIconSizesSetting => 'Rozmiary awatarów i ikon';

  @override
  String get avatarPosition => 'Pozycja awatara';

  @override
  String get avatarSize => 'Rozmiar awatara';

  @override
  String axisPosition(Object axis) {
    return 'Pozycja $axis';
  }

  @override
  String get backgroundGradientSetting => 'Gradient tła';

  @override
  String get backup => 'Kopia zapasowa';

  @override
  String get backupAndRestore => 'Kopia zapasowa i przywracanie';

  @override
  String get backupAndRestoreSubtitle =>
      'Kopia zapasowa lub przywracanie danych aplikacji';

  @override
  String get backupAndRestoreTitle => 'Kopia zapasowa i przywracanie';

  @override
  String get backupFailed => 'Tworzenie kopii zapasowej nie powiodło się';

  @override
  String get backupSettings => 'Ustawienia kopii zapasowej';

  @override
  String get backupToCloud => 'Kopia zapasowa do chmury';

  @override
  String backupToCloudFailed(Object error) {
    return 'Nie udało się wykonać kopii zapasowej do chmury: $error';
  }

  @override
  String get backupToCloudSuccess =>
      'Pomyślnie wykonano kopię zapasową w chmurze';

  @override
  String get bank => 'Bank';

  @override
  String get basicInfo => 'Podstawowe informacje';

  @override
  String get basicRuleFilter => 'Filtr reguł podstawowych';

  @override
  String get basicRuleFiltering => 'Filtrowanie reguł podstawowych';

  @override
  String get basicRuleFilteringExplanation =>
      '• Podstawowe filtrowanie reguł: Filtrowanie reguł na podstawie czarnej listy, białej listy i wyrażeń regularnych';

  @override
  String get basicRuleFilterSubtitle =>
      'Filtruj połączenia za pomocą czarnej listy/białej listy i wyrażeń regularnych';

  @override
  String batchDeleteContactsConfirm(Object count) {
    return 'Czy na pewno chcesz usunąć $count zaznaczonych kontaktów?';
  }

  @override
  String batchDeleteLabelsConfirm(Object count) {
    return 'Czy na pewno chcesz usunąć $count etykiet?';
  }

  @override
  String get blacklist => 'Czarna lista';

  @override
  String get blacklistingAndWhitelisting => 'Tworzenie czarnej i białej listy';

  @override
  String get blackWhiteList => 'Lista czarna/biała';

  @override
  String get block => 'Blokuj';

  @override
  String get blockCalls => 'Blokuj połączenia';

  @override
  String get blocked => 'Zablokowane';

  @override
  String get blockedCalls => 'Zablokowane połączenia';

  @override
  String get blockedCallsTitle => 'Zablokowane połączenia';

  @override
  String get blockedSpamCalls => 'Zablokowane połączenia spamowe';

  @override
  String get blockingTrend => 'Trend blokowania';

  @override
  String get blockInternationalCalls =>
      'pasuje do numerów, które nie zaczynają się od + lub 00';

  @override
  String get blockInternationalCallsTitle => 'Blokuj połączenia międzynarodowe';

  @override
  String get blockMobileNumbers =>
      'pasuje do numerów, które nie zaczynają się od 13-19';

  @override
  String get blockMobileNumbersTitle => 'Blokuj numery komórkowe';

  @override
  String get blockPremiumRateNumbers =>
      'pasuje do numerów, które nie zaczynają się od 118 lub 120-190';

  @override
  String get blockPremiumRateNumbersTitle =>
      'Blokuj numery o podwyższonej opłacie';

  @override
  String get blockRule => 'Reguła blokowania';

  @override
  String get blockRules => 'Reguły blokowania';

  @override
  String get blockSpecificAreaCodes =>
      'pasuje do numerów zaczynających się od 0 + 2-3 cyfry';

  @override
  String get blockSpecificAreaCodesTitle => 'Blokuj numery kierunkowe:';

  @override
  String get blockTypeAnalysisTitle => 'Analiza typu blokowania';

  @override
  String get both => 'Oba';

  @override
  String get bulkDelete => 'Masowe usuwanie kontaktów';

  @override
  String get bulkDeleteContacts => 'Masowe usuwanie kontaktów';

  @override
  String get bulkDeleteLabels => 'Masowe usuwanie etykiet';

  @override
  String get call => 'Zadzwoń';

  @override
  String get callback => 'Zadzwoń ponownie';

  @override
  String get callBlocking => 'Blokowanie połączeń';

  @override
  String get callerIdApp => 'Aplikacja identyfikatora rozmówcy';

  @override
  String get callerIdCustomizationTitle => 'Dostosuj identyfikator rozmówcy';

  @override
  String get callerIdDisplayMode =>
      'Tryb wyświetlania identyfikatora dzwoniącego';

  @override
  String callerIdMarkedByCount(Object count) {
    return 'Oznaczone przez $count';
  }

  @override
  String get callerIdPreview => 'Podgląd identyfikatora dzwoniącego';

  @override
  String get callFilterRules => 'Reguły filtrowania połączeń';

  @override
  String get callFilterRulesDescription =>
      'Ustaw podstawowe reguły filtrowania połączeń';

  @override
  String get callFilterSettings => 'Ustawienia filtrowania połączeń';

  @override
  String get callFrequencyInterceptionSubtitle =>
      'Ustaw limity częstotliwości połączeń i reguły blokowania';

  @override
  String get callFrequencyInterceptionTitle =>
      'Przechwytywanie częstotliwości połączeń';

  @override
  String get callHistory => 'Historia połączeń';

  @override
  String get callHistoryInfoDesc =>
      'Tutaj wyświetlana jest historia połączeń, w tym połączenia przychodzące, wychodzące i nieodebrane.';

  @override
  String get callHistoryInfoTitle => 'Historia połączeń';

  @override
  String get callHistoryTab => 'Historia połączeń';

  @override
  String get callScreeningPermission => 'Zezwolenie na filtrowanie połączeń';

  @override
  String get callScreeningPermissionDescription =>
      'Używane do filtrowania i blokowania połączeń spamowych.';

  @override
  String get callScreeningPermissionNotGranted =>
      'Nie udzielono zezwolenia na filtrowanie połączeń, co może wpłynąć na funkcjonalność aplikacji.';

  @override
  String get callStatistics => 'Statystyki połączeń';

  @override
  String get callTypeAnswered => 'Odebrane';

  @override
  String get callTypeBlocked => 'Zablokowane';

  @override
  String get callTypeIconColor => 'Kolor ikony typu połączenia';

  @override
  String get callTypeMissed => 'Nieodebrane połączenie';

  @override
  String get callTypeOutgoing => 'Wychodzące';

  @override
  String get callTypePosition => 'Pozycja typu połączenia';

  @override
  String get callTypeUnknown => 'Nieznane';

  @override
  String get cancelButton => 'Anuluj';

  @override
  String get carRental => 'Wynajem samochodu';

  @override
  String get carrier => 'Operator';

  @override
  String get carrierColor => 'Kolor operatora';

  @override
  String get carrierFontSize => 'Rozmiar czcionki operatora';

  @override
  String get carrierPosition => 'Pozycja operatora';

  @override
  String get changeLabel => 'Zmień etykietę';

  @override
  String changePluginStatusFailed(Object error) {
    return 'Nie udało się zmienić statusu wtyczki: $error';
  }

  @override
  String changeSubscriptionStatusFailed(Object error) {
    return 'Nie udało się zmienić statusu subskrypcji: $error';
  }

  @override
  String get charity => 'Organizacje charytatywne';

  @override
  String get chartOneWeekAgo => '1 tydzień temu';

  @override
  String get chartThreeDaysAgo => '3 dni temu';

  @override
  String get chartToday => 'Dzisiaj';

  @override
  String get checkFileFormat => 'Proszę sprawdzić format pliku lub uprawnienia';

  @override
  String checkPermissionFailed(Object error) {
    return 'Nie udało się sprawdzić uprawnień: $error';
  }

  @override
  String get chooseDefaultInterceptAction =>
      'Wybierz domyślną akcję przechwytywania';

  @override
  String get clearFilter => 'Wyczyść filtr';

  @override
  String get clearLabelFilterButton => 'Wyczyść filtr etykiet';

  @override
  String get closeButton => 'Zamknij';

  @override
  String get cloudSync => 'Synchronizacja w chmurze';

  @override
  String get cloudSyncAndBackupTitle =>
      'Synchronizacja i kopia zapasowa w chmurze';

  @override
  String get cloudSyncSettingsSubtitle =>
      'Skonfiguruj WebDAV, OneDrive i Google Drive';

  @override
  String get cloudSyncSettingsTitle => 'Ustawienia synchronizacji w chmurze';

  @override
  String get cloudSyncTitle => 'Synchronizacja w chmurze';

  @override
  String get overlaySettingsTitle => 'Overlay / Floating Window & Permissions';

  @override
  String get overlaySettingsSubtitle =>
      'Configure overlay window style, PIP preview & draw over app permissions';

  @override
  String get countryAndRuleLibraryGroupTitle =>
      'Country & Rule Library Settings';

  @override
  String get userDatabaseSyncTitle => 'User Database & Supabase Sync';

  @override
  String get userDatabaseSyncSubtitle =>
      'Manage local Drift, Cloudflare D1 & Supabase node sync';

  @override
  String get collection => 'Windykacja należności';

  @override
  String get colorPickerTitle => 'Wybierz kolor';

  @override
  String get configManagement => 'Zarządzanie konfiguracją';

  @override
  String get configUpdated => 'Konfiguracja zaktualizowana';

  @override
  String get configurationAdvice =>
      'Dzięki odpowiedniej konfiguracji możesz ustawić różne strategie filtrowania dla kart SIM służbowych i prywatnych.';

  @override
  String get configureBackupOptions => 'Skonfiguruj opcje kopii zapasowej';

  @override
  String get configureCloudSyncService =>
      'Skonfiguruj usługę synchronizacji w chmurze';

  @override
  String get configureCloudSyncServiceMessage =>
      'Skonfiguruj usługę synchronizacji w chmurze, aby umożliwić synchronizację między wieloma urządzeniami.';

  @override
  String get configureSimCardFilterRules =>
      'Skonfiguruj reguły filtrowania karty SIM';

  @override
  String get confirm => 'Potwierdź';

  @override
  String get confirmButton => 'Potwierdź';

  @override
  String get confirmDelete => 'Potwierdź usunięcie';

  @override
  String confirmDeleteLabel(Object name) {
    return 'Czy na pewno chcesz usunąć etykietę \"$name\"';
  }

  @override
  String confirmDeletePlugin(Object name) {
    return 'Czy na pewno chcesz usunąć wtyczkę \"$name\"?';
  }

  @override
  String confirmDeletePlugins(Object count) {
    return 'Czy na pewno chcesz usunąć $count wtyczek?';
  }

  @override
  String get confirmDeleteRuleMessage =>
      'Czy na pewno chcesz usunąć tę regułę? Ta akcja jest nieodwracalna.';

  @override
  String get confirmDeleteSmsFilterRule =>
      'Czy na pewno chcesz usunąć tę regułę filtrowania SMS?';

  @override
  String get confirmDeleteSmsRule =>
      'Czy na pewno chcesz usunąć tę regułę SMS?';

  @override
  String confirmDeleteSubscriptions(String name) {
    return 'Czy na pewno chcesz usunąć $name?';
  }

  @override
  String get confirmPassword => 'Potwierdź hasło';

  @override
  String get connectedStatus => 'Połączono';

  @override
  String get connectionFailedCheckCredentialsMessage =>
      'Połączenie nieudane: Sprawdź adres serwera, nazwę użytkownika i hasło';

  @override
  String get connectionFailedMessage => 'Połączenie nieudane';

  @override
  String get connectionStatusLabel => 'Status połączenia';

  @override
  String get connectionSuccessMessage => 'Połączenie pomyślne';

  @override
  String get contactAddSuccess => 'Kontakt dodany pomyślnie';

  @override
  String get contactDeleted => 'Kontakt usunięty';

  @override
  String get contactNameLabel => 'Nazwa';

  @override
  String get contactNotFound => 'Nie znaleziono kontaktu';

  @override
  String get contacts => 'Kontakty';

  @override
  String contactsDeleted(Object count) {
    return 'Usunięto $count kontaktów';
  }

  @override
  String get contactsManagement => 'Zarządzanie kontaktami';

  @override
  String get contactsPermission => 'Zgoda na dostęp do kontaktów';

  @override
  String get contactsPermissionDescription =>
      'Używane do identyfikacji połączeń z kontaktów.';

  @override
  String get contactsTab => 'Kontakty';

  @override
  String get contactSubscriptionDescription =>
      'Subskrybuj listy kontaktów przez URL, automatycznie aktualizuj informacje o kontaktach i etykiety. Obsługuje dane w formacie JSON.';

  @override
  String get contactUpdateSuccess => 'Kontakt zaktualizowany pomyślnie';

  @override
  String get contactUs => 'Skontaktuj się z nami';

  @override
  String get content => 'Treść';

  @override
  String get contentRegex => 'Wyrażenie regularne treści';

  @override
  String get countColor => 'Kolor licznika';

  @override
  String get countFontSize => 'Rozmiar czcionki licznika';

  @override
  String get countPosition => 'Pozycja licznika';

  @override
  String get country => 'Kraj';

  @override
  String get countryNameColor => 'Kolor nazwy kraju';

  @override
  String get countryNameFontSize => 'Rozmiar czcionki nazwy kraju';

  @override
  String get countryRegionNamePosition => 'Pozycja nazwy kraju/regionu';

  @override
  String get countThresholdDescription =>
      'Ustaw minimalny próg liczbowy wymagany do uruchomienia akcji filtrowania';

  @override
  String get countThresholdLabel => 'Próg liczbowy';

  @override
  String get createdRules => 'Utworzone reguły';

  @override
  String get csvFormat => 'Format CSV';

  @override
  String get currentDeviceLabel => 'Etykieta bieżącego urządzenia';

  @override
  String get currentDeviceTitle => 'Bieżące urządzenie';

  @override
  String get currentLanguage => 'Aktualny język';

  @override
  String get customerService => 'Obsługa klienta';

  @override
  String get dashboardTab => 'Pulpit';

  @override
  String get dataAnalysis => 'Analiza danych';

  @override
  String dataLoadFailure(Object error) {
    return 'Nie udało się załadować danych: $error';
  }

  @override
  String dataLoadingFailed(Object error) {
    return 'Nie udało się załadować danych: $error';
  }

  @override
  String get dataMigration => 'Migracja danych';

  @override
  String get dataMigrationDescription =>
      'Ta funkcja pozwala na przenoszenie wszystkich danych między urządzeniami. Obecnie można użyć funkcji kopii zapasowej i przywracania do ręcznej migracji danych.';

  @override
  String get dataSourceReminder => 'Przypomnienie o źródle danych';

  @override
  String days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String daysVip(Object days) {
    return '$days Dni VIP';
  }

  @override
  String get debtCollection => 'Windykacja należności';

  @override
  String get delete => 'Usuń';

  @override
  String get deleteButton => 'Usuń';

  @override
  String get deleteContact => 'Usuń kontakt';

  @override
  String deleteContactConfirm(Object name) {
    return 'Czy na pewno chcesz usunąć $name?';
  }

  @override
  String deleteFailed(Object error) {
    return 'Usuwanie nie powiodło się: $error';
  }

  @override
  String get deleteLabel => 'Usuń etykietę';

  @override
  String deleteLabelFailed(Object error) {
    return 'Nie udało się usunąć etykiety: $error';
  }

  @override
  String get deletePlugin => 'Usuń wtyczkę';

  @override
  String deletePluginFailed(Object error) {
    return 'Nie udało się usunąć wtyczki: $error';
  }

  @override
  String get deletePlugins => 'Usuń wtyczki';

  @override
  String deletePluginsFailed(Object error) {
    return 'Nie udało się usunąć wtyczek: $error';
  }

  @override
  String get deleteRule => 'Usuń regułę';

  @override
  String deleteRuleFailed(Object error) {
    return 'Usuwanie nie powiodło się: $error';
  }

  @override
  String get deleteSelected => 'Usuń zaznaczone';

  @override
  String get deleteSubscription => 'Usuń subskrypcję';

  @override
  String deleteSubscriptionConfirm(Object name) {
    return 'Czy na pewno chcesz usunąć subskrypcję \"$name\"?';
  }

  @override
  String deleteSubscriptionFailed(Object error) {
    return 'Nie udało się usunąć subskrypcji: $error';
  }

  @override
  String get deleteSuccess => 'Usunięcie pomyślne';

  @override
  String get delivery => 'Dostawa';

  @override
  String get deviceIDLabel => 'Identyfikator urządzenia';

  @override
  String get deviceManagementSubtitle =>
      'Zarządzaj synchronizacją wielu urządzeń';

  @override
  String get deviceManagementTitle => 'Zarządzanie urządzeniami';

  @override
  String get deviceModelLabel => 'Model urządzenia';

  @override
  String get deviceName => 'Nazwa urządzenia';

  @override
  String get deviceNameLabel => 'Nazwa urządzenia';

  @override
  String get deviceRenamedSuccessfullyMessage =>
      'Urządzenie pomyślnie zmieniono nazwę';

  @override
  String get devicesSynchronizedSuccessfullyMessage =>
      'Urządzenia pomyślnie zsynchronizowano';

  @override
  String get deviceUnregisteredSuccessfullyMessage =>
      'Urządzenie pomyślnie wyrejestrowano';

  @override
  String get dialogTitle => 'Wyjaśnienie wzorca Regex';

  @override
  String get differentFromLocalCounter =>
      'Ta funkcja różni się od lokalnego filtra liczników, ponieważ koncentruje się na powtarzających się wzorcach połączeń w krótkim czasie, a nie na długoterminowym zliczaniu oznaczeń.';

  @override
  String get disabled => 'Wyłączone';

  @override
  String get disabledStatus => 'Wyłączone';

  @override
  String get disableGlobalPlugins => 'Wyłącz globalne wtyczki';

  @override
  String get disconnectButton => 'Rozłącz';

  @override
  String get disconnectedMessage => 'Rozłączono';

  @override
  String get disconnectedStatus => 'Rozłączono';

  @override
  String get disconnectFailedMessage => 'Rozłączenie nie powiodło się';

  @override
  String get done => 'Gotowe';

  @override
  String get dualSimAdvice =>
      'Ta funkcja jest szczególnie przydatna w telefonach z dwoma kartami SIM, aby ustawić różne strategie filtrowania dla służbowej i prywatnej karty SIM.';

  @override
  String get earlier => 'Wcześniej';

  @override
  String get ecommerce => 'E-commerce';

  @override
  String get edit => 'Edytuj';

  @override
  String get editContact => 'Edytuj kontakt';

  @override
  String get editLabel => 'Edytuj etykietę';

  @override
  String get editPhoneRule => 'Edytuj regułę telefonu';

  @override
  String get editRule => 'Edytuj regułę';

  @override
  String get education => 'Edukacja';

  @override
  String get elementPositionsSetting => 'Pozycje elementów';

  @override
  String get email => 'Email';

  @override
  String get enableCallFilter => 'Włącz filtrowanie połączeń';

  @override
  String get enableCallFilterDescription =>
      'Po włączeniu przychodzące połączenia są sprawdzane pod kątem listy reguł poniżej. Reguły filtrowania połączeń nie są domyślnie synchronizowane między urządzeniami.';

  @override
  String get enabled => 'Włączone';

  @override
  String get enabledStatus => 'Włączone';

  @override
  String get enableEncryption => 'Włącz szyfrowanie';

  @override
  String get enableEncryptionDescription => 'Szyfruj pliki kopii zapasowych';

  @override
  String get enableGlobalPlugins => 'Włącz globalne wtyczki';

  @override
  String get enableLocalCountFilter => 'Włącz ochronę progu lokalnych oznaczeń';

  @override
  String get enableLocalCountFilterDescription =>
      'Blokuj połączenia przychodzące, gdy liczba lokalnych zgłoszeń przekroczy próg';

  @override
  String get enableLocalNotification => 'Użyj lokalnych powiadomień';

  @override
  String get enableLocalNotificationDescription =>
      'Po włączeniu powiadomienia o przefiltrowanych wiadomościach będą wyświetlane na urządzeniu';

  @override
  String get enableLocationSummary => 'Lokalizacja';

  @override
  String get enableMuteRules => 'Wycisz przechwycone połączenia';

  @override
  String get enableMuteRulesDesc =>
      'Wycisz dzwonek dla przechwyconych połączeń zamiast ich odrzucania';

  @override
  String get enableNoneActionRules =>
      'Tylko rejestruj i oznaczaj (Bez blokowania)';

  @override
  String get enableNoneActionRulesDesc =>
      'Rejestruj i oznaczaj dopasowane połączenia bez podejmowania jakichkolwiek akcji blokowania';

  @override
  String get enableRemoteNumberFilter =>
      'Włącz ochronę progu zapytań w chmurze';

  @override
  String get enableRemoteNumberFilterDescription =>
      'Blokuj połączenia przychodzące, gdy liczba zgłoszeń z chmury przekroczy próg';

  @override
  String get enableRule => 'Włącz regułę';

  @override
  String get enableSmsFilter => 'Włącz filtrowanie SMS';

  @override
  String get enableSmsFilterDescription =>
      'Po włączeniu wiadomości będą automatycznie filtrowane zgodnie z regułami';

  @override
  String get enableTimeInterception => 'Włącz przechwytywanie czasu';

  @override
  String get enableTimeInterceptionDescription =>
      'Blokuj powtarzające się połączenia z tego samego numeru w krótkim czasie';

  @override
  String get enableTimeInterceptor => 'Włącz przechwytywanie czasu';

  @override
  String get endCallImmediately => 'Zablokuj natychmiast';

  @override
  String get endColor => 'Kolor końcowy';

  @override
  String get endDate => 'Data końcowa';

  @override
  String get enhancedFilterInstructionsTitle =>
      'Tytuł instrukcji ulepszonego systemu filtrowania';

  @override
  String get enhancedFilterSettings =>
      'Ustawienia ulepszonego systemu filtrowania';

  @override
  String get enhancedFilterSettingsTitle =>
      'Ustawienia ulepszonego systemu filtrowania';

  @override
  String get enhancedFilterSystemDescription =>
      'Ulepszony system filtrowania obsługuje zarówno reguły globalne, jak i konfiguracje filtrowania dla każdej karty SIM.';

  @override
  String get enterBothPhoneNumberAndRegexPatternMessage =>
      'Wprowadź zarówno numer telefonu, jak i wzorzec regex.';

  @override
  String get enterContactName => 'Wprowadź nazwę kontaktu';

  @override
  String get enterDeviceName => 'Wprowadź nazwę urządzenia';

  @override
  String get enterEmailOptional => 'Wprowadź adres email (opcjonalnie)';

  @override
  String get enterEncryptionPasswordHint => 'Wprowadź hasło szyfrowania';

  @override
  String get enterIconCode => 'Wprowadź kod ikony';

  @override
  String get enterName => 'Wprowadź nazwę kontaktu';

  @override
  String get enterNewDeviceNameHint =>
      'Wprowadź nową nazwę dla tego urządzenia';

  @override
  String get enterPasswordAgain => 'Wprowadź hasło ponownie';

  @override
  String get enterPhoneNumber => 'Wprowadź numer telefonu';

  @override
  String get enterPhoneNumberHint => 'Wprowadź numer telefonu do testu';

  @override
  String get enterPhoneNumberMultiple =>
      'Wprowadź numer telefonu, wiele numerów oddzielonych przecinkami';

  @override
  String get enterPhoneNumberToStartSearch =>
      'Wprowadź numer telefonu, aby rozpocząć wyszukiwanie';

  @override
  String get enterPhoneNumberToVerify =>
      'Wprowadź numer telefonu do weryfikacji';

  @override
  String get enterPluginName => 'Wprowadź nazwę wtyczki';

  @override
  String get enterPluginUrl => 'Wprowadź adres URL wtyczki';

  @override
  String get enterRegexHint => 'Wprowadź wzorzec regex';

  @override
  String get enterRuleNameAndPatternMessage =>
      'Proszę podać nazwę reguły i wzorzec wyrażenia regularnego.';

  @override
  String get enterRuleNameHint => 'Wprowadź nazwę reguły';

  @override
  String get enterSearchContent => 'Proszę wprowadzić treść wyszukiwania';

  @override
  String get enterSubscriptionName => 'Wprowadź nazwę subskrypcji';

  @override
  String get enterSubscriptionUrl => 'Wprowadź adres URL subskrypcji';

  @override
  String get enterSyncFolderNameHint =>
      'Proszę wprowadzić nazwę folderu synchronizacji (domyślnie: NotificationManager)';

  @override
  String get entertainment => 'Rozrywka';

  @override
  String get enterValidNameAndUrl => 'Proszę podać poprawną nazwę i adres URL';

  @override
  String get enterValidUrl => 'Proszę podać poprawny adres URL';

  @override
  String get enterVersion => 'Wprowadź wersję';

  @override
  String get enterWebDAVPasswordHint => 'Proszę podać hasło WebDAV';

  @override
  String get enterWebDAVServerAddressHint =>
      'Proszę podać adres serwera WebDAV';

  @override
  String get enterWebDAVUsernameHint => 'Proszę podać nazwę użytkownika WebDAV';

  @override
  String errorOccurredMessage(Object error) {
    return 'Wystąpił błąd: $error';
  }

  @override
  String errorRenamingDeviceMessage(Object error) {
    return 'Błąd podczas zmiany nazwy urządzenia: $error';
  }

  @override
  String errorSynchronizingDevicesMessage(Object error) {
    return 'Błąd podczas synchronizacji urządzeń: $error';
  }

  @override
  String errorUnregisteringDeviceMessage(Object error) {
    return 'Błąd podczas wyrejestrowania urządzenia: $error';
  }

  @override
  String get exampleBlock400Prefix => 'np. Blokuj numery prefiksowe 400';

  @override
  String get exampleBlockMarketingSms => 'np. Blokuj SMS-y marketingowe';

  @override
  String get exampleContentRegexHint => 'Przykładowy wzorzec treści';

  @override
  String get exampleCouponPromotionDiscount => 'np. .*(kupon|promocja|rabat).*';

  @override
  String get exampleFamilyFriends => 'np. Rodzina, Przyjaciele itp.';

  @override
  String get examplePhoneNumber => 'np. 10086, 12345 itp.';

  @override
  String get exampleRegex400Prefix =>
      'Przykładowe wyrażenie regularne dla prefiksu 400';

  @override
  String get exampleSenderRegexHint => 'Przykład';

  @override
  String get exchange => 'Wymiana';

  @override
  String get exchangeNow => 'Wymień teraz';

  @override
  String get exchangeVip => 'Wymień VIP';

  @override
  String expiryTime(Object time) {
    return 'Czas wygaśnięcia: $time';
  }

  @override
  String get export => 'Eksportuj';

  @override
  String get exportAllApplicationSettings =>
      'Eksportuj wszystkie ustawienia aplikacji';

  @override
  String get exportAllRuleConfigurations =>
      'Eksportuj wszystkie konfiguracje reguł';

  @override
  String get exportConfig => 'Eksportuj konfigurację';

  @override
  String get exportContacts => 'Eksportuj kontakty';

  @override
  String get exportData => 'Eksportuj dane';

  @override
  String get exportFailed => 'Eksport nie powiódł się';

  @override
  String get exportFailure => 'Nie udało się wyeksportować konfiguracji';

  @override
  String get exportFeatureComingSoon => 'Funkcja eksportu wkrótce';

  @override
  String get exportLabels => 'Eksportuj etykiety';

  @override
  String exportLabelsFailed(Object error) {
    return 'Nie udało się wyeksportować etykiet: $error';
  }

  @override
  String get exportPluginList => 'Eksportuj listę wtyczek';

  @override
  String exportPluginListFailed(Object error) {
    return 'Nie udało się wyeksportować listy wtyczek: $error';
  }

  @override
  String get exportRules => 'Eksportuj reguły';

  @override
  String get exportSmsRules => 'Eksportuj reguły SMS';

  @override
  String get exportStatisticsData => 'Eksportuj dane statystyczne';

  @override
  String get exportSuccesslly => 'Konfiguracja wyeksportowana pomyślnie';

  @override
  String failedToAddRule(Object error) {
    return 'Nie udało się dodać reguły: $error';
  }

  @override
  String failedToAddSmsSubscription(Object error) {
    return 'Nie udało się dodać subskrypcji SMS: $error';
  }

  @override
  String failedToBackupSettings(Object error) {
    return 'Nie udało się wykonać kopii zapasowej ustawień: $error';
  }

  @override
  String get failedToDecryptBackupFile =>
      'Nie udało się odszyfrować pliku kopii zapasowej';

  @override
  String failedToDeleteSmsRule(Object error) {
    return 'Nie udało się usunąć reguły SMS: $error';
  }

  @override
  String failedToExportRules(Object error) {
    return 'Nie udało się wyeksportować reguł: $error';
  }

  @override
  String failedToGetCallerIdInfo(Object error) {
    return 'Nie udało się uzyskać informacji o identyfikatorze dzwoniącego: $error';
  }

  @override
  String failedToImportRules(Object error) {
    return 'Nie udało się zaimportować reguł: $error';
  }

  @override
  String get failedToRestoreSettings => 'Nie udało się przywrócić ustawień';

  @override
  String failedToRestoreSettingsWithError(Object error) {
    return 'Nie udało się przywrócić ustawień: $error';
  }

  @override
  String failedToToggleRuleStatus(Object error) {
    return 'Nie udało się przełączyć statusu reguły: $error';
  }

  @override
  String get favoriteContacts => 'Ulubione kontakty';

  @override
  String get featureAddRules =>
      '• Dodaj reguły specyficzne dla numeru telefonu';

  @override
  String get featureCenter => 'Centrum funkcji';

  @override
  String get featureEnableDisable => '• Włącz/wyłącz różne filtry na kartę SIM';

  @override
  String get featureListTitle => 'Funkcje:';

  @override
  String get featureManageRules => '• Zarządzaj listami reguł na kartę SIM';

  @override
  String get features => 'Funkcje';

  @override
  String get fetchingCallerIdInfo =>
      'Pobieranie informacji o identyfikatorze dzwoniącego...';

  @override
  String fileSavedTo(Object path) {
    return 'Plik zapisany w: $path';
  }

  @override
  String get filter => 'Filtr';

  @override
  String get filterByLabel => 'Filtruj według etykiety';

  @override
  String get filterControlPanelTitle => 'Panel sterowania filtrami';

  @override
  String get filterControlSubtitle =>
      'Zarządzaj stanem włączenia/wyłączenia wszystkich filtrów';

  @override
  String get filterControlTitle => 'Kontrola filtrów';

  @override
  String get filtered => 'Filtrowane';

  @override
  String get filterExplanation => 'Wyjaśnienie filtra';

  @override
  String get filterManagement => 'Zarządzanie filtrami';

  @override
  String get filterName => 'Nazwa filtra';

  @override
  String get filterPriorityNote =>
      'Uwaga: Istnieją zależności priorytetów między filtrami, szczegółowe informacje można znaleźć w dokumentacji pomocy';

  @override
  String get filterSettings => 'Ustawienia filtra';

  @override
  String get filterSettingsTitle => 'Ustawienia filtra';

  @override
  String get filterSMS => 'Filtruj SMS-y';

  @override
  String get filterToggleInstructions =>
      'Włącz lub wyłącz filtry dla tego gniazda SIM:';

  @override
  String filterToggleStatus(Object status, Object filterName) {
    return 'Filtr $status: $filterName';
  }

  @override
  String get filterType => 'Typ filtra';

  @override
  String get financial => 'Finansowy';

  @override
  String get flexibleCombinationFeature =>
      '• Elastyczne kombinacje: Włącz/wyłącz filtry dla gniazda SIM';

  @override
  String get fontSizesSetting => 'Rozmiary czcionek';

  @override
  String foundRules(Object count) {
    return 'Znaleziono $count reguł';
  }

  @override
  String get fraudAlert => 'ALARM OSZUSTWA - rozłącz się';

  @override
  String get fraudScamLikely => 'Prawdopodobnie oszustwo';

  @override
  String get free => 'Darmowy';

  @override
  String get functionSettingsTitle => 'Ustawienia funkcji';

  @override
  String generalUpdateFailure(Object error) {
    return 'Aktualizacja nieudana: $error';
  }

  @override
  String get getFree => 'Uzyskaj za darmo';

  @override
  String get github => 'GitHub';

  @override
  String get globalFilterDescription =>
      'Konfiguruj globalne filtry dla wszystkich kart SIM:';

  @override
  String get globalFilterFeature =>
      '• Filtry globalne: Podstawowe reguły dla wszystkich połączeń przychodzących';

  @override
  String get globalFilterSettings => 'Ustawienia filtrów globalnych';

  @override
  String get globalSettings => 'Ustawienia globalne';

  @override
  String get googleDriveAuthDescription =>
      'Autoryzuj przy użyciu skonfigurowanego przez system identyfikatora klienta i klucza Google Drive';

  @override
  String get googleDriveConfigTitle => 'Konfiguracja Google Drive';

  @override
  String get government => 'Rządowy';

  @override
  String get granted => 'Przyznane';

  @override
  String get grantNecessaryPermissions => 'Przyznaj niezbędne uprawnienia';

  @override
  String get grantPermissions => 'Przyznaj uprawnienia';

  @override
  String get headhunter => 'Headhunter';

  @override
  String get height => 'Wysokość';

  @override
  String get homeTab => 'Dom';

  @override
  String get howItWorksPoint1 =>
      '• System automatycznie zezwoli na połączenia z tego samego numeru w wyznaczonym przedziale czasowym';

  @override
  String get howItWorksPoint2 =>
      '• Krótsze przedziały czasowe oznaczają bardziej rygorystyczne przechwytywanie; dłuższe przedziały czasowe oznaczają luźniejsze przechwytywanie';

  @override
  String get howItWorksPoint3 =>
      '• System sprawdza dzienniki połączeń, aby określić, czy jest to powtórzone połączenie';

  @override
  String get howItWorksTitle => 'Jak to działa:';

  @override
  String get iconCodeOptional => 'Kod ikony (opcjonalnie)';

  @override
  String get iconSize => 'Rozmiar ikony';

  @override
  String get import => 'Importuj';

  @override
  String get important => 'Ważne';

  @override
  String get importConfig => 'Importuj konfigurację';

  @override
  String get importContacts => 'Importuj kontakty';

  @override
  String get importExportContacts => 'Importuj/Eksportuj kontakty';

  @override
  String get importExportContactsTooltip => 'Importuj/Eksportuj kontakty';

  @override
  String get importExportRules => 'Importuj/Eksportuj reguły';

  @override
  String importFailed(Object error) {
    return 'Import nieudany: $error';
  }

  @override
  String get importFailure => 'Nie udało się zaimportować konfiguracji';

  @override
  String get importFeatureComingSoon => 'Funkcja importu wkrótce';

  @override
  String get importLabels => 'Importuj etykiety';

  @override
  String importLabelsFailed(Object error) {
    return 'Nie udało się zaimportować etykiet: $error';
  }

  @override
  String get importPluginList => 'Importuj listę wtyczek';

  @override
  String importPluginListFailed(Object error) {
    return 'Nie udało się zaimportować listy wtyczek: $error';
  }

  @override
  String importPluginSuccess(Object count) {
    return 'Pomyślnie zaimportowano $count wtyczek';
  }

  @override
  String get importRuleConfigurationsFromFile =>
      'Importuj konfiguracje reguł z pliku';

  @override
  String get importRules => 'Importuj reguły';

  @override
  String get importSuccess => 'Import zakończony pomyślnie';

  @override
  String get incomingCallInterceptAction =>
      'Akcja przechwytywania połączeń przychodzących';

  @override
  String get incorrectPassword => 'Nieprawidłowe hasło';

  @override
  String get initializing => 'Inicjalizacja';

  @override
  String get installed => 'Zainstalowano';

  @override
  String get insufficientMarks => 'Niewystarczające punkty';

  @override
  String get insurance => 'Ubezpieczenie';

  @override
  String get interceptAction => 'Akcja przechwytywania';

  @override
  String get interceptionActionSettingsSubtitle =>
      'Ustaw, jak obsługiwane są zablokowane połączenia';

  @override
  String get interceptionActionSettingsTitle =>
      'Ustawienia akcji przechwytywania';

  @override
  String get interceptionTimeInterval => 'Przedział czasowy przechwytywania';

  @override
  String get internet => 'Internet';

  @override
  String intervalSetSuccess(Object service, Object days) {
    return 'Przedział czasowy aktualizacji $service ustawiony na $days dni';
  }

  @override
  String get invalidContentRegex => 'Nieprawidłowy regex treści';

  @override
  String get invalidLabel => 'Nieprawidłowa etykieta';

  @override
  String get invalidRegexPattern =>
      'Nieprawidłowy wzorzec wyrażenia regularnego';

  @override
  String get invalidSenderRegex => 'Nieprawidłowe wyrażenie regularne nadawcy';

  @override
  String get joinTheTelegramChannelAndGroupForMoreInfo =>
      'Dołącz do Kanału i Grupy Telegram po więcej informacji';

  @override
  String get jsonFormat => 'Format JSON';

  @override
  String get keepAllVersions => 'Zachowaj wszystkie wersje';

  @override
  String get keepAllVersionsDescription =>
      'Zachowaj wszystkie historyczne wersje każdej kopii zapasowej';

  @override
  String get label => 'Etykieta';

  @override
  String labelAddedSuccessfully(Object name) {
    return 'Pomyślnie dodano etykietę \"$name\"';
  }

  @override
  String get labelCategories => 'Kategorie etykiet';

  @override
  String get labelDeleted => 'Etykieta usunięta';

  @override
  String get labelDescription =>
      'Etykiety pomagają lepiej zarządzać kontaktami, dodawaj niestandardowe etykiety do numerów telefonów w celu łatwej identyfikacji połączeń i wiadomości.';

  @override
  String get labelFilterTooltip => 'Filtr etykiet';

  @override
  String get labelIconColor => 'Kolor ikony etykiety';

  @override
  String get labelManagement => 'Zarządzanie etykietami';

  @override
  String get labelNotFound => 'Nie znaleziono etykiety';

  @override
  String get labels => 'Etykiety';

  @override
  String get labelsColor => 'Kolor etykiet';

  @override
  String labelsDeleted(Object count) {
    return 'Usunięto $count etykiet';
  }

  @override
  String get labelsExportedSuccessfully => 'Etykiety pomyślnie wyeksportowano';

  @override
  String get labelsFontSize => 'Rozmiar czcionki etykiet';

  @override
  String labelsImportedSuccessfully(Object count) {
    return 'Pomyślnie zaimportowano $count etykiet';
  }

  @override
  String get labelsPosition => 'Pozycja etykiet';

  @override
  String labelTag(Object labelId) {
    return 'Etykieta: $labelId';
  }

  @override
  String labelUpdateFailed(Object error) {
    return 'Nie udało się zaktualizować etykiety: $error';
  }

  @override
  String get labelUpdateSuccess =>
      'Pomyślnie zaktualizowano etykietę \"\$labelText\"';

  @override
  String get languageSettings => 'Ustawienia języka';

  @override
  String get languageSettingsSubtitle => 'Zmień język wyświetlania aplikacji';

  @override
  String get languageSettingsTitle => 'Ustawienia języka';

  @override
  String get lastSyncLabel => 'Ostatnia synchronizacja';

  @override
  String lastUpdated(Object date) {
    return 'Ostatnia aktualizacja: $date';
  }

  @override
  String get lifetimeMembership => 'Członkostwo dożywotnie';

  @override
  String get lifetimeMembershipDescription =>
      'Jednorazowy zakup, na stałe odblokuj wszystkie funkcje premium i przyszłe aktualizacje';

  @override
  String loadContactsFailed(Object error) {
    return 'Nie udało się załadować kontaktów: $error';
  }

  @override
  String get loadDataFailed => 'Nie udało się załadować danych';

  @override
  String get loading => 'Ładowanie...';

  @override
  String get loadingTags => 'Ładowanie tagów...';

  @override
  String loadLabelFailed(Object error) {
    return 'Nie udało się załadować etykiet: $error';
  }

  @override
  String loadLabelsFailed(Object error) {
    return 'Nie udało się załadować etykiet: $error';
  }

  @override
  String loadMarkCountFailed(Object error) {
    return 'Nie udało się załadować oznaczonych numerów telefonów: $error';
  }

  @override
  String loadMarkedPhonesFailed(Object error) {
    return 'Nie udało się załadować oznaczonych numerów telefonów: $error';
  }

  @override
  String loadPluginsFailed(Object error) {
    return 'Nie udało się załadować wtyczek: $error';
  }

  @override
  String loadSettingsFailed(Object error) {
    return 'Nie udało się załadować ustawień: $error';
  }

  @override
  String loadSmsRulesFailed(Object error) {
    return 'Nie udało się załadować reguł SMS: $error';
  }

  @override
  String get loadStatusFailedMessage => 'Nie udało się załadować statusu';

  @override
  String loadSubscriptionsFailed(Object error) {
    return 'Nie udało się załadować subskrypcji: $error';
  }

  @override
  String get loan => 'Pożyczka';

  @override
  String get localCounterFilter => 'Filtr licznik lokalny';

  @override
  String get localCounterFilterSubtitle =>
      'Automatycznie filtruj połączenia spamowe na podstawie częstotliwości połączeń';

  @override
  String get localCountFilter => 'Ochrona progu lokalnych oznaczeń';

  @override
  String get localCountFilterDescription =>
      'Automatycznie blokuj połączenia przekraczające próg lokalnych zgłoszeń';

  @override
  String get localCountFilterExplanationContent =>
      'Filtr liczby lokalnej analizuje rekordy historii połączeń, aby automatycznie identyfikować i blokować częste połączenia spamowe.';

  @override
  String get localCountFilterExplanationTitle =>
      'Wyjaśnienie filtra liczby lokalnej';

  @override
  String get localCountFilterHowItWorksPoint1 =>
      '• Określ, czy blokować na podstawie wartości liczby danego numeru';

  @override
  String get localCountFilterHowItWorksPoint2 =>
      '• Gdy liczba danego numeru przekroczy ustalony próg, możesz wybrać opcję automatycznego blokowania';

  @override
  String get localCountFilterHowItWorksPoint3 =>
      '• Możesz selektywnie zezwalać na numery, które nie przekraczają progu';

  @override
  String get localCountFilterHowItWorksPoint4 =>
      '• Możesz wybrać, czy rejestrować wszystkie logi zapytań';

  @override
  String get localCountFiltering => 'Filtrowanie liczby lokalnej';

  @override
  String get localCountFilteringExplanation =>
      '• Filtrowanie liczby lokalnej: Reguły filtrowania oparte na lokalnej liczbie oznaczeń';

  @override
  String get localCountFilterSettings => 'Ustawienia filtra liczby lokalnej';

  @override
  String get localCountFilterUseCases =>
      'Ten filtr jest szczególnie odpowiedni do identyfikowania automatycznych połączeń spamowych i połączeń marketingowych.';

  @override
  String get localFilterSettings => 'Ustawienia filtra lokalnego';

  @override
  String get localNotificationDisabled => 'Powiadomienia lokalne wyłączone';

  @override
  String get localNotificationEnabled => 'Powiadomienia lokalne włączone';

  @override
  String get localServices => 'Usługi lokalne';

  @override
  String get locationColor => 'Kolor lokalizacji';

  @override
  String get locationFontSize => 'Rozmiar czcionki lokalizacji';

  @override
  String get locationIconColor => 'Kolor ikony lokalizacji';

  @override
  String get locationPosition => 'Pozycja lokalizacji';

  @override
  String get logAllLocalQueries => 'Loguj wszystkie zapytania lokalne';

  @override
  String get logAllLocalQueriesDescription =>
      'Rejestruj logi dla wszystkich zapytań do lokalnych numerów';

  @override
  String get logAllRemoteQueries => 'Loguj wszystkie zapytania zdalne';

  @override
  String get logAllRemoteQueriesDescription =>
      'Rejestruj wszystkie operacje zapytań do zdalnych numerów';

  @override
  String get manage => 'Zarządzaj kontaktami';

  @override
  String get manageFavoriteContacts => 'Zarządzaj ulubionymi kontaktami';

  @override
  String get manageFilterRules => 'Zarządzaj regułami filtrowania';

  @override
  String get manageFilterRulesDescription =>
      'Dodawaj, edytuj lub usuwaj reguły filtrowania SMS';

  @override
  String get markCounts => 'Liczba oznaczeń';

  @override
  String get markCount => 'Oznacz liczbę';

  @override
  String markedByCount(Object count) {
    return 'Oznaczono przez $count';
  }

  @override
  String get markedPhonesList => 'Lista oznaczonych numerów telefonów';

  @override
  String get markExchange => 'Wymiana oznaczeń';

  @override
  String get markPhone => 'Oznacz numer telefonu';

  @override
  String markPhoneFailed(Object error) {
    return 'Nie udało się oznaczyć numeru telefonu: $error';
  }

  @override
  String get markPhoneManagementTitle => 'Zarządzanie oznaczeniami telefonów';

  @override
  String get markPhoneSuccess => 'Numer telefonu pomyślnie oznaczony';

  @override
  String get matchFailedMessage => 'Dopasowanie nieudane.';

  @override
  String get matchNumbersWithSpecialCharacters =>
      'dopasowuje określony format numeru';

  @override
  String get matchNumbersWithSpecialCharactersTitle =>
      'Dopasuj numery ze znakami specjalnymi:';

  @override
  String get matchSpecificDigitPatterns => 'dopasowuje format XXX-XXXX-XXXX';

  @override
  String get matchSpecificDigitPatternsTitle =>
      'Dopasuj określone wzorce cyfr:';

  @override
  String get matchSuccessfulMessage => 'Dopasowanie udane!';

  @override
  String get medical => 'Medyczne';

  @override
  String get membershipPrivileges => 'Przywileje członkostwa';

  @override
  String get migrationTool => 'Narzędzie do migracji';

  @override
  String get minutes => 'minuty';

  @override
  String get month => 'Miesiąc';

  @override
  String get monthly => 'Miesięcznie';

  @override
  String get monthlyCallCount => 'Miesięczne połączenia';

  @override
  String get monthlyMembership => 'Miesięczne członkostwo';

  @override
  String get monthlyMembershipDescription =>
      'Odblokuj wszystkie funkcje premium, automatyczne odnawianie co miesiąc';

  @override
  String get monthlyTotal => 'Suma miesięczna';

  @override
  String get moreOptions => 'Więcej opcji';

  @override
  String get mute => 'Wycisz';

  @override
  String get name => 'Nazwa';

  @override
  String get nameAndPhoneNumberCannotBeEmpty =>
      'Nazwa i numer telefonu nie mogą być puste';

  @override
  String get nameColor => 'Kolor nazwy';

  @override
  String get nameFontSize => 'Rozmiar czcionki nazwy';

  @override
  String get namePosition => 'Pozycja nazwy';

  @override
  String get nameUnknown => 'Nazwa: Nieznana';

  @override
  String get nextStep => 'Dalej';

  @override
  String get noAction => 'Brak akcji';

  @override
  String get noActionRules => 'Zasady braku akcji';

  @override
  String get noActiveCloudSyncServiceMessage =>
      'Brak aktywnej usługi synchronizacji w chmurze';

  @override
  String get noCallRecords => 'Brak rekordów połączeń';

  @override
  String get noContactsYet => 'Jeszcze nie ma kontaktów';

  @override
  String get noData => 'Brak danych';

  @override
  String get noDevicesRegisteredMessage =>
      'Nie zarejestrowano żadnych urządzeń';

  @override
  String get noLabels => 'Brak etykiet';

  @override
  String get noMarkedPhones => 'Brak oznaczonych numerów telefonów';

  @override
  String get noMatchingContactsFound => 'Nie znaleziono pasujących kontaktów';

  @override
  String get noMatchingNumbersFound => 'Nie znaleziono pasujących numerów';

  @override
  String noMatchingRules(Object ruleType) {
    return 'Brak pasujących $ruleType';
  }

  @override
  String get none => 'Brak';

  @override
  String get noneServiceType => 'Brak';

  @override
  String get noPlugins => 'Brak wtyczek';

  @override
  String noRules(Object ruleType) {
    return 'Brak $ruleType';
  }

  @override
  String get noRulesPrompt => 'Nie znaleziono zasad, dodaj zasady';

  @override
  String get noRulesToExport => 'Brak zasad do wyeksportowania';

  @override
  String get noSmsFilterRulesYet => 'Brak zasad filtrowania SMS';

  @override
  String get noSmsRulesYet => 'Brak zasad SMS';

  @override
  String get noSubscriptions => 'Brak subskrypcji';

  @override
  String get notGranted => 'Nieudzielone';

  @override
  String get notificationModeDescription =>
      'Wyświetl informacje o dzwoniącym na pasku powiadomień';

  @override
  String get notificationPermission => 'Zezwolenie na powiadomienia';

  @override
  String get notificationPermissionDescription =>
      'Używane do wyświetlania powiadomień o połączeniach przychodzących i wiadomościach.';

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get notificationSettings => 'Ustawienia powiadomień';

  @override
  String get notVerifiedText => 'Niezweryfikowane';

  @override
  String get noValidSmsRulesFoundInFile =>
      'Nie znaleziono prawidłowych reguł SMS w pliku';

  @override
  String get number => 'Numer';

  @override
  String get numberColor => 'Kolor numeru';

  @override
  String get numberFontSize => 'Rozmiar czcionki numeru';

  @override
  String get numberPosition => 'Pozycja numeru';

  @override
  String get numberSearch => 'Wyszukiwanie numeru';

  @override
  String get numberTypeColor => 'Kolor typu numeru';

  @override
  String get numberTypeFontSize => 'Rozmiar czcionki typu numeru';

  @override
  String get numberTypePosition => 'Pozycja typu numeru';

  @override
  String get okButton => 'OK';

  @override
  String get onboardingCompleteDescription =>
      'Twój menedżer bezpieczeństwa połączeń jest gotowy, zacznij cieszyć się bezpiecznymi połączeniami!';

  @override
  String get onboardingLanguageDescription =>
      'Wybierz preferowany język, aby uzyskać najlepsze wrażenia.';

  @override
  String get onboardingPermissionsDescription =>
      'Aby zapewnić pełną obsługę, potrzebujemy następujących uprawnień:';

  @override
  String get onboardingPowerfulSpamBlockingDescription =>
      'Jedno kliknięcie, aby zablokować połączenia spamowe i wiadomości, dostosuj zasady blokowania i zapewnij sobie spokój.';

  @override
  String get onboardingIncomingLabelActionsTitle =>
      'Incoming Call Category Rules';

  @override
  String get onboardingIncomingLabelActionsDesc =>
      'Configure specific actions for incoming calls by category: Allow, Block/Reject Immediately, or Silence Ringtone without answering.';

  @override
  String get onboardingIncomingLabelTapInstruction =>
      'Tap a category below to configure its incoming action (Allow / Block / Silence):';

  @override
  String get onboardingOutboundProtectionTitle =>
      'Outbound Protection & Call Redirection';

  @override
  String get onboardingOutboundProtectionDesc =>
      'Automatically detect high-risk or premium-rate outgoing calls. Configure categories that trigger Call Redirection warnings before dialing out.';

  @override
  String get onboardingOutboundLabelTapInstruction =>
      'Select categories that trigger outbound Call Redirection warnings:';

  @override
  String get onboardingSmartCallerIdDescription =>
      'Automatycznie identyfikuj nieznane połączenia, oznaczaj podejrzane numery i chroń swoje połączenia.';

  @override
  String get onboardingWelcomeDescription =>
      'Twój ekspert od zarządzania połączeniami, zapewniający kompleksowe usługi identyfikacji i blokowania połączeń.';

  @override
  String get userGuideTitle => 'User Guide & Manual';

  @override
  String get userGuideSubtitle =>
      'Review all feature cards and interactive configurations anytime';

  @override
  String get localFirstPrivacyTitle => 'Local-First & Zero Automatic Upload';

  @override
  String get localFirstPrivacyDescription =>
      'Call logs and contacts are processed 100% locally on your phone. Number tags are shared only when you voluntarily mark spam and choose to submit.';

  @override
  String get dynamicFilterRulesTitle => 'Dynamic Filter Rules & Plug-in Engine';

  @override
  String get dynamicFilterRulesDescription =>
      'Supports dynamic registration of local count threshold, remote risk rules, time window, and SIM slot rules via FilterUiRegistry.';

  @override
  String get deviceClusterControlPanelTitle =>
      'Device Cluster & Initialization Control Panel';

  @override
  String get masterPermissionHelp =>
      'Role: Primary device is authorized to initialize global databases and coordinate sync.';

  @override
  String get slavePermissionHelp =>
      'Role: Secondary device holds all cloud encryption keys and receives sync without re-initialization.';

  @override
  String get connectedClusterNodesList => 'Connected Cluster Device Nodes:';

  @override
  String get noOtherNodesFound => 'No other device nodes discovered';

  @override
  String get localDeviceSuffix => '(This Device)';

  @override
  String get masterSlaveOnboardingTitle =>
      'Device Cluster & Primary/Secondary Roles';

  @override
  String get masterSlaveOnboardingDescription =>
      'Understand Primary vs. Secondary device roles to easily sync database structures and cloud keys across multiple devices.';

  @override
  String get masterRoleTitle => 'Primary Device';

  @override
  String get masterRoleDescription =>
      'Can initialize global databases and manage cloud synchronization keys.';

  @override
  String get slaveRoleTitle => 'Secondary Device';

  @override
  String get slaveRoleDescription =>
      'Inherits cloud keys from Primary device without repeating initial setup.';

  @override
  String get oneDriveAuthDescription =>
      'Autoryzuj przy użyciu skonfigurowanego w systemie identyfikatora klienta OneDrive i klucza';

  @override
  String get oneDriveConfigTitle => 'Konfiguracja OneDrive';

  @override
  String get onlineCallerIdSubscription =>
      'Subskrypcja Identyfikacji Dzwoniącego Online';

  @override
  String get openAppSettings => 'Otwórz ustawienia aplikacji';

  @override
  String openAppSettingsFailed(Object error) {
    return 'Nie udało się otworzyć ustawień aplikacji: $error';
  }

  @override
  String operationFailed(Object error) {
    return 'Operacja nie powiodła się: $error';
  }

  @override
  String get operationFailure => 'Operacja nie powiodła się';

  @override
  String get operationSuccess => 'Operacja zakończona sukcesem';

  @override
  String get other => 'Inne';

  @override
  String get ourOtherApps => 'Nasze inne aplikacje';

  @override
  String get overlayMode => 'Okno pływające';

  @override
  String get overlayModeDescription =>
      'Wyświetlaj informacje o dzwoniącym w pływającym oknie';

  @override
  String get overlayPermission => 'Zezwolenie na nakładanie';

  @override
  String get overlayPermissionDescription =>
      'Używane do wyświetlania nakładki połączeń przychodzących.';

  @override
  String get overview => 'Przegląd';

  @override
  String get password => 'Hasło';

  @override
  String get passwordCannotBeEmpty => 'Hasło nie może być puste';

  @override
  String get passwordLabel => 'Hasło';

  @override
  String get passwordsDoNotMatch => 'Hasła nie pasują do siebie';

  @override
  String get pattern => 'Wzór';

  @override
  String get pendingSync => 'Oczekujące synchronizacja';

  @override
  String get periodMonth => 'Miesiąc';

  @override
  String get periodWeek => 'Tydzień';

  @override
  String get periodYear => 'Rok';

  @override
  String get permissionDenied => 'Żądanie zezwolenia odrzucone';

  @override
  String get permissionGranted => 'Zezwolenie udzielone';

  @override
  String get permissionManagement => 'Zarządzanie uprawnieniami';

  @override
  String get phoneCallsTab => 'Telefon';

  @override
  String get phoneNumber => 'Numer telefonu';

  @override
  String get phoneNumberCannotBeEmpty => 'Numer telefonu nie może być pusty';

  @override
  String get phoneNumberLabel => 'Numer telefonu';

  @override
  String get phoneNumberTypeFixedLine => 'Linia stacjonarna';

  @override
  String get phoneNumberTypeFixedLineOrMobile =>
      'Linia stacjonarna lub mobilna';

  @override
  String get phoneNumberTypeMobile => 'Mobilny';

  @override
  String get phoneNumberTypePager => 'Pager';

  @override
  String get phoneNumberTypePersonalNumber => 'Numer osobisty';

  @override
  String get phoneNumberTypePremiumRate => 'Stawka premium';

  @override
  String get phoneNumberTypeSharedCost => 'Wspólny koszt';

  @override
  String get phoneNumberTypeTollFree => 'Bezpłatny';

  @override
  String get phoneNumberTypeUan => 'UAN';

  @override
  String get phoneNumberTypeUnknown => 'Nieznany';

  @override
  String get phoneNumberTypeVoicemail => 'Poczta głosowa';

  @override
  String get phoneNumberTypeVoip => 'VoIP';

  @override
  String get phonePermission => 'Zezwolenie na telefon';

  @override
  String get phonePermissionDescription =>
      'Używane do identyfikacji i blokowania połączeń przychodzących.';

  @override
  String get phoneRule => 'Reguła telefonu';

  @override
  String get phoneRuleManagement => 'Zarządzanie regułami telefonu';

  @override
  String get phoneRuleSubscription => 'Subskrypcja reguł telefonu';

  @override
  String get phoneSubscription => 'Subskrypcja telefonu';

  @override
  String get phoneSubscriptionRulesDescription =>
      'Subskrybuj listy reguł telefonu przez URL, aby automatycznie aktualizować listy dozwolonych i zablokowanych. Obsługuje pliki reguł w formacie JSON.';

  @override
  String get pleaseSelectLabelAndEnterValidPhone =>
      'Proszę wybrać etykietę i wprowadzić prawidłowy numer telefonu';

  @override
  String pluginAddedSuccess(Object name) {
    return 'Wtyczka „$name” została pomyślnie dodana';
  }

  @override
  String get pluginDeleted => 'Wtyczka usunięta';

  @override
  String get pluginLatestVersion => 'Wtyczka jest już najnowszą wersją';

  @override
  String get pluginListExportSuccess =>
      'Lista wtyczek została pomyślnie wyeksportowana';

  @override
  String get pluginManagement => 'Zarządzanie wtyczkami';

  @override
  String get pluginManagementSubtitle =>
      'Zarządzaj i konfiguruj wtyczki stron trzecich';

  @override
  String get pluginName => 'Nazwa wtyczki';

  @override
  String pluginsDeleted(Object count) {
    return 'Pomyślnie usunięto $count wtyczek.';
  }

  @override
  String get pluginService => 'Usługa wtyczki';

  @override
  String get pluginTestPageTitle => 'Test wtyczki';

  @override
  String get pluginUpdateSuccess => 'Wtyczka została pomyślnie zaktualizowana';

  @override
  String get pluginUrl => 'URL wtyczki';

  @override
  String get pluginVersion => 'Wersja wtyczki';

  @override
  String get political => 'Polityczny';

  @override
  String get powerfulSpamBlocking => 'Potężne blokowanie spamu';

  @override
  String get previousStep => 'Poprzedni';

  @override
  String get prioritizeRemoteAction =>
      'Priorytetyzuj ustawienia akcji zdalnych';

  @override
  String get prioritizeRemoteActionDescription =>
      'Priorytetyzuj ustawienia akcji z bazy danych zdalnych';

  @override
  String get processing => 'Przetwarzanie...';

  @override
  String get processingOperation => 'Przetwarzanie...';

  @override
  String get purchase => 'Kup';

  @override
  String get quarterlyMembership => 'Członkowstwo kwartalne';

  @override
  String get quarterlyMembershipDescription =>
      'Odblokuj wszystkie funkcje premium, automatyczne odnawianie co kwartał';

  @override
  String get ready => 'Gotowe!';

  @override
  String get recruiter => 'Rekruter';

  @override
  String get refresh => 'Odśwież';

  @override
  String get refreshPermissionStatus => 'Odśwież stan uprawnień';

  @override
  String get refreshTooltip => 'Odśwież';

  @override
  String regexErrorMessage(Object error) {
    return 'Błąd regex: $error';
  }

  @override
  String get regexPattern => 'Wzorzec wyrażenia regularnego';

  @override
  String get regexPatternExplanation =>
      'Wyjaśnienie wzorca wyrażenia regularnego';

  @override
  String get regexPatternExplanationButton =>
      'Wyjaśnienie wzorca wyrażenia regularnego';

  @override
  String get regexPatternLabel => 'Wzorzec wyrażenia regularnego';

  @override
  String get regexPatternsForPhoneNumberMatching =>
      'Wyrażenia regularne do dopasowywania numerów telefonów';

  @override
  String get regexRule => 'Reguła wyrażenia regularnego';

  @override
  String regexRuleAddFailed(Object error) {
    return 'Nie udało się dodać reguły wyrażenia regularnego: $error';
  }

  @override
  String get regexRuleAddSuccess =>
      'Reguła wyrażenia regularnego została dodana pomyślnie';

  @override
  String get regexRuleManagement => 'Zarządzanie regułami wyrażeń regularnych';

  @override
  String get regexRuleNamePatternRequired =>
      'Nazwa reguły i wzorzec wyrażenia regularnego nie mogą być puste';

  @override
  String get regexRules => 'Reguły wyrażeń regularnych';

  @override
  String get regexTesterTitle => 'Tester wyrażeń regularnych';

  @override
  String get region => 'Region';

  @override
  String get registeredDevicesTitle => 'Zarejestrowane urządzenia';

  @override
  String get rejectAllCalls => 'Odrzuć wszystkie połączenia';

  @override
  String get rejectAllCallsDescription =>
      'Po włączeniu wszystkie połączenia zostaną odrzucone z najwyższym priorytetem';

  @override
  String get rejectAllNumbers => 'Odrzucaj wszystkie połączenia przychodzące';

  @override
  String get rejectAllNumbersDesc =>
      'Odrzucaj wszystkie połączenia przychodzące z najwyższym priorytetem';

  @override
  String get rejectExceededNumbers => 'Odrzuć przekroczone numery';

  @override
  String get rejectExceededNumbersDescription =>
      'Automatycznie odrzucaj numery przekraczające próg liczby';

  @override
  String get remoteFilterSettings => 'Ustawienia filtra zdalnego';

  @override
  String get remoteFilterSettingsPageTitle =>
      'Ustawienia zdalnego filtra numerów';

  @override
  String get remoteNumberFilter => 'Ochrona progu zapytań w chmurze';

  @override
  String get remoteNumberFilterDescription =>
      'Automatycznie blokuj połączenia przekraczające próg zgłoszeń z chmury';

  @override
  String get remoteNumberFiltering => 'Zdalne filtrowanie numerów';

  @override
  String get remoteNumberFilteringExplanation =>
      '• Zdalne filtrowanie numerów: Reguły filtrowania oparte na informacjach ze zdalnej bazy danych';

  @override
  String get remoteNumberFilterSubtitle =>
      'Identyfikuj spamowe połączenia za pomocą chmurowej bazy danych i zgłoszeń społeczności';

  @override
  String get removeAdsDescription =>
      'Trwale usuń wszystkie reklamy w aplikacji, aby uzyskać płynniejsze działanie';

  @override
  String get removeAdsTitle => 'Usuń reklamy';

  @override
  String get removedFromFavorites => 'Usunięto z ulubionych';

  @override
  String get removeFromFavorites => 'Usuń z ulubionych';

  @override
  String get renameDeviceTitle => 'Zmień nazwę urządzenia';

  @override
  String get requestAllPermissions => 'Poproś o wszystkie uprawnienia';

  @override
  String get requestPermission => 'Poproś o uprawnienie';

  @override
  String requestPermissionFailed(Object error) {
    return 'Nie udało się poprosić o uprawnienie: $error';
  }

  @override
  String requiredMarks(Object count) {
    return '$count Znaki';
  }

  @override
  String get reset => 'Resetuj';

  @override
  String get restore => 'Przywróć';

  @override
  String get restoreApplicationSettingsFromBackup =>
      'Przywróć ustawienia aplikacji z kopii zapasowej';

  @override
  String get restoreFromCloud => 'Przywróć z chmury';

  @override
  String restoreFromCloudFailed(Object error) {
    return 'Nie udało się przywrócić z chmury: $error';
  }

  @override
  String get restoreFromCloudSuccess => 'Pomyślnie przywrócono z chmury';

  @override
  String get restorePurchases => 'Przywróć zakupy';

  @override
  String get restoreSettings => 'Przywróć ustawienia';

  @override
  String get restoreSettingsConfirmation =>
      'Spowoduje to zastąpienie wszystkich bieżących ustawień. Czy na pewno chcesz kontynuować?';

  @override
  String get retry => 'Ponów próbę';

  @override
  String get ridesharing => 'Współdzielenie przejazdów';

  @override
  String get risk => 'Ryzyko';

  @override
  String get robocall => 'Robocall';

  @override
  String get ruleAction => 'Akcja reguły';

  @override
  String get ruleAddedSuccess => 'Reguła została dodana pomyślnie';

  @override
  String get ruleAddSuccess => 'Reguła została dodana pomyślnie';

  @override
  String ruleDeleteConfirmContent(Object ruleType) {
    return 'Czy na pewno chcesz usunąć ten $ruleType?';
  }

  @override
  String get ruleDeleteConfirmTitle => 'Usuń regułę';

  @override
  String get ruleDeletedSuccessfully => 'Reguła została pomyślnie usunięta';

  @override
  String ruleDeleteFailed(Object error) {
    return 'Nie udało się usunąć reguły: $error';
  }

  @override
  String get ruleDeleteSuccess => 'Reguła została pomyślnie usunięta';

  @override
  String get ruleDisabledSuccessfully => 'Reguła została pomyślnie wyłączona';

  @override
  String get ruleEnabledSuccessfully => 'Reguła została pomyślnie włączona';

  @override
  String ruleLoadFailed(Object error) {
    return 'Nie udało się wczytać reguł: $error';
  }

  @override
  String get ruleManagement => 'Zarządzanie regułami';

  @override
  String get ruleName => 'Nazwa reguły';

  @override
  String get ruleNameAndContentRegexCannotBeEmpty =>
      'Nazwa reguły i wyrażenie regularne treści nie mogą być puste';

  @override
  String get ruleNameAndPhoneNumberCannotBeEmpty =>
      'Nazwa reguły i numer telefonu nie mogą być puste';

  @override
  String get ruleNameHint => 'np. Rodzina, Przyjaciele itp.';

  @override
  String get ruleNameLabel => 'Nazwa reguły';

  @override
  String get ruleNameRequired =>
      'Nazwa reguły i numer telefonu nie mogą być puste';

  @override
  String get ruleNotExist => 'Reguła nie istnieje lub została usunięta';

  @override
  String ruleNotFound(Object error) {
    return 'Nie znaleziono reguły: $error';
  }

  @override
  String get ruleSavedSuccessMessage => 'Reguła pomyślnie zapisana!';

  @override
  String get rulesExportedSuccessfully => 'Reguły pomyślnie wyeksportowane';

  @override
  String rulesExportedTo(Object path) {
    return 'Reguły wyeksportowane do: $path';
  }

  @override
  String get rulesImported => 'Reguły pomyślnie zaimportowane';

  @override
  String rulesImportedSuccessfully(Object count) {
    return 'Pomyślnie zaimportowano $count reguł';
  }

  @override
  String ruleStatusChanged(Object status) {
    return 'Reguła $status pomyślnie';
  }

  @override
  String ruleToggleFailed(Object error) {
    return 'Operacja nie powiodła się: $error';
  }

  @override
  String ruleToggleSuccess(Object status) {
    return 'Reguła $status pomyślnie';
  }

  @override
  String ruleUpdateFailed(Object error) {
    return 'Nie udało się zaktualizować reguły: $error';
  }

  @override
  String get ruleUpdateSuccess => 'Reguła pomyślnie zaktualizowana';

  @override
  String get ruleVerification => 'Weryfikacja reguły';

  @override
  String get save => 'Zapisz';

  @override
  String get saveButton => 'Zapisz';

  @override
  String get saveButtonText => 'Zapisz';

  @override
  String saveFailed(Object error) {
    return 'Nie udało się zapisać: $error';
  }

  @override
  String get saveSettings => 'Zapisz ustawienia';

  @override
  String get scamsLikely => 'Prawdopodobne oszustwa';

  @override
  String get search => 'Szukaj';

  @override
  String get searchContacts => 'Szukaj kontaktów';

  @override
  String searchError(Object error) {
    return 'Błąd wyszukiwania: $error';
  }

  @override
  String get searchHint => 'Szukaj...';

  @override
  String get securityMessage =>
      'Nie ufaj żadnym rozmowom telefonicznym. Zawsze samodzielnie weryfikuj numery obsługi klienta. Nigdy nie udostępniaj haseł, kodów weryfikacyjnych, numerów kart ani danych osobowych.';

  @override
  String get selectActionWhenBlockingCalls =>
      'Wybierz akcję podczas blokowania połączeń';

  @override
  String get selectActionWhenRuleMatches => 'Wybierz akcję, gdy reguła pasuje';

  @override
  String get selectAll => 'Zaznacz wszystko';

  @override
  String get selectCountry => 'Wybierz kraj';

  @override
  String selectedItems(Object count) {
    return 'Wybrano $count elementów';
  }

  @override
  String get selectedLabel => 'Wybrano:';

  @override
  String get selectExportFormat => 'Wybierz format eksportu';

  @override
  String get selectLabel => 'Wybierz etykietę';

  @override
  String get selectLabelAndEnterPhoneNumber =>
      'Proszę wybrać etykietę i wprowadzić prawidłowy numer telefonu';

  @override
  String get selectLanguage => 'Wybierz język';

  @override
  String get selectMultiple => 'Wybierz wiele';

  @override
  String get selectSimCard => 'Wybierz kartę SIM';

  @override
  String get selectTags => 'Wybierz tagi';

  @override
  String get selectTrustedDataSource => 'Proszę wybrać zaufane źródła danych';

  @override
  String get selectYourLanguage => 'Wybierz swój język';

  @override
  String get sender => 'Nadawca';

  @override
  String get senderRegexOptional => 'Wyrażenie regularne nadawcy (opcjonalnie)';

  @override
  String get serverAddressLabel => 'Adres serwera';

  @override
  String get serviceTypeContact => 'Subskrypcja kontaktu';

  @override
  String get serviceTypeLabel => 'Typ usługi';

  @override
  String get serviceTypePhone => 'Subskrypcja telefonu';

  @override
  String get serviceTypePlugin => 'Aktualizacja wtyczki';

  @override
  String get serviceTypeSms => 'Subskrypcja SMS';

  @override
  String serviceUpdateFailure(Object error) {
    return '$error';
  }

  @override
  String get setEncryptionPassword => 'Ustaw hasło szyfrowania';

  @override
  String get settings => 'Ustawienia';

  @override
  String settingsBackedUpTo(Object path) {
    return 'Ustawienia zapisane do: $path';
  }

  @override
  String get settingsRestoredSuccessfully =>
      'Ustawienia przywrócono pomyślnie. Proszę ponownie uruchomić aplikację, aby zmiany zaczęły obowiązywać.';

  @override
  String get settingsSaved => 'Ustawienia zapisane';

  @override
  String settingsSaveFailed(Object error) {
    return 'Nie udało się zapisać ustawień: $error';
  }

  @override
  String get settingsTab => 'Ustawienia';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get setup => 'Konfiguracja';

  @override
  String get silence => 'Cisza';

  @override
  String get silenceAndNoAnswer => 'Wycisz dzwonek';

  @override
  String get silenceNoAnswer => 'Cisza brak odpowiedzi';

  @override
  String get silentCallVoiceClone => 'Cichy klon głosu rozmowy';

  @override
  String get silentRules => 'Reguły ciche';

  @override
  String simCard(Object simNumber) {
    return 'Karta SIM $simNumber';
  }

  @override
  String get simCardColor => 'Kolor karty SIM';

  @override
  String get simCardConfigurationExplanation =>
      '• Konfiguracja karty SIM: Ustaw niezależne zasady filtrowania dla każdej karty SIM';

  @override
  String get simCardFilterRules => 'Zasady filtrowania karty SIM';

  @override
  String get simCardFilterRulesDescription =>
      'Ustaw różne zasady filtrowania w zależności od gniazd kart SIM';

  @override
  String get simCardFontSize => 'Rozmiar czcionki karty SIM';

  @override
  String get simCardPosition => 'Pozycja karty SIM';

  @override
  String simInfo(Object slotNumber, Object countryIso) {
    return 'SIM $slotNumber - $countryIso';
  }

  @override
  String get simRuleInstructions =>
      'Reguły SIM slot pozwalają na konfigurowanie niezależnych reguł filtrowania dla każdego gniazda SIM.';

  @override
  String get simRuleInstructionsTitle => 'Reguły gniazd SIM';

  @override
  String simSlot1(String countryIso) {
    return 'SIM 1,-$countryIso';
  }

  @override
  String simSlot2(String countryIso) {
    return 'SIM 2,-$countryIso';
  }

  @override
  String get simSlotFilterDescription =>
      'Skonfiguruj niezależne reguły filtrowania dla każdej karty SIM:';

  @override
  String simSlotFilterSettingsTitle(Object slotNumber) {
    return 'Ustawienia filtrów gniazd SIM $slotNumber';
  }

  @override
  String get simSlotManagement => 'Zarządzanie gniazdami SIM';

  @override
  String simSlotPosition(int slotNumber) {
    final intl.NumberFormat slotNumberNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String slotNumberString = slotNumberNumberFormat.format(slotNumber);

    return 'Pozycja gniazda SIM $slotNumberString';
  }

  @override
  String get simSlotRuleFeature =>
      '• Reguły gniazd SIM: Niezależne strategie filtrowania na SIM';

  @override
  String get simSlotRuleListTitle => 'Lista reguł gniazd SIM';

  @override
  String get simSlotRuleManagement => 'Reguły gniazd SIM';

  @override
  String simSlotTitle(Object slotNumber) {
    return 'Gniazdo SIM $slotNumber';
  }

  @override
  String get skip => 'Pomiń';

  @override
  String get smartCallerId => 'Inteligentna identyfikacja dzwoniącego';

  @override
  String get sms => 'SMS';

  @override
  String get smsFilterDescription =>
      'Filtrowanie SMS-ów pomaga automatycznie odfiltrować wiadomości spam i utrzymać listę wiadomości w czystości. Można ustawić reguły filtrowania i metody powiadamiania.';

  @override
  String get smsFilterDisabled => 'Filtrowanie SMS-ów wyłączone';

  @override
  String get smsFilterEnabled => 'Filtrowanie SMS-ów włączone';

  @override
  String get smsFilterRuleAddedSuccessfully =>
      'Reguła filtrowania SMS-ów została pomyślnie dodana';

  @override
  String get smsFilterRules => 'Reguły filtrowania SMS-ów';

  @override
  String get smsFilterSettings => 'Ustawienia filtrów SMS-ów';

  @override
  String get smsManagement => 'Zarządzanie SMS-ami';

  @override
  String get smsPermission => 'Zezwolenie na SMS';

  @override
  String get smsPermissionDescription =>
      'Używane do filtrowania wiadomości spam.';

  @override
  String get smsRuleAddedSuccessfully => 'Reguła SMS została pomyślnie dodana';

  @override
  String get smsRuleDeletedSuccessfully =>
      'Reguła SMS została pomyślnie usunięta';

  @override
  String smsRuleLoadFailed(Object error) {
    return 'Nie udało się załadować reguł SMS: $error';
  }

  @override
  String get smsRuleManagement => 'Zarządzanie regułami SMS';

  @override
  String get smsRuleSubscription => 'Subskrypcja reguł SMS';

  @override
  String get smsSubscription => 'Subskrypcja SMS';

  @override
  String get smsSubscriptionAddedSuccessfully =>
      'Subskrypcja SMS została pomyślnie dodana';

  @override
  String get smsSubscriptionRulesDescription =>
      'Subskrybuj listy reguł SMS za pomocą adresu URL, obsługując dopasowanie wyrażeń regularnych. Możesz ustawić akcje blokowania lub zezwalania.';

  @override
  String get smsTab => 'SMS';

  @override
  String get somePermissionsDenied => 'Niektóre żądania uprawnień odrzucone';

  @override
  String get spamLikely => 'Prawdopodobnie spam';

  @override
  String get startColor => 'Kolor początkowy';

  @override
  String get startDate => 'Data rozpoczęcia';

  @override
  String get startUsing => 'Zacznij';

  @override
  String get statAnswered => 'Odebrane';

  @override
  String get statBlocked => 'Zablokowane';

  @override
  String get statistics => 'Statystyki';

  @override
  String get statisticsPageTitle => 'Analiza danych';

  @override
  String get stirColor => 'Kolor STIR';

  @override
  String get stirFontSize => 'Rozmiar czcionki STIR';

  @override
  String get stirPosition => 'Pozycja STIR';

  @override
  String get storagePermission => 'Zezwolenie na pamięć';

  @override
  String get storagePermissionDescription =>
      'Używane do zapisywania ustawień i reguł.';

  @override
  String get subscribe => 'Subskrybuj';

  @override
  String subscriptionAddSuccess(Object name) {
    return 'Subskrypcja \"$name\" została pomyślnie dodana';
  }

  @override
  String get subscriptionDeleteConfirmContent =>
      'Czy na pewno chcesz usunąć tę subskrypcję?';

  @override
  String get subscriptionDeleteConfirmTitle => 'Usuń subskrypcję';

  @override
  String get subscriptionDeleted => 'Subskrypcja usunięta';

  @override
  String subscriptionDeleteFailed(Object error) {
    return 'Nie udało się usunąć subskrypcji: $error';
  }

  @override
  String get subscriptionDeleteSuccess => 'Subskrypcja usunięta';

  @override
  String subscriptionLoadFailed(Object error) {
    return 'Nie udało się załadować subskrypcji: $error';
  }

  @override
  String get subscriptionName => 'Nazwa subskrypcji';

  @override
  String get subscriptionNameAndUrlCannotBeEmpty =>
      'Nazwa i adres URL subskrypcji nie mogą być puste';

  @override
  String get subscriptionNameHint => 'Wprowadź nazwę subskrypcji';

  @override
  String subscriptionStatusChangeFailed(Object error) {
    return 'Nie udało się zmienić statusu subskrypcji: $error';
  }

  @override
  String subscriptionUpdateFailed(Object error) {
    return 'Nie udało się zaktualizować subskrypcji: $error';
  }

  @override
  String get subscriptionUpdateSuccess =>
      'Subskrypcja została pomyślnie zaktualizowana';

  @override
  String get subscriptionUrl => 'Adres URL subskrypcji';

  @override
  String get subscriptionUrlHint => 'Wprowadź adres URL subskrypcji';

  @override
  String successfullyImportedRules(Object count) {
    return 'Pomyślnie zaimportowano $count reguł';
  }

  @override
  String get supportSync => 'Obsługa synchronizacji';

  @override
  String get survey => 'Ankieta';

  @override
  String get syncDevicesButton => 'Synchronizuj urządzenia';

  @override
  String get syncFailed => 'Synchronizacja nie powiodła się';

  @override
  String get syncFailedMessage => 'Synchronizacja nie powiodła się';

  @override
  String get syncFolderNameLabel => 'Nazwa folderu synchronizacji';

  @override
  String get synchronized => 'Zsynchronizowano';

  @override
  String get syncing => 'Synchronizacja...';

  @override
  String get syncNow => 'Synchronizuj teraz';

  @override
  String get syncNowButton => 'Synchronizuj teraz';

  @override
  String get syncStatusTitle => 'Status synchronizacji';

  @override
  String get syncStatusUpdatedMessage => 'Status synchronizacji zaktualizowany';

  @override
  String get syncSuccessMessage => 'Synchronizacja zakończona pomyślnie';

  @override
  String get syncWithCloudStorage => 'Synchronizuj z przechowywaniem w chmurze';

  @override
  String get systemFeatures => 'Funkcje systemowe:';

  @override
  String get systemSettingsTitle => 'Ustawienia systemowe';

  @override
  String get tabAll => 'Wszystkie';

  @override
  String get tabAnswered => 'Odebrane';

  @override
  String get tabBlocked => 'Zablokowane';

  @override
  String get tabMissed => 'Nieodebrane';

  @override
  String get tabOutgoing => 'Wychodzące';

  @override
  String tagLabel(String tag) {
    return 'Tag: $tag';
  }

  @override
  String get takeaway => 'Na wynos';

  @override
  String get telecommunication => 'Telekomunikacja';

  @override
  String get autoWarrantyScam => 'Auto Warranty Scam';

  @override
  String get voiceCloneScam => 'Voice Clone Scam';

  @override
  String get aiRobocall => 'AI Robocall';

  @override
  String get publicSafety => 'Public Safety';

  @override
  String get healthcare => 'Healthcare';

  @override
  String get telegram => 'Telegram';

  @override
  String get telemarketing => 'Telemarketing';

  @override
  String get testButton => 'TEST';

  @override
  String get testConnectionButton => 'Testuj połączenie';

  @override
  String get textColorsSetting => 'Kolory tekstu i etykiet';

  @override
  String get thisAppIsAPowerfulCallerIdToolThatAllows =>
      'Ta aplikacja to potężne narzędzie identyfikujące rozmówcę, które pozwala na identyfikację i blokowanie niechcianych połączeń.';

  @override
  String get thisWeek => 'Ten tydzień';

  @override
  String get timeInterceptor => 'Ochrona przed częstymi połączeniami';

  @override
  String get timeInterceptorDescription =>
      'Blokuj powtarzające się połączenia z tego samego numeru w krótkim czasie';

  @override
  String get timeInterceptorExplanation =>
      '• Przechwytywanie czasu: Przechwytuj/zezwalaj na powtarzające się połączenia w krótkim czasie';

  @override
  String get timeInterceptorExplanationContent =>
      'Funkcja przechwytywania częstotliwości połączeń analizuje częstotliwość połączeń, aby automatycznie identyfikować i przechwytywać/zezwalać na częste połączenia spamowe.';

  @override
  String get timeInterceptorExplanationTitle =>
      'Wyjaśnienie przechwytywania częstotliwości połączeń';

  @override
  String get timeInterceptorSettingsTitle =>
      'Ustawienia przechwytywania częstotliwości połączeń';

  @override
  String get timeWindowDescription =>
      'Ustaw rozmiar okna czasowego do zezwalania na powtarzające się połączenia. Połączenia od tego samego numeru w tym oknie będą dozwolone';

  @override
  String timeWindowLabel(int minutes) {
    return 'Okno czasowe przechwytywania (minuty): $minutes';
  }

  @override
  String get today => 'Dzisiaj';

  @override
  String get total => 'Suma';

  @override
  String get totalBlocked => 'Łącznie zablokowanych';

  @override
  String get transferDataBetweenDevicesOrPlatforms =>
      'Przesyłaj dane między urządzeniami lub platformami';

  @override
  String get travelTicketing => 'Bilety podróżne';

  @override
  String get tutorial => 'Samouczek';

  @override
  String get type => 'Typ';

  @override
  String get unassignedSIMCard => 'Nieprzypisana karta SIM';

  @override
  String get unknown => 'Nieznany';

  @override
  String get unknownTag => 'Tag: Nieznany';

  @override
  String get unregisterButton => 'Wyrejestruj';

  @override
  String unregisterDeviceConfirmationMessage(Object deviceName) {
    return 'Czy na pewno chcesz wyrejestrować urządzenie $deviceName?';
  }

  @override
  String get unregisterDeviceTitle => 'Wyrejestruj urządzenie';

  @override
  String get unsupportedFileFormat => 'Nieobsługiwany format pliku';

  @override
  String get update => 'Aktualizuj';

  @override
  String get updateAllNow => 'Zaktualizuj wszystko teraz';

  @override
  String updateContactFailed(Object error) {
    return 'Nie udało się zaktualizować kontaktu: $error';
  }

  @override
  String get updateFavoriteStatus => 'Aktualizuj status ulubionych';

  @override
  String get updateInterval => 'Interwał aktualizacji';

  @override
  String get updateNow => 'Aktualizuj teraz';

  @override
  String get updatePlugin => 'Aktualizuj wtyczkę';

  @override
  String updatePluginFailed(Object error) {
    return 'Nie udało się zaktualizować wtyczki: $error';
  }

  @override
  String updateRuleFailed(Object error) {
    return 'Nie udało się zaktualizować reguły: $error';
  }

  @override
  String updateSubscriptionFailed(Object error) {
    return 'Nie udało się zaktualizować subskrypcji: $error';
  }

  @override
  String updateSuccess(Object service, Object count) {
    return '$service pomyślnie zaktualizowano ($count reguł)';
  }

  @override
  String get useCasesPoint1 =>
      '• Identyfikacja połączeń spamowych z automatycznym ponownym wybieraniem numeru';

  @override
  String get useCasesPoint2 =>
      '• Przechwytywanie połączeń marketingowych, które dzwonią wielokrotnie w krótkim czasie';

  @override
  String get useCasesPoint3 =>
      '• Zapobieganie bombardowaniu telefonów i nękaniu';

  @override
  String get useCasesTitle => 'Przypadki użycia:';

  @override
  String get useGlobalSettings => 'Użyj ustawień globalnych';

  @override
  String get usernameLabel => 'Nazwa użytkownika';

  @override
  String get useStandardRegexSyntaxToDefinePatternsExamples =>
      'Użyj standardowej składni regex do definiowania wzorców. Przykład:';

  @override
  String get verificationFailedText => 'Nieudane';

  @override
  String get verifiedText => 'Zweryfikowano';

  @override
  String get verify => 'Zweryfikuj';

  @override
  String version(Object version) {
    return 'Wersja: $version';
  }

  @override
  String get vipExchangeDescription =>
      'Wymiana członkostwa VIP na liczbę oznaczeń numerów telefonów';

  @override
  String get vipExchangeTitle => 'Wymiana oznaczeń VIP';

  @override
  String get watchAd => 'Oglądaj reklamę';

  @override
  String get watchAdForTemp => 'Oglądaj reklamę dla tymczasowych uprawnień';

  @override
  String get watchAdForTempDescription =>
      'Obejrzyj krótką reklamę, aby tymczasowo odblokować niektóre funkcje premium';

  @override
  String get webDAVConfigTitle => 'Konfiguracja WebDAV';

  @override
  String get week => 'Tydzień';

  @override
  String get welcome => 'Witaj';

  @override
  String get whitelist => 'Biała lista';

  @override
  String get width => 'Szerokość';

  @override
  String get wildcardMatchingDescription =>
      'Użyj \'.\' do dopasowania dowolnego znaku (np. \'123.456\' pasuje do 123-456)';

  @override
  String get wildcardMatchingTitle => 'Dopasowywanie symboli wieloznacznych:';

  @override
  String get wildcardSupportForFlexibleFiltering =>
      'Obsługa symboli wieloznacznych do elastycznego filtrowania';

  @override
  String get windowSizeSetting => 'Rozmiar okna';

  @override
  String get year => 'Rok';

  @override
  String get noSimCardsDetected => 'Nie wykryto kart SIM';

  @override
  String get filterManagementDescription => 'Ustaw filtry połączeń';

  @override
  String get callerIdCustomizationSubtitle =>
      'Dostosuj układ identyfikatora dzwoniącego';

  @override
  String get fraudAlerSettingTitle => 'Ustawienie alertu o oszustwie';

  @override
  String get fraudAlerSettingSubtitle => 'Aby ustawić alert o oszustwie';

  @override
  String get enableFraudAlert => 'Włącz alert o oszustwie';

  @override
  String get enableFraudAlertDescription =>
      'Alert o podejrzanych połączeniach oszukańczych';

  @override
  String get enableVibration => 'Włącz wibracje';

  @override
  String get enableVibrationDescription =>
      'Wibruj, gdy połączenie jest podejrzane o oszustwo';

  @override
  String get notificationSettingsTitle => 'Ustawienia powiadomień';

  @override
  String get useLocalNotification => 'Użyj powiadomień lokalnych';

  @override
  String get useLocalNotificationDescription =>
      'Włącz powiadomienia lokalne dla przychodzących połączeń';

  @override
  String get cancelLocalNotification => 'Zamknij powiadomienia lokalne';

  @override
  String get useStirNotification => 'Użyj powiadomienia z STIR';

  @override
  String get cancelLocalNotificationDescription =>
      'Automatycznie zamknij powiadomienia lokalne';

  @override
  String get callerIdSettingsTitle => 'Ustawienia identyfikatora dzwoniącego';

  @override
  String get callerIdSettingsSubtitle =>
      'Aby skonfigurować powiadomienie i tryb wyświetlania przychodzących połączeń';

  @override
  String get purchaseTitle => 'Zakup';

  @override
  String get purchaseSubtitle => 'Aby kupić usługę';

  @override
  String get callerIdNotificationTitle =>
      'Informacja o przychodzącym połączeniu';

  @override
  String get blockedCallTitle => 'Zablokowane połączenie';

  @override
  String blockedCallBody(String phoneNumber) {
    return 'Zablokowane połączenie od $phoneNumber';
  }

  @override
  String get stirVerified => 'STIR Pass';

  @override
  String get stirNotVerified => 'STIR Not Pass';

  @override
  String get stirFailed => 'Weryfikacja nie powiodła się';

  @override
  String get stirUnknown => 'Nieznany status weryfikacji';

  @override
  String get stirVerificationTitle => 'Weryfikacja STIR/SHAKEN';

  @override
  String stirVerificationBody(String stirResultMessage, String phoneNumber) {
    return '$stirResultMessage dla numeru $phoneNumber';
  }

  @override
  String get scrollingSecurityMessageSettings =>
      'Ustawienia przewijanego komunikatu bezpieczeństwa';

  @override
  String get messageColor => 'Kolor wiadomości';

  @override
  String get messageFontSize => 'Rozmiar czcionki wiadomości';

  @override
  String get messagePosition => 'Pozycja wiadomości';

  @override
  String get containerWidth => 'Szerokość kontenera';

  @override
  String get scrollSpeed => 'Prędkość przewijania';

  @override
  String get enableSecurityMessage => 'Włącz komunikat bezpieczeństwa';

  @override
  String get fraudAlertTitle => 'Alert o oszustwie';

  @override
  String get noBlockedTypeData => 'Brak danych o typach zablokowanych';

  @override
  String importEntity(Object entityTypeName) {
    return 'Importuj $entityTypeName';
  }

  @override
  String entityImportSuccess(Object entityTypeName, Object count) {
    return 'Pomyślnie zaimportowano $entityTypeName, zaimportowano łącznie $count rekordów';
  }

  @override
  String entityImportFailed(Object entityTypeName, Object error) {
    return 'Nie udało się zaimportować $entityTypeName: $error';
  }

  @override
  String exportEntity(Object entityTypeName) {
    return 'Eksportuj $entityTypeName';
  }

  @override
  String entityExportSuccess(Object entityTypeName) {
    return 'Pomyślnie wyeksportowano $entityTypeName';
  }

  @override
  String entityExportFailed(Object entityTypeName, Object error) {
    return 'Nie udało się wyeksportować $entityTypeName: $error';
  }

  @override
  String get cloudSyncService => 'Usługa synchronizacji w chmurze';

  @override
  String get membershipCenter => 'Centrum członkostwa';

  @override
  String get redeemVipWithMarks => 'Wymień VIP za punkty';

  @override
  String get currentMarkCount => 'Aktualna liczba punktów';

  @override
  String get markMoreNumbersForMore =>
      'Oznacz więcej numerów, aby zdobyć więcej punktów';

  @override
  String get noAds => 'Bez reklam';

  @override
  String get cloudBackup => 'Kopia zapasowa w chmurze';

  @override
  String get callerIdEnhancement => 'Ulepszenie identyfikatora dzwoniącego';

  @override
  String get voiceRecognition => 'Rozpoznawanie głosu';

  @override
  String get feature => 'Funkcja';

  @override
  String get normalUser => 'Zwykły użytkownik';

  @override
  String get vipUser => 'Użytkownik VIP';

  @override
  String get temporaryVip => 'Tymczasowy VIP';

  @override
  String get removeAds => 'Usuń reklamy';

  @override
  String get settingsBackup => 'Kopia zapasowa ustawień ';

  @override
  String get allServicesStatusTitle => 'Aktualny status usług';

  @override
  String get allServicesStatusSubtitle =>
      'Aktualny stan każdej usługi w chmurze';

  @override
  String get redirect => 'Przekieruj';

  @override
  String get notify => 'Powiadom';

  @override
  String get log => 'Loguj';

  @override
  String get custom => 'Niestandardowy';

  @override
  String get allowActionDescription =>
      'Połączenia zostaną zezwolone, nawet jeśli numer znajduje się na liście blokowanych.';

  @override
  String get blockActionDescription =>
      'Połączenia zostaną zablokowane i pokazane w dzienniku połączeń.';

  @override
  String get silenceActionDescription =>
      'Połączenia zostaną wyciszone, ale pokazane w dzienniku połączeń.';

  @override
  String get noneActionDescription =>
      'Dla połączenia nie zostanie podjęte żadne specjalne działanie.';

  @override
  String get redirectActionDescription =>
      'Przekieruj połączenie na wskazany numer.';

  @override
  String get labelActionDescription =>
      'Dodaj etykietę do połączenia w celu łatwej identyfikacji.';

  @override
  String get notifyActionDescription =>
      'Wyślij powiadomienie po otrzymaniu połączenia.';

  @override
  String get logActionDescription =>
      'Zaloguj informacje o połączeniu bez podejmowania innych działań.';

  @override
  String get customActionDescription => 'Wykonaj niestandardowe działanie.';

  @override
  String get synced => 'Zsynchronizowano';

  @override
  String get needVipAccess =>
      'Potrzebujesz dostępu VIP, aby korzystać z tej funkcji';

  @override
  String importExportDescription(Object entityTypeName) {
    return 'Importuj lub eksportuj dane $entityTypeName';
  }

  @override
  String get importExportTitle => 'Import/Eksport';

  @override
  String get noPhoneRules => 'Nie znaleziono reguł telefonicznych';

  @override
  String get noRegexRules => 'Nie znaleziono reguł wyrażeń regularnych';

  @override
  String get noAllowedBlockedRules =>
      'Nie znaleziono reguł dozwolonych/blokowanych';

  @override
  String get importExport => 'Import/Eksport';

  @override
  String get filterByAction => 'Filtruj według działania';

  @override
  String get upgradeToVip => 'Uaktualnij do VIP';

  @override
  String get batteryOptimizationPermission => 'Optymalizacja baterii';

  @override
  String get batteryOptimizationPermissionDescription =>
      'Zezwól aplikacji na działanie w tle, aby świadczyć usługi, takie jak identyfikacja rozmówcy.';

  @override
  String get permissionTitle => 'Uprawnienia specjalne';

  @override
  String get permissionSubtitle =>
      'Zarządzaj uprawnieniami nakładki i optymalizacji baterii';

  @override
  String get themeSettingsTitle => 'Ustawienia motywu';

  @override
  String get themeSettingsSubtitle => 'Wybierz swój ulubiony motyw';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get themeSystem => 'Domyślny systemu';

  @override
  String get databaseSyncTitle => 'Synchronizacja bazy danych';

  @override
  String get countrySyncSettingsTitle =>
      'Ustawienia synchronizacji bazy danych na podstawie kraju';

  @override
  String get countrySyncSettingsSubtitle =>
      'Wybierz kraje do synchronizacji danych';

  @override
  String get countryDataDisclaimer =>
      'Uwaga: Baza danych może nie zawierać danych dla wszystkich specyficznych krajów lub regionów.';

  @override
  String get editSubscription => 'Edytuj subskrypcję';

  @override
  String get searchByNameOrPhoneNumber =>
      'Szukaj po nazwie lub numerze telefonu';

  @override
  String get allowedBlockedRulesInfo =>
      'Zasady dozwolonych/zablokowanych służą do dopasowywania połączeń do konkretnych numerów telefonów, które mają najwyższy priorytet.';

  @override
  String get searchPhoneRulesHint => 'Szukaj zasad telefonu';

  @override
  String get phoneRulesInfo =>
      'Zasady telefonu służą do dopasowywania połączeń do konkretnych numerów telefonów, które mają niższy priorytet. Niektóre pochodzą z subskrypcji phoneRule.';

  @override
  String get searchSubscriptionsHint => 'Szukaj subskrypcji';

  @override
  String get searchPluginsHint => 'Szukaj wtyczek';

  @override
  String get searchLabelsHint => 'Szukaj etykiet';

  @override
  String get pluginDescription => 'Opis wtyczki';

  @override
  String get enterPluginDescription => 'Wprowadź opis wtyczki';

  @override
  String get searchRegexRulesHint => 'Szukaj reguł wyrażeń regularnych';

  @override
  String get regexRulesInfo =>
      'Reguły wyrażeń regularnych służą do filtrowania połączeń na podstawie wzorców wyrażeń regularnych.';

  @override
  String get searchMarkedPhonesHint => 'Szukaj oznaczonych telefonów';

  @override
  String get searchContactSubscriptionsHint => 'Szukaj subskrypcji kontaktów';

  @override
  String get showAllContacts => 'Pokaż wszystkie kontakty';

  @override
  String get showFavorites => 'Pokaż ulubione';

  @override
  String get manualEntry => 'Informacja o wprowadzaniu ręcznym';

  @override
  String get scriptSaved => 'Skrypt zapisany';

  @override
  String editScriptFor(String pluginName) {
    return 'Edytuj skrypt dla $pluginName';
  }

  @override
  String get saveScript => 'Zapisz skrypt';

  @override
  String get testPlugin => 'Testuj wtyczkę';

  @override
  String get description => 'Opis';

  @override
  String get accessTargetUrl => 'Dostęp do adresu URL docelowego';

  @override
  String get result => 'Wynik';

  @override
  String get editScript => 'Edytuj skrypt';

  @override
  String get numberFormat => 'Format numeru';

  @override
  String get nationalNumber => 'Numer krajowy';

  @override
  String get e164Number => 'Numer E164';

  @override
  String get pluginRulesInfo =>
      'Ze względów bezpieczeństwa prosimy o korzystanie wyłącznie z wtyczek z zaufanych źródeł. Zachęcamy do korzystania z naszych szablonów do tworzenia własnych wtyczek!';

  @override
  String get advancedMode => 'Tryb zaawansowany';

  @override
  String get pleaseEnterAtLeastOneNumber =>
      'Proszę wprowadzić co najmniej jeden numer.';

  @override
  String get openInWebView => 'Otwórz w widoku internetowym';

  @override
  String get pluginLabel => 'Etykieta wtyczki';

  @override
  String get pluginID => 'ID';

  @override
  String get pluginURL => 'URL';

  @override
  String get messageBackgroundColor => 'Kolor tła wiadomości';

  @override
  String get clearAllCallLogs => 'Wyczyść wszystkie logi połączeń';

  @override
  String get clearAllCallLogsConfirmation =>
      'Potwierdź wyczyszczenie wszystkich logów połączeń';

  @override
  String get allCallLogsCleared =>
      'Wszystkie logi połączeń zostały wyczyszczone';

  @override
  String get unblocked => 'Odblokowany';

  @override
  String get blockNumber => 'Zablokuj numer';

  @override
  String get blockNumberSuccess => 'Numer pomyślnie zablokowany';

  @override
  String unblockNumberConfirmation(String phoneNumber) {
    return 'Czy na pewno chcesz odblokować $phoneNumber?';
  }

  @override
  String get viewDetails => 'Zobacz szczegóły';

  @override
  String get unblock => 'Odblokuj';

  @override
  String get unblockNumber => 'Odblokuj numer';

  @override
  String get unblockNumberSuccess => 'Numer pomyślnie odblokowany';

  @override
  String get unblockNumberFailed => 'Nie udało się odblokować numeru';

  @override
  String get callingNumberFailed => 'Nie udało się zadzwonić pod podany numer';

  @override
  String get listView => 'Widok listy';

  @override
  String get timelineView => 'Widok osi czasu';

  @override
  String get nameCannotBeEmpty => 'Nazwa nie może być pusta';

  @override
  String get selectAction => 'Wybierz akcję';

  @override
  String get selectTargetService => 'Wybierz usługę docelową';

  @override
  String get callDetails => 'Szczegóły połączenia';

  @override
  String get callType => 'Typ połączenia';

  @override
  String get callTime => 'Czas połączenia';

  @override
  String get numberInvalidFormat => 'Nieprawidłowy format numeru';

  @override
  String get medium => 'Średni';

  @override
  String get finalRisk => 'Ostateczne ryzyko';

  @override
  String get simState => 'Stan karty SIM';

  @override
  String get ipCountry => 'Kraj IP';

  @override
  String get simCountry => 'Kraj karty SIM';

  @override
  String get isRoaming => 'Roaming';

  @override
  String get isNumberMatch => 'Dopasowanie numeru';

  @override
  String get support => 'Wsparcie';

  @override
  String get rewardedAdService => 'Usługa reklam nagradzanych';

  @override
  String get hasVipPrivilegeExceptAds =>
      'Posiadasz już uprawnienia VIP (z wyjątkiem reklam)';

  @override
  String hasTempPrivilegeWithExpiry(Object expiryDate) {
    return 'Posiadasz już tymczasowe uprawnienia, data wygaśnięcia: $expiryDate';
  }

  @override
  String watchMoreAdsForTempVip(Object count) {
    return 'Musisz obejrzeć jeszcze $count reklam, aby uzyskać tymczasowe uprawnienia VIP';
  }

  @override
  String grantedTempPurchaseWithExpiry(Object days, Object expiryDate) {
    return 'Otrzymałeś $days dni tymczasowych uprawnień zakupu. Data wygaśnięcia: $expiryDate';
  }

  @override
  String get tempPurchaseExpired => 'Tymczasowe uprawnienia zakupu wygasły';

  @override
  String get loadingAd => 'Ładowanie reklamy...';

  @override
  String get earnedTempVip => 'Zdobyto tymczasowy VIP';

  @override
  String get vipExchangeService => 'Usługa wymiany VIP';

  @override
  String get marksInsufficient => 'Niewystarczająca liczba punktów do wymiany';

  @override
  String get invalidExchangeRule => 'Nieprawidłowa zasada wymiany';

  @override
  String exchangeSuccess(Object description, Object expiryDate) {
    return 'Pomyślnie wymieniono na $description, data wygaśnięcia: $expiryDate';
  }

  @override
  String exchangeFailed(Object error) {
    return 'Wymiana nie powiodła się: $error';
  }

  @override
  String get vip3DaysWithAds =>
      '3-dniowy VIP z reklamami (tylko synchronizacja)';

  @override
  String get vip5DaysNoAds => '5-dniowy w pełni funkcjonalny VIP bez reklam';

  @override
  String get vip7DaysNoAds => '7-dniowy w pełni funkcjonalny VIP bez reklam';

  @override
  String get noNotifications => 'Brak powiadomień';

  @override
  String get clearAllNotifications => 'Wyczyść wszystkie powiadomienia';

  @override
  String get clearAllNotificationsConfirmation =>
      'Potwierdź wyczyszczenie wszystkich powiadomień';

  @override
  String get clearButton => 'Wyczyść';

  @override
  String get justNow => 'Przed chwilą';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minut temu',
      one: '1 minutę temu',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godzin temu',
      one: '1 godzinę temu',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni temu',
      one: '1 dzień temu',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Wczoraj';

  @override
  String get deletionProposal => 'Propozycja usunięcia';

  @override
  String get createProposal => 'Utwórz propozycję';

  @override
  String get createProposalTitle => 'Utwórz propozycję usunięcia';

  @override
  String get reason => 'Powód';

  @override
  String get reasonOutdated => 'Nieaktualny numer';

  @override
  String get reasonPrivacy => 'Problem z prywatnością';

  @override
  String get reasonNotInService => 'Nie w usłudze';

  @override
  String get reasonWronglyIdentified => 'Błędnie zidentyfikowany';

  @override
  String get reasonInaccurateInfo => 'Niedokładne informacje';

  @override
  String get reasonOther => 'Inne';

  @override
  String get submit => 'Wyślij';

  @override
  String get cancel => 'Anuluj';

  @override
  String get riskLevel => 'Poziom ryzyka';

  @override
  String get riskLevelLow => 'Niski';

  @override
  String get riskLevelHigh => 'Wysoki';

  @override
  String agreeVotes(int count) {
    return 'Za: $count';
  }

  @override
  String totalVotes(int count) {
    return 'Łącznie: $count';
  }

  @override
  String get voteAgree => 'Za';

  @override
  String get voteDisagree => 'Przeciw';

  @override
  String createdAt(String date) {
    return 'Utworzono: $date';
  }

  @override
  String get verificationReport => 'Raport weryfikacji';

  @override
  String get proposalStatistics => 'Statystyki propozycji';

  @override
  String get totalProposals => 'Łącznie propozycji';

  @override
  String get activeProposals => 'Aktywne propozycje';

  @override
  String get proposalCreated => 'Propozycja pomyślnie utworzona';

  @override
  String get voteSubmitted => 'Głos pomyślnie wysłany';

  @override
  String get noProposalsFound => 'Nie znaleziono propozycji';

  @override
  String get refreshProposals => 'Odśwież propozycje';

  @override
  String get totalPendingProposals => 'Łącznie oczekujących propozycji';

  @override
  String get highRisk => 'Wysokie ryzyko';

  @override
  String get mediumRisk => 'Średnie ryzyko';

  @override
  String get lowRisk => 'Niskie ryzyko';

  @override
  String get communityImpact => 'Wpływ na społeczność';

  @override
  String get criticalIssues => 'Krytyczne problemy';

  @override
  String get communityParticipation => 'Udział społeczności';

  @override
  String get noActivity => 'Brak aktywności';

  @override
  String get low => 'Niski';

  @override
  String get moderate => 'Średni';

  @override
  String get high => 'Wysoki';

  @override
  String get veryHigh => 'Bardzo wysoki';

  @override
  String get voted => 'Głosowano';

  @override
  String get communityVotes => 'Głosy społeczności';

  @override
  String get waitingForMoreVotes => 'Oczekiwanie na więcej głosów społeczności';

  @override
  String get proposalProcessed => 'Ta propozycja została przetworzona';

  @override
  String get supported => 'POPRAWNE';

  @override
  String get opposed => 'SPRZECIW';

  @override
  String get approved => 'ZATWIERDZONY';

  @override
  String get rejected => 'ODRZUCONY';

  @override
  String get completed => 'ZAKOŃCZONY';

  @override
  String get pending => 'OCZEKUJĄCY';

  @override
  String get critical => 'Krytyczny';

  @override
  String get oppose => 'Sprzeciw';

  @override
  String get veryLow => 'Bardzo niski';

  @override
  String get deletionProposals => 'Propozycje usunięcia';

  @override
  String get deletionProposalNotificationDescription =>
      'Powiadomienia o wynikach i aktualizacjach głosowania nad propozycją usunięcia.';

  @override
  String get deletionProposalCreated => 'Propozycja usunięcia utworzona';

  @override
  String deletionProposalCreatedBody(String phoneNumber) {
    return 'Twoja propozycja usunięcia dla $phoneNumber została przesłana do przeglądu społeczności.';
  }

  @override
  String get proposalApproved => 'Propozycja zatwierdzona ✅';

  @override
  String proposalApprovedBody(
    String phoneNumber,
    int supportPercentage,
    int totalVotes,
  ) {
    return 'Propozycja usunięcia dla $phoneNumber została zatwierdzona przez społeczność ($supportPercentage% poparcia, $totalVotes głosów).';
  }

  @override
  String get proposalRejected => 'Propozycja odrzucona ❌';

  @override
  String proposalRejectedBody(
    String phoneNumber,
    int supportPercentage,
    int totalVotes,
  ) {
    return 'Propozycja usunięcia dla $phoneNumber została odrzucona przez społeczność ($supportPercentage% poparcia, $totalVotes głosów).';
  }

  @override
  String get communityVotingStarted => 'Rozpoczęto głosowanie społeczności';

  @override
  String communityVotingStartedBody(String phoneNumber) {
    return 'Nowa propozycja usunięcia dla $phoneNumber jest otwarta do głosowania społeczności.';
  }

  @override
  String get votingCompleted => 'Głosowanie zakończone';

  @override
  String votingCompletedBody(
    String phoneNumber,
    String result,
    int supportPercentage,
  ) {
    return 'Głosowanie społeczności dla $phoneNumber zakończone. Wynik: $result ($supportPercentage% poparcia).';
  }

  @override
  String get newVoteReceived => 'Otrzymano nowy głos';

  @override
  String newVoteReceivedBody(
    String voteType,
    String phoneNumber,
    int totalVotes,
  ) {
    return 'Ktoś zagłosował $voteType usunięcie $phoneNumber. Obecne głosy: $totalVotes.';
  }

  @override
  String get voteCount => 'Liczba głosów';

  @override
  String get deletionProposalDescription =>
      'Proponuj numery do usunięcia, które naruszają wytyczne społeczności. Twój udział pomaga utrzymać bezpieczeństwo platformy.';

  @override
  String get searchProposals => 'Szukaj propozycji';

  @override
  String get defaultNotifications => 'Domyślne powiadomienia';

  @override
  String get defaultNotificationsDescription =>
      'Domyślny kanał powiadomień dla aplikacji.';

  @override
  String get blockedCallNotifications =>
      'Powiadomienia o zablokowanych połączeniach';

  @override
  String get blockedCallNotificationsDescription =>
      'Wyświetla informacje o zablokowanych połączeniach.';

  @override
  String get stirVerification => 'Weryfikacja STIR/SHAKEN';

  @override
  String get stirVerificationDescription =>
      'Wyświetla wyniki weryfikacji STIR/SHAKEN dla numerów.';

  @override
  String get fraudAlerts => 'Alerty o oszustwach';

  @override
  String get fraudAlertsDescription =>
      'Wyświetla ostrzeżenia o potencjalnie oszukańczych połączeniach.';

  @override
  String get notificationMode => 'Tryb powiadomień';

  @override
  String get pendingProposals => 'Oczekujące propozycje';

  @override
  String pendingProposalsBody(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oczekujących propozycji',
      one: '1 oczekującą propozycję',
      zero: 'brak oczekujących propozycji',
    );
    return 'Masz $_temp0.';
  }

  @override
  String get guidelinesLabel => 'Wytyczne';

  @override
  String get riskLevelLabel => 'Poziom ryzyka';

  @override
  String get phoneNumberMinDigits =>
      'Numer telefonu musi mieć co najmniej 7 cyfr';

  @override
  String get provideDetailedExplanation =>
      'Podaj szczegółowe wyjaśnienie (minimum 10 znaków)';

  @override
  String get reasonMinCharacters => 'Powód musi mieć co najmniej 10 znaków';

  @override
  String get countryCodeTwoLetters => 'Kod kraju (ISO 3166-1 alpha-2) *';

  @override
  String get countryCodeLabel => 'Kod kraju (ISO 3166-1 alpha-2) *';

  @override
  String get countryCodeHint => 'np. PL, DE, FR';

  @override
  String get countryCodeRequired => 'Kod kraju jest wymagany';

  @override
  String get phoneNumberHint => 'Wprowadź numer telefonu';

  @override
  String get phoneNumberRequired => 'Numer telefonu jest wymagany';

  @override
  String get reasonRequired => 'Powód jest wymagany';

  @override
  String get riskLevelCritical => 'Krytyczny';

  @override
  String get riskLevelMedium => 'Średni';

  @override
  String get riskLevelVeryLow => 'Bardzo niski';

  @override
  String get notificationFrequencyTitle => 'Częstotliwość powiadomień';

  @override
  String errorMessage(String error) {
    return 'Błąd: $error';
  }

  @override
  String get reportingGuidelines =>
      '• Zgłaszaj tylko numery, które są rzeczywiście problematyczne\n• Podawaj dokładne i szczegółowe powody\n• Wybieraj odpowiedni poziom ryzyka w zależności od powagi\n• Fałszywe zgłoszenia mogą prowadzić do ograniczeń konta';

  @override
  String get notificationFrequencyHours =>
      'Częstotliwość powiadomień (godziny)';

  @override
  String supportCount(int supportCount) {
    return 'Poparcie ($supportCount)';
  }

  @override
  String opposeCount(int opposeCount) {
    return 'Sprzeciw ($opposeCount)';
  }

  @override
  String votesWithPercentage(int totalVotes, int supportPercentage) {
    return '$totalVotes głosów ($supportPercentage% poparcia)';
  }

  @override
  String hoursDuration(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godzin',
      one: '1 godzina',
      zero: '0 godzin',
    );
    return '$_temp0';
  }

  @override
  String get importantNoticeTitle => 'Ważna uwaga';

  @override
  String get dataSourceDisclaimer =>
      'Numery pochodzą z Internetu i zgłoszeń użytkowników. Nie możemy zagwarantować, że numer po usunięciu nie zostanie ponownie zgłoszony przez innych użytkowników lub źródła. Prosimy o aktywne wyszukiwanie i weryfikację informacji.';

  @override
  String get avatar => 'Awatar';

  @override
  String get location => 'Lokalizacja';

  @override
  String get simCardTitle => 'Karta SIM';

  @override
  String get liveActivitiesSettingsTitle => 'Ustawienia Aktywności na żywo';

  @override
  String get elementsSettingsTitle => 'Ustawienia Elementów';

  @override
  String get liveActivityMode => 'Aktywność na żywo';

  @override
  String get liveActivityModeDescription =>
      'Wyświetla informacje o połączeniu jako trwałe powiadomienie na ekranie blokady i w Dynamicznej Wyspie (iOS).';

  @override
  String get phoneNumberType => 'Typ numeru telefonu';

  @override
  String get liveActivitiesTestEndActivity => 'Zakończ aktywność';

  @override
  String get liveActivitiesTestSendNewActivity => 'Wyślij nową aktywność';

  @override
  String get liveActivitiesTestUpdateActivity => 'Zaktualizuj aktywność';

  @override
  String get liveActivityControlsTitle => 'Sterowanie aktywnością na żywo';

  @override
  String get liveActivitiesTestTitle => 'Test aktywności na żywo';

  @override
  String get liveNotificationCustomizationTitle =>
      'Personalizacja powiadomień na żywo';

  @override
  String get liveNotificationCustomizationSubtitle =>
      'Dostosuj wygląd powiadomień na żywo.';

  @override
  String get notification_instructions =>
      'Instrukcje:\n1. Dotknij \"WYŚLIJ\", aby utworzyć lub zaktualizować powiadomienie.\n2. Przejdź do ekranu głównego lub rozwiń centrum powiadomień, aby zobaczyć wynik.\n3. Dotknij \"ZAKOŃCZ\", aby zamknąć powiadomienie.';

  @override
  String get autoCancelNotification => 'Automatyczne anulowanie powiadomienia';

  @override
  String get autoCancelNotificationDescription =>
      'Jeśli zaznaczone, powiadomienie zostanie automatycznie anulowane, gdy użytkownik w nie dotknie.';

  @override
  String get setDelayTime => 'Ustaw czas opóźnienia';

  @override
  String get proposalDetails => 'Szczegóły propozycji';

  @override
  String get proposalNotFound => 'Nie znaleziono propozycji';

  @override
  String get processed => 'Przetworzone';

  @override
  String get filterAndSortTitle => 'Filtruj i sortuj';

  @override
  String get filterVerifiedOwner => 'Filtruj zweryfikowanego właściciela';

  @override
  String get filterBy => 'Filtruj według';

  @override
  String get sortOldest => 'Sortuj najstarsze';

  @override
  String get sortNewest => 'Sortuj najnowsze';

  @override
  String get sortMostPopular => 'Sortuj najpopularniejsze';

  @override
  String get sortLeastPopular => 'Sortuj najmniej popularne';

  @override
  String get sortBy => 'Sortuj według';

  @override
  String get simRulesNotFound => 'Nie znaleziono reguł SIM';

  @override
  String get simSlotRules => 'Reguły slotów SIM';

  @override
  String get noSimCardDetected => 'Nie wykryto karty SIM';

  @override
  String get invalidSimData => 'Nieprawidłowe dane SIM';

  @override
  String get simSlot => 'Slot SIM';

  @override
  String get enableFiltering => 'Włącz filtrowanie';

  @override
  String get detailedSettingsTitle => 'Szczegółowe ustawienia';

  @override
  String get entryPointViewTitle => 'Widok punktu wejścia';

  @override
  String get callTypeRejected => 'Odrzucone';

  @override
  String get callTypeSilenced => 'Wyciszony';

  @override
  String andMoreItems(int count) {
    return 'i jeszcze $count pozycji';
  }

  @override
  String get ruleType => 'Typ reguły';

  @override
  String get localDatabaseSyncTitle => 'Lokalna synchronizacja bazy danych';

  @override
  String get localDatabaseSyncSubtitle =>
      'Synchronizuj dane między urządzeniami';

  @override
  String get supabaseProjectUrl => 'URL projektu Supabase';

  @override
  String get supabaseAnonKey => 'Klucz anonimowy';

  @override
  String get supabaseAnonKeyHint => 'API Key, publiczny klucz anonimowy';

  @override
  String get connectionString => 'Ciąg połączenia (URI)';

  @override
  String get connectionStringHelper =>
      'Wymagane tylko dla \'Inicjalizuj bazę danych\'';

  @override
  String get syncCallHistory => 'Synchronizuj historię połączeń';

  @override
  String get syncCallHistorySubtitle =>
      'Dołącz prywatne dzienniki połączeń do synchronizacji';

  @override
  String get requiredField => 'Wymagane';

  @override
  String get requiredInitField => 'Wymagane do inicjalizacji';

  @override
  String get initDbButton => 'Inicjalizuj bazę danych';

  @override
  String get dbInitSuccess => 'Baza danych pomyślnie zainicjalizowana!';

  @override
  String syncSuccess(int pushed, int pulled) {
    return 'Synchronizacja zakończona. Wysyłane: $pushed, Odebrane: $pulled';
  }

  @override
  String get errorPrefix => 'Błąd';

  @override
  String get errorLoadingSettings => 'Błąd ładowania ustawień';

  @override
  String get statusLabel => 'Status';

  @override
  String get statusConnected => 'Połączono / Skonfigurowano';

  @override
  String get statusNotConfigured => 'Nieskonfigurowano';

  @override
  String get configSaved => 'Konfiguracja zapisana!';

  @override
  String get masterDeviceLabel => 'Urządzenie główne (Admin)';

  @override
  String get masterDeviceHelp =>
      'Tylko urządzenie główne może zainicjalizować strukturę bazy danych.';

  @override
  String get syncIntervalLabel => 'Interwał automatycznej synchronizacji';

  @override
  String syncIntervalValue(int hours) {
    return 'Co $hours godz.';
  }

  @override
  String get leaveEmptyToUseDefault => 'Pozostaw puste, aby użyć domyślnego';

  @override
  String get vipAccessSubtitle => 'Oglądaj reklamy za darmo lub kup VIP';

  @override
  String failedToLoadSettingsSchema(String error) {
    return 'Nie udało się załadować schematu ustawień: $error';
  }

  @override
  String get fieldIsRequired => 'Pole jest wymagane';

  @override
  String get answerThenHangupDescription =>
      'Najpierw odbierz połączenie, a następnie natychmiast się rozłącz.';

  @override
  String get initialSetupTitle => 'Konfiguracja biblioteki reguł';

  @override
  String get initialSetupDesc =>
      'Wybierz regionalne biblioteki reguł, które chcesz zablokować. Reguły te pomogą Ci automatycznie blokować typowe połączenia handlowe i oszukańcze w Twoim regionie.';

  @override
  String get initialSetupRetry => 'Ponów';

  @override
  String get initialSetupSkip => 'Pomiń';

  @override
  String get initialSetupSave => 'Konfiguracja wybranego jednym kliknięciem';

  @override
  String get initialSetupSaving => 'Zapisywanie...';

  @override
  String get initialSetupSaveSuccess =>
      '✅ Konfiguracja zapisana pomyślnie, reguły zostaną wkrótce pobrane automatycznie';

  @override
  String initialSetupSaveFailed(String error) {
    return 'Nie udało się zapisać konfiguracji: $error';
  }

  @override
  String get initialSetupGetFailed => 'Nie udało się pobrać konfiguracji';

  @override
  String get initialSetupSourceTitle => 'Źródło bazy reguł';

  @override
  String get initialSetupSourceGithub => 'Oficjalne źródło GitHub';

  @override
  String get initialSetupSourceCdn => 'Źródło przyspieszenia CDN lustrzanego';

  @override
  String get initialSetupSourceCustom => 'Własne źródło lustrzane';

  @override
  String get initialSetupCustomUrlHint =>
      'Wprowadź URL konfiguracji JSON własnego lustra';

  @override
  String get initialSetupCustomUrlLoad => 'Załaduj konfigurację';

  @override
  String get initialSetupSearchHint => 'Szukaj zestawu reguł lub kraju...';

  @override
  String get initialSetupSelectAll => 'Zaznacz wszystko';

  @override
  String get initialSetupDeselectAll => 'Wyczyść wybór';

  @override
  String initialSetupSelectedCount(int count) {
    return 'Wybrano: $count';
  }

  @override
  String get initialSetupDetectedLocation => 'Wykryta lokalizacja';

  @override
  String deepLinkImportTitle(String type) {
    return 'Importuj konfigurację';
  }

  @override
  String get deepLinkTypePlugin => 'Wtyczka';

  @override
  String get deepLinkTypeSubscription => 'Subskrypcja';

  @override
  String get deepLinkDefaultPluginName => 'Zaimportowana wtyczka';

  @override
  String get deepLinkDefaultSubName => 'Zaimportowana subskrypcja';

  @override
  String get deepLinkDetectedTitle => 'Wykryto głęboki link';

  @override
  String deepLinkNameLabel(String name) {
    return 'Nazwa';
  }

  @override
  String deepLinkTypeLabel(String type) {
    return 'Typ';
  }

  @override
  String deepLinkUrlLabel(String url) {
    return 'URL';
  }

  @override
  String get deepLinkConfirmButton => 'Potwierdź import';

  @override
  String get deepLinkEmptyUrlError => 'URL nie może być pusty';

  @override
  String deepLinkPluginDownloadFailed(Object error) {
    return 'Nie udało się pobrać wtyczki: $error';
  }

  @override
  String get deepLinkImportSuccess => 'Zaimportowano pomyślnie';

  @override
  String deepLinkImportFailed(String error) {
    return 'Import nie powiódł się: $error';
  }

  @override
  String get initialSetupSettingsHint =>
      'Wskazówka: Możesz otworzyć tę stronę konfiguracji w dowolnym momencie w Ustawieniach.';

  @override
  String get initialSetupGoToSettings => 'Przejdź do Ustawień';

  @override
  String get separateSims => 'Oddzielne karty SIM';

  @override
  String get separateSimsDesc =>
      'Włącz oddzielne reguły filtrowania dla każdej karty SIM';

  @override
  String get masterAndOverrides => 'Główna kontrola';

  @override
  String get masterAndOverridesDesc => 'Globalne ustawienia reguł';

  @override
  String get realtimeShieldActive => 'Realtime Shield Active';

  @override
  String get vipPrivilegeProgress => 'VIP Privilege Progress';

  @override
  String get communityThreatIntelligence => 'Community Threat Intelligence';

  @override
  String get consensusPassRate => 'Consensus Pass Rate';

  @override
  String get auditStreamLog => 'Audit Stream Log';

  @override
  String get responseLatency => 'Response Latency';

  @override
  String get scamFraud => 'Scam & Fraud';

  @override
  String get aiMarketing => 'AI Marketing';

  @override
  String get falsePositiveClean => 'False Positive Cleanup';

  @override
  String get liveStream => 'LIVE STREAM';

  @override
  String get ruleActionBreakdown => 'Rule Action Distribution';

  @override
  String get dualSimDistribution => 'Dual-SIM Interception Distribution';

  @override
  String get topTriggeredRules => 'Top Triggered Rules';

  @override
  String get peakHarassmentHours => 'Peak Harassment Hours';

  @override
  String get expectedCallTitle => 'Expected Call · Temporary Exemption';

  @override
  String expectedCallActiveDesc(String remaining) {
    return 'Temporarily allowing all unknown calls ($remaining remaining)';
  }

  @override
  String get expectedCallInactiveDesc =>
      'Temporarily exempt block rules while awaiting deliveries';

  @override
  String get expectedCallAddTile =>
      'Add \"Expected Call\" to Quick Settings Tile';

  @override
  String get duration15Min => '15 min';

  @override
  String get duration30Min => '30 min';

  @override
  String get duration1Hour => '1 hr';

  @override
  String get duration2Hours => '2 hrs';

  @override
  String get callRedirectionSettingsTitle =>
      'Call Redirection & Outbound Scam Protection';

  @override
  String get callRedirectionSettingsSubtitle =>
      'Protect against toll fraud, 3s timeout fallback & in-car mode';

  @override
  String get ruleStoreTitle => 'Rule Store';

  @override
  String get primaryRoleTitle => 'Primary';

  @override
  String get secondaryRoleTitle => 'Secondary';

  @override
  String get primaryRoleDescription =>
      'Acts as the primary hub, managing rules and synchronization.';

  @override
  String get secondaryRoleDescription =>
      'Acts as a secondary node, receiving rules and reporting state.';

  @override
  String get primaryPermissionHelp =>
      'Requires full permissions for call and SMS processing.';

  @override
  String get secondaryPermissionHelp =>
      'Requires sync and notification permissions only.';

  @override
  String get clusterOnboardingTitle => 'Device Cluster Setup';

  @override
  String get clusterOnboardingDescription =>
      'Configure your device role in the cluster for seamless cross-device synchronization.';

  @override
  String get backgroundOpacity => 'Background Opacity';

  @override
  String get timesUnit => 'times';

  @override
  String get participantCount => '%1\$d Participants';

  @override
  String get totalRules => 'Total Rules';

  @override
  String get incomingCallScenarioDescription =>
      'Incoming call scenario: Evaluates calls in real time. When a number matches a blocking rule or malicious label, the specified action is executed (e.g. hang up immediately, answer then hang up, or silence without ringing).';

  @override
  String get labelActionPolicySubtitle =>
      'Return different interception actions based on call labels';
}
