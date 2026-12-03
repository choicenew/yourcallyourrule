// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Burmese (`my`).
class AppLocalizationsMy extends AppLocalizations {
  AppLocalizationsMy([String locale = 'my']) : super(locale);

  @override
  String get aboutContactSubscription => 'About Contact Subscription';

  @override
  String get aboutLabels => 'About Labels';

  @override
  String get aboutPhoneSubscriptionRules => 'About Phone Subscription Rules';

  @override
  String get aboutSmsFilter => 'About SMS Filtering';

  @override
  String get aboutSmsSubscriptionRules => 'About SMS Subscription Rules';

  @override
  String get aboutSubtitle => 'Application version and legal information';

  @override
  String get aboutTitle => 'About';

  @override
  String get action => 'Action';

  @override
  String get actionAll => 'All';

  @override
  String get actionAllow => 'Allow';

  @override
  String get actionBlock => 'Block';

  @override
  String get actionFilterTitle => 'Filter by Action Type';

  @override
  String get actionFilterTooltip => 'Action Filter';

  @override
  String get actionNone => 'No Action';

  @override
  String get actionSilence => 'Silence';

  @override
  String actionTag(Object actionType) {
    return 'Action: $actionType';
  }

  @override
  String get actionType => 'Action Type';

  @override
  String get actionUnknown => 'Unknown';

  @override
  String get add => 'Add';

  @override
  String get addAllowedBlockedRule => 'Add Allow/Block Rule';

  @override
  String get addAllowSubscription => 'Add Allow Subscription';

  @override
  String get addBlockSubscription => 'Add Block Subscription';

  @override
  String get addContactButton => 'Add Contact';

  @override
  String addContactFailed(Object error) {
    return 'Failed to add contact: $error';
  }

  @override
  String get addedToFavorites => 'Added to favorite contacts';

  @override
  String get addLabel => 'Add Label';

  @override
  String get addLabelButton => 'Add Label';

  @override
  String addLabelFailed(Object error) {
    return 'Failed to add label: $error';
  }

  @override
  String get addName => 'Add Name';

  @override
  String get addNoneSubscription => 'Add None Subscription';

  @override
  String get addPhoneMark => 'Add Phone Mark';

  @override
  String get addPhoneNumberRule => 'Add Phone Number Rule';

  @override
  String get addPlugin => 'Add Plugin';

  @override
  String get addPluginFailed => 'Failed to add plugin';

  @override
  String addPluginFailedWithError(Object error) {
    return 'Failed to add plugin: $error';
  }

  @override
  String get addPluginFromLocalFile => 'Add Plugin from Local File';

  @override
  String get addPluginFromUrl => 'Add Plugin from URL';

  @override
  String get addRegexRule => 'Add Regex Rule';

  @override
  String get addRule => 'Add Rule';

  @override
  String addRuleFailed(Object error) {
    return 'Failed to add rule: $error';
  }

  @override
  String get addRuleTooltip => 'Add Rule';

  @override
  String get addSilenceSubscription => 'Add Silence Subscription';

  @override
  String get addSmsFilterRule => 'Add SMS Filter Rule';

  @override
  String get addSmsRule => 'Add SMS Rule';

  @override
  String get addSmsSubscription => 'Add SMS Subscription';

  @override
  String get addSubscription => 'Add Subscription';

  @override
  String get addSubscriptionButton => 'Add Subscription';

  @override
  String addSubscriptionFailed(Object error) {
    return 'Failed to add subscription: $error';
  }

  @override
  String get addSubscriptionTooltip => 'Add Subscription';

  @override
  String get addToBlacklist => 'Add to Blacklist';

  @override
  String get addToFavorites => 'Add to Favorites';

  @override
  String get addToRules => 'Add to Rules';

  @override
  String get addToWhitelist => 'Add to Whitelist';

  @override
  String get agent => 'Agent';

  @override
  String get all => 'All';

  @override
  String get allCallsTab => 'All';

  @override
  String get allow => 'Allow';

  @override
  String get allowAllAllowRules => 'Allow All Allow Rules';

  @override
  String get allowAllAllowRulesDesc => 'Allow calls from allow rules';

  @override
  String get allowAllBlacklistedNumbers => 'Allow All Blacklisted Numbers';

  @override
  String get allowAllBlockRules => 'Allow All Block Rules';

  @override
  String get allowAllBlockRulesDesc => 'Allow calls from block rules';

  @override
  String get allowAllowedNumbers => 'Allow Allowed Numbers';

  @override
  String get allowAllowedNumbersDesc => 'Allow calls from allowlist';

  @override
  String get allowBlock => 'Allow/Block';

  @override
  String get allowBlockedNumbers => 'Allow Blocked Numbers';

  @override
  String get allowBlockedNumbersDesc => 'Allow calls from blocklist';

  @override
  String get allowedBlockedRule => 'Allow/Block Rule';

  @override
  String get allowedBlockedRuleEditDialogTitle => 'Edit Allow/Block Rule';

  @override
  String get allowedBlockedRuleManagement => 'Allow/Block Rule Management';

  @override
  String get allowNonExceededNumbers => 'Allow Non-Exceeded Numbers';

  @override
  String get allowNonExceededNumbersDescription =>
      'Automatically allow numbers not exceeding the count threshold';

  @override
  String get allowRegexAllowRules => 'Allow Regex Allow Rules';

  @override
  String get allowRegexAllowRulesDesc =>
      'Enable regex pattern matching for allow rules';

  @override
  String get allowRegexAllowRulesDescription =>
      'Enable regex-based allow rules';

  @override
  String get allowRegexBlockRules => 'Allow Regex Block Rules';

  @override
  String get allowRegexBlockRulesDesc =>
      'Enable regex pattern matching for block rules';

  @override
  String get allowRegexBlockRulesDescription =>
      'Enable regex-based block rules';

  @override
  String get allowRule => 'Allow Rule';

  @override
  String get allowRules => 'Allow Rules';

  @override
  String get allPermissionsGranted => 'ခွင့်ပြုချက်အားလုံး ရရှိပါပြီ';

  @override
  String get allSettingsCompleted => 'ဆက်တင်များအားလုံး ပြီးစီးပါပြီ။';

  @override
  String allUpdateSuccess(Object count) {
    return 'အပ်ဒိတ်များအားလုံး ပြီးစီးပါပြီ ($count စည်းကမ်းချက်)';
  }

  @override
  String get answerThenHangup => 'ဖြေပြီး ခေါ်ဆိုမှု ရပ်ပါ';

  @override
  String get applicationSoftware => 'လျှောက်လွှာ ဆော့ဖ်ဝဲ';

  @override
  String get apply => 'လျှောက်ထားပါ';

  @override
  String get appName => 'သင်၏ခေါ်ဆိုမှု သင်၏စည်းမျဉ်း';

  @override
  String get authorizationFailedCheckCredentialsMessage =>
      'ခွင့်ပြုချက် ပျက်ကွက်ပါသည်: client ID နှင့် key ကို စစ်ဆေးပါ';

  @override
  String get authorizationFailedMessage => 'ခွင့်ပြုချက် ပျက်ကွက်ပါသည်';

  @override
  String get authorizationSuccessMessage => 'ခွင့်ပြုချက် အောင်မြင်ပါသည်';

  @override
  String get authorizeLoginButton => 'အကောင့်ဝင်ရန် ခွင့်ပြုပါ';

  @override
  String get automotiveIndustry => 'မော်တော်ကား လုပ်ငန်း';

  @override
  String get autoSyncLabel => 'အလိုအလျောက် ပင်ဆင်ပါ';

  @override
  String get autoUpdate => 'အလိုအလျောက် အပ်ဒိတ်';

  @override
  String get autoUpdateDescription =>
      'စာရင်းသွင်းမှုများအတွက် အလိုအလျောက် အပ်ဒိတ်ကြားကာလ သတ်မှတ်ပါ သို့မဟုတ် ကိုယ်တိုင် အပ်ဒိတ်လုပ်ပါ';

  @override
  String get autoUpdateSettings => 'အလိုအလျောက် အပ်ဒိတ် ဆက်တင်များ';

  @override
  String get autoUpdateSubtitle =>
      'စည်းမျဉ်းများနှင့် ပလပ်အင်များအတွက် အလိုအလျောက် အပ်ဒိတ်များကို စီမံပါ။';

  @override
  String get autoUpdateTitle => 'အလိုအလျောက် အပ်ဒိတ်';

  @override
  String get avatarBorderColor => 'အိုင်ကွန် အစွန်းအရောင်';

  @override
  String get avatarBorderSize => 'အိုင်ကွန် အစွန်း အထူ';

  @override
  String get avatarIconSizesSetting => 'အိုင်ကွန် & အိုင်ကွန် အရွယ်အစားများ';

  @override
  String get avatarPosition => 'အိုင်ကွန် အနေအထား';

  @override
  String get avatarSize => 'အိုင်ကွန် အရွယ်အစား';

  @override
  String axisPosition(Object axis) {
    return '$axis ၏ အနေအထား';
  }

  @override
  String get backgroundGradientSetting => 'နောက်ခံ ရေနွေးငွေ့';

  @override
  String get backup => 'နောက်သို့ ထားပါ';

  @override
  String get backupAndRestore => 'နောက်သို့ ထားပါ နှင့် ပြန်လည်ရယူပါ';

  @override
  String get backupAndRestoreSubtitle =>
      'လျှောက်လွှာ ဒေတာကို နောက်သို့ ထားပါ သို့မဟုတ် ပြန်လည်ရယူပါ။';

  @override
  String get backupAndRestoreTitle => 'နောက်သို့ ထားပါ & ပြန်လည်ရယူပါ';

  @override
  String get backupFailed => 'နောက်သို့ ထားပါ ပျက်ကွက်ပါသည်';

  @override
  String get backupSettings => 'နောက်သို့ ထားပါ ဆက်တင်များ';

  @override
  String get backupToCloud => 'Cloud သို့ နောက်သို့ ထားပါ';

  @override
  String backupToCloudFailed(Object error) {
    return 'Cloud သို့ နောက်သို့ ထားပါ ပျက်ကွက်ပါသည်: $error';
  }

  @override
  String get backupToCloudSuccess =>
      'Cloud သို့ အောင်မြင်စွာ နောက်သို့ ထားပါသည်';

  @override
  String get bank => 'ဘဏ်';

  @override
  String get basicInfo => 'အခြေခံ အချက်အလက်';

  @override
  String get basicRuleFilter => 'အခြေခံ စည်းမျဉ်း စစ်ထုတ်';

  @override
  String get basicRuleFiltering => 'အခြေခံ စည်းမျဉ်း စစ်ထုတ်ခြင်း';

  @override
  String get basicRuleFilteringExplanation =>
      '• အခြေခံ စည်းမျဉ်း စစ်ထုတ်ခြင်း: အနက်စာရင်း၊ အဖြူစာရင်းနှင့် regex ကို အခြေခံ၍ စစ်ထုတ်ခြင်း';

  @override
  String get basicRuleFilterSubtitle =>
      'အနက်စာရင်း/အဖြူစာရင်းနှင့် ပုံမှန်အသုံးအနှုန်းများကို အသုံးပြု၍ ခေါ်ဆိုမှုများကို စစ်ထုတ်ပါ။';

  @override
  String batchDeleteContactsConfirm(Object count) {
    return 'ရွေးချယ်ထားသော အဆက်အသွယ် $count ခုကို ဖျက်ရန် သေချာပါသလား။';
  }

  @override
  String batchDeleteLabelsConfirm(Object count) {
    return 'ရွေးချယ်ထားသော တံဆိပ် $count ခုကို ဖျက်ရန် သေချာပါသလား။';
  }

  @override
  String get blacklist => 'အနက်စာရင်း';

  @override
  String get blacklistingAndWhitelisting => 'အနက်စာရင်းနှင့် အဖြူစာရင်း';

  @override
  String get blackWhiteList => 'အနက်/အဖြူ စာရင်း';

  @override
  String get block => 'ပိတ်ပါ';

  @override
  String get blockCalls => 'ခေါ်ဆိုမှုများ ပိတ်ပါ';

  @override
  String get blocked => 'ပိတ်ဆို့ထားသည်';

  @override
  String get blockedCalls => 'ပိတ်ဆို့ထားသော ခေါ်ဆိုမှုများ';

  @override
  String get blockedCallsTitle => 'ပိတ်ဆို့ထားသော ခေါ်ဆိုမှုများ';

  @override
  String get blockedSpamCalls => 'ပိတ်ဆို့ထားသော Spam ခေါ်ဆိုမှုများ';

  @override
  String get blockingTrend => 'ပိတ်ဆို့မှု ခေတ်ရေစီးကြောင်း';

  @override
  String get blockInternationalCalls =>
      '+ သို့မဟုတ် 00 ဖြင့် မစတင်သော နံပါတ်များနှင့် ကိုက်ညီသည်';

  @override
  String get blockInternationalCallsTitle =>
      'နိုင်ငံတကာ ခေါ်ဆိုမှုများကို ပိတ်ဆို့ပါ';

  @override
  String get blockMobileNumbers =>
      '13-19 ဖြင့် မစတင်သော နံပါတ်များနှင့် ကိုက်ညီသည်';

  @override
  String get blockMobileNumbersTitle => 'မိုဘိုင်း နံပါတ်များကို ပိတ်ဆို့ပါ';

  @override
  String get blockPremiumRateNumbers =>
      '118 သို့မဟုတ် 120-190 ဖြင့် မစတင်သော နံပါတ်များနှင့် ကိုက်ညီသည်';

  @override
  String get blockPremiumRateNumbersTitle =>
      'ကြေးကြီး နံပါတ်များကို ပိတ်ဆို့ပါ';

  @override
  String get blockRule => 'ပိတ်ဆို့ရေး စည်းမျဉ်း';

  @override
  String get blockRules => 'ပိတ်ဆို့ရေး စည်းမျဉ်းများ';

  @override
  String get blockSpecificAreaCodes =>
      '0 + 2-3 ဂဏန်း ဖြင့် စတင်သော နံပါတ်များနှင့် ကိုက်ညီသည်';

  @override
  String get blockSpecificAreaCodesTitle => 'အထူး ဒေသကုတ်များကို ပိတ်ဆို့ပါ:';

  @override
  String get blockTypeAnalysisTitle =>
      'ပိတ်ဆို့မှု အမျိုးအစား ခွဲခြမ်းစိတ်ဖြာမှု';

  @override
  String get both => 'နှစ်ခုလုံး';

  @override
  String get bulkDelete => 'အစုလိုက် အဆက်အသွယ် ဖျက်ပါ';

  @override
  String get bulkDeleteContacts => 'အစုလိုက် အဆက်အသွယ် ဖျက်ပါ';

  @override
  String get bulkDeleteLabels => 'အစုလိုက် တံဆိပ် ဖျက်ပါ';

  @override
  String get call => 'ခေါ်ပါ';

  @override
  String get callback => 'ပြန်ခေါ်ပါ';

  @override
  String get callBlocking => 'ခေါ်ဆိုမှု ပိတ်ဆို့ခြင်း';

  @override
  String get callerIdApp => 'ခေါ်ဆိုသူ ID အက်ပ်';

  @override
  String get callerIdCustomizationTitle =>
      'ခေါ်ဆိုသူ ID ကို စိတ်ကြိုက်ပြုလုပ်ပါ';

  @override
  String get callerIdDisplayMode => 'Caller ID Display Mode';

  @override
  String callerIdMarkedByCount(Object count) {
    return 'Marked by $count';
  }

  @override
  String get callerIdPreview => 'Caller ID Preview';

  @override
  String get callFilterRules => 'Call Filter Rules';

  @override
  String get callFilterRulesDescription => 'Set basic rules for call filtering';

  @override
  String get callFilterSettings => 'Call Filter Settings';

  @override
  String get callFrequencyInterceptionSubtitle =>
      'Set call frequency limits and blocking rules';

  @override
  String get callFrequencyInterceptionTitle => 'Call Frequency Interception';

  @override
  String get callHistory => 'Call History';

  @override
  String get callHistoryInfoDesc =>
      'Here shows your call history, including incoming, outgoing and missed calls.';

  @override
  String get callHistoryInfoTitle => 'Call History';

  @override
  String get callHistoryTab => 'Call History';

  @override
  String get callScreeningPermission => 'Call Screening Permission';

  @override
  String get callScreeningPermissionDescription =>
      'Used to screen and block spam calls.';

  @override
  String get callScreeningPermissionNotGranted =>
      'Call screening permission not granted, may affect app functionality.';

  @override
  String get callStatistics => 'Call Statistics';

  @override
  String get callTypeAnswered => 'Answered';

  @override
  String get callTypeBlocked => 'Blocked';

  @override
  String get callTypeIconColor => 'Call Type Icon Color';

  @override
  String get callTypeMissed => 'Missed Call';

  @override
  String get callTypeOutgoing => 'Outgoing';

  @override
  String get callTypePosition => 'Call Type Position';

  @override
  String get callTypeUnknown => 'Unknown';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get carRental => 'Car Rental';

  @override
  String get carrier => 'Carrier';

  @override
  String get carrierColor => 'Carrier Color';

  @override
  String get carrierFontSize => 'Carrier Font Size';

  @override
  String get carrierPosition => 'Carrier Position';

  @override
  String get changeLabel => 'Change Label';

  @override
  String changePluginStatusFailed(Object error) {
    return 'Failed to change plugin status: $error';
  }

  @override
  String changeSubscriptionStatusFailed(Object error) {
    return 'Failed to change subscription status: $error';
  }

  @override
  String get charity => 'Charity';

  @override
  String get chartOneWeekAgo => '1 week ago';

  @override
  String get chartThreeDaysAgo => '3 days ago';

  @override
  String get chartToday => 'Today';

  @override
  String get checkFileFormat => 'Please check file format or permissions';

  @override
  String checkPermissionFailed(Object error) {
    return 'Failed to check permissions: $error';
  }

  @override
  String get chooseDefaultInterceptAction =>
      'Choose the default intercept action';

  @override
  String get clearFilter => 'Clear Filter';

  @override
  String get clearLabelFilterButton => 'Clear Label Filter';

  @override
  String get closeButton => 'Close';

  @override
  String get cloudSync => 'Cloud Sync';

  @override
  String get cloudSyncAndBackupTitle => 'Cloud Sync & Backup';

  @override
  String get cloudSyncSettingsSubtitle =>
      'Configure WebDAV, OneDrive and Google Drive';

  @override
  String get cloudSyncSettingsTitle => 'Cloud Sync Settings';

  @override
  String get cloudSyncTitle => 'Cloud Sync';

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
  String get collection => 'Debt Collection';

  @override
  String get colorPickerTitle => 'Choose Color';

  @override
  String get configManagement => 'Configuration Management';

  @override
  String get configUpdated => 'Configuration updated';

  @override
  String get configurationAdvice =>
      'Through proper configuration, you can set different filtering strategies for work and personal SIM cards.';

  @override
  String get configureBackupOptions => 'Configure Backup Options';

  @override
  String get configureCloudSyncService => 'Configure Cloud Sync Service';

  @override
  String get configureCloudSyncServiceMessage =>
      'Please configure a cloud sync service to enable multi-device synchronization.';

  @override
  String get configureSimCardFilterRules => 'Configure SIM Card Filter Rules';

  @override
  String get confirm => 'Confirm';

  @override
  String get confirmButton => 'Confirm';

  @override
  String get confirmDelete => 'Confirm Delete';

  @override
  String confirmDeleteLabel(Object name) {
    return 'Are you sure you want to delete label \"$name\"';
  }

  @override
  String confirmDeletePlugin(Object name) {
    return 'Are you sure you want to delete plugin \"$name\"?';
  }

  @override
  String confirmDeletePlugins(Object count) {
    return 'Are you sure you want to delete $count plugins?';
  }

  @override
  String get confirmDeleteRuleMessage =>
      'Are you sure you want to delete this rule? This action cannot be undone.';

  @override
  String get confirmDeleteSmsFilterRule =>
      'Are you sure you want to delete this SMS filter rule?';

  @override
  String get confirmDeleteSmsRule =>
      'Are you sure you want to delete this SMS rule?';

  @override
  String confirmDeleteSubscriptions(String name) {
    return 'Are you sure you want to delete $name?';
  }

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get connectedStatus => 'Connected';

  @override
  String get connectionFailedCheckCredentialsMessage =>
      'Connection failed: Please check server address, username, and password';

  @override
  String get connectionFailedMessage => 'Connection failed';

  @override
  String get connectionStatusLabel => 'Connection Status';

  @override
  String get connectionSuccessMessage => 'Connection successful';

  @override
  String get contactAddSuccess => 'Contact added successfully';

  @override
  String get contactDeleted => 'Contact deleted';

  @override
  String get contactNameLabel => 'Name';

  @override
  String get contactNotFound => 'Contact not found';

  @override
  String get contacts => 'contacts';

  @override
  String contactsDeleted(Object count) {
    return 'Deleted $count contacts';
  }

  @override
  String get contactsManagement => 'Contacts Management';

  @override
  String get contactsPermission => 'Contacts Permission';

  @override
  String get contactsPermissionDescription => 'Used to identify contact calls.';

  @override
  String get contactsTab => 'Contacts';

  @override
  String get contactSubscriptionDescription =>
      'Subscribe to contact lists via URL, automatically update contact information and labels. Supports JSON format data.';

  @override
  String get contactUpdateSuccess => 'Contact updated successfully';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get content => 'Content';

  @override
  String get contentRegex => 'Content Regex';

  @override
  String get countColor => 'Count Color';

  @override
  String get countFontSize => 'Count Font Size';

  @override
  String get countPosition => 'Count Position';

  @override
  String get country => 'Country';

  @override
  String get countryNameColor => 'Country Name Color';

  @override
  String get countryNameFontSize => 'Country Name Font Size';

  @override
  String get countryRegionNamePosition => 'Country/Region Name Position';

  @override
  String get countThresholdDescription =>
      'Set the minimum count threshold required to trigger filtering actions';

  @override
  String get countThresholdLabel => 'Count Threshold';

  @override
  String get createdRules => 'Created Rules';

  @override
  String get csvFormat => 'CSV Format';

  @override
  String get currentDeviceLabel => 'Current Device Label';

  @override
  String get currentDeviceTitle => 'Current Device';

  @override
  String get currentLanguage => 'Current Language';

  @override
  String get customerService => 'Customer Service';

  @override
  String get dashboardTab => 'Dashboard';

  @override
  String get dataAnalysis => 'Data Analysis';

  @override
  String dataLoadFailure(Object error) {
    return 'Data load failed: $error';
  }

  @override
  String dataLoadingFailed(Object error) {
    return 'Failed to load data: $error';
  }

  @override
  String get dataMigration => 'Data Migration';

  @override
  String get dataMigrationDescription =>
      'This feature allows you to transfer all your data between devices. Currently, you can use the backup and restore features to manually migrate your data.';

  @override
  String get dataSourceReminder => 'Data Source Reminder';

  @override
  String days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String daysVip(Object days) {
    return '$days Days VIP';
  }

  @override
  String get debtCollection => 'Debt Collection';

  @override
  String get delete => 'Delete';

  @override
  String get deleteButton => 'Delete';

  @override
  String get deleteContact => 'Delete Contact';

  @override
  String deleteContactConfirm(Object name) {
    return 'Are you sure you want to delete $name?';
  }

  @override
  String deleteFailed(Object error) {
    return 'Delete failed: $error';
  }

  @override
  String get deleteLabel => 'Delete Label';

  @override
  String deleteLabelFailed(Object error) {
    return 'Failed to delete label: $error';
  }

  @override
  String get deletePlugin => 'Delete Plugin';

  @override
  String deletePluginFailed(Object error) {
    return 'Failed to delete plugin: $error';
  }

  @override
  String get deletePlugins => 'Delete Plugins';

  @override
  String deletePluginsFailed(Object error) {
    return 'Failed to delete plugins: $error';
  }

  @override
  String get deleteRule => 'Delete Rule';

  @override
  String deleteRuleFailed(Object error) {
    return 'Delete failed: $error';
  }

  @override
  String get deleteSelected => 'Delete Selected';

  @override
  String get deleteSubscription => 'Delete Subscription';

  @override
  String deleteSubscriptionConfirm(Object name) {
    return 'Are you sure you want to delete subscription \"$name\"?';
  }

  @override
  String deleteSubscriptionFailed(Object error) {
    return 'Failed to delete subscription: $error';
  }

  @override
  String get deleteSuccess => 'Delete successful';

  @override
  String get delivery => 'Delivery';

  @override
  String get deviceIDLabel => 'Device ID';

  @override
  String get deviceManagementSubtitle => 'Manage multi-device synchronization';

  @override
  String get deviceManagementTitle => 'Device Management';

  @override
  String get deviceModelLabel => 'Device Model';

  @override
  String get deviceName => 'Device Name';

  @override
  String get deviceNameLabel => 'Device Name';

  @override
  String get deviceRenamedSuccessfullyMessage => 'Device renamed successfully';

  @override
  String get devicesSynchronizedSuccessfullyMessage =>
      'Devices synchronized successfully';

  @override
  String get deviceUnregisteredSuccessfullyMessage =>
      'Device unregistered successfully';

  @override
  String get dialogTitle => 'Regex Pattern Explanation';

  @override
  String get differentFromLocalCounter =>
      'This feature is different from the local counter filter, as it focuses on repeated call patterns in a short time rather than long-term marking counts.';

  @override
  String get disabled => 'Disabled';

  @override
  String get disabledStatus => 'Disabled';

  @override
  String get disableGlobalPlugins => 'Disable global plugins';

  @override
  String get disconnectButton => 'Disconnect';

  @override
  String get disconnectedMessage => 'Disconnected';

  @override
  String get disconnectedStatus => 'Disconnected';

  @override
  String get disconnectFailedMessage => 'Disconnect failed';

  @override
  String get done => 'Done';

  @override
  String get dualSimAdvice =>
      'This feature is particularly useful for dual-SIM phones to set different filtering strategies for work and personal SIM cards.';

  @override
  String get earlier => 'Earlier';

  @override
  String get ecommerce => 'Ecommerce';

  @override
  String get edit => 'Edit';

  @override
  String get editContact => 'Edit Contact';

  @override
  String get editLabel => 'Edit Label';

  @override
  String get editPhoneRule => 'Edit Phone Rule';

  @override
  String get editRule => 'Edit Rule';

  @override
  String get education => 'Education';

  @override
  String get elementPositionsSetting => 'Element Positions';

  @override
  String get email => 'Email';

  @override
  String get enableCallFilter => 'Enable Call Filter';

  @override
  String get enableCallFilterDescription =>
      'When enabled, incoming calls are checked against the rule list below. Call filtering rules are not synchronized between devices by default.';

  @override
  String get enabled => 'Enabled';

  @override
  String get enabledStatus => 'Enabled';

  @override
  String get enableEncryption => 'Enable Encryption';

  @override
  String get enableEncryptionDescription => 'Encrypt backup files';

  @override
  String get enableGlobalPlugins => 'Enable global plugins';

  @override
  String get enableLocalCountFilter => 'Enable Local Count Filter';

  @override
  String get enableLocalCountFilterDescription =>
      'Automatically filter spam calls based on call marking count';

  @override
  String get enableLocalNotification => 'Use Local Notification';

  @override
  String get enableLocalNotificationDescription =>
      'When enabled, notifications for filtered messages will be displayed on the device';

  @override
  String get enableLocationSummary => 'Location';

  @override
  String get enableMuteRules => 'Enable Mute Rules';

  @override
  String get enableMuteRulesDesc =>
      'Apply mute interception rules configuration';

  @override
  String get enableNoneActionRules => 'Enable None Action Rules';

  @override
  String get enableNoneActionRulesDesc =>
      'Allow rule configurations with no interception actions';

  @override
  String get enableRemoteNumberFilter => 'Enable Remote Number Filter';

  @override
  String get enableRemoteNumberFilterDescription =>
      'Use remote database to filter numbers';

  @override
  String get enableRule => 'Enable Rule';

  @override
  String get enableSmsFilter => 'Enable SMS Filtering';

  @override
  String get enableSmsFilterDescription =>
      'When enabled, messages will be automatically filtered according to the rules';

  @override
  String get enableTimeInterception => 'Enable Time Interception';

  @override
  String get enableTimeInterceptionDescription =>
      'Intercept repeated calls within a short time';

  @override
  String get enableTimeInterceptor => 'Enable Time Interceptor';

  @override
  String get endCallImmediately => 'End call immediately';

  @override
  String get endColor => 'End Color';

  @override
  String get endDate => 'End Date';

  @override
  String get enhancedFilterInstructionsTitle => 'Enhanced Filter System';

  @override
  String get enhancedFilterSettings => 'Enhanced Filter Settings';

  @override
  String get enhancedFilterSettingsTitle => 'Enhanced Filter Settings';

  @override
  String get enhancedFilterSystemDescription =>
      'The enhanced filter system supports both global rules and per-SIM card filtering configurations.';

  @override
  String get enterBothPhoneNumberAndRegexPatternMessage =>
      'Please enter both phone number and regex pattern.';

  @override
  String get enterContactName => 'Please enter contact name';

  @override
  String get enterDeviceName => 'Enter Device Name';

  @override
  String get enterEmailOptional => 'Please enter email (optional)';

  @override
  String get enterEncryptionPasswordHint => 'Enter encryption password';

  @override
  String get enterIconCode => 'Enter icon code';

  @override
  String get enterName => 'Enter contact name';

  @override
  String get enterNewDeviceNameHint => 'Enter a new name for this device';

  @override
  String get enterPasswordAgain => 'Enter Password Again';

  @override
  String get enterPhoneNumber => 'Enter phone number';

  @override
  String get enterPhoneNumberHint => 'Enter phone number to test';

  @override
  String get enterPhoneNumberMultiple =>
      'Please enter phone number, multiple numbers separated by commas';

  @override
  String get enterPhoneNumberToStartSearch =>
      'Enter phone number to start search';

  @override
  String get enterPhoneNumberToVerify => 'Enter phone number to verify';

  @override
  String get enterPluginName => 'Enter Plugin Name';

  @override
  String get enterPluginUrl => 'Enter plugin URL address';

  @override
  String get enterRegexHint => 'Enter regex pattern';

  @override
  String get enterRuleNameAndPatternMessage =>
      'Please enter both rule name and regex pattern.';

  @override
  String get enterRuleNameHint => 'Enter rule name';

  @override
  String get enterSearchContent => 'Please enter search content';

  @override
  String get enterSubscriptionName => 'Enter subscription name';

  @override
  String get enterSubscriptionUrl => 'Enter subscription URL';

  @override
  String get enterSyncFolderNameHint =>
      'Please enter sync folder name (default: NotificationManager)';

  @override
  String get entertainment => 'Entertainment';

  @override
  String get enterValidNameAndUrl => 'Please enter valid name and URL';

  @override
  String get enterValidUrl => 'Please enter a valid URL';

  @override
  String get enterVersion => 'Enter Version';

  @override
  String get enterWebDAVPasswordHint => 'Please enter WebDAV password';

  @override
  String get enterWebDAVServerAddressHint =>
      'Please enter WebDAV server address';

  @override
  String get enterWebDAVUsernameHint => 'Please enter WebDAV username';

  @override
  String errorOccurredMessage(Object error) {
    return 'An error occurred: $error';
  }

  @override
  String errorRenamingDeviceMessage(Object error) {
    return 'Error renaming device: $error';
  }

  @override
  String errorSynchronizingDevicesMessage(Object error) {
    return 'Error synchronizing devices: $error';
  }

  @override
  String errorUnregisteringDeviceMessage(Object error) {
    return 'Error unregistering device: $error';
  }

  @override
  String get exampleBlock400Prefix => 'e.g. Block 400 prefix numbers';

  @override
  String get exampleBlockMarketingSms => 'e.g. Block marketing SMS';

  @override
  String get exampleContentRegexHint => 'Example Content Regex';

  @override
  String get exampleCouponPromotionDiscount =>
      'e.g. .*(coupon|promotion|discount).*';

  @override
  String get exampleFamilyFriends => 'e.g. Family, Friends, etc.';

  @override
  String get examplePhoneNumber => 'e.g. 10086, 12345, etc.';

  @override
  String get exampleRegex400Prefix => 'Example regex for 400 prefix';

  @override
  String get exampleSenderRegexHint => 'Example';

  @override
  String get exchange => 'Exchange';

  @override
  String get exchangeNow => 'Exchange Now';

  @override
  String get exchangeVip => 'Exchange VIP';

  @override
  String expiryTime(Object time) {
    return 'Expiry time: $time';
  }

  @override
  String get export => 'Export';

  @override
  String get exportAllApplicationSettings => 'Export all application settings';

  @override
  String get exportAllRuleConfigurations => 'Export All Rule Configurations';

  @override
  String get exportConfig => 'Export Configuration';

  @override
  String get exportContacts => 'Export Contacts';

  @override
  String get exportData => 'Export Data';

  @override
  String get exportFailed => 'Export failed';

  @override
  String get exportFailure => 'Failed to export configuration';

  @override
  String get exportFeatureComingSoon => 'Export feature coming soon';

  @override
  String get exportLabels => 'Export Labels';

  @override
  String exportLabelsFailed(Object error) {
    return 'Failed to export labels: $error';
  }

  @override
  String get exportPluginList => 'Export Plugin List';

  @override
  String exportPluginListFailed(Object error) {
    return 'Failed to export plugin list: $error';
  }

  @override
  String get exportRules => 'Export Rules';

  @override
  String get exportSmsRules => 'Export SMS Rules';

  @override
  String get exportStatisticsData => 'Export Statistics Data';

  @override
  String get exportSuccesslly => 'Configuration exported successfully';

  @override
  String failedToAddRule(Object error) {
    return 'Failed to add rule: $error';
  }

  @override
  String failedToAddSmsSubscription(Object error) {
    return 'Failed to add SMS subscription: $error';
  }

  @override
  String failedToBackupSettings(Object error) {
    return 'Failed to backup settings: $error';
  }

  @override
  String get failedToDecryptBackupFile => 'Failed to decrypt backup file';

  @override
  String failedToDeleteSmsRule(Object error) {
    return 'Failed to delete SMS rule: $error';
  }

  @override
  String failedToExportRules(Object error) {
    return 'Failed to export rules: $error';
  }

  @override
  String failedToGetCallerIdInfo(Object error) {
    return 'Failed to get caller ID information: $error';
  }

  @override
  String failedToImportRules(Object error) {
    return 'Failed to import rules: $error';
  }

  @override
  String get failedToRestoreSettings => 'Failed to restore settings';

  @override
  String failedToRestoreSettingsWithError(Object error) {
    return 'Failed to restore settings: $error';
  }

  @override
  String failedToToggleRuleStatus(Object error) {
    return 'Failed to toggle rule status: $error';
  }

  @override
  String get favoriteContacts => 'Favorite Contacts';

  @override
  String get featureAddRules => '• Add phone number specific rules';

  @override
  String get featureCenter => 'Feature Center';

  @override
  String get featureEnableDisable =>
      '• Enable/disable different filters per SIM';

  @override
  String get featureListTitle => 'Features:';

  @override
  String get featureManageRules => '• Manage rule lists per SIM';

  @override
  String get features => 'Features';

  @override
  String get fetchingCallerIdInfo => 'Fetching caller ID information...';

  @override
  String fileSavedTo(Object path) {
    return 'File saved to: $path';
  }

  @override
  String get filter => 'Filter';

  @override
  String get filterByLabel => 'Filter by Label';

  @override
  String get filterControlPanelTitle => 'Filter Control Panel';

  @override
  String get filterControlSubtitle => 'Manage on/off status of all filters';

  @override
  String get filterControlTitle => 'Filter Control';

  @override
  String get filtered => 'Filtered';

  @override
  String get filterExplanation => 'Filter Explanation';

  @override
  String get filterManagement => 'Filter Management';

  @override
  String get filterName => 'Filter Name';

  @override
  String get filterPriorityNote =>
      'Note: There are priority relationships between filters, please refer to the help documentation for details';

  @override
  String get filterSettings => 'Filter Settings';

  @override
  String get filterSettingsTitle => 'Filter Settings';

  @override
  String get filterSMS => 'Filter SMS';

  @override
  String get filterToggleInstructions =>
      'Enable or disable filters for this SIM slot:';

  @override
  String filterToggleStatus(Object status, Object filterName) {
    return '$status filter: $filterName';
  }

  @override
  String get filterType => 'Filter Type';

  @override
  String get financial => 'Financial';

  @override
  String get flexibleCombinationFeature =>
      '• Flexible Combinations: Enable/disable filters per SIM slot';

  @override
  String get fontSizesSetting => 'Font Sizes';

  @override
  String foundRules(Object count) {
    return 'Found $count rules';
  }

  @override
  String get fraudAlert => 'FRAUD ALERT - Hang up the call';

  @override
  String get fraudScamLikely => 'Fraud Scam Likely';

  @override
  String get free => 'Free';

  @override
  String get functionSettingsTitle => 'Function Settings';

  @override
  String generalUpdateFailure(Object error) {
    return 'Update failed: $error';
  }

  @override
  String get getFree => 'Get Free';

  @override
  String get github => 'GitHub';

  @override
  String get globalFilterDescription =>
      'Configure global filters for all SIM cards:';

  @override
  String get globalFilterFeature =>
      '• Global Filters: Basic rules for all incoming calls';

  @override
  String get globalFilterSettings => 'Global Filter Settings';

  @override
  String get globalSettings => 'Global Settings';

  @override
  String get googleDriveAuthDescription =>
      'Authorize using system-configured Google Drive client ID and key';

  @override
  String get googleDriveConfigTitle => 'Google Drive Configuration';

  @override
  String get government => 'Government';

  @override
  String get granted => 'Granted';

  @override
  String get grantNecessaryPermissions => 'Grant Necessary Permissions';

  @override
  String get grantPermissions => 'Grant Permissions';

  @override
  String get headhunter => 'Headhunter';

  @override
  String get height => 'Height';

  @override
  String get homeTab => 'Home';

  @override
  String get howItWorksPoint1 =>
      '• The system will automatically allow calls from the same number within the set time window';

  @override
  String get howItWorksPoint2 =>
      '• Shorter time windows result in stricter interception; longer time windows result in looser interception';

  @override
  String get howItWorksPoint3 =>
      '• The system checks call logs to determine if it\'s a repeated call';

  @override
  String get howItWorksTitle => 'How It Works:';

  @override
  String get iconCodeOptional => 'Icon Code (Optional)';

  @override
  String get iconSize => 'Icon Size';

  @override
  String get import => 'Import';

  @override
  String get important => 'Important';

  @override
  String get importConfig => 'Import Configuration';

  @override
  String get importContacts => 'Import Contacts';

  @override
  String get importExportContacts => 'Import/Export Contacts';

  @override
  String get importExportContactsTooltip => 'Import/Export Contacts';

  @override
  String get importExportRules => 'Import/Export Rules';

  @override
  String importFailed(Object error) {
    return 'Import failed: $error';
  }

  @override
  String get importFailure => 'Failed to import configuration';

  @override
  String get importFeatureComingSoon => 'Import feature coming soon';

  @override
  String get importLabels => 'Import Labels';

  @override
  String importLabelsFailed(Object error) {
    return 'Failed to import labels: $error';
  }

  @override
  String get importPluginList => 'Import Plugin List';

  @override
  String importPluginListFailed(Object error) {
    return 'Failed to import plugin list: $error';
  }

  @override
  String importPluginSuccess(Object count) {
    return 'Successfully imported $count plugins';
  }

  @override
  String get importRuleConfigurationsFromFile =>
      'Import Rule Configurations from File';

  @override
  String get importRules => 'Import Rules';

  @override
  String get importSuccess => 'Import successful';

  @override
  String get incomingCallInterceptAction => 'Incoming Call Intercept Action';

  @override
  String get incorrectPassword => 'Incorrect password';

  @override
  String get initializing => 'Initializing';

  @override
  String get installed => 'Installed';

  @override
  String get insufficientMarks => 'Insufficient Marks';

  @override
  String get insurance => 'Insurance';

  @override
  String get interceptAction => 'Intercept Action';

  @override
  String get interceptionActionSettingsSubtitle =>
      'Set how blocked calls are handled';

  @override
  String get interceptionActionSettingsTitle => 'Interception Action Settings';

  @override
  String get interceptionTimeInterval => 'Interception Time Interval';

  @override
  String get internet => 'Internet';

  @override
  String intervalSetSuccess(Object service, Object days) {
    return '$service update interval set to $days days';
  }

  @override
  String get invalidContentRegex => 'Invalid content regex';

  @override
  String get invalidLabel => 'Invalid label';

  @override
  String get invalidRegexPattern => 'Invalid regex pattern';

  @override
  String get invalidSenderRegex => 'Invalid sender regex';

  @override
  String get joinTheTelegramChannelAndGroupForMoreInfo =>
      'Join the Telegram Channel and Group for More Info';

  @override
  String get jsonFormat => 'JSON Format';

  @override
  String get keepAllVersions => 'Keep All Versions';

  @override
  String get keepAllVersionsDescription =>
      'Keep all historical versions of each backup';

  @override
  String get label => 'Label';

  @override
  String labelAddedSuccessfully(Object name) {
    return 'Label \"$name\" added successfully';
  }

  @override
  String get labelCategories => 'Label Categories';

  @override
  String get labelDeleted => 'Label deleted';

  @override
  String get labelDescription =>
      'Labels help you better manage contacts, add custom labels to phone numbers for easy identification of calls and messages.';

  @override
  String get labelFilterTooltip => 'Label Filter';

  @override
  String get labelIconColor => 'Label Icon Color';

  @override
  String get labelManagement => 'Label Management';

  @override
  String get labelNotFound => 'Label not found';

  @override
  String get labels => 'Labels';

  @override
  String get labelsColor => 'Labels Color';

  @override
  String labelsDeleted(Object count) {
    return '$count labels deleted';
  }

  @override
  String get labelsExportedSuccessfully => 'Labels exported successfully';

  @override
  String get labelsFontSize => 'Labels Font Size';

  @override
  String labelsImportedSuccessfully(Object count) {
    return 'Successfully imported $count labels';
  }

  @override
  String get labelsPosition => 'Labels Position';

  @override
  String labelTag(Object labelId) {
    return 'Label: $labelId';
  }

  @override
  String labelUpdateFailed(Object error) {
    return 'Failed to update label: $error';
  }

  @override
  String get labelUpdateSuccess => 'Label \"\$labelText\" updated successfully';

  @override
  String get languageSettings => 'Language Settings';

  @override
  String get languageSettingsSubtitle => 'Change application display language';

  @override
  String get languageSettingsTitle => 'Language Settings';

  @override
  String get lastSyncLabel => 'Last Sync';

  @override
  String lastUpdated(Object date) {
    return 'Last updated: $date';
  }

  @override
  String get lifetimeMembership => 'Lifetime Membership';

  @override
  String get lifetimeMembershipDescription =>
      'One-time purchase, permanently unlock all premium features and future updates';

  @override
  String loadContactsFailed(Object error) {
    return 'Failed to load contacts: $error';
  }

  @override
  String get loadDataFailed => 'Failed to load data';

  @override
  String get loading => 'Loading...';

  @override
  String get loadingTags => 'Loading tags...';

  @override
  String loadLabelFailed(Object error) {
    return 'Failed to load labels: $error';
  }

  @override
  String loadLabelsFailed(Object error) {
    return 'Failed to load labels: $error';
  }

  @override
  String loadMarkCountFailed(Object error) {
    return 'Failed to load marked phone numbers: $error';
  }

  @override
  String loadMarkedPhonesFailed(Object error) {
    return 'Failed to load marked phones: $error';
  }

  @override
  String loadPluginsFailed(Object error) {
    return 'Failed to load plugins: $error';
  }

  @override
  String loadSettingsFailed(Object error) {
    return 'Failed to load settings: $error';
  }

  @override
  String loadSmsRulesFailed(Object error) {
    return 'Failed to load SMS rules: $error';
  }

  @override
  String get loadStatusFailedMessage => 'Failed to load status';

  @override
  String loadSubscriptionsFailed(Object error) {
    return 'Failed to load subscriptions: $error';
  }

  @override
  String get loan => 'Loan';

  @override
  String get localCounterFilter => 'Local Counter Filter';

  @override
  String get localCounterFilterSubtitle =>
      'Automatically filter spam calls based on call frequency';

  @override
  String get localCountFilter => 'Local Count Filter';

  @override
  String get localCountFilterDescription =>
      'Intercept frequent calls based on local number counts';

  @override
  String get localCountFilterExplanationContent =>
      'The local count filter analyzes call history records to automatically identify and block frequent spam calls.';

  @override
  String get localCountFilterExplanationTitle =>
      'Local Count Filter Explanation';

  @override
  String get localCountFilterHowItWorksPoint1 =>
      '• Determine whether to block based on the number\'s count value';

  @override
  String get localCountFilterHowItWorksPoint2 =>
      '• When a number\'s count exceeds the set threshold, you can choose to automatically block it';

  @override
  String get localCountFilterHowItWorksPoint3 =>
      '• You can selectively allow numbers that don\'t exceed the threshold';

  @override
  String get localCountFilterHowItWorksPoint4 =>
      '• You can choose whether to record all query logs';

  @override
  String get localCountFiltering => 'Local Count Filtering';

  @override
  String get localCountFilteringExplanation =>
      '• Local Count Filtering: Filtering rules based on local marking count';

  @override
  String get localCountFilterSettings => 'Local Count Filter Settings';

  @override
  String get localCountFilterUseCases =>
      'This filter is particularly suitable for identifying auto-dialed spam calls and marketing calls.';

  @override
  String get localFilterSettings => 'Local Filter Settings';

  @override
  String get localNotificationDisabled => 'Local notification disabled';

  @override
  String get localNotificationEnabled => 'Local notification enabled';

  @override
  String get localServices => 'Local Services';

  @override
  String get locationColor => 'Location Color';

  @override
  String get locationFontSize => 'Location Font Size';

  @override
  String get locationIconColor => 'Location Icon Color';

  @override
  String get locationPosition => 'Location Position';

  @override
  String get logAllLocalQueries => 'Log All Local Queries';

  @override
  String get logAllLocalQueriesDescription =>
      'Record logs for all local number queries';

  @override
  String get logAllRemoteQueries => 'Log All Remote Queries';

  @override
  String get logAllRemoteQueriesDescription =>
      'Record all remote number query operations';

  @override
  String get manage => 'Manage Contacts';

  @override
  String get manageFavoriteContacts => 'Manage Favorite Contacts';

  @override
  String get manageFilterRules => 'Manage Filter Rules';

  @override
  String get manageFilterRulesDescription =>
      'Add, edit, or delete SMS filter rules';

  @override
  String get markCounts => 'Mark Counts';

  @override
  String get markCount => 'Mark Count';

  @override
  String markedByCount(Object count) {
    return 'Marked by $count';
  }

  @override
  String get markedPhonesList => 'Marked Phone Numbers';

  @override
  String get markExchange => 'Mark Exchange';

  @override
  String get markPhone => 'Mark Phone Number';

  @override
  String markPhoneFailed(Object error) {
    return 'ဖုန်းနံပါတ် မှတ်သားရန် ပျက်ကွက်သည်: $error';
  }

  @override
  String get markPhoneManagementTitle =>
      'ဖုန်းနံပါတ် မှတ်သားမှု စီမံခန့်ခွဲမှု';

  @override
  String get markPhoneSuccess => 'ဖုန်းနံပါတ် အောင်မြင်စွာ မှတ်သားခဲ့သည်';

  @override
  String get matchFailedMessage => 'ကိုက်ညီမှု မအောင်မြင်ပါ။';

  @override
  String get matchNumbersWithSpecialCharacters =>
      'အထူး အက္ခရာများဖြင့် နံပါတ်ကိုက်ညီခြင်း';

  @override
  String get matchNumbersWithSpecialCharactersTitle =>
      'အထူး အက္ခရာများဖြင့် နံပါတ်ကိုက်ညီပါ:';

  @override
  String get matchSpecificDigitPatterns => 'XXX-XXXX-XXXX ပုံစံကို ကိုက်ညီသည်';

  @override
  String get matchSpecificDigitPatternsTitle =>
      'တိကျသော နံပါတ်ပုံစံများကို ကိုက်ညီပါ:';

  @override
  String get matchSuccessfulMessage => 'ကိုက်ညီမှု အောင်မြင်ပါသည်။';

  @override
  String get medical => 'ဆေးဘက်ဆိုင်ရာ';

  @override
  String get membershipPrivileges => 'အသင်းဝင် အခွင့်အရေးများ';

  @override
  String get migrationTool => 'ပြောင်းရွှေ့ရေး ကိရိယာ';

  @override
  String get minutes => 'မိနစ်';

  @override
  String get month => 'လ';

  @override
  String get monthly => 'လစဉ်';

  @override
  String get monthlyCallCount => 'လစဉ် ခေါ်ဆိုမှုများ';

  @override
  String get monthlyMembership => 'လစဉ် အသင်းဝင်';

  @override
  String get monthlyMembershipDescription =>
      'ပရီမီယံ အင်္ဂါရပ်အားလုံးကို လော့ခ်ဖွင့်ပါ၊ လစဉ် အလိုအလျောက် ပြန်လည်သက်တမ်းတိုးပါ';

  @override
  String get monthlyTotal => 'လစဉ် စုစုပေါင်း';

  @override
  String get moreOptions => 'နောက်ထပ် ရွေးချယ်စရာများ';

  @override
  String get mute => 'အသံတိတ်';

  @override
  String get name => 'အမည်';

  @override
  String get nameAndPhoneNumberCannotBeEmpty =>
      'အမည်နှင့် ဖုန်းနံပါတ်ကို လုံးဝ မလွတ်ထားရ';

  @override
  String get nameColor => 'အမည် အရောင်';

  @override
  String get nameFontSize => 'အမည် ဖောင့်အရွယ်အစား';

  @override
  String get namePosition => 'အမည် တည်နေရာ';

  @override
  String get nameUnknown => 'အမည်: မသိပါ';

  @override
  String get nextStep => 'နောက်တစ်ခု';

  @override
  String get noAction => 'အရေးယူမှု မရှိပါ';

  @override
  String get noActionRules => 'အရေးယူမှု မရှိသော စည်းမျဉ်းများ';

  @override
  String get noActiveCloudSyncServiceMessage =>
      'တက်ကြွသော Cloud Sync ဝန်ဆောင်မှု မရှိပါ';

  @override
  String get noCallRecords => 'ခေါ်ဆိုမှု မှတ်တမ်း မရှိပါ';

  @override
  String get noContactsYet => 'အဆက်အသွယ် မရှိသေးပါ';

  @override
  String get noData => 'အချက်အလက် မရှိပါ';

  @override
  String get noDevicesRegisteredMessage => 'မှတ်ပုံတင်ထားသော စက်ပစ္စည်း မရှိပါ';

  @override
  String get noLabels => 'တံဆိပ်များ မရှိသေးပါ';

  @override
  String get noMarkedPhones => 'မှတ်သားထားသော ဖုန်းနံပါတ် မရှိပါ';

  @override
  String get noMatchingContactsFound => 'ကိုက်ညီသော အဆက်အသွယ် မတွေ့ပါ';

  @override
  String get noMatchingNumbersFound => 'ကိုက်ညီသော နံပါတ် မတွေ့ပါ';

  @override
  String noMatchingRules(Object ruleType) {
    return 'ကိုက်ညီသော $ruleType မရှိပါ';
  }

  @override
  String get none => 'မရှိပါ';

  @override
  String get noneServiceType => 'မရှိပါ';

  @override
  String get noPlugins => 'Plugin မရှိသေးပါ';

  @override
  String noRules(Object ruleType) {
    return '$ruleType မရှိသေးပါ';
  }

  @override
  String get noRulesPrompt =>
      'စည်းမျဉ်းများ မတွေ့ပါ၊ ကျေးဇူးပြု၍ စည်းမျဉ်းများ ထည့်ပါ';

  @override
  String get noRulesToExport => 'တင်ပို့ရန် စည်းမျဉ်းများ မရှိပါ';

  @override
  String get noSmsFilterRulesYet => 'SMS စစ်ထုတ်မှု စည်းမျဉ်းများ မရှိသေးပါ';

  @override
  String get noSmsRulesYet => 'SMS စည်းမျဉ်းများ မရှိသေးပါ';

  @override
  String get noSubscriptions => 'အသင်းဝင် မရှိပါ';

  @override
  String get notGranted => 'ခွင့်မပြုပါ';

  @override
  String get notificationModeDescription =>
      'ဖုန်းခေါ်သူ၏ အချက်အလက်ကို အကြောင်းကြားချက် ဘားတွင် ပြသပါ';

  @override
  String get notificationPermission => 'အကြောင်းကြားချက် ခွင့်ပြုချက်';

  @override
  String get notificationPermissionDescription =>
      'ဝင်လာသော ခေါ်ဆိုမှုနှင့် မက်ဆေ့ခ်ျ အကြောင်းကြားချက်များကို ပြသရန် အသုံးပြုပါသည်';

  @override
  String get notifications => 'အကြောင်းကြားချက်များ';

  @override
  String get notificationSettings => 'အကြောင်းကြားချက် ဆက်တင်များ';

  @override
  String get notVerifiedText => 'အတည်မပြုရသေးပါ';

  @override
  String get noValidSmsRulesFoundInFile =>
      'ဖိုင်တွင် မှန်ကန်သော SMS စည်းမျဉ်းများ မတွေ့ပါ';

  @override
  String get number => 'နံပါတ်';

  @override
  String get numberColor => 'နံပါတ် အရောင်';

  @override
  String get numberFontSize => 'နံပါတ် ဖောင့်အရွယ်အစား';

  @override
  String get numberPosition => 'နံပါတ် တည်နေရာ';

  @override
  String get numberSearch => 'နံပါတ် ရှာဖွေရေး';

  @override
  String get numberTypeColor => 'နံပါတ် အမျိုးအစား အရောင်';

  @override
  String get numberTypeFontSize => 'နံပါတ် အမျိုးအစား ဖောင့်အရွယ်အစား';

  @override
  String get numberTypePosition => 'နံပါတ် အမျိုးအစား တည်နေရာ';

  @override
  String get okButton => 'ကောင်းပါပြီ';

  @override
  String get onboardingCompleteDescription =>
      'သင့်ခေါ်ဆိုမှု လုံခြုံရေး မန်နေဂျာ အသင့်ဖြစ်ပါပြီ၊ လုံခြုံသော ခေါ်ဆိုမှု အတွေ့အကြုံကို စတင် ခံစားပါ!';

  @override
  String get onboardingLanguageDescription =>
      'အကောင်းဆုံး အတွေ့အကြုံအတွက် သင်နှစ်သက်သော ဘာသာစကားကို ရွေးချယ်ပါ။';

  @override
  String get onboardingPermissionsDescription =>
      'ဝန်ဆောင်မှု အပြည့်အဝ ပေးရန်၊ ကျွန်ုပ်တို့တွင် အောက်ပါ ခွင့်ပြုချက်များ လိုအပ်သည်:';

  @override
  String get onboardingPowerfulSpamBlockingDescription =>
      'Spam ခေါ်ဆိုမှုများနှင့် မက်ဆေ့ခ်ျများကို တစ်ချက်နှိပ်ရုံဖြင့် ပိတ်ဆို့ပါ၊ ပိတ်ဆို့ရေး စည်းမျဉ်းများကို စိတ်ကြိုက်ပြုလုပ်ပါ၊ သင့်အား တိတ်ဆိတ်သော ပတ်ဝန်းကျင်ကို ပေးပါ။';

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
      'အမည်မသိ ခေါ်ဆိုမှုများကို အလိုအလျောက် မှတ်မိပါ၊ သံသယဖြစ်ဖွယ် နံပါတ်များကို မှတ်သားပါ၊ သင့်ခေါ်ဆိုမှု လုံခြုံရေးကို ကာကွယ်ပါ။';

  @override
  String get onboardingWelcomeDescription =>
      'သင့်ခေါ်ဆိုမှု စီမံခန့်ခွဲမှု ကျွမ်းကျင်သူ၊ ခေါ်ဆိုမှု အချက်အလက်နှင့် ပိတ်ဆို့ရေး ဝန်ဆောင်မှုများကို အပြည့်အဝ ပေးပါသည်။';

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
      'System-configured OneDrive client ID နှင့် key ကို အသုံးပြု၍ ခွင့်ပြုချက်';

  @override
  String get oneDriveConfigTitle => 'OneDrive ကွန်ဖစ်ဂရေးရှင်း';

  @override
  String get onlineCallerIdSubscription => 'Online Caller ID Subscription';

  @override
  String get openAppSettings => 'Open app settings';

  @override
  String openAppSettingsFailed(Object error) {
    return 'Failed to open app settings: $error';
  }

  @override
  String operationFailed(Object error) {
    return 'Operation failed: $error';
  }

  @override
  String get operationFailure => 'Operation failed';

  @override
  String get operationSuccess => 'Operation succeeded';

  @override
  String get other => 'Other';

  @override
  String get ourOtherApps => 'Our Other Apps';

  @override
  String get overlayMode => 'Floating Window';

  @override
  String get overlayModeDescription =>
      'Show caller information in a floating window';

  @override
  String get overlayPermission => 'Overlay Permission';

  @override
  String get overlayPermissionDescription =>
      'Used to display incoming call overlay.';

  @override
  String get overview => 'Overview';

  @override
  String get password => 'Password';

  @override
  String get passwordCannotBeEmpty => 'Password cannot be empty';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get pattern => 'Pattern';

  @override
  String get pendingSync => 'Pending Sync';

  @override
  String get periodMonth => 'Month';

  @override
  String get periodWeek => 'Week';

  @override
  String get periodYear => 'Year';

  @override
  String get permissionDenied => 'Permission request denied';

  @override
  String get permissionGranted => 'Permission granted';

  @override
  String get permissionManagement => 'Permission Management';

  @override
  String get phoneCallsTab => 'Phone';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get phoneNumberCannotBeEmpty => 'Phone number cannot be empty';

  @override
  String get phoneNumberLabel => 'Phone Number';

  @override
  String get phoneNumberTypeFixedLine => 'Fixed line';

  @override
  String get phoneNumberTypeFixedLineOrMobile => 'Fixed line or mobile';

  @override
  String get phoneNumberTypeMobile => 'Mobile';

  @override
  String get phoneNumberTypePager => 'Pager';

  @override
  String get phoneNumberTypePersonalNumber => 'Personal number';

  @override
  String get phoneNumberTypePremiumRate => 'Premium rate';

  @override
  String get phoneNumberTypeSharedCost => 'Shared cost';

  @override
  String get phoneNumberTypeTollFree => 'Toll free';

  @override
  String get phoneNumberTypeUan => 'UAN';

  @override
  String get phoneNumberTypeUnknown => 'Unknown';

  @override
  String get phoneNumberTypeVoicemail => 'Voicemail';

  @override
  String get phoneNumberTypeVoip => 'VoIP';

  @override
  String get phonePermission => 'Phone Permission';

  @override
  String get phonePermissionDescription =>
      'Used to identify and block incoming calls.';

  @override
  String get phoneRule => 'Phone Rule';

  @override
  String get phoneRuleManagement => 'Phone Rule Management';

  @override
  String get phoneRuleSubscription => 'Phone Rule Subscription';

  @override
  String get phoneSubscription => 'Phone Subscription';

  @override
  String get phoneSubscriptionRulesDescription =>
      'Subscribe to phone rule lists via URL to automatically update whitelist and blacklist rules. Supports JSON format rule files.';

  @override
  String get pleaseSelectLabelAndEnterValidPhone =>
      'Please select a label and enter a valid phone number';

  @override
  String pluginAddedSuccess(Object name) {
    return 'Plugin \"$name\" added successfully';
  }

  @override
  String get pluginDeleted => 'Plugin deleted';

  @override
  String get pluginLatestVersion => 'Plugin is already the latest version';

  @override
  String get pluginListExportSuccess => 'Plugin list exported successfully';

  @override
  String get pluginManagement => 'Plugin Management';

  @override
  String get pluginManagementSubtitle =>
      'Manage and configure third-party plugins';

  @override
  String get pluginName => 'Plugin Name';

  @override
  String pluginsDeleted(Object count) {
    return '$count plugins deleted successfully.';
  }

  @override
  String get pluginService => 'Plugin Service';

  @override
  String get pluginTestPageTitle => 'Plugin Test';

  @override
  String get pluginUpdateSuccess => 'Plugin updated successfully';

  @override
  String get pluginUrl => 'Plugin URL';

  @override
  String get pluginVersion => 'Plugin Version';

  @override
  String get political => 'Political';

  @override
  String get powerfulSpamBlocking => 'Powerful Spam Blocking';

  @override
  String get previousStep => 'Previous';

  @override
  String get prioritizeRemoteAction => 'Prioritize Remote Action Settings';

  @override
  String get prioritizeRemoteActionDescription =>
      'Prioritize action settings from the remote database';

  @override
  String get processing => 'Processing...';

  @override
  String get processingOperation => 'Processing...';

  @override
  String get purchase => 'Purchase';

  @override
  String get quarterlyMembership => 'Quarterly Membership';

  @override
  String get quarterlyMembershipDescription =>
      'Unlock all premium features, auto-renew quarterly';

  @override
  String get ready => 'Ready!';

  @override
  String get recruiter => 'Recruiter';

  @override
  String get refresh => 'Refresh';

  @override
  String get refreshPermissionStatus => 'Refresh permission status';

  @override
  String get refreshTooltip => 'Refresh';

  @override
  String regexErrorMessage(Object error) {
    return 'Regex error: $error';
  }

  @override
  String get regexPattern => 'Regex Pattern';

  @override
  String get regexPatternExplanation => 'Regex Pattern Explanation';

  @override
  String get regexPatternExplanationButton => 'Regex Pattern Explanation';

  @override
  String get regexPatternLabel => 'Regex Pattern';

  @override
  String get regexPatternsForPhoneNumberMatching =>
      'Regex Patterns for Phone Number Matching';

  @override
  String get regexRule => 'Regex Rule';

  @override
  String regexRuleAddFailed(Object error) {
    return 'Failed to add regex rule: $error';
  }

  @override
  String get regexRuleAddSuccess => 'Regex rule added successfully';

  @override
  String get regexRuleManagement => 'Regex Rule Management';

  @override
  String get regexRuleNamePatternRequired =>
      'Rule name and regex pattern cannot be empty';

  @override
  String get regexRules => 'Regex Rules';

  @override
  String get regexTesterTitle => 'Regex Tester';

  @override
  String get region => 'Region';

  @override
  String get registeredDevicesTitle => 'Registered Devices';

  @override
  String get rejectAllCalls => 'Reject All Calls';

  @override
  String get rejectAllCallsDescription =>
      'When enabled, all calls will be rejected with highest priority';

  @override
  String get rejectAllNumbers => 'Reject All Numbers';

  @override
  String get rejectAllNumbersDesc => 'Reject all incoming calls when enabled';

  @override
  String get rejectExceededNumbers => 'Reject Exceeded Numbers';

  @override
  String get rejectExceededNumbersDescription =>
      'Automatically reject numbers exceeding the count threshold';

  @override
  String get remoteFilterSettings => 'Remote Filter Settings';

  @override
  String get remoteFilterSettingsPageTitle => 'Remote Number Filter Settings';

  @override
  String get remoteNumberFilter => 'Remote Number Filter';

  @override
  String get remoteNumberFilterDescription =>
      'Intercept harassing calls based on remote database information';

  @override
  String get remoteNumberFiltering => 'Remote Number Filtering';

  @override
  String get remoteNumberFilteringExplanation =>
      '• Remote Number Filtering: Filtering rules based on remote database information';

  @override
  String get remoteNumberFilterSubtitle =>
      'Identify spam calls using cloud database and community reports';

  @override
  String get removeAdsDescription =>
      'Permanently remove all ads in the app for a smoother experience';

  @override
  String get removeAdsTitle => 'Remove Ads';

  @override
  String get removedFromFavorites => 'Removed from favorite contacts';

  @override
  String get removeFromFavorites => 'Remove from Favorites';

  @override
  String get renameDeviceTitle => 'Rename Device';

  @override
  String get requestAllPermissions => 'Request All Permissions';

  @override
  String get requestPermission => 'Request Permission';

  @override
  String requestPermissionFailed(Object error) {
    return 'Failed to request permission: $error';
  }

  @override
  String requiredMarks(Object count) {
    return '$count Marks';
  }

  @override
  String get reset => 'Reset';

  @override
  String get restore => 'Restore';

  @override
  String get restoreApplicationSettingsFromBackup =>
      'Restore Application Settings from Backup';

  @override
  String get restoreFromCloud => 'Restore from Cloud';

  @override
  String restoreFromCloudFailed(Object error) {
    return 'Failed to restore from cloud: $error';
  }

  @override
  String get restoreFromCloudSuccess => 'Successfully restored from cloud';

  @override
  String get restorePurchases => 'Restore Purchases';

  @override
  String get restoreSettings => 'Restore Settings';

  @override
  String get restoreSettingsConfirmation =>
      'This will replace all your current settings. Are you sure you want to continue?';

  @override
  String get retry => 'Retry';

  @override
  String get ridesharing => 'Ridesharing';

  @override
  String get risk => 'Risk';

  @override
  String get robocall => 'Robocall';

  @override
  String get ruleAction => 'Rule Action';

  @override
  String get ruleAddedSuccess => 'Rule added successfully';

  @override
  String get ruleAddSuccess => 'Rule added successfully';

  @override
  String ruleDeleteConfirmContent(Object ruleType) {
    return 'Are you sure you want to delete this $ruleType?';
  }

  @override
  String get ruleDeleteConfirmTitle => 'Delete Rule';

  @override
  String get ruleDeletedSuccessfully => 'Rule deleted successfully';

  @override
  String ruleDeleteFailed(Object error) {
    return 'Failed to delete rule: $error';
  }

  @override
  String get ruleDeleteSuccess => 'Rule deleted successfully';

  @override
  String get ruleDisabledSuccessfully => 'Rule disabled successfully';

  @override
  String get ruleEnabledSuccessfully => 'Rule enabled successfully';

  @override
  String ruleLoadFailed(Object error) {
    return 'Failed to load rules: $error';
  }

  @override
  String get ruleManagement => 'Rule Management';

  @override
  String get ruleName => 'Rule Name';

  @override
  String get ruleNameAndContentRegexCannotBeEmpty =>
      'Rule name and content regex cannot be empty';

  @override
  String get ruleNameAndPhoneNumberCannotBeEmpty =>
      'Rule name and phone number cannot be empty';

  @override
  String get ruleNameHint => 'e.g., Family, Friends, etc.';

  @override
  String get ruleNameLabel => 'Rule Name';

  @override
  String get ruleNameRequired => 'Rule name and phone number cannot be empty';

  @override
  String get ruleNotExist => 'စည်းမျဉ်းမရှိတော့ပါ သို့မဟုတ် ဖျက်ပစ်လိုက်ပါပြီ';

  @override
  String ruleNotFound(Object error) {
    return 'စည်းမျဉ်းမတွေ့ပါ - $error';
  }

  @override
  String get ruleSavedSuccessMessage =>
      'စည်းမျဉ်းကို အောင်မြင်စွာ သိမ်းဆည်းပြီးပါပြီ။';

  @override
  String get rulesExportedSuccessfully =>
      'စည်းမျဉ်းများကို အောင်မြင်စွာ တင်ပို့ပြီးပါပြီ။';

  @override
  String rulesExportedTo(Object path) {
    return 'စည်းမျဉ်းများကို တင်ပို့ပြီး - $path';
  }

  @override
  String get rulesImported =>
      'စည်းမျဉ်းများကို အောင်မြင်စွာ တင်သွင်းပြီးပါပြီ။';

  @override
  String rulesImportedSuccessfully(Object count) {
    return '$count စည်းမျဉ်းကို အောင်မြင်စွာ တင်သွင်းပြီးပါပြီ။';
  }

  @override
  String ruleStatusChanged(Object status) {
    return 'စည်းမျဉ်း $status အောင်မြင်ပါသည်';
  }

  @override
  String ruleToggleFailed(Object error) {
    return 'လုပ်ဆောင်မှု ပျက်ကွက်ပါသည် - $error';
  }

  @override
  String ruleToggleSuccess(Object status) {
    return 'စည်းမျဉ်း $status အောင်မြင်ပါသည်';
  }

  @override
  String ruleUpdateFailed(Object error) {
    return 'စည်းမျဉ်းကို အပ်ဒိတ်လုပ်ရန် ပျက်ကွက်ပါသည် - $error';
  }

  @override
  String get ruleUpdateSuccess =>
      'စည်းမျဉ်းကို အောင်မြင်စွာ အပ်ဒိတ်လုပ်ပြီးပါပြီ။';

  @override
  String get ruleVerification => 'စည်းမျဉ်း စစ်ဆေးခြင်း';

  @override
  String get save => 'သိမ်းဆည်း';

  @override
  String get saveButton => 'သိမ်းဆည်း';

  @override
  String get saveButtonText => 'သိမ်းဆည်း';

  @override
  String saveFailed(Object error) {
    return 'သိမ်းဆည်းရန် ပျက်ကွက်ပါသည် - $error';
  }

  @override
  String get saveSettings => 'ဆက်တင်များကို သိမ်းဆည်း';

  @override
  String get scamsLikely => 'လှည့်စားမှုများ ဖြစ်နိုင်သည်';

  @override
  String get search => 'ရှာဖွေ';

  @override
  String get searchContacts => 'အဆက်အသွယ်များကို ရှာဖွေ';

  @override
  String searchError(Object error) {
    return 'ရှာဖွေမှု အမှား - $error';
  }

  @override
  String get searchHint => 'ရှာဖွေ...';

  @override
  String get securityMessage =>
      'မည်သည့်ဖုန်းခေါ်ဆိုမှုကိုမှ မယုံကြည်ပါနှင့်။ ဝန်ဆောင်မှုနံပါတ်များကို အမြဲတမ်း လွတ်လပ်စွာ စစ်ဆေးပါ။ စကားဝှက်များ၊ အတည်ပြုကုဒ်များ၊ ကဒ်နံပါတ်များ သို့မဟုတ် ကိုယ်ရေးကိုယ်တာ အချက်အလက်များကို ဘယ်တော့မှ မမျှဝေပါနှင့်။';

  @override
  String get selectActionWhenBlockingCalls =>
      'ဖုန်းခေါ်ဆိုမှုများကို ပိတ်ဆို့သည့်အခါ လုပ်ဆောင်ရန် ရွေးချယ်ပါ';

  @override
  String get selectActionWhenRuleMatches =>
      'စည်းမျဉ်းနှင့် ကိုက်ညီသည့်အခါ လုပ်ဆောင်ရန် ရွေးချယ်ပါ';

  @override
  String get selectAll => 'အားလုံးကို ရွေးချယ်ပါ';

  @override
  String get selectCountry => 'နိုင်ငံကို ရွေးချယ်ပါ';

  @override
  String selectedItems(Object count) {
    return '$count ပစ္စည်းများ ရွေးချယ်ပြီးပါပြီ';
  }

  @override
  String get selectedLabel => 'ရွေးချယ်ပြီး -';

  @override
  String get selectExportFormat => 'တင်ပို့မည့် ဖော်မတ်ကို ရွေးချယ်ပါ';

  @override
  String get selectLabel => 'အညွှန်းကို ရွေးချယ်ပါ';

  @override
  String get selectLabelAndEnterPhoneNumber =>
      'အညွှန်းတစ်ခုကို ရွေးချယ်ပြီး မှန်ကန်သော ဖုန်းနံပါတ်ကို ထည့်သွင်းပါ';

  @override
  String get selectLanguage => 'ဘာသာစကားကို ရွေးချယ်ပါ';

  @override
  String get selectMultiple => 'အများအပြားကို ရွေးချယ်ပါ';

  @override
  String get selectSimCard => 'SIM ကတ်ကို ရွေးချယ်ပါ';

  @override
  String get selectTags => 'တဂ်များကို ရွေးချယ်ပါ';

  @override
  String get selectTrustedDataSource =>
      'ယုံကြည်စိတ်ချရသော ဒေတာရင်းမြစ်များကို ရွေးချယ်ပါ';

  @override
  String get selectYourLanguage => 'သင်၏ ဘာသာစကားကို ရွေးချယ်ပါ';

  @override
  String get sender => 'ပေးပို့သူ';

  @override
  String get senderRegexOptional => 'ပေးပို့သူ Regex (အလွတ်ထည့်သွင်းနိုင်သည်)';

  @override
  String get serverAddressLabel => 'ဆာဗာ လိပ်စာ';

  @override
  String get serviceTypeContact => 'ဆက်သွယ်ရန် စာရင်းသွင်းခြင်း';

  @override
  String get serviceTypeLabel => 'ဝန်ဆောင်မှု အမျိုးအစား';

  @override
  String get serviceTypePhone => 'ဖုန်း စာရင်းသွင်းခြင်း';

  @override
  String get serviceTypePlugin => 'Plugin အပ်ဒိတ်';

  @override
  String get serviceTypeSms => 'SMS စာရင်းသွင်းခြင်း';

  @override
  String serviceUpdateFailure(Object error) {
    return '$error';
  }

  @override
  String get setEncryptionPassword => 'စာဝှက်စကားဝှက် သတ်မှတ်';

  @override
  String get settings => 'ဆက်တင်များ';

  @override
  String settingsBackedUpTo(Object path) {
    return 'ဆက်တင်များကို သိမ်းဆည်းထားသည် - $path';
  }

  @override
  String get settingsRestoredSuccessfully =>
      'ဆက်တင်များကို အောင်မြင်စွာ ပြန်လည်ရယူပြီးပါပြီ။ အပြောင်းအလဲများ အကျိုးသက်ရောက်စေရန် အက်ပ်ကို ပြန်လည်စတင်ပါ။';

  @override
  String get settingsSaved => 'ဆက်တင်များကို သိမ်းဆည်းပါပြီ';

  @override
  String settingsSaveFailed(Object error) {
    return 'ဆက်တင်များ သိမ်းဆည်းရန် ပျက်ကွက်ပါသည် - $error';
  }

  @override
  String get settingsTab => 'ဆက်တင်များ';

  @override
  String get settingsTitle => 'ဆက်တင်များ';

  @override
  String get setup => 'ပြင်ဆင်ခြင်း';

  @override
  String get silence => 'တိတ်ဆိတ်';

  @override
  String get silenceAndNoAnswer => 'တိတ်ဆိတ်ပြီး အဖြေမရှိပါ';

  @override
  String get silenceNoAnswer => 'တိတ်ဆိတ် အဖြေမရှိပါ';

  @override
  String get silentCallVoiceClone => 'တိတ်ဆိတ် ခေါ်ဆိုမှု အသံ ကူးယူခြင်း';

  @override
  String get silentRules => 'တိတ်ဆိတ် စည်းမျဉ်းများ';

  @override
  String simCard(Object simNumber) {
    return 'SIM ကတ် $simNumber';
  }

  @override
  String get simCardColor => 'SIM ကတ် အရောင်';

  @override
  String get simCardConfigurationExplanation =>
      '• SIM ကတ် ထည့်သွင်းမှု - SIM ကတ်တစ်ခုစီအတွက် သီးခြား စစ်ထုတ်ရေး စည်းမျဉ်းများကို သတ်မှတ်ပါ။';

  @override
  String get simCardFilterRules => 'SIM ကတ် စစ်ထုတ်ရေး စည်းမျဉ်းများ';

  @override
  String get simCardFilterRulesDescription =>
      'SIM ကတ် နေရာများအပေါ် အခြေခံ၍ ကွဲပြားသော စစ်ထုတ်ရေး စည်းမျဉ်းများကို သတ်မှတ်ပါ။';

  @override
  String get simCardFontSize => 'SIM ကတ် စာလုံးအရွယ်အစား';

  @override
  String get simCardPosition => 'SIM ကတ် နေရာ';

  @override
  String simInfo(Object slotNumber, Object countryIso) {
    return 'SIM $slotNumber - $countryIso';
  }

  @override
  String get simRuleInstructions =>
      'SIM slot rules allow you to configure independent filtering rules for each SIM slot.';

  @override
  String get simRuleInstructionsTitle => 'SIM Slot Rules';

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
      'Configure independent filtering rules for each SIM card:';

  @override
  String simSlotFilterSettingsTitle(Object slotNumber) {
    return 'SIM Slot $slotNumber Filter Settings';
  }

  @override
  String get simSlotManagement => 'SIM Slot Management';

  @override
  String simSlotPosition(int slotNumber) {
    final intl.NumberFormat slotNumberNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String slotNumberString = slotNumberNumberFormat.format(slotNumber);

    return 'SIM Slot Position $slotNumberString';
  }

  @override
  String get simSlotRuleFeature =>
      '• SIM Slot Rules: Independent filtering strategies per SIM';

  @override
  String get simSlotRuleListTitle => 'SIM Slot Rules List';

  @override
  String get simSlotRuleManagement => 'SIM Slot Rules';

  @override
  String simSlotTitle(Object slotNumber) {
    return 'SIM Slot $slotNumber';
  }

  @override
  String get skip => 'Skip';

  @override
  String get smartCallerId => 'Smart Call Identification';

  @override
  String get sms => 'SMS';

  @override
  String get smsFilterDescription =>
      'SMS filtering helps you automatically filter spam messages and keep your message list clean. You can set filter rules and notification methods.';

  @override
  String get smsFilterDisabled => 'SMS filtering disabled';

  @override
  String get smsFilterEnabled => 'SMS filtering enabled';

  @override
  String get smsFilterRuleAddedSuccessfully =>
      'SMS filter rule added successfully';

  @override
  String get smsFilterRules => 'SMS Filter Rules';

  @override
  String get smsFilterSettings => 'SMS Filter Settings';

  @override
  String get smsManagement => 'SMS Management';

  @override
  String get smsPermission => 'SMS Permission';

  @override
  String get smsPermissionDescription => 'Used to filter spam messages.';

  @override
  String get smsRuleAddedSuccessfully => 'SMS rule added successfully';

  @override
  String get smsRuleDeletedSuccessfully => 'SMS rule deleted successfully';

  @override
  String smsRuleLoadFailed(Object error) {
    return 'Failed to load SMS rules: $error';
  }

  @override
  String get smsRuleManagement => 'SMS Rule Management';

  @override
  String get smsRuleSubscription => 'SMS Rule Subscription';

  @override
  String get smsSubscription => 'SMS Subscription';

  @override
  String get smsSubscriptionAddedSuccessfully =>
      'SMS subscription added successfully';

  @override
  String get smsSubscriptionRulesDescription =>
      'Subscribe to SMS rule lists via URL, supporting regular expression matching. You can set block or allow actions.';

  @override
  String get smsTab => 'SMS';

  @override
  String get somePermissionsDenied => 'Some permission requests denied';

  @override
  String get spamLikely => 'Spam Likely';

  @override
  String get startColor => 'Start Color';

  @override
  String get startDate => 'Start Date';

  @override
  String get startUsing => 'Get Started';

  @override
  String get statAnswered => 'Answered';

  @override
  String get statBlocked => 'Blocked';

  @override
  String get statistics => 'Statistics';

  @override
  String get statisticsPageTitle => 'Data Analysis';

  @override
  String get stirColor => 'STIR Color';

  @override
  String get stirFontSize => 'STIR Font Size';

  @override
  String get stirPosition => 'STIR Position';

  @override
  String get storagePermission => 'Storage Permission';

  @override
  String get storagePermissionDescription => 'Used to save settings and rules.';

  @override
  String get subscribe => 'Subscribe';

  @override
  String subscriptionAddSuccess(Object name) {
    return 'Subscription \"$name\" added successfully';
  }

  @override
  String get subscriptionDeleteConfirmContent =>
      'Are you sure you want to delete this subscription?';

  @override
  String get subscriptionDeleteConfirmTitle => 'Delete Subscription';

  @override
  String get subscriptionDeleted => 'Subscription deleted';

  @override
  String subscriptionDeleteFailed(Object error) {
    return 'Failed to delete subscription: $error';
  }

  @override
  String get subscriptionDeleteSuccess => 'Subscription deleted';

  @override
  String subscriptionLoadFailed(Object error) {
    return 'Failed to load subscriptions: $error';
  }

  @override
  String get subscriptionName => 'Subscription Name';

  @override
  String get subscriptionNameAndUrlCannotBeEmpty =>
      'Subscription name and URL cannot be empty';

  @override
  String get subscriptionNameHint => 'Enter subscription name';

  @override
  String subscriptionStatusChangeFailed(Object error) {
    return 'Failed to change subscription status: $error';
  }

  @override
  String subscriptionUpdateFailed(Object error) {
    return 'Failed to update subscription: $error';
  }

  @override
  String get subscriptionUpdateSuccess => 'Subscription updated successfully';

  @override
  String get subscriptionUrl => 'Subscription URL';

  @override
  String get subscriptionUrlHint => 'Enter subscription URL';

  @override
  String successfullyImportedRules(Object count) {
    return 'Successfully imported $count rules';
  }

  @override
  String get supportSync => 'Support Sync';

  @override
  String get survey => 'Survey';

  @override
  String get syncDevicesButton => 'Sync Devices';

  @override
  String get syncFailed => 'Sync failed';

  @override
  String get syncFailedMessage => 'Sync failed';

  @override
  String get syncFolderNameLabel => 'Sync Folder Name';

  @override
  String get synchronized => 'Synchronized';

  @override
  String get syncing => 'Syncing...';

  @override
  String get syncNow => 'Sync Now';

  @override
  String get syncNowButton => 'Sync Now';

  @override
  String get syncStatusTitle => 'Sync Status';

  @override
  String get syncStatusUpdatedMessage => 'Sync status updated';

  @override
  String get syncSuccessMessage => 'Sync successful';

  @override
  String get syncWithCloudStorage => 'Sync with Cloud Storage';

  @override
  String get systemFeatures => 'System Features:';

  @override
  String get systemSettingsTitle => 'System Settings';

  @override
  String get tabAll => 'All';

  @override
  String get tabAnswered => 'Answered';

  @override
  String get tabBlocked => 'Blocked';

  @override
  String get tabMissed => 'Missed';

  @override
  String get tabOutgoing => 'Outgoing';

  @override
  String tagLabel(String tag) {
    return 'Tag: $tag';
  }

  @override
  String get takeaway => 'Takeaway';

  @override
  String get telecommunication => 'Telecommunication';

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
  String get testConnectionButton => 'Test Connection';

  @override
  String get textColorsSetting => 'Text & Label Colors';

  @override
  String get thisAppIsAPowerfulCallerIdToolThatAllows =>
      'This app is a powerful caller ID tool that allows you to identify and block unwanted calls.';

  @override
  String get thisWeek => 'This Week';

  @override
  String get timeInterceptor => 'Time Interceptor';

  @override
  String get timeInterceptorDescription =>
      'Automatically intercept/allow potential calls based on call frequency';

  @override
  String get timeInterceptorExplanation =>
      '• Time Interceptor: Intercept/allow repeated calls within a short time';

  @override
  String get timeInterceptorExplanationContent =>
      'The call frequency interception feature analyzes call frequency to automatically identify and intercept/ allow frequent spam calls.';

  @override
  String get timeInterceptorExplanationTitle =>
      'Call Frequency Interception Explanation';

  @override
  String get timeInterceptorSettingsTitle =>
      'Call Frequency Interception Settings';

  @override
  String get timeWindowDescription =>
      'Set the time window size for allowing repeated calls. Calls from the same number within this window will be allowed';

  @override
  String timeWindowLabel(int minutes) {
    return 'Interception Time Window (minutes): $minutes';
  }

  @override
  String get today => 'Today';

  @override
  String get total => 'Total';

  @override
  String get totalBlocked => 'Total Blocked';

  @override
  String get transferDataBetweenDevicesOrPlatforms =>
      'Transfer data between devices or platforms';

  @override
  String get travelTicketing => 'Travel Ticketing';

  @override
  String get tutorial => 'Tutorial';

  @override
  String get type => 'Type';

  @override
  String get unassignedSIMCard => 'Unassigned SIM Card';

  @override
  String get unknown => 'Unknown';

  @override
  String get unknownTag => 'Tag: Unknown';

  @override
  String get unregisterButton => 'Unregister';

  @override
  String unregisterDeviceConfirmationMessage(Object deviceName) {
    return 'Are you sure you want to unregister $deviceName?';
  }

  @override
  String get unregisterDeviceTitle => 'Unregister Device';

  @override
  String get unsupportedFileFormat => 'Unsupported file format';

  @override
  String get update => 'Update';

  @override
  String get updateAllNow => 'Update All Now';

  @override
  String updateContactFailed(Object error) {
    return 'Failed to update contact: $error';
  }

  @override
  String get updateFavoriteStatus => 'Update Favorite Status';

  @override
  String get updateInterval => 'Update Interval';

  @override
  String get updateNow => 'Update Now';

  @override
  String get updatePlugin => 'Update Plugin';

  @override
  String updatePluginFailed(Object error) {
    return 'Failed to update plugin: $error';
  }

  @override
  String updateRuleFailed(Object error) {
    return 'Failed to update rule: $error';
  }

  @override
  String updateSubscriptionFailed(Object error) {
    return 'Failed to update subscription: $error';
  }

  @override
  String updateSuccess(Object service, Object count) {
    return '$service updated successfully ($count rules)';
  }

  @override
  String get useCasesPoint1 => '• Identify auto-redial spam calls';

  @override
  String get useCasesPoint2 =>
      '• Intercept marketing calls that call multiple times in a short period';

  @override
  String get useCasesPoint3 => '• Prevent phone bombing and harassment';

  @override
  String get useCasesTitle => 'Use Cases:';

  @override
  String get useGlobalSettings => 'Use Global Settings';

  @override
  String get usernameLabel => 'Username';

  @override
  String get useStandardRegexSyntaxToDefinePatternsExamples =>
      'Use standard regex syntax to define patterns. Examples:';

  @override
  String get verificationFailedText => 'Failed';

  @override
  String get verifiedText => 'Verified';

  @override
  String get verify => 'Verify';

  @override
  String version(Object version) {
    return 'Version: $version';
  }

  @override
  String get vipExchangeDescription =>
      'Exchange VIP membership with phone number marking counts';

  @override
  String get vipExchangeTitle => 'Mark Exchange VIP';

  @override
  String get watchAd => 'Watch Ad';

  @override
  String get watchAdForTemp => 'Watch Ad for Temporary Privileges';

  @override
  String get watchAdForTempDescription =>
      'Watch a short ad to temporarily unlock some premium features';

  @override
  String get webDAVConfigTitle => 'WebDAV Configuration';

  @override
  String get week => 'Week';

  @override
  String get welcome => 'Welcome';

  @override
  String get whitelist => 'Whitelist';

  @override
  String get width => 'Width';

  @override
  String get wildcardMatchingDescription =>
      'Use \'.\' to match any character (e.g. \'123.456\' matches 123-456)';

  @override
  String get wildcardMatchingTitle => 'Wildcard matching:';

  @override
  String get wildcardSupportForFlexibleFiltering =>
      'Wildcard Support for Flexible Filtering';

  @override
  String get windowSizeSetting => 'Window Size';

  @override
  String get year => 'Year';

  @override
  String get noSimCardsDetected => 'No SIM cards detected';

  @override
  String get filterManagementDescription => 'Set Call Filters';

  @override
  String get callerIdCustomizationSubtitle => 'Customize Caller ID Layout';

  @override
  String get fraudAlerSettingTitle => 'Fraud Alert Setting';

  @override
  String get fraudAlerSettingSubtitle => 'To Set Fraud Alert';

  @override
  String get enableFraudAlert => 'Enable Fraud Alert';

  @override
  String get enableFraudAlertDescription => 'Alert for suspected scam calls';

  @override
  String get enableVibration => 'Enable Vibration';

  @override
  String get enableVibrationDescription =>
      'Vibrate when call is suspected scam calls';

  @override
  String get notificationSettingsTitle => 'Notification Settings';

  @override
  String get useLocalNotification => 'Use Local Notifications';

  @override
  String get useLocalNotificationDescription =>
      'Enable local notifications for incoming calls';

  @override
  String get cancelLocalNotification => 'Close Local Notifications';

  @override
  String get useStirNotification => 'Use Notification from STIR';

  @override
  String get cancelLocalNotificationDescription =>
      'Close Local Notifications Automatically';

  @override
  String get callerIdSettingsTitle => 'Caller ID Settings';

  @override
  String get callerIdSettingsSubtitle =>
      'To Set up Incoming Call Notification & Display Mode';

  @override
  String get purchaseTitle => 'Purchase';

  @override
  String get purchaseSubtitle => 'To Purchase the Service';

  @override
  String get callerIdNotificationTitle => 'Incoming Call Info';

  @override
  String get blockedCallTitle => 'Blocked Call';

  @override
  String blockedCallBody(String phoneNumber) {
    return 'Blocked call from $phoneNumber';
  }

  @override
  String get stirVerified => 'STIR Pass';

  @override
  String get stirNotVerified => 'STIR Not Pass';

  @override
  String get stirFailed => 'Verification Failed';

  @override
  String get stirUnknown => 'Unknown Verification Status';

  @override
  String get stirVerificationTitle => 'STIR/SHAKEN Verification';

  @override
  String stirVerificationBody(String stirResultMessage, String phoneNumber) {
    return '$stirResultMessage for number $phoneNumber';
  }

  @override
  String get scrollingSecurityMessageSettings =>
      'Scrolling Security Message Settings';

  @override
  String get messageColor => 'Message Color';

  @override
  String get messageFontSize => 'Message Font Size';

  @override
  String get messagePosition => 'Message Position';

  @override
  String get containerWidth => 'Container Width';

  @override
  String get scrollSpeed => 'Scroll Speed';

  @override
  String get enableSecurityMessage => 'Enable Security Message';

  @override
  String get fraudAlertTitle => 'Fraud Alert';

  @override
  String get noBlockedTypeData => 'No blocked type data available';

  @override
  String importEntity(Object entityTypeName) {
    return 'Import $entityTypeName';
  }

  @override
  String entityImportSuccess(Object entityTypeName, Object count) {
    return '$entityTypeName imported successfully, total $count records imported';
  }

  @override
  String entityImportFailed(Object entityTypeName, Object error) {
    return 'Failed to import $entityTypeName: $error';
  }

  @override
  String exportEntity(Object entityTypeName) {
    return 'Export $entityTypeName';
  }

  @override
  String entityExportSuccess(Object entityTypeName) {
    return '$entityTypeName exported successfully';
  }

  @override
  String entityExportFailed(Object entityTypeName, Object error) {
    return 'Failed to export $entityTypeName: $error';
  }

  @override
  String get cloudSyncService => 'Cloud Sync Service';

  @override
  String get membershipCenter => 'Membership Center';

  @override
  String get redeemVipWithMarks => 'Redeem VIP with Marks';

  @override
  String get currentMarkCount => 'Current Mark Count';

  @override
  String get markMoreNumbersForMore => 'Mark more numbers for more marks';

  @override
  String get noAds => 'No Ads';

  @override
  String get cloudBackup => 'Cloud Backup';

  @override
  String get callerIdEnhancement => 'Caller ID Enhancement';

  @override
  String get voiceRecognition => 'Voice Recognition';

  @override
  String get feature => 'Feature';

  @override
  String get normalUser => 'Normal User';

  @override
  String get vipUser => 'VIP User';

  @override
  String get temporaryVip => 'Temporary VIP';

  @override
  String get removeAds => 'Remove Ads';

  @override
  String get settingsBackup => 'Settings Backup ';

  @override
  String get allServicesStatusTitle => 'Current Service Status';

  @override
  String get allServicesStatusSubtitle =>
      'Current Status of Each Cloud Service';

  @override
  String get redirect => 'Redirect';

  @override
  String get notify => 'Notify';

  @override
  String get log => 'Log';

  @override
  String get custom => 'Custom';

  @override
  String get allowActionDescription =>
      'Calls will be allowed, even if the number is on the blocklist.';

  @override
  String get blockActionDescription =>
      'Calls will be blocked and shown in the call log.';

  @override
  String get silenceActionDescription =>
      'Calls will be silenced but shown in the call log.';

  @override
  String get noneActionDescription =>
      'No special action will be taken for the call.';

  @override
  String get redirectActionDescription =>
      'Redirect the call to a specified number.';

  @override
  String get labelActionDescription =>
      'Add a label to the call for easy identification.';

  @override
  String get notifyActionDescription =>
      'Send a notification when a call is received.';

  @override
  String get logActionDescription =>
      'Log the call information without taking any other action.';

  @override
  String get customActionDescription => 'Perform a custom action.';

  @override
  String get synced => 'Synced';

  @override
  String get needVipAccess => 'You need VIP access to use this feature';

  @override
  String importExportDescription(Object entityTypeName) {
    return 'Import or export $entityTypeName data';
  }

  @override
  String get importExportTitle => 'Import/Export';

  @override
  String get noPhoneRules => 'No phone rules found';

  @override
  String get noRegexRules => 'No regex rules found';

  @override
  String get noAllowedBlockedRules => 'No allowed/blocked rules found';

  @override
  String get importExport => 'Import/Export';

  @override
  String get filterByAction => 'Filter by Action';

  @override
  String get upgradeToVip => 'Upgrade to VIP';

  @override
  String get batteryOptimizationPermission => 'Battery Optimization';

  @override
  String get batteryOptimizationPermissionDescription =>
      'Allow the app to run in the background to provide services like caller ID.';

  @override
  String get permissionTitle => 'Special Permissions';

  @override
  String get permissionSubtitle =>
      'Manage overlay and battery optimization permissions';

  @override
  String get themeSettingsTitle => 'Theme Settings';

  @override
  String get themeSettingsSubtitle => 'Choose your favorite theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get databaseSyncTitle => 'Database Sync';

  @override
  String get countrySyncSettingsTitle => 'Country Based Database Sync Settings';

  @override
  String get countrySyncSettingsSubtitle =>
      'Select countries for data synchronization';

  @override
  String get countryDataDisclaimer =>
      'Please note: The database may not include data for all specific countries or regions.';

  @override
  String get editSubscription => 'Edit Subscription';

  @override
  String get searchByNameOrPhoneNumber => 'Search By Name or PhoneNumber';

  @override
  String get allowedBlockedRulesInfo =>
      'Allowed/blocked rules are used to match calls to specific phone numbers, which have the highest priority.';

  @override
  String get searchPhoneRulesHint => 'Search phone rules';

  @override
  String get phoneRulesInfo =>
      'Phone rules are used to match calls to specific phone numbers, which havve a lower priority. Some comes from the phoneRule subscriptions';

  @override
  String get searchSubscriptionsHint => 'Search subscriptions';

  @override
  String get searchPluginsHint => 'Search plugins';

  @override
  String get searchLabelsHint => 'Search labels';

  @override
  String get pluginDescription => 'Plugin description';

  @override
  String get enterPluginDescription => 'Enter plugin description';

  @override
  String get searchRegexRulesHint => 'Search regex rules';

  @override
  String get regexRulesInfo =>
      'Regex rules are used to filter calls based on the Regex Patterns.';

  @override
  String get searchMarkedPhonesHint => 'Search marked phones';

  @override
  String get searchContactSubscriptionsHint => 'Search contact subscriptions';

  @override
  String get showAllContacts => 'Show All Contacts';

  @override
  String get showFavorites => 'Show Favorites';

  @override
  String get manualEntry => 'Manual Entry Info';

  @override
  String get scriptSaved => 'Script saved';

  @override
  String editScriptFor(String pluginName) {
    return 'Edit script for $pluginName';
  }

  @override
  String get saveScript => 'Save Script';

  @override
  String get testPlugin => 'Test Plugin';

  @override
  String get description => 'Description';

  @override
  String get accessTargetUrl => 'Access Target URL';

  @override
  String get result => 'Result';

  @override
  String get editScript => 'Edit Script';

  @override
  String get numberFormat => 'Number Format';

  @override
  String get nationalNumber => 'National Number';

  @override
  String get e164Number => 'E164 Number';

  @override
  String get pluginRulesInfo =>
      'For security, please use plugins from trusted sources only. Feel free to use our templates to create your own custom plugins!';

  @override
  String get advancedMode => 'Advanced Mode';

  @override
  String get pleaseEnterAtLeastOneNumber => 'Please enter at least one number.';

  @override
  String get openInWebView => 'Open in WebView';

  @override
  String get pluginLabel => 'Plugin Label';

  @override
  String get pluginID => 'ID';

  @override
  String get pluginURL => 'URL';

  @override
  String get messageBackgroundColor => 'Message Background Color';

  @override
  String get clearAllCallLogs => 'Clear All Call Logs';

  @override
  String get clearAllCallLogsConfirmation => 'Confirm to clear all call logs';

  @override
  String get allCallLogsCleared => 'All call logs cleared';

  @override
  String get unblocked => 'Unblocked';

  @override
  String get blockNumber => 'Block Number';

  @override
  String get blockNumberSuccess => 'Block number success';

  @override
  String unblockNumberConfirmation(String phoneNumber) {
    return 'Are you sure you want to unblock $phoneNumber?';
  }

  @override
  String get viewDetails => 'View Details';

  @override
  String get unblock => 'Unblock';

  @override
  String get unblockNumber => 'Unblock Number';

  @override
  String get unblockNumberSuccess => 'Number unblocked successfully';

  @override
  String get unblockNumberFailed => 'Unblock number failed';

  @override
  String get callingNumberFailed => 'Calling number failed';

  @override
  String get listView => 'List View';

  @override
  String get timelineView => 'Timeline View';

  @override
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get selectAction => 'Select the action';

  @override
  String get selectTargetService => 'Select the target service';

  @override
  String get callDetails => 'Call Details';

  @override
  String get callType => 'Call Type';

  @override
  String get callTime => 'Call Time';

  @override
  String get numberInvalidFormat => 'Number invalid format';

  @override
  String get medium => 'Medium';

  @override
  String get finalRisk => 'Final Risk';

  @override
  String get simState => 'SIM State';

  @override
  String get ipCountry => 'IP Country';

  @override
  String get simCountry => 'SIM Country';

  @override
  String get isRoaming => 'Roaming';

  @override
  String get isNumberMatch => 'Number Match';

  @override
  String get support => 'Support';

  @override
  String get rewardedAdService => 'Rewarded Ad Service';

  @override
  String get hasVipPrivilegeExceptAds =>
      'You already have VIP privileges (except for ads)';

  @override
  String hasTempPrivilegeWithExpiry(Object expiryDate) {
    return 'You already have temporary privileges, expiry date: $expiryDate';
  }

  @override
  String watchMoreAdsForTempVip(Object count) {
    return 'You need to watch $count more ads to get temporary VIP privileges';
  }

  @override
  String grantedTempPurchaseWithExpiry(Object days, Object expiryDate) {
    return 'You have been granted $days days of temporary purchase privileges. Expiry date: $expiryDate';
  }

  @override
  String get tempPurchaseExpired => 'Temporary purchase privilege has expired';

  @override
  String get loadingAd => 'Loading Ad...';

  @override
  String get earnedTempVip => 'Earned temporary VIP';

  @override
  String get vipExchangeService => 'VIP Exchange Service';

  @override
  String get marksInsufficient => 'Insufficient marks to exchange';

  @override
  String get invalidExchangeRule => 'Invalid exchange rule';

  @override
  String exchangeSuccess(Object description, Object expiryDate) {
    return 'Successfully exchanged for $description, expiry date: $expiryDate';
  }

  @override
  String exchangeFailed(Object error) {
    return 'Exchange failed: $error';
  }

  @override
  String get vip3DaysWithAds => '3-day VIP with ads (sync only)';

  @override
  String get vip5DaysNoAds => '5-day full-featured ad-free VIP';

  @override
  String get vip7DaysNoAds => '7-day full-featured ad-free VIP';

  @override
  String get noNotifications => 'No notifications';

  @override
  String get clearAllNotifications => 'Clear All Notifications';

  @override
  String get clearAllNotificationsConfirmation =>
      'Confirm to clear all notifications';

  @override
  String get clearButton => 'Clear';

  @override
  String get justNow => 'Just now';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Yesterday';

  @override
  String get deletionProposal => 'Deletion Proposal';

  @override
  String get createProposal => 'Create Proposal';

  @override
  String get createProposalTitle => 'Create Deletion Proposal';

  @override
  String get reason => 'Reason';

  @override
  String get reasonOutdated => 'Outdated Number';

  @override
  String get reasonPrivacy => 'Privacy Concern';

  @override
  String get reasonNotInService => 'Not in Service';

  @override
  String get reasonWronglyIdentified => 'Wrongly Identified';

  @override
  String get reasonInaccurateInfo => 'Inaccurate Information';

  @override
  String get reasonOther => 'Other';

  @override
  String get submit => 'Submit';

  @override
  String get cancel => 'Cancel';

  @override
  String get riskLevel => 'Risk Level';

  @override
  String get riskLevelLow => 'Low';

  @override
  String get riskLevelHigh => 'High';

  @override
  String agreeVotes(int count) {
    return 'Agree: $count';
  }

  @override
  String totalVotes(int count) {
    return 'Total: $count';
  }

  @override
  String get voteAgree => 'Agree';

  @override
  String get voteDisagree => 'Disagree';

  @override
  String createdAt(String date) {
    return 'Created: $date';
  }

  @override
  String get verificationReport => 'Verification Report';

  @override
  String get proposalStatistics => 'Proposal Statistics';

  @override
  String get totalProposals => 'Total Proposals';

  @override
  String get activeProposals => 'Active Proposals';

  @override
  String get proposalCreated => 'Proposal created successfully';

  @override
  String get voteSubmitted => 'Vote submitted successfully';

  @override
  String get noProposalsFound => 'No proposals found';

  @override
  String get refreshProposals => 'Refresh Proposals';

  @override
  String get totalPendingProposals => 'Total Pending Proposals';

  @override
  String get highRisk => 'High Risk';

  @override
  String get mediumRisk => 'Medium Risk';

  @override
  String get lowRisk => 'Low Risk';

  @override
  String get communityImpact => 'Community Impact';

  @override
  String get criticalIssues => 'Critical Issues';

  @override
  String get communityParticipation => 'Community Participation';

  @override
  String get noActivity => 'No Activity';

  @override
  String get low => 'Low';

  @override
  String get moderate => 'Moderate';

  @override
  String get high => 'High';

  @override
  String get veryHigh => 'Very High';

  @override
  String get voted => 'Voted';

  @override
  String get communityVotes => 'Community votes';

  @override
  String get waitingForMoreVotes => 'Waiting for more community votes';

  @override
  String get proposalProcessed => 'This proposal has been processed';

  @override
  String get supported => 'SUPPORTED';

  @override
  String get opposed => 'OPPOSED';

  @override
  String get approved => 'APPROVED';

  @override
  String get rejected => 'REJECTED';

  @override
  String get completed => 'COMPLETED';

  @override
  String get pending => 'PENDING';

  @override
  String get critical => 'Critical';

  @override
  String get oppose => 'Oppose';

  @override
  String get veryLow => 'Very Low';

  @override
  String get deletionProposals => 'Deletion Proposals';

  @override
  String get deletionProposalNotificationDescription =>
      'Notifications about deletion proposal voting results and updates.';

  @override
  String get deletionProposalCreated => 'Deletion Proposal Created';

  @override
  String deletionProposalCreatedBody(String phoneNumber) {
    return 'Your deletion proposal for $phoneNumber has been submitted for community review.';
  }

  @override
  String get proposalApproved => 'Proposal Approved ✅';

  @override
  String proposalApprovedBody(
    String phoneNumber,
    int supportPercentage,
    int totalVotes,
  ) {
    return 'The deletion proposal for $phoneNumber has been approved by the community ($supportPercentage% support, $totalVotes votes).';
  }

  @override
  String get proposalRejected => 'Proposal Rejected ❌';

  @override
  String proposalRejectedBody(
    String phoneNumber,
    int supportPercentage,
    int totalVotes,
  ) {
    return 'The deletion proposal for $phoneNumber has been rejected by the community ($supportPercentage% support, $totalVotes votes).';
  }

  @override
  String get communityVotingStarted => 'Community Voting Started';

  @override
  String communityVotingStartedBody(String phoneNumber) {
    return 'A new deletion proposal for $phoneNumber is now open for community voting.';
  }

  @override
  String get votingCompleted => 'Voting Completed';

  @override
  String votingCompletedBody(
    String phoneNumber,
    String result,
    int supportPercentage,
  ) {
    return 'Community voting for $phoneNumber has ended. Result: $result ($supportPercentage% support).';
  }

  @override
  String get newVoteReceived => 'New Vote Received';

  @override
  String newVoteReceivedBody(
    String voteType,
    String phoneNumber,
    int totalVotes,
  ) {
    return 'Someone voted to $voteType the deletion of $phoneNumber. Current votes: $totalVotes.';
  }

  @override
  String get voteCount => 'Vote Count';

  @override
  String get deletionProposalDescription =>
      'Propose numbers for deletion that violate community guidelines. Your participation helps keep the platform safe.';

  @override
  String get searchProposals => 'Search Proposals';

  @override
  String get defaultNotifications => 'Default Notifications';

  @override
  String get defaultNotificationsDescription =>
      'Default notification channel for the app.';

  @override
  String get blockedCallNotifications => 'Blocked Call Notifications';

  @override
  String get blockedCallNotificationsDescription =>
      'ပိတ်ဆို့ထားသောခေါ်ဆိုမှုများဆိုင်ရာ အချက်အလက်များကို ပြသသည်.';

  @override
  String get stirVerification => 'STIR/SHAKEN အတည်ပြုချက်';

  @override
  String get stirVerificationDescription =>
      'နံပါတ်များအတွက် STIR/SHAKEN အတည်ပြုချက်ရလဒ်များကို ပြသသည်.';

  @override
  String get fraudAlerts => 'လိမ်လည်မှုသတိပေးချက်များ';

  @override
  String get fraudAlertsDescription =>
      'ဖြစ်နိုင်သော လိမ်လည်မှုခေါ်ဆိုမှုများအတွက် သတိပေးချက်များကို ပြသသည်.';

  @override
  String get notificationMode => 'အကြောင်းကြားချက် စနစ်';

  @override
  String get pendingProposals => 'စောင့်ဆိုင်းနေသော အဆိုပြုချက်များ';

  @override
  String pendingProposalsBody(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count စောင့်ဆိုင်းနေသော အဆိုပြုချက်များ',
      one: '၁ စောင့်ဆိုင်းနေသော အဆိုပြုချက်',
      zero: 'စောင့်ဆိုင်းနေသော အဆိုပြုချက်မရှိပါ',
    );
    return 'သင်တွင် $_temp0 ရှိသည်။';
  }

  @override
  String get guidelinesLabel => 'လမ်းညွှန်ချက်များ';

  @override
  String get riskLevelLabel => 'အန္တရာယ် အဆင့်';

  @override
  String get phoneNumberMinDigits =>
      'ဖုန်းနံပါတ်သည် အနည်းဆုံး ၇ လုံး ပါဝင်ရမည်';

  @override
  String get provideDetailedExplanation =>
      'အသေးစိတ်ရှင်းလင်းချက်တစ်ခုပေးပါ (အနည်းဆုံး ၁၀ အက္ခရာ)';

  @override
  String get reasonMinCharacters =>
      'အကြောင်းရင်းသည် အနည်းဆုံး ၁၀ အက္ခရာ ပါဝင်ရမည်';

  @override
  String get countryCodeTwoLetters => 'နိုင်ငံ ကုဒ် (ISO 3166-1 alpha-2) *';

  @override
  String get countryCodeLabel => 'နိုင်ငံ ကုဒ် (ISO 3166-1 alpha-2) *';

  @override
  String get countryCodeHint => 'ဥပမာ- US, CN, GB';

  @override
  String get countryCodeRequired => 'နိုင်ငံ ကုဒ် လိုအပ်သည်';

  @override
  String get phoneNumberHint => 'Enter phone number';

  @override
  String get phoneNumberRequired => 'Phone number is required';

  @override
  String get reasonRequired => 'အကြောင်းရင်း လိုအပ်သည်';

  @override
  String get riskLevelCritical => 'အရေးပေါ်';

  @override
  String get riskLevelMedium => 'အလယ်အလတ်';

  @override
  String get riskLevelVeryLow => 'အလွန်နည်းသည်';

  @override
  String get notificationFrequencyTitle => 'အသိပေးချက် ကြိမ်နှုန်း';

  @override
  String errorMessage(String error) {
    return 'အမှား: $error';
  }

  @override
  String get reportingGuidelines =>
      '• တကယ်ပြဿနာရှိသော နံပါတ်များကိုသာ အစီရင်ခံပါ\n• တိကျပြီး အသေးစိတ်ကျသော အကြောင်းရင်းများကို ပေးပါ\n• ပြင်းထန်မှုအပေါ် အခြေခံ၍ သင့်လျော်သော အန္တရာယ်အဆင့်ကို ရွေးချယ်ပါ\n• မှားယွင်းသော အစီရင်ခံစာများသည် အကောင့် ကန့်သတ်မှုများ ဖြစ်စေနိုင်သည်။';

  @override
  String get notificationFrequencyHours => 'အသိပေးချက် ကြိမ်နှုန်း (နာရီ)';

  @override
  String supportCount(int supportCount) {
    return 'ထောက်ခံ ($supportCount)';
  }

  @override
  String opposeCount(int opposeCount) {
    return 'ဆန့်ကျင် ($opposeCount)';
  }

  @override
  String votesWithPercentage(int totalVotes, int supportPercentage) {
    return '$totalVotes မဲ ($supportPercentage% ထောက်ခံမှု)';
  }

  @override
  String hoursDuration(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count နာရီ',
      one: '1 နာရီ',
      zero: '0 နာရီ',
    );
    return '$_temp0';
  }

  @override
  String get importantNoticeTitle => 'အရေးကြီးသော သတိပေးချက်';

  @override
  String get dataSourceDisclaimer =>
      'နံပါတ်များသည် အင်တာနက်နှင့် အသုံးပြုသူ တင်သွင်းမှုများမှ ရယူသည်။ နံပါတ်တစ်ခုကို ဖျက်သိမ်းပြီးနောက် အခြားအသုံးပြုသူများ သို့မဟုတ် အရင်းအမြစ်များမှ ပြန်လည်တင်သွင်းနိုင်မည် မဟုတ်ကြောင်း ကျွန်ုပ်တို့ အာမခံနိုင်ပါ။ တက်ကြွစွာ ရှာဖွေပြီး အချက်အလက်များကို စစ်ဆေးပါ။';

  @override
  String get avatar => 'အိုင်ကွန်';

  @override
  String get location => 'တည်နေရာ';

  @override
  String get simCardTitle => 'SIM ကတ်';

  @override
  String get liveActivitiesSettingsTitle => 'Live Activities ဆက်တင်များ';

  @override
  String get elementsSettingsTitle => 'Elements ဆက်တင်များ';

  @override
  String get liveActivityMode => 'Live Activity';

  @override
  String get liveActivityModeDescription =>
      'ခေါ်ဆိုမှုအချက်အလက်များကို လော့ခ်မျက်နှာပြင်နှင့် Dynamic Island (iOS) တွင် အမြဲတမ်း အသိပေးချက်အဖြစ် ပြသသည်။';

  @override
  String get phoneNumberType => 'ဖုန်းနံပါတ် အမျိုးအစား';

  @override
  String get liveActivitiesTestEndActivity => 'Activity ကို အဆုံးသတ်ပါ';

  @override
  String get liveActivitiesTestSendNewActivity => 'Activity အသစ် ပို့ပါ';

  @override
  String get liveActivitiesTestUpdateActivity => 'Activity ကို အပ်ဒိတ်လုပ်ပါ';

  @override
  String get liveActivityControlsTitle => 'Live Activity ထိန်းချုပ်မှုများ';

  @override
  String get liveActivitiesTestTitle => 'Live Activities စမ်းသပ်မှု';

  @override
  String get liveNotificationCustomizationTitle =>
      'Live Notification စိတ်ကြိုက်ပြုလုပ်ခြင်း';

  @override
  String get liveNotificationCustomizationSubtitle =>
      'Live notification များ၏ ပြင်ပအသွင်အပြင်ကို စိတ်ကြိုက်ပြုလုပ်ပါ။';

  @override
  String get notification_instructions =>
      'ညွှန်ကြားချက်များ:\n1. အသိပေးချက်တစ်ခုကို ဖန်တီးရန် သို့မဟုတ် အပ်ဒိတ်လုပ်ရန် \"SEND\" ကိုနှိပ်ပါ။\n2. သင့်အိမ်မျက်နှာပြင်သို့ သွားပါ သို့မဟုတ် ရလဒ်ကိုကြည့်ရှုရန် အသိပေးချက်ဘားကို ဆွဲချပါ။\n3. အသိပေးချက်ကို ပယ်ဖျက်ရန် \"END\" ကိုနှိပ်ပါ။';

  @override
  String get autoCancelNotification => 'အလိုအလျောက် အသိပေးချက်ကို ပယ်ဖျက်ပါ';

  @override
  String get autoCancelNotificationDescription =>
      'အကယ်၍ ရွေးချယ်ထားပါက၊ အသုံးပြုသူမှ ၎င်းကိုနှိပ်သောအခါ အသိပေးချက်သည် အလိုအလျောက် ပယ်ဖျက်ပါမည်။';

  @override
  String get setDelayTime => 'နှောင့်နှေးချိန် သတ်မှတ်ပါ';

  @override
  String get proposalDetails => 'အဆိုပြုချက် အသေးစိတ်';

  @override
  String get proposalNotFound => 'အဆိုပြုချက်ကို ရှာမတွေ့ပါ';

  @override
  String get processed => 'အပြီးသတ်';

  @override
  String get filterAndSortTitle => 'စစ်ထုတ်ပြီး အစီ</span>';

  @override
  String get filterVerifiedOwner => 'စစ်ဆေးထားသော ပိုင်ရှင်ဖြင့် စစ်ထုတ်ပါ';

  @override
  String get filterBy => 'ဖြင့် စစ်ထုတ်ပါ';

  @override
  String get sortOldest => 'အဟောင်းဆုံးကို အစီ</span>';

  @override
  String get sortNewest => 'အသစ်ဆုံးကို အစီ</span>';

  @override
  String get sortMostPopular => 'လူကြိုက်အများဆုံးကို အစီ</span>';

  @override
  String get sortLeastPopular => 'လူကြိုက်အနည်းဆုံးကို အစီ</span>';

  @override
  String get sortBy => 'ဖြင့် စီ</span>';

  @override
  String get simRulesNotFound => 'SIM စည်းမျဉ်းများကို ရှာမတွေ့ပါ';

  @override
  String get simSlotRules => 'SIM Slot စည်းမျဉ်းများ';

  @override
  String get noSimCardDetected => 'SIM ကတ် မတွေ့ရှိပါ';

  @override
  String get invalidSimData => 'SIM ဒေတာ မှားယွင်းနေသည်';

  @override
  String get simSlot => 'SIM Slot';

  @override
  String get enableFiltering => 'စစ်ထုတ်ခြင်းကို ဖွင့်ပါ';

  @override
  String get detailedSettingsTitle => 'အသေးစိတ် ဆက်တင်များ';

  @override
  String get entryPointViewTitle => 'Entry Point View';

  @override
  String get callTypeRejected => 'Rejected';

  @override
  String get callTypeSilenced => 'Silenced';

  @override
  String andMoreItems(int count) {
    return 'and $count more items';
  }

  @override
  String get ruleType => 'Rule Type';

  @override
  String get localDatabaseSyncTitle => 'Local Database Sync';

  @override
  String get localDatabaseSyncSubtitle => 'Sync data across devices';

  @override
  String get supabaseProjectUrl => 'Supabase Project URL';

  @override
  String get supabaseAnonKey => 'Anon Key';

  @override
  String get supabaseAnonKeyHint => 'API Key, anon public key';

  @override
  String get connectionString => 'Connection String (URI)';

  @override
  String get connectionStringHelper =>
      'Only needed for \'Initialize Database\'';

  @override
  String get syncCallHistory => 'Sync Call History';

  @override
  String get syncCallHistorySubtitle => 'Include private call logs in sync';

  @override
  String get requiredField => 'Required';

  @override
  String get requiredInitField => 'Required for initialization';

  @override
  String get initDbButton => 'Initialize Database';

  @override
  String get dbInitSuccess => 'Database Initialized Successfully!';

  @override
  String syncSuccess(int pushed, int pulled) {
    return 'Sync Complete. Sent: $pushed, Received: $pulled';
  }

  @override
  String get errorPrefix => 'Error';

  @override
  String get errorLoadingSettings => 'Error loading settings';

  @override
  String get statusLabel => 'Status';

  @override
  String get statusConnected => 'Connected / Configured';

  @override
  String get statusNotConfigured => 'Not Configured';

  @override
  String get configSaved => 'Configuration Saved!';

  @override
  String get masterDeviceLabel => 'Is Master Device (Admin)';

  @override
  String get masterDeviceHelp =>
      'Only the master device can initialize the database structure.';

  @override
  String get syncIntervalLabel => 'Auto-sync Interval';

  @override
  String syncIntervalValue(int hours) {
    return 'Every $hours hours';
  }

  @override
  String get leaveEmptyToUseDefault => 'Leave empty to use default';

  @override
  String get vipAccessSubtitle => 'Watch ads for free or purchase VIP';

  @override
  String failedToLoadSettingsSchema(String error) {
    return 'Failed to load settings schema: $error';
  }

  @override
  String get fieldIsRequired => 'This field is required';

  @override
  String get answerThenHangupDescription =>
      'Automatically answer the incoming call and then immediately hang up to terminate it';

  @override
  String get initialSetupTitle => 'Rule Library Setup';

  @override
  String get initialSetupDesc =>
      'Please select the regional rule libraries you want to block. These rules can help you automatically block common sales and scam calls in your region.';

  @override
  String get initialSetupRetry => 'Retry';

  @override
  String get initialSetupSkip => 'Skip';

  @override
  String get initialSetupSave => 'One-click setup selected';

  @override
  String get initialSetupSaving => 'Saving...';

  @override
  String get initialSetupSaveSuccess =>
      '✅ Configuration saved successfully, rules will be fetched automatically soon';

  @override
  String initialSetupSaveFailed(String error) {
    return 'Failed to save configuration: $error';
  }

  @override
  String get initialSetupGetFailed => 'Failed to get configuration';

  @override
  String get initialSetupSourceTitle => 'Data Source';

  @override
  String get initialSetupSourceGithub => 'GitHub (Raw)';

  @override
  String get initialSetupSourceCdn => 'CDN Mirror';

  @override
  String get initialSetupSourceCustom => 'Custom URL';

  @override
  String get initialSetupCustomUrlHint => 'Enter custom config JSON URL';

  @override
  String get initialSetupCustomUrlLoad => 'Load Config';

  @override
  String get initialSetupSearchHint =>
      'စည်းမျဉ်းအစုံ သို့မဟုတ် နိုင်ငံကို ရှာဖွေပါ...';

  @override
  String get initialSetupSelectAll => 'အားလုံးကို ရွေးပါ';

  @override
  String get initialSetupDeselectAll => 'ရွေးချယ်မှုကို ရှင်းလင်းပါ';

  @override
  String initialSetupSelectedCount(int count) {
    return '$count ခု ရွေးချယ်ထားသည်';
  }

  @override
  String get initialSetupDetectedLocation => 'Recommended for your location';

  @override
  String deepLinkImportTitle(String type) {
    return 'Import $type';
  }

  @override
  String get deepLinkTypePlugin => 'Plugin';

  @override
  String get deepLinkTypeSubscription => 'Rule Subscription';

  @override
  String get deepLinkDefaultPluginName => 'External Plugin';

  @override
  String get deepLinkDefaultSubName => 'External Rule Subscription';

  @override
  String get deepLinkDetectedTitle => 'External Import Request Detected';

  @override
  String deepLinkNameLabel(String name) {
    return 'Name: $name';
  }

  @override
  String deepLinkTypeLabel(String type) {
    return 'Type: $type';
  }

  @override
  String deepLinkUrlLabel(String url) {
    return 'URL: $url';
  }

  @override
  String get deepLinkConfirmButton => 'Confirm Import';

  @override
  String get deepLinkEmptyUrlError => 'URL is empty, cannot import';

  @override
  String deepLinkPluginDownloadFailed(Object error) {
    return 'Failed to download or parse plugin script';
  }

  @override
  String get deepLinkImportSuccess => '✅ Imported successfully';

  @override
  String deepLinkImportFailed(String error) {
    return 'Import failed: $error';
  }

  @override
  String get initialSetupSettingsHint =>
      'Tip: You can re-open this setup page anytime in Settings.';

  @override
  String get initialSetupGoToSettings => 'Go to Settings';

  @override
  String get separateSims => 'Separate SIMs';

  @override
  String get separateSimsDesc =>
      'Enable separate filtering rules for each SIM card';

  @override
  String get masterAndOverrides => 'Master Controls';

  @override
  String get masterAndOverridesDesc => 'Global Rule Settings';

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
