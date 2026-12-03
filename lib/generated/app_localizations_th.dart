// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get aboutContactSubscription => 'เกี่ยวกับ การสมัครรับข้อมูลผู้ติดต่อ';

  @override
  String get aboutLabels => 'เกี่ยวกับ ป้ายกำกับ';

  @override
  String get aboutPhoneSubscriptionRules =>
      'เกี่ยวกับ กฎการสมัครรับข้อมูลโทรศัพท์';

  @override
  String get aboutSmsFilter => 'เกี่ยวกับ การกรอง SMS';

  @override
  String get aboutSmsSubscriptionRules => 'เกี่ยวกับ กฎการสมัครรับข้อมูล SMS';

  @override
  String get aboutSubtitle => 'ข้อมูลเวอร์ชันแอปพลิเคชันและข้อมูลทางกฎหมาย';

  @override
  String get aboutTitle => 'เกี่ยวกับ';

  @override
  String get action => 'การดำเนินการ';

  @override
  String get actionAll => 'ทั้งหมด';

  @override
  String get actionAllow => 'อนุญาต';

  @override
  String get actionBlock => 'บล็อก';

  @override
  String get actionFilterTitle => 'กรองตามประเภทการดำเนินการ';

  @override
  String get actionFilterTooltip => 'ตัวกรองการดำเนินการ';

  @override
  String get actionNone => 'ไม่มีการดำเนินการ';

  @override
  String get actionSilence => 'ปิดเสียง';

  @override
  String actionTag(Object actionType) {
    return 'การดำเนินการ: $actionType';
  }

  @override
  String get actionType => 'ประเภทการดำเนินการ';

  @override
  String get actionUnknown => 'ไม่รู้จัก';

  @override
  String get add => 'เพิ่ม';

  @override
  String get addAllowedBlockedRule => 'เพิ่มกฎอนุญาต/บล็อก';

  @override
  String get addAllowSubscription => 'เพิ่มการสมัครรับข้อมูลอนุญาต';

  @override
  String get addBlockSubscription => 'เพิ่มการสมัครรับข้อมูลบล็อก';

  @override
  String get addContactButton => 'เพิ่มผู้ติดต่อ';

  @override
  String addContactFailed(Object error) {
    return 'เพิ่มผู้ติดต่อไม่สำเร็จ: $error';
  }

  @override
  String get addedToFavorites => 'เพิ่มในรายการโปรดแล้ว';

  @override
  String get addLabel => 'เพิ่มป้ายกำกับ';

  @override
  String get addLabelButton => 'เพิ่มป้ายกำกับ';

  @override
  String addLabelFailed(Object error) {
    return 'เพิ่มป้ายกำกับไม่สำเร็จ: $error';
  }

  @override
  String get addName => 'เพิ่มชื่อ';

  @override
  String get addNoneSubscription => 'เพิ่มการสมัครรับข้อมูลไม่มี';

  @override
  String get addPhoneMark => 'เพิ่มเครื่องหมายโทรศัพท์';

  @override
  String get addPhoneNumberRule => 'เพิ่มกฎหมายเลขโทรศัพท์';

  @override
  String get addPlugin => 'เพิ่มปลั๊กอิน';

  @override
  String get addPluginFailed => 'เพิ่มปลั๊กอินไม่สำเร็จ';

  @override
  String addPluginFailedWithError(Object error) {
    return 'เพิ่มปลั๊กอินไม่สำเร็จ: $error';
  }

  @override
  String get addPluginFromLocalFile => 'เพิ่มปลั๊กอินจากไฟล์ในเครื่อง';

  @override
  String get addPluginFromUrl => 'เพิ่มปลั๊กอินจาก URL';

  @override
  String get addRegexRule => 'เพิ่มกฎ Regex';

  @override
  String get addRule => 'เพิ่มกฎ';

  @override
  String addRuleFailed(Object error) {
    return 'เพิ่มกฎไม่สำเร็จ: $error';
  }

  @override
  String get addRuleTooltip => 'เพิ่มกฎ';

  @override
  String get addSilenceSubscription => 'เพิ่มการสมัครรับข้อมูลปิดเสียง';

  @override
  String get addSmsFilterRule => 'เพิ่มกฎตัวกรอง SMS';

  @override
  String get addSmsRule => 'เพิ่มกฎ SMS';

  @override
  String get addSmsSubscription => 'เพิ่มการสมัครรับข้อมูล SMS';

  @override
  String get addSubscription => 'เพิ่มการสมัครรับข้อมูล';

  @override
  String get addSubscriptionButton => 'เพิ่มการสมัครรับข้อมูล';

  @override
  String addSubscriptionFailed(Object error) {
    return 'เพิ่มการสมัครรับข้อมูลไม่สำเร็จ: $error';
  }

  @override
  String get addSubscriptionTooltip => 'เพิ่มการสมัครรับข้อมูล';

  @override
  String get addToBlacklist => 'เพิ่มในรายการบล็อก';

  @override
  String get addToFavorites => 'เพิ่มในรายการโปรด';

  @override
  String get addToRules => 'เพิ่มในกฎ';

  @override
  String get addToWhitelist => 'เพิ่มในรายการที่อนุญาต';

  @override
  String get agent => 'ตัวแทน';

  @override
  String get all => 'ทั้งหมด';

  @override
  String get allCallsTab => 'ทั้งหมด';

  @override
  String get allow => 'อนุญาต';

  @override
  String get allowAllAllowRules => 'อนุญาตกฎอนุญาตทั้งหมด';

  @override
  String get allowAllAllowRulesDesc => 'อนุญาตการโทรจากกฎอนุญาต';

  @override
  String get allowAllBlacklistedNumbers =>
      'อนุญาตหมายเลขที่อยู่ในรายการบล็อกทั้งหมด';

  @override
  String get allowAllBlockRules => 'อนุญาตกฎบล็อกทั้งหมด';

  @override
  String get allowAllBlockRulesDesc => 'อนุญาตการโทรจากกฎบล็อก';

  @override
  String get allowAllowedNumbers => 'อนุญาตหมายเลขที่อนุญาต';

  @override
  String get allowAllowedNumbersDesc => 'อนุญาตการโทรจากรายการที่อนุญาต';

  @override
  String get allowBlock => 'อนุญาต/บล็อก';

  @override
  String get allowBlockedNumbers => 'อนุญาตหมายเลขที่บล็อก';

  @override
  String get allowBlockedNumbersDesc => 'อนุญาตการโทรจากรายการบล็อก';

  @override
  String get allowedBlockedRule => 'กฎอนุญาต/บล็อก';

  @override
  String get allowedBlockedRuleEditDialogTitle => 'แก้ไขกฎอนุญาต/บล็อก';

  @override
  String get allowedBlockedRuleManagement => 'การจัดการกฎอนุญาต/บล็อก';

  @override
  String get allowNonExceededNumbers => 'อนุญาตหมายเลขที่ไม่เกิน';

  @override
  String get allowNonExceededNumbersDescription =>
      'อนุญาตหมายเลขโดยอัตโนมัติที่ไม่เกินเกณฑ์จำนวน';

  @override
  String get allowRegexAllowRules => 'อนุญาตกฎ Regex';

  @override
  String get allowRegexAllowRulesDesc =>
      'เปิดใช้งานการจับคู่รูปแบบ regex สำหรับกฎอนุญาต';

  @override
  String get allowRegexAllowRulesDescription =>
      'เปิดใช้งานกฎตามรูปแบบ Regex สำหรับการอนุญาต';

  @override
  String get allowRegexBlockRules => 'อนุญาตกฎ Regex';

  @override
  String get allowRegexBlockRulesDesc =>
      'เปิดใช้งานการจับคู่รูปแบบ regex สำหรับกฎบล็อก';

  @override
  String get allowRegexBlockRulesDescription =>
      'เปิดใช้งานกฎตามรูปแบบ Regex สำหรับการบล็อก';

  @override
  String get allowRule => 'กฎอนุญาต';

  @override
  String get allowRules => 'กฎอนุญาต';

  @override
  String get allPermissionsGranted => 'ได้รับสิทธิ์ทั้งหมดแล้ว';

  @override
  String get allSettingsCompleted => 'ตั้งค่าทั้งหมดเสร็จสมบูรณ์แล้ว';

  @override
  String allUpdateSuccess(Object count) {
    return 'อัปเดตทั้งหมดเสร็จสมบูรณ์แล้ว ($count กฎ)';
  }

  @override
  String get answerThenHangup => 'รับสายแล้ววางสาย';

  @override
  String get applicationSoftware => 'ซอฟต์แวร์แอปพลิเคชัน';

  @override
  String get apply => 'ใช้';

  @override
  String get appName => 'Your Call Your Rule';

  @override
  String get authorizationFailedCheckCredentialsMessage =>
      'การยืนยันตัวตนล้มเหลว: โปรดตรวจสอบรหัสไคลเอ็นต์และคีย์';

  @override
  String get authorizationFailedMessage => 'การยืนยันตัวตนล้มเหลว';

  @override
  String get authorizationSuccessMessage => 'การยืนยันตัวตนสำเร็จ';

  @override
  String get authorizeLoginButton => 'อนุญาตการเข้าสู่ระบบ';

  @override
  String get automotiveIndustry => 'อุตสาหกรรมยานยนต์';

  @override
  String get autoSyncLabel => 'ซิงค์อัตโนมัติ';

  @override
  String get autoUpdate => 'อัปเดตอัตโนมัติ';

  @override
  String get autoUpdateDescription =>
      'ตั้งค่าช่วงเวลาอัปเดตอัตโนมัติสำหรับการสมัครสมาชิกหรืออัปเดตด้วยตนเอง';

  @override
  String get autoUpdateSettings => 'การตั้งค่าอัปเดตอัตโนมัติ';

  @override
  String get autoUpdateSubtitle =>
      'จัดการการอัปเดตอัตโนมัติสำหรับกฎและปลั๊กอิน';

  @override
  String get autoUpdateTitle => 'อัปเดตอัตโนมัติ';

  @override
  String get avatarBorderColor => 'สีขอบอวาตาร์';

  @override
  String get avatarBorderSize => 'ขนาดขอบอวาตาร์';

  @override
  String get avatarIconSizesSetting => 'ขนาดอวาตาร์และไอคอน';

  @override
  String get avatarPosition => 'ตำแหน่งอวาตาร์';

  @override
  String get avatarSize => 'ขนาดอวาตาร์';

  @override
  String axisPosition(Object axis) {
    return 'ตำแหน่ง $axis';
  }

  @override
  String get backgroundGradientSetting => 'การไล่ระดับสีพื้นหลัง';

  @override
  String get backup => 'สำรองข้อมูล';

  @override
  String get backupAndRestore => 'สำรองและกู้คืน';

  @override
  String get backupAndRestoreSubtitle => 'สำรองหรือกู้คืนข้อมูลแอปพลิเคชัน';

  @override
  String get backupAndRestoreTitle => 'สำรองและกู้คืน';

  @override
  String get backupFailed => 'การสำรองข้อมูลล้มเหลว';

  @override
  String get backupSettings => 'การตั้งค่าสำรองข้อมูล';

  @override
  String get backupToCloud => 'สำรองข้อมูลไปยังคลาวด์';

  @override
  String backupToCloudFailed(Object error) {
    return 'ไม่สามารถสำรองข้อมูลไปยังคลาวด์ได้: $error';
  }

  @override
  String get backupToCloudSuccess => 'สำรองข้อมูลไปยังคลาวด์สำเร็จแล้ว';

  @override
  String get bank => 'ธนาคาร';

  @override
  String get basicInfo => 'ข้อมูลพื้นฐาน';

  @override
  String get basicRuleFilter => 'ตัวกรองกฎพื้นฐาน';

  @override
  String get basicRuleFiltering => 'การกรองกฎพื้นฐาน';

  @override
  String get basicRuleFilteringExplanation =>
      '• การกรองกฎพื้นฐาน: กรองกฎตามรายการที่ถูกบล็อก รายการที่อนุญาต และนิพจน์ทั่วไป';

  @override
  String get basicRuleFilterSubtitle =>
      'กรองการโทรโดยใช้รายการที่ถูกบล็อก/รายการที่อนุญาต และนิพจน์ทั่วไป';

  @override
  String batchDeleteContactsConfirm(Object count) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบผู้ติดต่อที่เลือก $count รายการ';
  }

  @override
  String batchDeleteLabelsConfirm(Object count) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบป้ายกำกับ $count รายการ';
  }

  @override
  String get blacklist => 'รายการที่ถูกบล็อก';

  @override
  String get blacklistingAndWhitelisting => 'การบล็อกและการอนุญาต';

  @override
  String get blackWhiteList => 'รายการที่ถูกบล็อก/รายการที่อนุญาต';

  @override
  String get block => 'บล็อก';

  @override
  String get blockCalls => 'บล็อกการโทร';

  @override
  String get blocked => 'ถูกบล็อก';

  @override
  String get blockedCalls => 'สายที่ถูกบล็อก';

  @override
  String get blockedCallsTitle => 'สายที่ถูกบล็อก';

  @override
  String get blockedSpamCalls => 'สายสแปมที่ถูกบล็อก';

  @override
  String get blockingTrend => 'แนวโน้มการบล็อก';

  @override
  String get blockInternationalCalls =>
      'ตรงกับหมายเลขที่ไม่ขึ้นต้นด้วย + หรือ 00';

  @override
  String get blockInternationalCallsTitle => 'บล็อกสายต่างประเทศ';

  @override
  String get blockMobileNumbers => 'ตรงกับหมายเลขที่ไม่ขึ้นต้นด้วย 13-19';

  @override
  String get blockMobileNumbersTitle => 'บล็อกหมายเลขโทรศัพท์มือถือ';

  @override
  String get blockPremiumRateNumbers =>
      'ตรงกับหมายเลขที่ไม่ขึ้นต้นด้วย 118 หรือ 120-190';

  @override
  String get blockPremiumRateNumbersTitle =>
      'บล็อกหมายเลขโทรศัพท์อัตราพรีเมียม';

  @override
  String get blockRule => 'กฎการบล็อก';

  @override
  String get blockRules => 'กฎการบล็อก';

  @override
  String get blockSpecificAreaCodes =>
      'ตรงกับหมายเลขที่ขึ้นต้นด้วย 0 + 2-3 หลัก';

  @override
  String get blockSpecificAreaCodesTitle => 'บล็อกรหัสพื้นที่เฉพาะ:';

  @override
  String get blockTypeAnalysisTitle => 'การวิเคราะห์ประเภทการบล็อก';

  @override
  String get both => 'ทั้งสอง';

  @override
  String get bulkDelete => 'ลบจำนวนมาก';

  @override
  String get bulkDeleteContacts => 'ลบผู้ติดต่อจำนวนมาก';

  @override
  String get bulkDeleteLabels => 'ลบป้ายกำกับจำนวนมาก';

  @override
  String get call => 'โทร';

  @override
  String get callback => 'โทรกลับ';

  @override
  String get callBlocking => 'การบล็อกสาย';

  @override
  String get callerIdApp => 'แอป ID ผู้โทร';

  @override
  String get callerIdCustomizationTitle => 'ปรับแต่ง ID ผู้โทร';

  @override
  String get callerIdDisplayMode => 'รูปแบบการแสดงหมายเลขผู้โทร';

  @override
  String callerIdMarkedByCount(Object count) {
    return 'ถูกทำเครื่องหมายโดย $count';
  }

  @override
  String get callerIdPreview => 'แสดงตัวอย่างหมายเลขผู้โทร';

  @override
  String get callFilterRules => 'กฎการกรองสาย';

  @override
  String get callFilterRulesDescription => 'ตั้งค่ากฎพื้นฐานสำหรับการกรองสาย';

  @override
  String get callFilterSettings => 'การตั้งค่าการกรองสาย';

  @override
  String get callFrequencyInterceptionSubtitle =>
      'ตั้งค่าขีดจำกัดความถี่การโทรและกฎการบล็อก';

  @override
  String get callFrequencyInterceptionTitle => 'การดักจับความถี่การโทร';

  @override
  String get callHistory => 'ประวัติการโทร';

  @override
  String get callHistoryInfoDesc =>
      'แสดงประวัติการโทรของคุณที่นี่ รวมถึงสายเรียกเข้า สายโทรออก และสายที่ไม่ได้รับ';

  @override
  String get callHistoryInfoTitle => 'ประวัติการโทร';

  @override
  String get callHistoryTab => 'ประวัติการโทร';

  @override
  String get callScreeningPermission => 'สิทธิ์การคัดกรองสาย';

  @override
  String get callScreeningPermissionDescription =>
      'ใช้เพื่อคัดกรองและบล็อกสายสแปม';

  @override
  String get callScreeningPermissionNotGranted =>
      'ไม่ได้รับสิทธิ์การคัดกรองสาย อาจส่งผลต่อการทำงานของแอป';

  @override
  String get callStatistics => 'สถิติการโทร';

  @override
  String get callTypeAnswered => 'รับสาย';

  @override
  String get callTypeBlocked => 'บล็อก';

  @override
  String get callTypeIconColor => 'สีไอคอนประเภทการโทร';

  @override
  String get callTypeMissed => 'สายที่ไม่ได้รับ';

  @override
  String get callTypeOutgoing => 'สายโทรออก';

  @override
  String get callTypePosition => 'ตำแหน่งประเภทการโทร';

  @override
  String get callTypeUnknown => 'ไม่ทราบ';

  @override
  String get cancelButton => 'ยกเลิก';

  @override
  String get carRental => 'เช่ารถ';

  @override
  String get carrier => 'ผู้ให้บริการ';

  @override
  String get carrierColor => 'สีของผู้ให้บริการ';

  @override
  String get carrierFontSize => 'ขนาดตัวอักษรของผู้ให้บริการ';

  @override
  String get carrierPosition => 'ตำแหน่งของผู้ให้บริการ';

  @override
  String get changeLabel => 'เปลี่ยนป้ายกำกับ';

  @override
  String changePluginStatusFailed(Object error) {
    return 'ไม่สามารถเปลี่ยนสถานะปลั๊กอิน: $error';
  }

  @override
  String changeSubscriptionStatusFailed(Object error) {
    return 'ไม่สามารถเปลี่ยนสถานะการสมัครสมาชิก: $error';
  }

  @override
  String get charity => 'การกุศล';

  @override
  String get chartOneWeekAgo => '1 สัปดาห์ที่แล้ว';

  @override
  String get chartThreeDaysAgo => '3 วันที่แล้ว';

  @override
  String get chartToday => 'วันนี้';

  @override
  String get checkFileFormat => 'โปรดตรวจสอบรูปแบบไฟล์หรือสิทธิ์';

  @override
  String checkPermissionFailed(Object error) {
    return 'ไม่สามารถตรวจสอบสิทธิ์: $error';
  }

  @override
  String get chooseDefaultInterceptAction =>
      'เลือกการดำเนินการสกัดกั้นเริ่มต้น';

  @override
  String get clearFilter => 'ล้างตัวกรอง';

  @override
  String get clearLabelFilterButton => 'ล้างตัวกรองป้ายกำกับ';

  @override
  String get closeButton => 'ปิด';

  @override
  String get cloudSync => 'การซิงโครไนซ์คลาวด์';

  @override
  String get cloudSyncAndBackupTitle => 'การซิงโครไนซ์คลาวด์และการสำรองข้อมูล';

  @override
  String get cloudSyncSettingsSubtitle =>
      'กำหนดค่า WebDAV, OneDrive และ Google Drive';

  @override
  String get cloudSyncSettingsTitle => 'การตั้งค่าการซิงโครไนซ์คลาวด์';

  @override
  String get cloudSyncTitle => 'การซิงโครไนซ์คลาวด์';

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
  String get collection => 'การทวงหนี้';

  @override
  String get colorPickerTitle => 'เลือกสี';

  @override
  String get configManagement => 'การจัดการการกำหนดค่า';

  @override
  String get configUpdated => 'การกำหนดค่าอัปเดตแล้ว';

  @override
  String get configurationAdvice =>
      'ด้วยการกำหนดค่าที่เหมาะสม คุณสามารถตั้งค่ากลยุทธ์การกรองที่แตกต่างกันสำหรับซิมการ์ดทำงานและซิมการ์ดส่วนตัว';

  @override
  String get configureBackupOptions => 'กำหนดค่าตัวเลือกการสำรองข้อมูล';

  @override
  String get configureCloudSyncService => 'กำหนดค่าบริการซิงโครไนซ์คลาวด์';

  @override
  String get configureCloudSyncServiceMessage =>
      'โปรดกำหนดค่าบริการซิงโครไนซ์คลาวด์เพื่อเปิดใช้งานการซิงโครไนซ์หลายอุปกรณ์';

  @override
  String get configureSimCardFilterRules => 'กำหนดค่ากฎการกรองซิมการ์ด';

  @override
  String get confirm => 'ยืนยัน';

  @override
  String get confirmButton => 'ยืนยัน';

  @override
  String get confirmDelete => 'ยืนยันการลบ';

  @override
  String confirmDeleteLabel(Object name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบป้ายกำกับ \"$name\"';
  }

  @override
  String confirmDeletePlugin(Object name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบปลั๊กอิน \"$name\"?';
  }

  @override
  String confirmDeletePlugins(Object count) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $count ปลั๊กอิน?';
  }

  @override
  String get confirmDeleteRuleMessage =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบกฎนี้? การดำเนินการนี้ไม่สามารถยกเลิกได้';

  @override
  String get confirmDeleteSmsFilterRule =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบกฎตัวกรอง SMS นี้?';

  @override
  String get confirmDeleteSmsRule => 'คุณแน่ใจหรือไม่ว่าต้องการลบกฎ SMS นี้?';

  @override
  String confirmDeleteSubscriptions(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $name?';
  }

  @override
  String get confirmPassword => 'ยืนยันรหัสผ่าน';

  @override
  String get connectedStatus => 'เชื่อมต่อแล้ว';

  @override
  String get connectionFailedCheckCredentialsMessage =>
      'การเชื่อมต่อล้มเหลว: โปรดตรวจสอบที่อยู่เซิร์ฟเวอร์ ชื่อผู้ใช้ และรหัสผ่าน';

  @override
  String get connectionFailedMessage => 'การเชื่อมต่อล้มเหลว';

  @override
  String get connectionStatusLabel => 'สถานะการเชื่อมต่อ';

  @override
  String get connectionSuccessMessage => 'เชื่อมต่อสำเร็จ';

  @override
  String get contactAddSuccess => 'เพิ่มผู้ติดต่อสำเร็จ';

  @override
  String get contactDeleted => 'ลบผู้ติดต่อแล้ว';

  @override
  String get contactNameLabel => 'ชื่อ';

  @override
  String get contactNotFound => 'ไม่พบผู้ติดต่อ';

  @override
  String get contacts => 'ผู้ติดต่อ';

  @override
  String contactsDeleted(Object count) {
    return 'ลบผู้ติดต่อแล้ว $count รายการ';
  }

  @override
  String get contactsManagement => 'การจัดการผู้ติดต่อ';

  @override
  String get contactsPermission => 'สิทธิ์การเข้าถึงรายชื่อผู้ติดต่อ';

  @override
  String get contactsPermissionDescription =>
      'ใช้เพื่อระบุสายเรียกเข้าจากผู้ติดต่อ';

  @override
  String get contactsTab => 'ผู้ติดต่อ';

  @override
  String get contactSubscriptionDescription =>
      'สมัครรับรายชื่อผู้ติดต่อผ่าน URL อัปเดตข้อมูลผู้ติดต่อและป้ายกำกับโดยอัตโนมัติ รองรับข้อมูลรูปแบบ JSON';

  @override
  String get contactUpdateSuccess => 'อัปเดตผู้ติดต่อสำเร็จ';

  @override
  String get contactUs => 'ติดต่อเรา';

  @override
  String get content => 'เนื้อหา';

  @override
  String get contentRegex => 'นิพจน์ทั่วไปของเนื้อหา';

  @override
  String get countColor => 'สีของจำนวน';

  @override
  String get countFontSize => 'ขนาดตัวอักษรของจำนวน';

  @override
  String get countPosition => 'ตำแหน่งของจำนวน';

  @override
  String get country => 'ประเทศ';

  @override
  String get countryNameColor => 'สีชื่อประเทศ';

  @override
  String get countryNameFontSize => 'ขนาดตัวอักษรชื่อประเทศ';

  @override
  String get countryRegionNamePosition => 'ตำแหน่งชื่อประเทศ/ภูมิภาค';

  @override
  String get countThresholdDescription =>
      'ตั้งค่าเกณฑ์จำนวนขั้นต่ำที่ต้องการเพื่อเรียกใช้การดำเนินการกรอง';

  @override
  String get countThresholdLabel => 'เกณฑ์จำนวน';

  @override
  String get createdRules => 'กฎที่สร้างขึ้น';

  @override
  String get csvFormat => 'รูปแบบ CSV';

  @override
  String get currentDeviceLabel => 'ป้ายกำกับอุปกรณ์ปัจจุบัน';

  @override
  String get currentDeviceTitle => 'อุปกรณ์ปัจจุบัน';

  @override
  String get currentLanguage => 'ภาษาปัจจุบัน';

  @override
  String get customerService => 'ฝ่ายบริการลูกค้า';

  @override
  String get dashboardTab => 'แดชบอร์ด';

  @override
  String get dataAnalysis => 'การวิเคราะห์ข้อมูล';

  @override
  String dataLoadFailure(Object error) {
    return 'ไม่สามารถโหลดข้อมูลได้: $error';
  }

  @override
  String dataLoadingFailed(Object error) {
    return 'ไม่สามารถโหลดข้อมูลได้: $error';
  }

  @override
  String get dataMigration => 'การย้ายข้อมูล';

  @override
  String get dataMigrationDescription =>
      'ฟีเจอร์นี้ช่วยให้คุณถ่ายโอนข้อมูลทั้งหมดระหว่างอุปกรณ์ได้ ขณะนี้คุณสามารถใช้ฟีเจอร์สำรองและกู้คืนเพื่อย้ายข้อมูลของคุณด้วยตนเองได้';

  @override
  String get dataSourceReminder => 'คำเตือนแหล่งข้อมูล';

  @override
  String days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
      one: '1 วัน',
    );
    return '$_temp0';
  }

  @override
  String daysVip(Object days) {
    return '$days วัน VIP';
  }

  @override
  String get debtCollection => 'การทวงหนี้';

  @override
  String get delete => 'ลบ';

  @override
  String get deleteButton => 'ลบ';

  @override
  String get deleteContact => 'ลบผู้ติดต่อ';

  @override
  String deleteContactConfirm(Object name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $name';
  }

  @override
  String deleteFailed(Object error) {
    return 'การล้มเหลวในการลบ: $error';
  }

  @override
  String get deleteLabel => 'ลบป้ายกำกับ';

  @override
  String deleteLabelFailed(Object error) {
    return 'ไม่สามารถลบป้ายกำกับได้: $error';
  }

  @override
  String get deletePlugin => 'ลบปลั๊กอิน';

  @override
  String deletePluginFailed(Object error) {
    return 'ไม่สามารถลบปลั๊กอินได้: $error';
  }

  @override
  String get deletePlugins => 'ลบปลั๊กอิน';

  @override
  String deletePluginsFailed(Object error) {
    return 'ไม่สามารถลบปลั๊กอินได้: $error';
  }

  @override
  String get deleteRule => 'ลบกฎ';

  @override
  String deleteRuleFailed(Object error) {
    return 'การล้มเหลวในการลบ: $error';
  }

  @override
  String get deleteSelected => 'ลบรายการที่เลือก';

  @override
  String get deleteSubscription => 'ลบการสมัครรับ';

  @override
  String deleteSubscriptionConfirm(Object name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบการสมัครรับ \"$name\"';
  }

  @override
  String deleteSubscriptionFailed(Object error) {
    return 'ไม่สามารถลบการสมัครรับได้: $error';
  }

  @override
  String get deleteSuccess => 'ลบสำเร็จ';

  @override
  String get delivery => 'การจัดส่ง';

  @override
  String get deviceIDLabel => 'รหัสอุปกรณ์';

  @override
  String get deviceManagementSubtitle => 'จัดการการซิงโครไนซ์หลายอุปกรณ์';

  @override
  String get deviceManagementTitle => 'การจัดการอุปกรณ์';

  @override
  String get deviceModelLabel => 'รุ่นอุปกรณ์';

  @override
  String get deviceName => 'ชื่ออุปกรณ์';

  @override
  String get deviceNameLabel => 'ชื่ออุปกรณ์';

  @override
  String get deviceRenamedSuccessfullyMessage => 'เปลี่ยนชื่ออุปกรณ์สำเร็จแล้ว';

  @override
  String get devicesSynchronizedSuccessfullyMessage =>
      'ซิงโครไนซ์อุปกรณ์สำเร็จแล้ว';

  @override
  String get deviceUnregisteredSuccessfullyMessage =>
      'ยกเลิกการลงทะเบียนอุปกรณ์สำเร็จแล้ว';

  @override
  String get dialogTitle => 'คำอธิบายรูปแบบ Regex';

  @override
  String get differentFromLocalCounter =>
      'ฟีเจอร์นี้แตกต่างจากตัวกรองตัวนับภายในเครื่อง เนื่องจากมุ่งเน้นไปที่รูปแบบการโทรซ้ำๆ ในช่วงเวลาสั้นๆ แทนที่จะเป็นการนับเครื่องหมายในระยะยาว';

  @override
  String get disabled => 'ปิดใช้งาน';

  @override
  String get disabledStatus => 'ปิดใช้งาน';

  @override
  String get disableGlobalPlugins => 'ปิดใช้งานปลั๊กอินทั่วโลก';

  @override
  String get disconnectButton => 'ตัดการเชื่อมต่อ';

  @override
  String get disconnectedMessage => 'ตัดการเชื่อมต่อแล้ว';

  @override
  String get disconnectedStatus => 'ตัดการเชื่อมต่อแล้ว';

  @override
  String get disconnectFailedMessage => 'การตัดการเชื่อมต่อล้มเหลว';

  @override
  String get done => 'เสร็จสิ้น';

  @override
  String get dualSimAdvice =>
      'ฟีเจอร์นี้มีประโยชน์อย่างยิ่งสำหรับโทรศัพท์ Dual-SIM ในการตั้งค่ากลยุทธ์การกรองที่แตกต่างกันสำหรับซิมการ์ดที่ทำงานและส่วนตัว';

  @override
  String get earlier => 'ก่อนหน้านี้';

  @override
  String get ecommerce => 'อีคอมเมิร์ซ';

  @override
  String get edit => 'แก้ไข';

  @override
  String get editContact => 'แก้ไขผู้ติดต่อ';

  @override
  String get editLabel => 'แก้ไขป้ายกำกับ';

  @override
  String get editPhoneRule => 'แก้ไขกฎโทรศัพท์';

  @override
  String get editRule => 'แก้ไขกฎ';

  @override
  String get education => 'การศึกษา';

  @override
  String get elementPositionsSetting => 'ตำแหน่งองค์ประกอบ';

  @override
  String get email => 'อีเมล';

  @override
  String get enableCallFilter => 'เปิดใช้งานการกรองการโทร';

  @override
  String get enableCallFilterDescription =>
      'เมื่อเปิดใช้งาน การโทรเข้าจะถูกตรวจสอบกับรายการกฎด้านล่าง โดยค่าเริ่มต้น กฎการกรองการโทรจะไม่ถูกซิงโครไนซ์ระหว่างอุปกรณ์';

  @override
  String get enabled => 'เปิดใช้งาน';

  @override
  String get enabledStatus => 'เปิดใช้งาน';

  @override
  String get enableEncryption => 'เปิดใช้งานการเข้ารหัส';

  @override
  String get enableEncryptionDescription => 'เข้ารหัสไฟล์สำรอง';

  @override
  String get enableGlobalPlugins => 'เปิดใช้งานปลั๊กอินทั่วโลก';

  @override
  String get enableLocalCountFilter => 'เปิดใช้งานตัวกรองตัวนับภายในเครื่อง';

  @override
  String get enableLocalCountFilterDescription =>
      'กรองสายสแปมโดยอัตโนมัติตามจำนวนการตั้งค่าการโทร';

  @override
  String get enableLocalNotification => 'ใช้การแจ้งเตือนภายในเครื่อง';

  @override
  String get enableLocalNotificationDescription =>
      'เมื่อเปิดใช้งาน การแจ้งเตือนสำหรับข้อความที่กรองจะแสดงบนอุปกรณ์';

  @override
  String get enableLocationSummary => 'ตำแหน่ง';

  @override
  String get enableMuteRules => 'เปิดใช้งานกฎปิดเสียง';

  @override
  String get enableMuteRulesDesc => 'ใช้การกำหนดค่ากฎการดักจับแบบปิดเสียง';

  @override
  String get enableNoneActionRules => 'เปิดใช้งานกฎไม่มีการดำเนินการ';

  @override
  String get enableNoneActionRulesDesc =>
      'อนุญาตให้กำหนดค่ากฎที่ไม่มีการดำเนินการดักจับ';

  @override
  String get enableRemoteNumberFilter => 'เปิดใช้งานตัวกรองหมายเลขระยะไกล';

  @override
  String get enableRemoteNumberFilterDescription =>
      'ใช้ฐานข้อมูลระยะไกลเพื่อกรองหมายเลข';

  @override
  String get enableRule => 'เปิดใช้งานกฎ';

  @override
  String get enableSmsFilter => 'เปิดใช้งานการกรอง SMS';

  @override
  String get enableSmsFilterDescription =>
      'เมื่อเปิดใช้งาน ข้อความจะถูกกรองโดยอัตโนมัติตามกฎ';

  @override
  String get enableTimeInterception => 'เปิดใช้งานการดักจับเวลา';

  @override
  String get enableTimeInterceptionDescription =>
      'ดักจับการโทรซ้ำๆ ภายในช่วงเวลาสั้นๆ';

  @override
  String get enableTimeInterceptor => 'เปิดใช้งานตัวดักจับเวลา';

  @override
  String get endCallImmediately => 'วางสายทันที';

  @override
  String get endColor => 'สีสิ้นสุด';

  @override
  String get endDate => 'วันที่สิ้นสุด';

  @override
  String get enhancedFilterInstructionsTitle => 'คำแนะนำระบบตัวกรองขั้นสูง';

  @override
  String get enhancedFilterSettings => 'การตั้งค่าตัวกรองขั้นสูง';

  @override
  String get enhancedFilterSettingsTitle => 'การตั้งค่าตัวกรองขั้นสูง';

  @override
  String get enhancedFilterSystemDescription =>
      'ระบบตัวกรองขั้นสูงรองรับทั้งกฎทั่วโลกและการกำหนดค่าการกรองต่อซิมการ์ด';

  @override
  String get enterBothPhoneNumberAndRegexPatternMessage =>
      'โปรดป้อนทั้งหมายเลขโทรศัพท์และรูปแบบ Regex';

  @override
  String get enterContactName => 'โปรดป้อนชื่อผู้ติดต่อ';

  @override
  String get enterDeviceName => 'ป้อนชื่ออุปกรณ์';

  @override
  String get enterEmailOptional => 'โปรดป้อนอีเมล (ไม่บังคับ)';

  @override
  String get enterEncryptionPasswordHint => 'ป้อนรหัสผ่านการเข้ารหัส';

  @override
  String get enterIconCode => 'ป้อนรหัสไอคอน';

  @override
  String get enterName => 'ป้อนชื่อผู้ติดต่อ';

  @override
  String get enterNewDeviceNameHint => 'ป้อนชื่อใหม่สำหรับอุปกรณ์นี้';

  @override
  String get enterPasswordAgain => 'ป้อนรหัสผ่านอีกครั้ง';

  @override
  String get enterPhoneNumber => 'ป้อนหมายเลขโทรศัพท์';

  @override
  String get enterPhoneNumberHint => 'ป้อนหมายเลขโทรศัพท์เพื่อทดสอบ';

  @override
  String get enterPhoneNumberMultiple =>
      'โปรดป้อนหมายเลขโทรศัพท์ หลายหมายเลขคั่นด้วยเครื่องหมายจุลภาค';

  @override
  String get enterPhoneNumberToStartSearch =>
      'ป้อนหมายเลขโทรศัพท์เพื่อเริ่มการค้นหา';

  @override
  String get enterPhoneNumberToVerify => 'ป้อนหมายเลขโทรศัพท์เพื่อยืนยัน';

  @override
  String get enterPluginName => 'ป้อนชื่อปลั๊กอิน';

  @override
  String get enterPluginUrl => 'ป้อนที่อยู่ URL ของปลั๊กอิน';

  @override
  String get enterRegexHint => 'ป้อนรูปแบบ regex';

  @override
  String get enterRuleNameAndPatternMessage => 'กรุณากรอกชื่อกฎและรูปแบบ Regex';

  @override
  String get enterRuleNameHint => 'กรอกชื่อกฎ';

  @override
  String get enterSearchContent => 'กรุณากรอกเนื้อหาที่ต้องการค้นหา';

  @override
  String get enterSubscriptionName => 'กรอกชื่อการสมัครสมาชิก';

  @override
  String get enterSubscriptionUrl => 'กรอก URL การสมัครสมาชิก';

  @override
  String get enterSyncFolderNameHint =>
      'กรุณากรอกชื่อโฟลเดอร์ที่จะซิงค์ (ค่าเริ่มต้น: NotificationManager)';

  @override
  String get entertainment => 'ความบันเทิง';

  @override
  String get enterValidNameAndUrl => 'กรุณากรอกชื่อและ URL ที่ถูกต้อง';

  @override
  String get enterValidUrl => 'กรุณากรอก URL ที่ถูกต้อง';

  @override
  String get enterVersion => 'กรอกเวอร์ชัน';

  @override
  String get enterWebDAVPasswordHint => 'กรุณากรอกรหัสผ่าน WebDAV';

  @override
  String get enterWebDAVServerAddressHint =>
      'กรุณากรอกที่อยู่เซิร์ฟเวอร์ WebDAV';

  @override
  String get enterWebDAVUsernameHint => 'กรุณากรอกชื่อผู้ใช้ WebDAV';

  @override
  String errorOccurredMessage(Object error) {
    return 'เกิดข้อผิดพลาด: $error';
  }

  @override
  String errorRenamingDeviceMessage(Object error) {
    return 'เกิดข้อผิดพลาดในการเปลี่ยนชื่ออุปกรณ์: $error';
  }

  @override
  String errorSynchronizingDevicesMessage(Object error) {
    return 'เกิดข้อผิดพลาดในการซิงค์อุปกรณ์: $error';
  }

  @override
  String errorUnregisteringDeviceMessage(Object error) {
    return 'เกิดข้อผิดพลาดในการยกเลิกการลงทะเบียนอุปกรณ์: $error';
  }

  @override
  String get exampleBlock400Prefix => 'เช่น หมายเลขนำหน้า 400';

  @override
  String get exampleBlockMarketingSms => 'เช่น บล็อก SMS การตลาด';

  @override
  String get exampleContentRegexHint => 'ตัวอย่าง Regex เนื้อหา';

  @override
  String get exampleCouponPromotionDiscount =>
      'เช่น .*(coupon|promotion|discount).*';

  @override
  String get exampleFamilyFriends => 'เช่น ครอบครัว, เพื่อน, ฯลฯ';

  @override
  String get examplePhoneNumber => 'เช่น 10086, 12345, ฯลฯ';

  @override
  String get exampleRegex400Prefix => 'ตัวอย่าง Regex สำหรับหมายเลขนำหน้า 400';

  @override
  String get exampleSenderRegexHint => 'ตัวอย่าง';

  @override
  String get exchange => 'แลกเปลี่ยน';

  @override
  String get exchangeNow => 'แลกเปลี่ยนทันที';

  @override
  String get exchangeVip => 'แลกเปลี่ยน VIP';

  @override
  String expiryTime(Object time) {
    return 'เวลาหมดอายุ: $time';
  }

  @override
  String get export => 'ส่งออก';

  @override
  String get exportAllApplicationSettings =>
      'ส่งออกการตั้งค่าแอปพลิเคชันทั้งหมด';

  @override
  String get exportAllRuleConfigurations => 'ส่งออกการกำหนดค่ากฎทั้งหมด';

  @override
  String get exportConfig => 'ส่งออกการกำหนดค่า';

  @override
  String get exportContacts => 'ส่งออกรายชื่อติดต่อ';

  @override
  String get exportData => 'ส่งออกข้อมูล';

  @override
  String get exportFailed => 'ส่งออกไม่สำเร็จ';

  @override
  String get exportFailure => 'ส่งออกการกำหนดค่าไม่สำเร็จ';

  @override
  String get exportFeatureComingSoon => 'ฟีเจอร์ส่งออกกำลังจะมาเร็วๆ นี้';

  @override
  String get exportLabels => 'ส่งออกป้ายกำกับ';

  @override
  String exportLabelsFailed(Object error) {
    return 'ส่งออกป้ายกำกับไม่สำเร็จ: $error';
  }

  @override
  String get exportPluginList => 'ส่งออกรายการปลั๊กอิน';

  @override
  String exportPluginListFailed(Object error) {
    return 'ส่งออกรายการปลั๊กอินไม่สำเร็จ: $error';
  }

  @override
  String get exportRules => 'ส่งออกกฎ';

  @override
  String get exportSmsRules => 'ส่งออกกฎ SMS';

  @override
  String get exportStatisticsData => 'ส่งออกข้อมูลสถิติ';

  @override
  String get exportSuccesslly => 'ส่งออกการกำหนดค่าสำเร็จแล้ว';

  @override
  String failedToAddRule(Object error) {
    return 'เพิ่มกฎไม่สำเร็จ: $error';
  }

  @override
  String failedToAddSmsSubscription(Object error) {
    return 'เพิ่มการสมัครสมาชิก SMS ไม่สำเร็จ: $error';
  }

  @override
  String failedToBackupSettings(Object error) {
    return 'สำรองข้อมูลการตั้งค่าไม่สำเร็จ: $error';
  }

  @override
  String get failedToDecryptBackupFile => 'ถอดรหัสไฟล์สำรองไม่สำเร็จ';

  @override
  String failedToDeleteSmsRule(Object error) {
    return 'ลบกฎ SMS ไม่สำเร็จ: $error';
  }

  @override
  String failedToExportRules(Object error) {
    return 'ส่งออกกฎไม่สำเร็จ: $error';
  }

  @override
  String failedToGetCallerIdInfo(Object error) {
    return 'ไม่สามารถรับข้อมูล ID ผู้โทร: $error';
  }

  @override
  String failedToImportRules(Object error) {
    return 'นำเข้ากฎไม่สำเร็จ: $error';
  }

  @override
  String get failedToRestoreSettings => 'กู้คืนการตั้งค่าไม่สำเร็จ';

  @override
  String failedToRestoreSettingsWithError(Object error) {
    return 'กู้คืนการตั้งค่าไม่สำเร็จ: $error';
  }

  @override
  String failedToToggleRuleStatus(Object error) {
    return 'เปลี่ยนสถานะกฎไม่สำเร็จ: $error';
  }

  @override
  String get favoriteContacts => 'รายชื่อติดต่อที่ชื่นชอบ';

  @override
  String get featureAddRules => '• เพิ่มกฎสำหรับเบอร์โทรศัพท์เฉพาะ';

  @override
  String get featureCenter => 'ศูนย์กลางฟีเจอร์';

  @override
  String get featureEnableDisable => '• เปิด/ปิดตัวกรองต่างๆ ต่อ SIM';

  @override
  String get featureListTitle => 'ฟีเจอร์:';

  @override
  String get featureManageRules => '• จัดการรายการกฎต่อ SIM';

  @override
  String get features => 'ฟีเจอร์';

  @override
  String get fetchingCallerIdInfo => 'กำลังดึงข้อมูล ID ผู้โทร...';

  @override
  String fileSavedTo(Object path) {
    return 'บันทึกไฟล์ที่: $path';
  }

  @override
  String get filter => 'ตัวกรอง';

  @override
  String get filterByLabel => 'กรองตามป้ายกำกับ';

  @override
  String get filterControlPanelTitle => 'แผงควบคุมตัวกรอง';

  @override
  String get filterControlSubtitle => 'จัดการสถานะเปิด/ปิดของตัวกรองทั้งหมด';

  @override
  String get filterControlTitle => 'ตัวควบคุมตัวกรอง';

  @override
  String get filtered => 'กรองแล้ว';

  @override
  String get filterExplanation => 'คำอธิบายตัวกรอง';

  @override
  String get filterManagement => 'การจัดการตัวกรอง';

  @override
  String get filterName => 'ชื่อตัวกรอง';

  @override
  String get filterPriorityNote =>
      'หมายเหตุ: มีความสัมพันธ์ลำดับความสำคัญระหว่างตัวกรอง โปรดดูเอกสารช่วยเหลือสำหรับรายละเอียด';

  @override
  String get filterSettings => 'การตั้งค่าตัวกรอง';

  @override
  String get filterSettingsTitle => 'การตั้งค่าตัวกรอง';

  @override
  String get filterSMS => 'กรอง SMS';

  @override
  String get filterToggleInstructions =>
      'เปิดหรือปิดตัวกรองสำหรับช่อง SIM นี้:';

  @override
  String filterToggleStatus(Object status, Object filterName) {
    return 'เปิด/ปิดตัวกรอง: $filterName';
  }

  @override
  String get filterType => 'ประเภทตัวกรอง';

  @override
  String get financial => 'การเงิน';

  @override
  String get flexibleCombinationFeature =>
      '• การผสมผสานที่ยืดหยุ่น: เปิด/ปิดตัวกรองต่อช่อง SIM';

  @override
  String get fontSizesSetting => 'ขนาดตัวอักษร';

  @override
  String foundRules(Object count) {
    return 'พบกฎ $count รายการ';
  }

  @override
  String get fraudAlert => 'การแจ้งเตือนการฉ้อโกง - วางสาย';

  @override
  String get fraudScamLikely => 'น่าจะเป็นการหลอกลวง';

  @override
  String get free => 'ฟรี';

  @override
  String get functionSettingsTitle => 'การตั้งค่าฟังก์ชัน';

  @override
  String generalUpdateFailure(Object error) {
    return 'อัปเดตล้มเหลว: $error';
  }

  @override
  String get getFree => 'รับฟรี';

  @override
  String get github => 'GitHub';

  @override
  String get globalFilterDescription =>
      'กำหนดค่าตัวกรองทั่วโลกสำหรับซิมการ์ดทั้งหมด:';

  @override
  String get globalFilterFeature =>
      '• ตัวกรองทั่วโลก: กฎพื้นฐานสำหรับสายเรียกเข้าทั้งหมด';

  @override
  String get globalFilterSettings => 'การตั้งค่าตัวกรองทั่วโลก';

  @override
  String get globalSettings => 'การตั้งค่าทั่วโลก';

  @override
  String get googleDriveAuthDescription =>
      'อนุญาตโดยใช้รหัสและคีย์ไคลเอ็นต์ Google Drive ที่กำหนดค่าในระบบ';

  @override
  String get googleDriveConfigTitle => 'การกำหนดค่า Google Drive';

  @override
  String get government => 'รัฐบาล';

  @override
  String get granted => 'ได้รับอนุญาตแล้ว';

  @override
  String get grantNecessaryPermissions => 'ให้สิทธิ์ที่จำเป็น';

  @override
  String get grantPermissions => 'ให้สิทธิ์';

  @override
  String get headhunter => 'ผู้สรรหาบุคลากร';

  @override
  String get height => 'ความสูง';

  @override
  String get homeTab => 'หน้าแรก';

  @override
  String get howItWorksPoint1 =>
      '• ระบบจะอนุญาตสายเรียกเข้าจากหมายเลขเดียวกันโดยอัตโนมัติภายในกรอบเวลาที่กำหนด';

  @override
  String get howItWorksPoint2 =>
      '• กรอบเวลาที่สั้นลงจะทำให้การสกัดกั้นเข้มงวดขึ้น กรอบเวลาที่ยาวขึ้นจะทำให้การสกัดกั้นหลวมขึ้น';

  @override
  String get howItWorksPoint3 =>
      '• ระบบจะตรวจสอบบันทึกการโทรเพื่อพิจารณาว่าเป็นสายที่โทรซ้ำหรือไม่';

  @override
  String get howItWorksTitle => 'วิธีการทำงาน:';

  @override
  String get iconCodeOptional => 'รหัสไอคอน (ไม่บังคับ)';

  @override
  String get iconSize => 'ขนาดไอคอน';

  @override
  String get import => 'นำเข้า';

  @override
  String get important => 'สำคัญ';

  @override
  String get importConfig => 'นำเข้าการกำหนดค่า';

  @override
  String get importContacts => 'นำเข้าผู้ติดต่อ';

  @override
  String get importExportContacts => 'นำเข้า/ส่งออกผู้ติดต่อ';

  @override
  String get importExportContactsTooltip => 'นำเข้า/ส่งออกผู้ติดต่อ';

  @override
  String get importExportRules => 'นำเข้า/ส่งออกกฎ';

  @override
  String importFailed(Object error) {
    return 'การนำเข้าล้มเหลว: $error';
  }

  @override
  String get importFailure => 'ไม่สามารถนำเข้าการกำหนดค่าได้';

  @override
  String get importFeatureComingSoon => 'ฟีเจอร์นำเข้าจะมาเร็วๆ นี้';

  @override
  String get importLabels => 'นำเข้าป้ายกำกับ';

  @override
  String importLabelsFailed(Object error) {
    return 'ไม่สามารถนำเข้าป้ายกำกับได้: $error';
  }

  @override
  String get importPluginList => 'นำเข้ารายการปลั๊กอิน';

  @override
  String importPluginListFailed(Object error) {
    return 'ไม่สามารถนำเข้ารายการปลั๊กอินได้: $error';
  }

  @override
  String importPluginSuccess(Object count) {
    return 'นำเข้าปลั๊กอินสำเร็จ $count รายการ';
  }

  @override
  String get importRuleConfigurationsFromFile => 'นำเข้าการกำหนดค่ากฎจากไฟล์';

  @override
  String get importRules => 'นำเข้ากฎ';

  @override
  String get importSuccess => 'นำเข้าสำเร็จ';

  @override
  String get incomingCallInterceptAction => 'การดำเนินการสกัดกั้นสายเรียกเข้า';

  @override
  String get incorrectPassword => 'รหัสผ่านไม่ถูกต้อง';

  @override
  String get initializing => 'กำลังเริ่มต้น';

  @override
  String get installed => 'ติดตั้งแล้ว';

  @override
  String get insufficientMarks => 'คะแนนไม่เพียงพอ';

  @override
  String get insurance => 'ประกันภัย';

  @override
  String get interceptAction => 'การดำเนินการสกัดกั้น';

  @override
  String get interceptionActionSettingsSubtitle =>
      'ตั้งค่าการจัดการสายที่ถูกบล็อก';

  @override
  String get interceptionActionSettingsTitle =>
      'การตั้งค่าการดำเนินการสกัดกั้น';

  @override
  String get interceptionTimeInterval => 'ช่วงเวลาสกัดกั้น';

  @override
  String get internet => 'อินเทอร์เน็ต';

  @override
  String intervalSetSuccess(Object service, Object days) {
    return 'ตั้งค่าช่วงเวลาอัปเดต $service เป็น $days วันแล้ว';
  }

  @override
  String get invalidContentRegex => 'Regex เนื้อหาไม่ถูกต้อง';

  @override
  String get invalidLabel => 'ป้ายชื่อไม่ถูกต้อง';

  @override
  String get invalidRegexPattern => 'รูปแบบนิพจน์ทั่วไปไม่ถูกต้อง';

  @override
  String get invalidSenderRegex => 'รูปแบบนิพจน์ทั่วไปของผู้ส่งไม่ถูกต้อง';

  @override
  String get joinTheTelegramChannelAndGroupForMoreInfo =>
      'เข้าร่วม Telegram Channel และ Group เพื่อข้อมูลเพิ่มเติม';

  @override
  String get jsonFormat => 'รูปแบบ JSON';

  @override
  String get keepAllVersions => 'เก็บทุกเวอร์ชัน';

  @override
  String get keepAllVersionsDescription => 'เก็บประวัติเวอร์ชันสำรองทั้งหมด';

  @override
  String get label => 'ป้ายชื่อ';

  @override
  String labelAddedSuccessfully(Object name) {
    return 'เพิ่มป้ายชื่อ \"$name\" สำเร็จแล้ว';
  }

  @override
  String get labelCategories => 'หมวดหมู่ป้ายชื่อ';

  @override
  String get labelDeleted => 'ลบป้ายชื่อแล้ว';

  @override
  String get labelDescription =>
      'ป้ายชื่อช่วยให้คุณจัดการผู้ติดต่อได้ดีขึ้น เพิ่มป้ายชื่อแบบกำหนดเองให้กับหมายเลขโทรศัพท์เพื่อระบุการโทรและข้อความได้ง่าย';

  @override
  String get labelFilterTooltip => 'ตัวกรองป้ายชื่อ';

  @override
  String get labelIconColor => 'สีไอคอนป้ายชื่อ';

  @override
  String get labelManagement => 'การจัดการป้ายชื่อ';

  @override
  String get labelNotFound => 'ไม่พบป้ายชื่อ';

  @override
  String get labels => 'ป้ายชื่อ';

  @override
  String get labelsColor => 'สีของป้ายชื่อ';

  @override
  String labelsDeleted(Object count) {
    return 'ลบป้ายชื่อแล้ว $count รายการ';
  }

  @override
  String get labelsExportedSuccessfully => 'ส่งออกป้ายชื่อสำเร็จแล้ว';

  @override
  String get labelsFontSize => 'ขนาดตัวอักษรป้ายชื่อ';

  @override
  String labelsImportedSuccessfully(Object count) {
    return 'นำเข้าป้ายชื่อสำเร็จแล้ว $count รายการ';
  }

  @override
  String get labelsPosition => 'ตำแหน่งของป้ายชื่อ';

  @override
  String labelTag(Object labelId) {
    return 'ป้ายชื่อ: $labelId';
  }

  @override
  String labelUpdateFailed(Object error) {
    return 'ล้มเหลวในการอัปเดตป้ายชื่อ: $error';
  }

  @override
  String get labelUpdateSuccess => 'อัปเดตป้ายชื่อ \"\$labelText\" สำเร็จแล้ว';

  @override
  String get languageSettings => 'การตั้งค่าภาษา';

  @override
  String get languageSettingsSubtitle => 'เปลี่ยนภาษาที่แสดงของแอปพลิเคชัน';

  @override
  String get languageSettingsTitle => 'การตั้งค่าภาษา';

  @override
  String get lastSyncLabel => 'การซิงค์ครั้งล่าสุด';

  @override
  String lastUpdated(Object date) {
    return 'อัปเดตล่าสุด: $date';
  }

  @override
  String get lifetimeMembership => 'สมาชิกตลอดชีพ';

  @override
  String get lifetimeMembershipDescription =>
      'ซื้อครั้งเดียว ปลดล็อกฟีเจอร์พรีเมียมทั้งหมดและการอัปเดตในอนาคตอย่างถาวร';

  @override
  String loadContactsFailed(Object error) {
    return 'ไม่สามารถโหลดรายชื่อผู้ติดต่อได้: $error';
  }

  @override
  String get loadDataFailed => 'ไม่สามารถโหลดข้อมูลได้';

  @override
  String get loading => 'กำลังโหลด...';

  @override
  String get loadingTags => 'กำลังโหลดแท็ก...';

  @override
  String loadLabelFailed(Object error) {
    return 'ไม่สามารถโหลดป้ายชื่อได้: $error';
  }

  @override
  String loadLabelsFailed(Object error) {
    return 'ไม่สามารถโหลดป้ายชื่อได้: $error';
  }

  @override
  String loadMarkCountFailed(Object error) {
    return 'ไม่สามารถโหลดหมายเลขโทรศัพท์ที่ถูกทำเครื่องหมายได้: $error';
  }

  @override
  String loadMarkedPhonesFailed(Object error) {
    return 'ไม่สามารถโหลดหมายเลขโทรศัพท์ที่ถูกทำเครื่องหมายได้: $error';
  }

  @override
  String loadPluginsFailed(Object error) {
    return 'ไม่สามารถโหลดปลั๊กอินได้: $error';
  }

  @override
  String loadSettingsFailed(Object error) {
    return 'ไม่สามารถโหลดการตั้งค่าได้: $error';
  }

  @override
  String loadSmsRulesFailed(Object error) {
    return 'ไม่สามารถโหลดกฎ SMS ได้: $error';
  }

  @override
  String get loadStatusFailedMessage => 'ไม่สามารถโหลดสถานะได้';

  @override
  String loadSubscriptionsFailed(Object error) {
    return 'ไม่สามารถโหลดการสมัครสมาชิกได้: $error';
  }

  @override
  String get loan => 'เงินกู้';

  @override
  String get localCounterFilter => 'ตัวกรองตัวนับภายในเครื่อง';

  @override
  String get localCounterFilterSubtitle =>
      'กรองสายสแปมโดยอัตโนมัติตามความถี่ในการโทร';

  @override
  String get localCountFilter => 'ตัวกรองจำนวนภายในเครื่อง';

  @override
  String get localCountFilterDescription =>
      'ดักจับสายที่โทรบ่อยตามจำนวนหมายเลขภายในเครื่อง';

  @override
  String get localCountFilterExplanationContent =>
      'ตัวกรองจำนวนภายในเครื่องจะวิเคราะห์บันทึกประวัติการโทรเพื่อระบุและบล็อกสายสแปมที่โทรบ่อยโดยอัตโนมัติ';

  @override
  String get localCountFilterExplanationTitle =>
      'คำอธิบายตัวกรองจำนวนภายในเครื่อง';

  @override
  String get localCountFilterHowItWorksPoint1 =>
      '• กำหนดว่าจะบล็อกหรือไม่ตามค่าจำนวนของหมายเลข';

  @override
  String get localCountFilterHowItWorksPoint2 =>
      '• เมื่อจำนวนของหมายเลขเกินเกณฑ์ที่ตั้งไว้ คุณสามารถเลือกที่จะบล็อกโดยอัตโนมัติได้';

  @override
  String get localCountFilterHowItWorksPoint3 =>
      '• คุณสามารถเลือกอนุญาตหมายเลขที่ไม่เกินเกณฑ์ได้';

  @override
  String get localCountFilterHowItWorksPoint4 =>
      '• คุณสามารถเลือกว่าจะบันทึกบันทึกการสอบถามทั้งหมดหรือไม่';

  @override
  String get localCountFiltering => 'การกรองจำนวนภายในเครื่อง';

  @override
  String get localCountFilteringExplanation =>
      '• การกรองจำนวนภายในเครื่อง: กฎการกรองตามจำนวนการทำเครื่องหมายภายในเครื่อง';

  @override
  String get localCountFilterSettings => 'การตั้งค่าตัวกรองจำนวนภายในเครื่อง';

  @override
  String get localCountFilterUseCases =>
      'ตัวกรองนี้เหมาะอย่างยิ่งสำหรับการระบุสายสแปมที่โทรอัตโนมัติและสายการตลาด';

  @override
  String get localFilterSettings => 'การตั้งค่าตัวกรองภายในเครื่อง';

  @override
  String get localNotificationDisabled =>
      'การแจ้งเตือนภายในเครื่องปิดใช้งานแล้ว';

  @override
  String get localNotificationEnabled =>
      'การแจ้งเตือนภายในเครื่องเปิดใช้งานแล้ว';

  @override
  String get localServices => 'บริการภายในเครื่อง';

  @override
  String get locationColor => 'สีตำแหน่ง';

  @override
  String get locationFontSize => 'ขนาดตัวอักษรตำแหน่ง';

  @override
  String get locationIconColor => 'สีไอคอนตำแหน่ง';

  @override
  String get locationPosition => 'ตำแหน่งตำแหน่ง';

  @override
  String get logAllLocalQueries => 'บันทึกการสอบถามภายในเครื่องทั้งหมด';

  @override
  String get logAllLocalQueriesDescription =>
      'บันทึกบันทึกสำหรับการสอบถามหมายเลขภายในเครื่องทั้งหมด';

  @override
  String get logAllRemoteQueries => 'บันทึกการสอบถามภายนอกทั้งหมด';

  @override
  String get logAllRemoteQueriesDescription =>
      'บันทึกการดำเนินการสอบถามหมายเลขภายนอกทั้งหมด';

  @override
  String get manage => 'จัดการ';

  @override
  String get manageFavoriteContacts => 'จัดการรายชื่อผู้ติดต่อที่ชื่นชอบ';

  @override
  String get manageFilterRules => 'จัดการกฎตัวกรอง';

  @override
  String get manageFilterRulesDescription => 'เพิ่ม แก้ไข หรือลบกฎตัวกรอง SMS';

  @override
  String get markCounts => 'จำนวนเครื่องหมาย';

  @override
  String get markCount => 'จำนวนเครื่องหมาย';

  @override
  String markedByCount(Object count) {
    return 'ทำเครื่องหมายโดย $count';
  }

  @override
  String get markedPhonesList => 'รายการหมายเลขโทรศัพท์ที่ถูกทำเครื่องหมาย';

  @override
  String get markExchange => 'แลกเปลี่ยนเครื่องหมาย';

  @override
  String get markPhone => 'ทำเครื่องหมายหมายเลขโทรศัพท์';

  @override
  String markPhoneFailed(Object error) {
    return 'ไม่สามารถตั้งค่าหมายเลขโทรศัพท์: $error';
  }

  @override
  String get markPhoneManagementTitle => 'การจัดการหมายเลขโทรศัพท์';

  @override
  String get markPhoneSuccess => 'ตั้งค่าหมายเลขโทรศัพท์สำเร็จแล้ว';

  @override
  String get matchFailedMessage => 'ไม่ตรงกัน';

  @override
  String get matchNumbersWithSpecialCharacters => 'ตรงกับรูปแบบตัวเลขเฉพาะ';

  @override
  String get matchNumbersWithSpecialCharactersTitle =>
      'ตรงกับตัวเลขที่มีอักขระพิเศษ:';

  @override
  String get matchSpecificDigitPatterns => 'ตรงกับรูปแบบ XXX-XXXX-XXXX';

  @override
  String get matchSpecificDigitPatternsTitle => 'ตรงกับรูปแบบตัวเลขเฉพาะ:';

  @override
  String get matchSuccessfulMessage => 'ตรงกันสำเร็จ!';

  @override
  String get medical => 'การแพทย์';

  @override
  String get membershipPrivileges => 'สิทธิประโยชน์สมาชิก';

  @override
  String get migrationTool => 'เครื่องมือย้ายข้อมูล';

  @override
  String get minutes => 'นาที';

  @override
  String get month => 'เดือน';

  @override
  String get monthly => 'รายเดือน';

  @override
  String get monthlyCallCount => 'จำนวนสายรายเดือน';

  @override
  String get monthlyMembership => 'สมาชิกรายเดือน';

  @override
  String get monthlyMembershipDescription =>
      'ปลดล็อกฟีเจอร์พรีเมียมทั้งหมด, ต่ออายุอัตโนมัติรายเดือน';

  @override
  String get monthlyTotal => 'ยอดรวมรายเดือน';

  @override
  String get moreOptions => 'ตัวเลือกเพิ่มเติม';

  @override
  String get mute => 'ปิดเสียง';

  @override
  String get name => 'ชื่อ';

  @override
  String get nameAndPhoneNumberCannotBeEmpty =>
      'ชื่อและหมายเลขโทรศัพท์ต้องไม่ว่างเปล่า';

  @override
  String get nameColor => 'สีชื่อ';

  @override
  String get nameFontSize => 'ขนาดตัวอักษรชื่อ';

  @override
  String get namePosition => 'ตำแหน่งชื่อ';

  @override
  String get nameUnknown => 'ชื่อ: ไม่รู้จัก';

  @override
  String get nextStep => 'ถัดไป';

  @override
  String get noAction => 'ไม่มีการดำเนินการ';

  @override
  String get noActionRules => 'ไม่มีกฎการดำเนินการ';

  @override
  String get noActiveCloudSyncServiceMessage =>
      'ไม่มีบริการซิงค์คลาวด์ที่ใช้งานอยู่';

  @override
  String get noCallRecords => 'ไม่มีบันทึกการโทร';

  @override
  String get noContactsYet => 'ยังไม่มีผู้ติดต่อ';

  @override
  String get noData => 'ไม่มีข้อมูล';

  @override
  String get noDevicesRegisteredMessage => 'ยังไม่มีอุปกรณ์ที่ลงทะเบียน';

  @override
  String get noLabels => 'ยังไม่มีป้ายกำกับ';

  @override
  String get noMarkedPhones => 'ยังไม่มีหมายเลขโทรศัพท์ที่ตั้งค่าไว้';

  @override
  String get noMatchingContactsFound => 'ไม่พบผู้ติดต่อที่ตรงกัน';

  @override
  String get noMatchingNumbersFound => 'ไม่พบหมายเลขที่ตรงกัน';

  @override
  String noMatchingRules(Object ruleType) {
    return 'ไม่พบ $ruleType ที่ตรงกัน';
  }

  @override
  String get none => 'ไม่มี';

  @override
  String get noneServiceType => 'ไม่มี';

  @override
  String get noPlugins => 'ยังไม่มีปลั๊กอิน';

  @override
  String noRules(Object ruleType) {
    return 'ยังไม่มี $ruleType';
  }

  @override
  String get noRulesPrompt => 'ไม่พบกฎ, โปรดเพิ่มกฎ';

  @override
  String get noRulesToExport => 'ไม่มีกฎให้ส่งออก';

  @override
  String get noSmsFilterRulesYet => 'ยังไม่มีกฎตัวกรอง SMS';

  @override
  String get noSmsRulesYet => 'ยังไม่มีกฎ SMS';

  @override
  String get noSubscriptions => 'ไม่มีการสมัครสมาชิก';

  @override
  String get notGranted => 'ไม่ได้รับอนุญาต';

  @override
  String get notificationModeDescription => 'แสดงข้อมูลผู้โทรในแถบแจ้งเตือน';

  @override
  String get notificationPermission => 'การอนุญาตแจ้งเตือน';

  @override
  String get notificationPermissionDescription =>
      'ใช้เพื่อแสดงการแจ้งเตือนสายเรียกเข้าและข้อความ';

  @override
  String get notifications => 'การแจ้งเตือน';

  @override
  String get notificationSettings => 'การตั้งค่าการแจ้งเตือน';

  @override
  String get notVerifiedText => 'ยังไม่ยืนยัน';

  @override
  String get noValidSmsRulesFoundInFile => 'ไม่พบกฎ SMS ที่ถูกต้องในไฟล์';

  @override
  String get number => 'หมายเลข';

  @override
  String get numberColor => 'สีหมายเลข';

  @override
  String get numberFontSize => 'ขนาดตัวอักษรหมายเลข';

  @override
  String get numberPosition => 'ตำแหน่งหมายเลข';

  @override
  String get numberSearch => 'ค้นหาหมายเลข';

  @override
  String get numberTypeColor => 'สีประเภทหมายเลข';

  @override
  String get numberTypeFontSize => 'ขนาดตัวอักษรประเภทหมายเลข';

  @override
  String get numberTypePosition => 'ตำแหน่งประเภทหมายเลข';

  @override
  String get okButton => 'ตกลง';

  @override
  String get onboardingCompleteDescription =>
      'ผู้จัดการความปลอดภัยการโทรของคุณพร้อมแล้ว, เริ่มต้นประสบการณ์การโทรที่ปลอดภัย!';

  @override
  String get onboardingLanguageDescription =>
      'เลือกภาษาที่คุณต้องการเพื่อประสบการณ์ที่ดีที่สุด';

  @override
  String get onboardingPermissionsDescription =>
      'เพื่อให้การบริการเต็มรูปแบบ, เราต้องการการอนุญาตดังต่อไปนี้:';

  @override
  String get onboardingPowerfulSpamBlockingDescription =>
      'บล็อกสายเรียกเข้าและข้อความสแปมด้วยคลิกเดียว, ปรับแต่งกฎการบล็อก, และมอบสภาพแวดล้อมที่เงียบสงบให้คุณ';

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
      'ระบุสายเรียกเข้าที่ไม่รู้จักโดยอัตโนมัติ, ตั้งค่าหมายเลขที่น่าสงสัย, และปกป้องความปลอดภัยการโทรของคุณ';

  @override
  String get onboardingWelcomeDescription =>
      'ผู้เชี่ยวชาญการจัดการการโทรของคุณ, ให้บริการระบุและบล็อกการโทรที่ครอบคลุม';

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
      'อนุญาตโดยใช้รหัสและคีย์ไคลเอ็นต์ OneDrive ที่กำหนดค่าระบบ';

  @override
  String get oneDriveConfigTitle => 'การตั้งค่า OneDrive';

  @override
  String get onlineCallerIdSubscription => 'การสมัครสมาชิกหมายเลขผู้โทรออนไลน์';

  @override
  String get openAppSettings => 'เปิดการตั้งค่าแอป';

  @override
  String openAppSettingsFailed(Object error) {
    return 'ไม่สามารถเปิดการตั้งค่าแอปได้: $error';
  }

  @override
  String operationFailed(Object error) {
    return 'การดำเนินการล้มเหลว: $error';
  }

  @override
  String get operationFailure => 'การดำเนินการล้มเหลว';

  @override
  String get operationSuccess => 'การดำเนินการสำเร็จ';

  @override
  String get other => 'อื่นๆ';

  @override
  String get ourOtherApps => 'แอปอื่นๆ ของเรา';

  @override
  String get overlayMode => 'หน้าต่างลอย';

  @override
  String get overlayModeDescription => 'แสดงข้อมูลผู้โทรในหน้าต่างลอย';

  @override
  String get overlayPermission => 'สิทธิ์หน้าต่างลอย';

  @override
  String get overlayPermissionDescription =>
      'ใช้เพื่อแสดงการแจ้งสายเรียกเข้าแบบลอย';

  @override
  String get overview => 'ภาพรวม';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get passwordCannotBeEmpty => 'รหัสผ่านต้องไม่ว่างเปล่า';

  @override
  String get passwordLabel => 'รหัสผ่าน';

  @override
  String get passwordsDoNotMatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get pattern => 'รูปแบบ';

  @override
  String get pendingSync => 'กำลังรอการซิงค์';

  @override
  String get periodMonth => 'เดือน';

  @override
  String get periodWeek => 'สัปดาห์';

  @override
  String get periodYear => 'ปี';

  @override
  String get permissionDenied => 'คำขอสิทธิ์ถูกปฏิเสธ';

  @override
  String get permissionGranted => 'สิทธิ์ได้รับการอนุมัติ';

  @override
  String get permissionManagement => 'การจัดการสิทธิ์';

  @override
  String get phoneCallsTab => 'โทรศัพท์';

  @override
  String get phoneNumber => 'หมายเลขโทรศัพท์';

  @override
  String get phoneNumberCannotBeEmpty => 'หมายเลขโทรศัพท์ต้องไม่ว่างเปล่า';

  @override
  String get phoneNumberLabel => 'หมายเลขโทรศัพท์';

  @override
  String get phoneNumberTypeFixedLine => 'โทรศัพท์บ้าน';

  @override
  String get phoneNumberTypeFixedLineOrMobile => 'โทรศัพท์บ้านหรือมือถือ';

  @override
  String get phoneNumberTypeMobile => 'มือถือ';

  @override
  String get phoneNumberTypePager => 'เพจเจอร์';

  @override
  String get phoneNumberTypePersonalNumber => 'หมายเลขส่วนตัว';

  @override
  String get phoneNumberTypePremiumRate => 'อัตราพรีเมียม';

  @override
  String get phoneNumberTypeSharedCost => 'ค่าใช้จ่ายร่วมกัน';

  @override
  String get phoneNumberTypeTollFree => 'โทรฟรี';

  @override
  String get phoneNumberTypeUan => 'UAN';

  @override
  String get phoneNumberTypeUnknown => 'ไม่ทราบ';

  @override
  String get phoneNumberTypeVoicemail => 'ข้อความเสียง';

  @override
  String get phoneNumberTypeVoip => 'VoIP';

  @override
  String get phonePermission => 'สิทธิ์โทรศัพท์';

  @override
  String get phonePermissionDescription => 'ใช้เพื่อระบุและบล็อกสายเรียกเข้า';

  @override
  String get phoneRule => 'กฎโทรศัพท์';

  @override
  String get phoneRuleManagement => 'การจัดการกฎโทรศัพท์';

  @override
  String get phoneRuleSubscription => 'การสมัครสมาชิกกฎโทรศัพท์';

  @override
  String get phoneSubscription => 'การสมัครสมาชิกโทรศัพท์';

  @override
  String get phoneSubscriptionRulesDescription =>
      'สมัครรับรายชื่อกฎโทรศัพท์ผ่าน URL เพื่ออัปเดตรายการที่อนุญาตและรายการบล็อกโดยอัตโนมัติ รองรับไฟล์กฎรูปแบบ JSON';

  @override
  String get pleaseSelectLabelAndEnterValidPhone =>
      'โปรดเลือกป้ายกำกับและป้อนหมายเลขโทรศัพท์ที่ถูกต้อง';

  @override
  String pluginAddedSuccess(Object name) {
    return 'เพิ่มปลั๊กอิน \"$name\" สำเร็จแล้ว';
  }

  @override
  String get pluginDeleted => 'ลบปลั๊กอินแล้ว';

  @override
  String get pluginLatestVersion => 'ปลั๊กอินเป็นเวอร์ชันล่าสุดแล้ว';

  @override
  String get pluginListExportSuccess => 'ส่งออกรายชื่อปลั๊กอินสำเร็จแล้ว';

  @override
  String get pluginManagement => 'การจัดการปลั๊กอิน';

  @override
  String get pluginManagementSubtitle =>
      'จัดการและกำหนดค่าปลั๊กอินของบุคคลที่สาม';

  @override
  String get pluginName => 'ชื่อปลั๊กอิน';

  @override
  String pluginsDeleted(Object count) {
    return 'ลบปลั๊กอิน $count รายการสำเร็จแล้ว';
  }

  @override
  String get pluginService => 'บริการปลั๊กอิน';

  @override
  String get pluginTestPageTitle => 'ทดสอบปลั๊กอิน';

  @override
  String get pluginUpdateSuccess => 'อัปเดตปลั๊กอินสำเร็จแล้ว';

  @override
  String get pluginUrl => 'URL ปลั๊กอิน';

  @override
  String get pluginVersion => 'เวอร์ชันปลั๊กอิน';

  @override
  String get political => 'การเมือง';

  @override
  String get powerfulSpamBlocking => 'การบล็อกสแปมที่ทรงพลัง';

  @override
  String get previousStep => 'ก่อนหน้า';

  @override
  String get prioritizeRemoteAction =>
      'จัดลำดับความสำคัญการตั้งค่าการดำเนินการระยะไกล';

  @override
  String get prioritizeRemoteActionDescription =>
      'จัดลำดับความสำคัญการตั้งค่าการดำเนินการจากฐานข้อมูลระยะไกล';

  @override
  String get processing => 'กำลังประมวลผล...';

  @override
  String get processingOperation => 'กำลังประมวลผล...';

  @override
  String get purchase => 'ซื้อ';

  @override
  String get quarterlyMembership => 'สมาชิกรายไตรมาส';

  @override
  String get quarterlyMembershipDescription =>
      'ปลดล็อกฟีเจอร์พรีเมียมทั้งหมด ต่ออายุอัตโนมัติทุกไตรมาส';

  @override
  String get ready => 'พร้อมแล้ว!';

  @override
  String get recruiter => 'ผู้สรรหา';

  @override
  String get refresh => 'รีเฟรช';

  @override
  String get refreshPermissionStatus => 'รีเฟรชสถานะสิทธิ์';

  @override
  String get refreshTooltip => 'รีเฟรช';

  @override
  String regexErrorMessage(Object error) {
    return 'ข้อผิดพลาด Regex: $error';
  }

  @override
  String get regexPattern => 'รูปแบบ Regex';

  @override
  String get regexPatternExplanation => 'คำอธิบายรูปแบบ Regex';

  @override
  String get regexPatternExplanationButton => 'คำอธิบายรูปแบบ Regex';

  @override
  String get regexPatternLabel => 'รูปแบบ Regex';

  @override
  String get regexPatternsForPhoneNumberMatching =>
      'รูปแบบ Regex สำหรับการจับคู่หมายเลขโทรศัพท์';

  @override
  String get regexRule => 'กฎ Regex';

  @override
  String regexRuleAddFailed(Object error) {
    return 'เพิ่มกฎ Regex ไม่สำเร็จ: $error';
  }

  @override
  String get regexRuleAddSuccess => 'เพิ่มกฎ Regex สำเร็จแล้ว';

  @override
  String get regexRuleManagement => 'การจัดการกฎ Regex';

  @override
  String get regexRuleNamePatternRequired =>
      'ชื่อกฎและรูปแบบ Regex ต้องไม่ว่างเปล่า';

  @override
  String get regexRules => 'กฎ Regex';

  @override
  String get regexTesterTitle => 'เครื่องมือทดสอบ Regex';

  @override
  String get region => 'ภูมิภาค';

  @override
  String get registeredDevicesTitle => 'อุปกรณ์ที่ลงทะเบียน';

  @override
  String get rejectAllCalls => 'ปฏิเสธสายทั้งหมด';

  @override
  String get rejectAllCallsDescription =>
      'เมื่อเปิดใช้งาน สายทั้งหมดจะถูกปฏิเสธด้วยลำดับความสำคัญสูงสุด';

  @override
  String get rejectAllNumbers => 'ปฏิเสธตัวเลขทั้งหมด';

  @override
  String get rejectAllNumbersDesc => 'ปฏิเสธสายเรียกเข้าทั้งหมดเมื่อเปิดใช้งาน';

  @override
  String get rejectExceededNumbers => 'ปฏิเสธตัวเลขที่เกิน';

  @override
  String get rejectExceededNumbersDescription =>
      'ปฏิเสธหมายเลขที่เกินเกณฑ์จำนวนโดยอัตโนมัติ';

  @override
  String get remoteFilterSettings => 'การตั้งค่าตัวกรองระยะไกล';

  @override
  String get remoteFilterSettingsPageTitle => 'การตั้งค่าตัวกรองหมายเลขระยะไกล';

  @override
  String get remoteNumberFilter => 'ตัวกรองหมายเลขระยะไกล';

  @override
  String get remoteNumberFilterDescription =>
      'สกัดกั้นสายรบกวนตามข้อมูลฐานข้อมูลระยะไกล';

  @override
  String get remoteNumberFiltering => 'การกรองหมายเลขระยะไกล';

  @override
  String get remoteNumberFilteringExplanation =>
      '• การกรองหมายเลขระยะไกล: กฎการกรองตามข้อมูลฐานข้อมูลระยะไกล';

  @override
  String get remoteNumberFilterSubtitle =>
      'ระบุสายสแปมโดยใช้ฐานข้อมูลคลาวด์และรายงานชุมชน';

  @override
  String get removeAdsDescription =>
      'ลบโฆษณาทั้งหมดในแอปอย่างถาวรเพื่อประสบการณ์ที่ราบรื่นยิ่งขึ้น';

  @override
  String get removeAdsTitle => 'ลบโฆษณา';

  @override
  String get removedFromFavorites => 'นำออกจากรายการโปรด';

  @override
  String get removeFromFavorites => 'นำออกจากรายการโปรด';

  @override
  String get renameDeviceTitle => 'เปลี่ยนชื่ออุปกรณ์';

  @override
  String get requestAllPermissions => 'ขอสิทธิ์ทั้งหมด';

  @override
  String get requestPermission => 'ขอสิทธิ์';

  @override
  String requestPermissionFailed(Object error) {
    return 'ขอสิทธิ์ไม่สำเร็จ: $error';
  }

  @override
  String requiredMarks(Object count) {
    return '$count เครื่องหมาย';
  }

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get restore => 'กู้คืน';

  @override
  String get restoreApplicationSettingsFromBackup =>
      'กู้คืนการตั้งค่าแอปพลิเคชันจากการสำรองข้อมูล';

  @override
  String get restoreFromCloud => 'กู้คืนจากคลาวด์';

  @override
  String restoreFromCloudFailed(Object error) {
    return 'กู้คืนจากคลาวด์ไม่สำเร็จ: $error';
  }

  @override
  String get restoreFromCloudSuccess => 'กู้คืนจากคลาวด์สำเร็จแล้ว';

  @override
  String get restorePurchases => 'กู้คืนการซื้อ';

  @override
  String get restoreSettings => 'กู้คืนการตั้งค่า';

  @override
  String get restoreSettingsConfirmation =>
      'นี่จะแทนที่การตั้งค่าปัจจุบันทั้งหมดของคุณ คุณแน่ใจหรือไม่ว่าต้องการดำเนินการต่อ?';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get ridesharing => 'การแชร์รถ';

  @override
  String get risk => 'ความเสี่ยง';

  @override
  String get robocall => 'สายรบกวน';

  @override
  String get ruleAction => 'การดำเนินการกฎ';

  @override
  String get ruleAddedSuccess => 'เพิ่มกฎสำเร็จแล้ว';

  @override
  String get ruleAddSuccess => 'เพิ่มกฎสำเร็จแล้ว';

  @override
  String ruleDeleteConfirmContent(Object ruleType) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $ruleType นี้?';
  }

  @override
  String get ruleDeleteConfirmTitle => 'ลบกฎ';

  @override
  String get ruleDeletedSuccessfully => 'ลบกฎสำเร็จแล้ว';

  @override
  String ruleDeleteFailed(Object error) {
    return 'ลบกฎไม่สำเร็จ: $error';
  }

  @override
  String get ruleDeleteSuccess => 'ลบกฎสำเร็จแล้ว';

  @override
  String get ruleDisabledSuccessfully => 'ปิดใช้งานกฎสำเร็จแล้ว';

  @override
  String get ruleEnabledSuccessfully => 'เปิดใช้งานกฎสำเร็จแล้ว';

  @override
  String ruleLoadFailed(Object error) {
    return 'โหลดกฎไม่สำเร็จ: $error';
  }

  @override
  String get ruleManagement => 'การจัดการกฎ';

  @override
  String get ruleName => 'ชื่อกฎ';

  @override
  String get ruleNameAndContentRegexCannotBeEmpty =>
      'ชื่อกฎและเนื้อหา Regex ต้องไม่ว่างเปล่า';

  @override
  String get ruleNameAndPhoneNumberCannotBeEmpty =>
      'ชื่อกฎและหมายเลขโทรศัพท์ต้องไม่ว่างเปล่า';

  @override
  String get ruleNameHint => 'เช่น ครอบครัว เพื่อน ฯลฯ';

  @override
  String get ruleNameLabel => 'ชื่อกฎ';

  @override
  String get ruleNameRequired => 'ชื่อกฎและหมายเลขโทรศัพท์ต้องไม่ว่างเปล่า';

  @override
  String get ruleNotExist => 'กฎนี้ไม่มีอยู่จริง หรือถูกลบไปแล้ว';

  @override
  String ruleNotFound(Object error) {
    return 'ไม่พบกฎ: $error';
  }

  @override
  String get ruleSavedSuccessMessage => 'บันทึกกฎสำเร็จแล้ว!';

  @override
  String get rulesExportedSuccessfully => 'ส่งออกกฎสำเร็จแล้ว';

  @override
  String rulesExportedTo(Object path) {
    return 'ส่งออกกฎไปยัง: $path';
  }

  @override
  String get rulesImported => 'นำเข้ากฎสำเร็จแล้ว';

  @override
  String rulesImportedSuccessfully(Object count) {
    return 'นำเข้ากฎ $count รายการสำเร็จแล้ว';
  }

  @override
  String ruleStatusChanged(Object status) {
    return 'เปลี่ยนสถานะกฎเป็น $status สำเร็จแล้ว';
  }

  @override
  String ruleToggleFailed(Object error) {
    return 'การดำเนินการไม่สำเร็จ: $error';
  }

  @override
  String ruleToggleSuccess(Object status) {
    return 'เปลี่ยนสถานะกฎเป็น $status สำเร็จแล้ว';
  }

  @override
  String ruleUpdateFailed(Object error) {
    return 'อัปเดตกฎไม่สำเร็จ: $error';
  }

  @override
  String get ruleUpdateSuccess => 'อัปเดตกฎสำเร็จแล้ว';

  @override
  String get ruleVerification => 'การยืนยันกฎ';

  @override
  String get save => 'บันทึก';

  @override
  String get saveButton => 'บันทึก';

  @override
  String get saveButtonText => 'บันทึก';

  @override
  String saveFailed(Object error) {
    return 'บันทึกไม่สำเร็จ: $error';
  }

  @override
  String get saveSettings => 'บันทึกการตั้งค่า';

  @override
  String get scamsLikely => 'มีแนวโน้มเป็นการหลอกลวง';

  @override
  String get search => 'ค้นหา';

  @override
  String get searchContacts => 'ค้นหาผู้ติดต่อ';

  @override
  String searchError(Object error) {
    return 'ข้อผิดพลาดในการค้นหา: $error';
  }

  @override
  String get searchHint => 'ค้นหา...';

  @override
  String get securityMessage =>
      'อย่าไว้ใจการโทรศัพท์ใดๆ ตรวจสอบหมายเลขบริการลูกค้าด้วยตนเองเสมอ ห้ามเปิดเผยรหัสผ่าน, รหัสยืนยัน, หมายเลขบัตร หรือข้อมูลส่วนตัว';

  @override
  String get selectActionWhenBlockingCalls =>
      'เลือกการดำเนินการเมื่อบล็อกการโทร';

  @override
  String get selectActionWhenRuleMatches => 'เลือกการดำเนินการเมนกฎตรงกัน';

  @override
  String get selectAll => 'เลือกทั้งหมด';

  @override
  String get selectCountry => 'เลือกประเทศ';

  @override
  String selectedItems(Object count) {
    return 'เลือกแล้ว $count รายการ';
  }

  @override
  String get selectedLabel => 'เลือกแล้ว:';

  @override
  String get selectExportFormat => 'เลือกรูปแบบการส่งออก';

  @override
  String get selectLabel => 'เลือกป้ายกำกับ';

  @override
  String get selectLabelAndEnterPhoneNumber =>
      'โปรดเลือกป้ายกำกับและกรอกหมายเลขโทรศัพท์ที่ถูกต้อง';

  @override
  String get selectLanguage => 'เลือกภาษา';

  @override
  String get selectMultiple => 'เลือกหลายรายการ';

  @override
  String get selectSimCard => 'เลือกซิมการ์ด';

  @override
  String get selectTags => 'เลือกแท็ก';

  @override
  String get selectTrustedDataSource => 'โปรดเลือกแหล่งข้อมูลที่เชื่อถือได้';

  @override
  String get selectYourLanguage => 'เลือกภาษาของคุณ';

  @override
  String get sender => 'ผู้ส่ง';

  @override
  String get senderRegexOptional => 'นิพจน์ทั่วไปของผู้ส่ง (ไม่บังคับ)';

  @override
  String get serverAddressLabel => 'ที่อยู่เซิร์ฟเวอร์';

  @override
  String get serviceTypeContact => 'การสมัครสมาชิกผู้ติดต่อ';

  @override
  String get serviceTypeLabel => 'ประเภทบริการ';

  @override
  String get serviceTypePhone => 'การสมัครสมาชิกโทรศัพท์';

  @override
  String get serviceTypePlugin => 'การอัปเดตปลั๊กอิน';

  @override
  String get serviceTypeSms => 'การสมัครสมาชิก SMS';

  @override
  String serviceUpdateFailure(Object error) {
    return '$error';
  }

  @override
  String get setEncryptionPassword => 'ตั้งรหัสผ่านการเข้ารหัส';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String settingsBackedUpTo(Object path) {
    return 'สำรองการตั้งค่าไปยัง: $path';
  }

  @override
  String get settingsRestoredSuccessfully =>
      'กู้คืนการตั้งค่าสำเร็จแล้ว โปรดรีสตาร์ทแอปเพื่อให้การเปลี่ยนแปลงมีผล';

  @override
  String get settingsSaved => 'บันทึกการตั้งค่าแล้ว';

  @override
  String settingsSaveFailed(Object error) {
    return 'บันทึกการตั้งค่าไม่สำเร็จ: $error';
  }

  @override
  String get settingsTab => 'การตั้งค่า';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get setup => 'ตั้งค่า';

  @override
  String get silence => 'เงียบ';

  @override
  String get silenceAndNoAnswer => 'เงียบและไม่มีคำตอบ';

  @override
  String get silenceNoAnswer => 'เงียบ ไม่มีคำตอบ';

  @override
  String get silentCallVoiceClone => 'โคลนเสียงโทรแบบเงียบ';

  @override
  String get silentRules => 'กฎแบบเงียบ';

  @override
  String simCard(Object simNumber) {
    return 'ซิมการ์ด $simNumber';
  }

  @override
  String get simCardColor => 'สีของซิมการ์ด';

  @override
  String get simCardConfigurationExplanation =>
      '• การกำหนดค่าซิมการ์ด: ตั้งกฎการกรองที่แตกต่างกันสำหรับแต่ละซิมการ์ด';

  @override
  String get simCardFilterRules => 'กฎการกรองซิมการ์ด';

  @override
  String get simCardFilterRulesDescription =>
      'ตั้งกฎการกรองที่แตกต่างกันตามสล็อตซิมการ์ด';

  @override
  String get simCardFontSize => 'ขนาดตัวอักษรซิมการ์ด';

  @override
  String get simCardPosition => 'ตำแหน่งซิมการ์ด';

  @override
  String simInfo(Object slotNumber, Object countryIso) {
    return 'ซิม $slotNumber - $countryIso';
  }

  @override
  String get simRuleInstructions =>
      'กฎสล็อต SIM ช่วยให้คุณกำหนดกฎการกรองที่แยกจากกันสำหรับแต่ละสล็อต SIM';

  @override
  String get simRuleInstructionsTitle => 'กฎสล็อต SIM';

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
      'กำหนดกฎการกรองที่แยกจากกันสำหรับซิมการ์ดแต่ละใบ:';

  @override
  String simSlotFilterSettingsTitle(Object slotNumber) {
    return 'การตั้งค่าตัวกรองสล็อต SIM $slotNumber';
  }

  @override
  String get simSlotManagement => 'การจัดการสล็อต SIM';

  @override
  String simSlotPosition(int slotNumber) {
    final intl.NumberFormat slotNumberNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String slotNumberString = slotNumberNumberFormat.format(slotNumber);

    return 'ตำแหน่งสล็อต SIM $slotNumberString';
  }

  @override
  String get simSlotRuleFeature =>
      '• กฎสล็อต SIM: กลยุทธ์การกรองที่แยกจากกันต่อ SIM';

  @override
  String get simSlotRuleListTitle => 'รายการกฎสล็อต SIM';

  @override
  String get simSlotRuleManagement => 'กฎสล็อต SIM';

  @override
  String simSlotTitle(Object slotNumber) {
    return 'สล็อต SIM $slotNumber';
  }

  @override
  String get skip => 'ข้าม';

  @override
  String get smartCallerId => 'การระบุผู้โทรอัจฉริยะ';

  @override
  String get sms => 'SMS';

  @override
  String get smsFilterDescription =>
      'การกรอง SMS ช่วยให้คุณกรองข้อความสแปมโดยอัตโนมัติและรักษาความสะอาดของรายการข้อความของคุณ คุณสามารถตั้งค่ากฎการกรองและวิธีการแจ้งเตือนได้';

  @override
  String get smsFilterDisabled => 'การกรอง SMS ปิดใช้งาน';

  @override
  String get smsFilterEnabled => 'การกรอง SMS เปิดใช้งาน';

  @override
  String get smsFilterRuleAddedSuccessfully => 'เพิ่มกฎตัวกรอง SMS สำเร็จแล้ว';

  @override
  String get smsFilterRules => 'กฎตัวกรอง SMS';

  @override
  String get smsFilterSettings => 'การตั้งค่าตัวกรอง SMS';

  @override
  String get smsManagement => 'การจัดการ SMS';

  @override
  String get smsPermission => 'สิทธิ์ SMS';

  @override
  String get smsPermissionDescription => 'ใช้เพื่อกรองข้อความสแปม';

  @override
  String get smsRuleAddedSuccessfully => 'เพิ่มกฎ SMS สำเร็จแล้ว';

  @override
  String get smsRuleDeletedSuccessfully => 'ลบกฎ SMS สำเร็จแล้ว';

  @override
  String smsRuleLoadFailed(Object error) {
    return 'ไม่สามารถโหลดกฎ SMS ได้: $error';
  }

  @override
  String get smsRuleManagement => 'การจัดการกฎ SMS';

  @override
  String get smsRuleSubscription => 'การสมัครรับข้อมูลกฎ SMS';

  @override
  String get smsSubscription => 'การสมัครรับข้อมูล SMS';

  @override
  String get smsSubscriptionAddedSuccessfully =>
      'เพิ่มการสมัครรับข้อมูล SMS สำเร็จแล้ว';

  @override
  String get smsSubscriptionRulesDescription =>
      'สมัครรับรายการกฎ SMS ผ่าน URL รองรับการจับคู่รูปแบบปกติ คุณสามารถตั้งค่าการบล็อกหรืออนุญาตการดำเนินการได้';

  @override
  String get smsTab => 'SMS';

  @override
  String get somePermissionsDenied => 'ปฏิเสธคำขอสิทธิ์บางส่วน';

  @override
  String get spamLikely => 'น่าจะเป็นสแปม';

  @override
  String get startColor => 'สีเริ่มต้น';

  @override
  String get startDate => 'วันที่เริ่มต้น';

  @override
  String get startUsing => 'เริ่มต้นใช้งาน';

  @override
  String get statAnswered => 'รับสาย';

  @override
  String get statBlocked => 'บล็อก';

  @override
  String get statistics => 'สถิติ';

  @override
  String get statisticsPageTitle => 'การวิเคราะห์ข้อมูล';

  @override
  String get stirColor => 'สี STIR';

  @override
  String get stirFontSize => 'ขนาดตัวอักษร STIR';

  @override
  String get stirPosition => 'ตำแหน่ง STIR';

  @override
  String get storagePermission => 'สิทธิ์ที่เก็บข้อมูล';

  @override
  String get storagePermissionDescription => 'ใช้เพื่อบันทึกการตั้งค่าและกฎ';

  @override
  String get subscribe => 'สมัคร';

  @override
  String subscriptionAddSuccess(Object name) {
    return 'เพิ่มการสมัครรับข้อมูล \"$name\" สำเร็จแล้ว';
  }

  @override
  String get subscriptionDeleteConfirmContent =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบการสมัครรับข้อมูลนี้?';

  @override
  String get subscriptionDeleteConfirmTitle => 'ลบการสมัครรับข้อมูล';

  @override
  String get subscriptionDeleted => 'ลบการสมัครรับข้อมูลแล้ว';

  @override
  String subscriptionDeleteFailed(Object error) {
    return 'ไม่สามารถลบการสมัครรับข้อมูลได้: $error';
  }

  @override
  String get subscriptionDeleteSuccess => 'ลบการสมัครรับข้อมูลแล้ว';

  @override
  String subscriptionLoadFailed(Object error) {
    return 'ไม่สามารถโหลดการสมัครรับข้อมูลได้: $error';
  }

  @override
  String get subscriptionName => 'ชื่อการสมัครรับข้อมูล';

  @override
  String get subscriptionNameAndUrlCannotBeEmpty =>
      'ชื่อและการสมัครรับข้อมูล URL ต้องไม่ว่างเปล่า';

  @override
  String get subscriptionNameHint => 'ป้อนชื่อการสมัครรับข้อมูล';

  @override
  String subscriptionStatusChangeFailed(Object error) {
    return 'ไม่สามารถเปลี่ยนสถานะการสมัครรับข้อมูลได้: $error';
  }

  @override
  String subscriptionUpdateFailed(Object error) {
    return 'ไม่สามารถอัปเดตการสมัครรับข้อมูลได้: $error';
  }

  @override
  String get subscriptionUpdateSuccess => 'อัปเดตการสมัครรับข้อมูลสำเร็จแล้ว';

  @override
  String get subscriptionUrl => 'URL การสมัครรับข้อมูล';

  @override
  String get subscriptionUrlHint => 'ป้อน URL การสมัครรับข้อมูล';

  @override
  String successfullyImportedRules(Object count) {
    return 'นำเข้ากฎ $count รายการสำเร็จแล้ว';
  }

  @override
  String get supportSync => 'รองรับการซิงค์';

  @override
  String get survey => 'สำรวจ';

  @override
  String get syncDevicesButton => 'ซิงค์อุปกรณ์';

  @override
  String get syncFailed => 'การซิงค์ล้มเหลว';

  @override
  String get syncFailedMessage => 'การซิงค์ล้มเหลว';

  @override
  String get syncFolderNameLabel => 'ชื่อโฟลเดอร์ซิงค์';

  @override
  String get synchronized => 'ซิงโครไนซ์แล้ว';

  @override
  String get syncing => 'กำลังซิงค์...';

  @override
  String get syncNow => 'ซิงค์ทันที';

  @override
  String get syncNowButton => 'ซิงค์ตอนนี้';

  @override
  String get syncStatusTitle => 'สถานะการซิงค์';

  @override
  String get syncStatusUpdatedMessage => 'อัปเดตสถานะการซิงค์แล้ว';

  @override
  String get syncSuccessMessage => 'การซิงค์สำเร็จ';

  @override
  String get syncWithCloudStorage => 'ซิงค์กับที่เก็บข้อมูลบนคลาวด์';

  @override
  String get systemFeatures => 'คุณสมบัติของระบบ:';

  @override
  String get systemSettingsTitle => 'การตั้งค่าระบบ';

  @override
  String get tabAll => 'ทั้งหมด';

  @override
  String get tabAnswered => 'ตอบแล้ว';

  @override
  String get tabBlocked => 'บล็อกแล้ว';

  @override
  String get tabMissed => 'พลาดสาย';

  @override
  String get tabOutgoing => 'สายออก';

  @override
  String tagLabel(String tag) {
    return 'แท็ก: $tag';
  }

  @override
  String get takeaway => 'ซื้อกลับบ้าน';

  @override
  String get telecommunication => 'โทรคมนาคม';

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
  String get telemarketing => 'การตลาดทางโทรศัพท์';

  @override
  String get testButton => 'ทดสอบ';

  @override
  String get testConnectionButton => 'ทดสอบการเชื่อมต่อ';

  @override
  String get textColorsSetting => 'สีข้อความและป้ายกำกับ';

  @override
  String get thisAppIsAPowerfulCallerIdToolThatAllows =>
      'แอปนี้เป็นเครื่องมือระบุเบอร์โทรที่มีประสิทธิภาพที่ช่วยให้คุณระบุและบล็อกสายที่ไม่ต้องการได้';

  @override
  String get thisWeek => 'สัปดาห์นี้';

  @override
  String get timeInterceptor => 'ตัวสกัดกั้นเวลา';

  @override
  String get timeInterceptorDescription =>
      'สกัดกั้น/อนุญาตสายที่อาจเกิดขึ้นโดยอัตโนมัติตามความถี่ในการโทร';

  @override
  String get timeInterceptorExplanation =>
      '• ตัวสกัดกั้นเวลา: สกัดกั้น/อนุญาตสายซ้ำๆ ภายในระยะเวลาสั้นๆ';

  @override
  String get timeInterceptorExplanationContent =>
      'ฟีเจอร์การสกัดกั้นความถี่ในการโทรจะวิเคราะห์ความถี่ในการโทรเพื่อระบุและสกัดกั้น/อนุญาตสายสแปมที่โทรบ่อยโดยอัตโนมัติ';

  @override
  String get timeInterceptorExplanationTitle =>
      'คำอธิบายการสกัดกั้นความถี่ในการโทร';

  @override
  String get timeInterceptorSettingsTitle =>
      'การตั้งค่าการสกัดกั้นความถี่ในการโทร';

  @override
  String get timeWindowDescription =>
      'กำหนดขนาดหน้าต่างเวลาสำหรับการอนุญาตให้โทรซ้ำๆ สายจากหมายเลขเดียวกันภายในหน้าต่างนี้จะได้รับอนุญาต';

  @override
  String timeWindowLabel(int minutes) {
    return 'หน้าต่างเวลาสกัดกั้น (นาที): $minutes';
  }

  @override
  String get today => 'วันนี้';

  @override
  String get total => 'ทั้งหมด';

  @override
  String get totalBlocked => 'บล็อกทั้งหมด';

  @override
  String get transferDataBetweenDevicesOrPlatforms =>
      'ถ่ายโอนข้อมูลระหว่างอุปกรณ์หรือแพลตฟอร์ม';

  @override
  String get travelTicketing => 'ตั๋วเดินทาง';

  @override
  String get tutorial => 'บทแนะนำ';

  @override
  String get type => 'ประเภท';

  @override
  String get unassignedSIMCard => 'ซิมการ์ดที่ไม่ได้กำหนด';

  @override
  String get unknown => 'ไม่ทราบ';

  @override
  String get unknownTag => 'แท็ก: ไม่ทราบ';

  @override
  String get unregisterButton => 'ยกเลิกการลงทะเบียน';

  @override
  String unregisterDeviceConfirmationMessage(Object deviceName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการยกเลิกการลงทะเบียน $deviceName?';
  }

  @override
  String get unregisterDeviceTitle => 'ยกเลิกการลงทะเบียนอุปกรณ์';

  @override
  String get unsupportedFileFormat => 'รูปแบบไฟล์ไม่รองรับ';

  @override
  String get update => 'อัปเดต';

  @override
  String get updateAllNow => 'อัปเดตทั้งหมดตอนนี้';

  @override
  String updateContactFailed(Object error) {
    return 'ล้มเหลวในการอัปเดตผู้ติดต่อ: $error';
  }

  @override
  String get updateFavoriteStatus => 'อัปเดตสถานะรายการโปรด';

  @override
  String get updateInterval => 'ช่วงเวลาอัปเดต';

  @override
  String get updateNow => 'อัปเดตตอนนี้';

  @override
  String get updatePlugin => 'อัปเดตปลั๊กอิน';

  @override
  String updatePluginFailed(Object error) {
    return 'ล้มเหลวในการอัปเดตปลั๊กอิน: $error';
  }

  @override
  String updateRuleFailed(Object error) {
    return 'ล้มเหลวในการอัปเดตกฎ: $error';
  }

  @override
  String updateSubscriptionFailed(Object error) {
    return 'ล้มเหลวในการอัปเดตการสมัครสมาชิก: $error';
  }

  @override
  String updateSuccess(Object service, Object count) {
    return '$service อัปเดตสำเร็จ ($count กฎ)';
  }

  @override
  String get useCasesPoint1 => '• ระบุสายสแปมที่โทรซ้ำอัตโนมัติ';

  @override
  String get useCasesPoint2 =>
      '• สกัดกั้นสายการตลาดที่โทรหลายครั้งในเวลาอันสั้น';

  @override
  String get useCasesPoint3 => '• ป้องกันการก่อกวนและการคุกคามทางโทรศัพท์';

  @override
  String get useCasesTitle => 'กรณีการใช้งาน:';

  @override
  String get useGlobalSettings => 'ใช้การตั้งค่าส่วนกลาง';

  @override
  String get usernameLabel => 'ชื่อผู้ใช้';

  @override
  String get useStandardRegexSyntaxToDefinePatternsExamples =>
      'ใช้ไวยากรณ์ regex มาตรฐานเพื่อกำหนดรูปแบบ ตัวอย่าง:';

  @override
  String get verificationFailedText => 'ล้มเหลว';

  @override
  String get verifiedText => 'ยืนยันแล้ว';

  @override
  String get verify => 'ยืนยัน';

  @override
  String version(Object version) {
    return 'เวอร์ชัน: $version';
  }

  @override
  String get vipExchangeDescription =>
      'แลกเปลี่ยนสมาชิก VIP กับจำนวนการทำเครื่องหมายหมายเลขโทรศัพท์';

  @override
  String get vipExchangeTitle => 'แลกเปลี่ยน VIP';

  @override
  String get watchAd => 'ดูโฆษณา';

  @override
  String get watchAdForTemp => 'ดูโฆษณาเพื่อสิทธิ์ชั่วคราว';

  @override
  String get watchAdForTempDescription =>
      'ดูโฆษณาสั้นๆ เพื่อปลดล็อกคุณสมบัติพรีเมียมบางอย่างชั่วคราว';

  @override
  String get webDAVConfigTitle => 'การกำหนดค่า WebDAV';

  @override
  String get week => 'สัปดาห์';

  @override
  String get welcome => 'ยินดีต้อนรับ';

  @override
  String get whitelist => 'รายการที่อนุญาต';

  @override
  String get width => 'ความกว้าง';

  @override
  String get wildcardMatchingDescription =>
      'ใช้ \'.\' เพื่อจับคู่ตัวอักษรใดๆ (เช่น \'123.456\' จะตรงกับ 123-456)';

  @override
  String get wildcardMatchingTitle => 'การจับคู่ Wildcard:';

  @override
  String get wildcardSupportForFlexibleFiltering =>
      'รองรับ Wildcard สำหรับการกรองที่ยืดหยุ่น';

  @override
  String get windowSizeSetting => 'ขนาดหน้าต่าง';

  @override
  String get year => 'ปี';

  @override
  String get noSimCardsDetected => 'ไม่พบซิมการ์ด';

  @override
  String get filterManagementDescription => 'ตั้งค่าตัวกรองการโทร';

  @override
  String get callerIdCustomizationSubtitle => 'ปรับแต่งเลย์เอาต์ ID ผู้โทร';

  @override
  String get fraudAlerSettingTitle => 'การตั้งค่าการแจ้งเตือนการฉ้อโกง';

  @override
  String get fraudAlerSettingSubtitle => 'เพื่อตั้งค่าการแจ้งเตือนการฉ้อโกง';

  @override
  String get enableFraudAlert => 'เปิดใช้งานการแจ้งเตือนการฉ้อโกง';

  @override
  String get enableFraudAlertDescription =>
      'แจ้งเตือนสำหรับการโทรที่สงสัยว่าเป็นการหลอกลวง';

  @override
  String get enableVibration => 'เปิดใช้งานการสั่น';

  @override
  String get enableVibrationDescription =>
      'สั่นเมื่อการโทรสงสัยว่าเป็นการหลอกลวง';

  @override
  String get notificationSettingsTitle => 'การตั้งค่าการแจ้งเตือน';

  @override
  String get useLocalNotification => 'ใช้การแจ้งเตือนในเครื่อง';

  @override
  String get useLocalNotificationDescription =>
      'เปิดใช้งานการแจ้งเตือนในเครื่องสำหรับการโทรเข้า';

  @override
  String get cancelLocalNotification => 'ปิดการแจ้งเตือนในเครื่อง';

  @override
  String get useStirNotification => 'ใช้การแจ้งเตือนจาก STIR';

  @override
  String get cancelLocalNotificationDescription =>
      'ปิดการแจ้งเตือนในเครื่องโดยอัตโนมัติ';

  @override
  String get callerIdSettingsTitle => 'การตั้งค่า ID ผู้โทร';

  @override
  String get callerIdSettingsSubtitle =>
      'เพื่อตั้งค่าการแจ้งเตือนการโทรเข้าและโหมดการแสดงผล';

  @override
  String get purchaseTitle => 'การซื้อ';

  @override
  String get purchaseSubtitle => 'เพื่อซื้อบริการ';

  @override
  String get callerIdNotificationTitle => 'ข้อมูลการโทรเข้า';

  @override
  String get blockedCallTitle => 'การโทรที่ถูกบล็อก';

  @override
  String blockedCallBody(String phoneNumber) {
    return 'การโทรที่ถูกบล็อกจาก $phoneNumber';
  }

  @override
  String get stirVerified => 'STIR Pass';

  @override
  String get stirNotVerified => 'STIR Not Pass';

  @override
  String get stirFailed => 'การยืนยันล้มเหลว';

  @override
  String get stirUnknown => 'สถานะการยืนยันไม่ทราบ';

  @override
  String get stirVerificationTitle => 'การยืนยัน STIR/SHAKEN';

  @override
  String stirVerificationBody(String stirResultMessage, String phoneNumber) {
    return '$stirResultMessage สำหรับหมายเลข $phoneNumber';
  }

  @override
  String get scrollingSecurityMessageSettings =>
      'การตั้งค่าข้อความรักษาความปลอดภัยแบบเลื่อน';

  @override
  String get messageColor => 'สีข้อความ';

  @override
  String get messageFontSize => 'ขนาดตัวอักษรข้อความ';

  @override
  String get messagePosition => 'ตำแหน่งข้อความ';

  @override
  String get containerWidth => 'ความกว้างคอนเทนเนอร์';

  @override
  String get scrollSpeed => 'ความเร็วในการเลื่อน';

  @override
  String get enableSecurityMessage => 'เปิดใช้งานข้อความรักษาความปลอดภัย';

  @override
  String get fraudAlertTitle => 'การแจ้งเตือนการฉ้อโกง';

  @override
  String get noBlockedTypeData => 'ไม่มีข้อมูลประเภทที่ถูกบล็อก';

  @override
  String importEntity(Object entityTypeName) {
    return 'นำเข้า $entityTypeName';
  }

  @override
  String entityImportSuccess(Object entityTypeName, Object count) {
    return 'นำเข้า $entityTypeName สำเร็จ, รวม $count รายการ';
  }

  @override
  String entityImportFailed(Object entityTypeName, Object error) {
    return 'ไม่สามารถนำเข้า $entityTypeName: $error';
  }

  @override
  String exportEntity(Object entityTypeName) {
    return 'ส่งออก $entityTypeName';
  }

  @override
  String entityExportSuccess(Object entityTypeName) {
    return 'ส่งออก $entityTypeName สำเร็จ';
  }

  @override
  String entityExportFailed(Object entityTypeName, Object error) {
    return 'ไม่สามารถส่งออก $entityTypeName: $error';
  }

  @override
  String get cloudSyncService => 'บริการซิงค์คลาวด์';

  @override
  String get membershipCenter => 'ศูนย์สมาชิก';

  @override
  String get redeemVipWithMarks => 'แลก VIP ด้วยคะแนน';

  @override
  String get currentMarkCount => 'จำนวนคะแนนปัจจุบัน';

  @override
  String get markMoreNumbersForMore =>
      'ทำเครื่องหมายหมายเลขเพิ่มเติมเพื่อรับคะแนนเพิ่ม';

  @override
  String get noAds => 'ไม่มีโฆษณา';

  @override
  String get cloudBackup => 'สำรองข้อมูลบนคลาวด์';

  @override
  String get callerIdEnhancement => 'การปรับปรุง ID ผู้โทร';

  @override
  String get voiceRecognition => 'การรู้จำเสียง';

  @override
  String get feature => 'คุณสมบัติ';

  @override
  String get normalUser => 'ผู้ใช้ทั่วไป';

  @override
  String get vipUser => 'ผู้ใช้ VIP';

  @override
  String get temporaryVip => 'VIP ชั่วคราว';

  @override
  String get removeAds => 'ลบโฆษณา';

  @override
  String get settingsBackup => 'สำรองข้อมูลการตั้งค่า ';

  @override
  String get allServicesStatusTitle => 'สถานะบริการปัจจุบัน';

  @override
  String get allServicesStatusSubtitle => 'สถานะปัจจุบันของแต่ละบริการคลาวด์';

  @override
  String get redirect => 'เปลี่ยนเส้นทาง';

  @override
  String get notify => 'แจ้ง';

  @override
  String get log => 'บันทึก';

  @override
  String get custom => 'กำหนดเอง';

  @override
  String get allowActionDescription =>
      'การโทรจะได้รับอนุญาต แม้ว่าหมายเลขจะอยู่ในรายการบล็อก';

  @override
  String get blockActionDescription => 'การโทรจะถูกบล็อกและแสดงในบันทึกการโทร';

  @override
  String get silenceActionDescription =>
      'การโทรจะถูกปิดเสียง แต่จะแสดงในบันทึกการโทร';

  @override
  String get noneActionDescription => 'จะไม่มีการดำเนินการพิเศษใดๆ กับการโทร';

  @override
  String get redirectActionDescription =>
      'เปลี่ยนเส้นทางการโทรไปยังหมายเลขที่ระบุ';

  @override
  String get labelActionDescription =>
      'เพิ่มป้ายกำกับให้กับการโทรเพื่อการระบุตัวตนที่ง่าย';

  @override
  String get notifyActionDescription => 'ส่งการแจ้งเตือนเมื่อมีการรับสาย';

  @override
  String get logActionDescription => 'บันทึกข้อมูลการโทรโดยไม่ดำเนินการอื่นใด';

  @override
  String get customActionDescription => 'ดำเนินการตามการดำเนินการที่กำหนดเอง';

  @override
  String get synced => 'ซิงค์แล้ว';

  @override
  String get needVipAccess => 'คุณต้องเข้าถึง VIP เพื่อใช้คุณสมบัตินี้';

  @override
  String importExportDescription(Object entityTypeName) {
    return 'นำเข้าหรือส่งออกข้อมูล $entityTypeName';
  }

  @override
  String get importExportTitle => 'นำเข้า/ส่งออก';

  @override
  String get noPhoneRules => 'ไม่พบกฎหมายเลขโทรศัพท์';

  @override
  String get noRegexRules => 'ไม่พบกฎ regex';

  @override
  String get noAllowedBlockedRules => 'ไม่พบกฎที่อนุญาต/บล็อก';

  @override
  String get importExport => 'นำเข้า/ส่งออก';

  @override
  String get filterByAction => 'กรองตามการดำเนินการ';

  @override
  String get upgradeToVip => 'อัปเกรดเป็น VIP';

  @override
  String get batteryOptimizationPermission => 'การเพิ่มประสิทธิภาพแบตเตอรี่';

  @override
  String get batteryOptimizationPermissionDescription =>
      'อนุญาตให้แอปทำงานในเบื้องหลังเพื่อให้บริการต่างๆ เช่น ID ผู้โทร';

  @override
  String get permissionTitle => 'สิทธิ์พิเศษ';

  @override
  String get permissionSubtitle =>
      'จัดการสิทธิ์การแสดงผลและการเพิ่มประสิทธิภาพแบตเตอรี่';

  @override
  String get themeSettingsTitle => 'การตั้งค่าธีม';

  @override
  String get themeSettingsSubtitle => 'เลือกธีมที่คุณชื่นชอบ';

  @override
  String get themeLight => 'สว่าง';

  @override
  String get themeDark => 'มืด';

  @override
  String get themeSystem => 'ตามระบบ';

  @override
  String get databaseSyncTitle => 'การซิงค์ฐานข้อมูล';

  @override
  String get countrySyncSettingsTitle => 'การตั้งค่าการซิงค์ฐานข้อมูลตามประเทศ';

  @override
  String get countrySyncSettingsSubtitle =>
      'เลือกประเทศสำหรับการซิงโครไนซ์ข้อมูล';

  @override
  String get countryDataDisclaimer =>
      'โปรดทราบ: ฐานข้อมูลอาจไม่มีข้อมูลสำหรับทุกประเทศหรือภูมิภาคที่เฉพาะเจาะจง';

  @override
  String get editSubscription => 'แก้ไขการสมัครสมาชิก';

  @override
  String get searchByNameOrPhoneNumber => 'ค้นหาตามชื่อหรือเบอร์โทรศัพท์';

  @override
  String get allowedBlockedRulesInfo =>
      'กฎที่อนุญาต/บล็อกใช้เพื่อจับคู่การโทรกับหมายเลขโทรศัพท์เฉพาะ ซึ่งมีลำดับความสำคัญสูงสุด';

  @override
  String get searchPhoneRulesHint => 'ค้นหากฎโทรศัพท์';

  @override
  String get phoneRulesInfo =>
      'กฎโทรศัพท์ใช้เพื่อจับคู่การโทรกับหมายเลขโทรศัพท์เฉพาะ ซึ่งมีลำดับความสำคัญต่ำกว่า บางส่วนมาจากระบบการสมัครสมาชิก phoneRule';

  @override
  String get searchSubscriptionsHint => 'ค้นหาการสมัครสมาชิก';

  @override
  String get searchPluginsHint => 'ค้นหาปลั๊กอิน';

  @override
  String get searchLabelsHint => 'ค้นหาป้ายกำกับ';

  @override
  String get pluginDescription => 'คำอธิบายปลั๊กอิน';

  @override
  String get enterPluginDescription => 'ป้อนคำอธิบายปลั๊กอิน';

  @override
  String get searchRegexRulesHint => 'ค้นหากฎ regex';

  @override
  String get regexRulesInfo => 'กฎ Regex ใช้เพื่อกรองการโทรตามรูปแบบ Regex';

  @override
  String get searchMarkedPhonesHint => 'ค้นหาโทรศัพท์ที่ทำเครื่องหมายไว้';

  @override
  String get searchContactSubscriptionsHint => 'ค้นหาการสมัครสมาชิกผู้ติดต่อ';

  @override
  String get showAllContacts => 'แสดงผู้ติดต่อทั้งหมด';

  @override
  String get showFavorites => 'แสดงรายการโปรด';

  @override
  String get manualEntry => 'ข้อมูลการป้อนด้วยตนเอง';

  @override
  String get scriptSaved => 'สคริปต์ถูกบันทึกแล้ว';

  @override
  String editScriptFor(String pluginName) {
    return 'แก้ไขสคริปต์สำหรับ $pluginName';
  }

  @override
  String get saveScript => 'บันทึกสคริปต์';

  @override
  String get testPlugin => 'ทดสอบปลั๊กอิน';

  @override
  String get description => 'คำอธิบาย';

  @override
  String get accessTargetUrl => 'เข้าถึง URL เป้าหมาย';

  @override
  String get result => 'ผลลัพธ์';

  @override
  String get editScript => 'แก้ไขสคริปต์';

  @override
  String get numberFormat => 'รูปแบบหมายเลข';

  @override
  String get nationalNumber => 'หมายเลขประจำชาติ';

  @override
  String get e164Number => 'หมายเลข E164';

  @override
  String get pluginRulesInfo =>
      'เพื่อความปลอดภัย โปรดใช้ปลั๊กอินจากแหล่งที่เชื่อถือได้เท่านั้น รู้สึกอิสระที่จะใช้เทมเพลตของเราเพื่อสร้างปลั๊กอินที่กำหนดเองของคุณเอง!';

  @override
  String get advancedMode => 'โหมดขั้นสูง';

  @override
  String get pleaseEnterAtLeastOneNumber => 'โปรดป้อนอย่างน้อยหนึ่งหมายเลข';

  @override
  String get openInWebView => 'เปิดใน WebView';

  @override
  String get pluginLabel => 'ป้ายกำกับปลั๊กอิน';

  @override
  String get pluginID => 'ID';

  @override
  String get pluginURL => 'URL';

  @override
  String get messageBackgroundColor => 'สีพื้นหลังข้อความ';

  @override
  String get clearAllCallLogs => 'ล้างประวัติการโทรทั้งหมด';

  @override
  String get clearAllCallLogsConfirmation =>
      'ยืนยันเพื่อล้างประวัติการโทรทั้งหมด';

  @override
  String get allCallLogsCleared => 'ประวัติการโทรทั้งหมดถูกล้างแล้ว';

  @override
  String get unblocked => 'ยกเลิกการบล็อก';

  @override
  String get blockNumber => 'บล็อกหมายเลข';

  @override
  String get blockNumberSuccess => 'บล็อกหมายเลขสำเร็จ';

  @override
  String unblockNumberConfirmation(String phoneNumber) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการยกเลิกการบล็อก $phoneNumber';
  }

  @override
  String get viewDetails => 'ดูรายละเอียด';

  @override
  String get unblock => 'ยกเลิกการบล็อก';

  @override
  String get unblockNumber => 'ยกเลิกการบล็อกหมายเลข';

  @override
  String get unblockNumberSuccess => 'ยกเลิกการบล็อกหมายเลขสำเร็จ';

  @override
  String get unblockNumberFailed => 'ยกเลิกการบล็อกหมายเลขล้มเหลว';

  @override
  String get callingNumberFailed => 'การโทรหาหมายเลขล้มเหลว';

  @override
  String get listView => 'มุมมองรายการ';

  @override
  String get timelineView => 'มุมมองไทม์ไลน์';

  @override
  String get nameCannotBeEmpty => 'ชื่อต้องไม่ว่างเปล่า';

  @override
  String get selectAction => 'เลือกการดำเนินการ';

  @override
  String get selectTargetService => 'เลือกบริการเป้าหมาย';

  @override
  String get callDetails => 'รายละเอียดการโทร';

  @override
  String get callType => 'ประเภทการโทร';

  @override
  String get callTime => 'เวลาโทร';

  @override
  String get numberInvalidFormat => 'รูปแบบหมายเลขไม่ถูกต้อง';

  @override
  String get medium => 'ปานกลาง';

  @override
  String get finalRisk => 'ความเสี่ยงสุดท้าย';

  @override
  String get simState => 'สถานะ SIM';

  @override
  String get ipCountry => 'ประเทศ IP';

  @override
  String get simCountry => 'ประเทศ SIM';

  @override
  String get isRoaming => 'กำลังโรมมิ่ง';

  @override
  String get isNumberMatch => 'ตรงกับหมายเลข';

  @override
  String get support => 'สนับสนุน';

  @override
  String get rewardedAdService => 'บริการโฆษณาที่ได้รับรางวัล';

  @override
  String get hasVipPrivilegeExceptAds =>
      'คุณมีสิทธิ์ VIP อยู่แล้ว (ยกเว้นโฆษณา)';

  @override
  String hasTempPrivilegeWithExpiry(Object expiryDate) {
    return 'คุณมีสิทธิ์ชั่วคราวแล้ว หมดอายุ: $expiryDate';
  }

  @override
  String watchMoreAdsForTempVip(Object count) {
    return 'คุณต้องดูโฆษณาอีก $count รายการเพื่อรับสิทธิ์ VIP ชั่วคราว';
  }

  @override
  String grantedTempPurchaseWithExpiry(Object days, Object expiryDate) {
    return 'คุณได้รับสิทธิ์การซื้อชั่วคราว $days วัน หมดอายุ: $expiryDate';
  }

  @override
  String get tempPurchaseExpired => 'สิทธิ์การซื้อชั่วคราวหมดอายุแล้ว';

  @override
  String get loadingAd => 'กำลังโหลดโฆษณา...';

  @override
  String get earnedTempVip => 'ได้รับ VIP ชั่วคราว';

  @override
  String get vipExchangeService => 'บริการแลก VIP';

  @override
  String get marksInsufficient => 'เครื่องหมายไม่เพียงพอสำหรับการแลก';

  @override
  String get invalidExchangeRule => 'กฎการแลกเปลี่ยนไม่ถูกต้อง';

  @override
  String exchangeSuccess(Object description, Object expiryDate) {
    return 'แลกเปลี่ยนสำเร็จเป็น $description หมดอายุ: $expiryDate';
  }

  @override
  String exchangeFailed(Object error) {
    return 'การแลกเปลี่ยนล้มเหลว: $error';
  }

  @override
  String get vip3DaysWithAds => 'VIP 3 วันพร้อมโฆษณา (ซิงค์เท่านั้น)';

  @override
  String get vip5DaysNoAds => 'VIP 5 วันเต็มรูปแบบไม่มีโฆษณา';

  @override
  String get vip7DaysNoAds => 'VIP 7 วันเต็มรูปแบบไม่มีโฆษณา';

  @override
  String get noNotifications => 'ไม่มีการแจ้งเตือน';

  @override
  String get clearAllNotifications => 'ล้างการแจ้งเตือนทั้งหมด';

  @override
  String get clearAllNotificationsConfirmation =>
      'ยืนยันเพื่อล้างการแจ้งเตือนทั้งหมด';

  @override
  String get clearButton => 'ล้าง';

  @override
  String get justNow => 'เมื่อสักครู่';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาทีที่แล้ว',
      one: '1 นาทีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมงที่แล้ว',
      one: '1 ชั่วโมงที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วันที่แล้ว',
      one: '1 วันที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'เมื่อวานนี้';

  @override
  String get deletionProposal => 'ข้อเสนอการลบ';

  @override
  String get createProposal => 'สร้างข้อเสนอ';

  @override
  String get createProposalTitle => 'สร้างข้อเสนอการลบ';

  @override
  String get reason => 'เหตุผล';

  @override
  String get reasonOutdated => 'หมายเลขที่ล้าสมัย';

  @override
  String get reasonPrivacy => 'ข้อกังวลด้านความเป็นส่วนตัว';

  @override
  String get reasonNotInService => 'ไม่อยู่ในบริการ';

  @override
  String get reasonWronglyIdentified => 'ระบุตัวตนผิด';

  @override
  String get reasonInaccurateInfo => 'ข้อมูลไม่ถูกต้อง';

  @override
  String get reasonOther => 'อื่นๆ';

  @override
  String get submit => 'ส่ง';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get riskLevel => 'ระดับความเสี่ยง';

  @override
  String get riskLevelLow => 'ต่ำ';

  @override
  String get riskLevelHigh => 'สูง';

  @override
  String agreeVotes(int count) {
    return 'เห็นด้วย: $count';
  }

  @override
  String totalVotes(int count) {
    return 'ทั้งหมด: $count';
  }

  @override
  String get voteAgree => 'เห็นด้วย';

  @override
  String get voteDisagree => 'ไม่เห็นด้วย';

  @override
  String createdAt(String date) {
    return 'สร้างเมื่อ: $date';
  }

  @override
  String get verificationReport => 'รายงานการตรวจสอบ';

  @override
  String get proposalStatistics => 'สถิติข้อเสนอ';

  @override
  String get totalProposals => 'ข้อเสนอทั้งหมด';

  @override
  String get activeProposals => 'ข้อเสนอที่ใช้งานอยู่';

  @override
  String get proposalCreated => 'สร้างข้อเสนอสำเร็จ';

  @override
  String get voteSubmitted => 'ส่งการโหวตสำเร็จ';

  @override
  String get noProposalsFound => 'ไม่พบข้อเสนอ';

  @override
  String get refreshProposals => 'รีเฟรชข้อเสนอ';

  @override
  String get totalPendingProposals => 'ข้อเสนอที่รอดำเนินการทั้งหมด';

  @override
  String get highRisk => 'ความเสี่ยงสูง';

  @override
  String get mediumRisk => 'ความเสี่ยงปานกลาง';

  @override
  String get lowRisk => 'ความเสี่ยงต่ำ';

  @override
  String get communityImpact => 'ผลกระทบต่อชุมชน';

  @override
  String get criticalIssues => 'ประเด็นวิกฤต';

  @override
  String get communityParticipation => 'การมีส่วนร่วมของชุมชน';

  @override
  String get noActivity => 'ไม่มีกิจกรรม';

  @override
  String get low => 'ต่ำ';

  @override
  String get moderate => 'ปานกลาง';

  @override
  String get high => 'สูง';

  @override
  String get veryHigh => 'สูงมาก';

  @override
  String get voted => 'โหวตแล้ว';

  @override
  String get communityVotes => 'การโหวตของชุมชน';

  @override
  String get waitingForMoreVotes => 'รอการโหวตจากชุมชนเพิ่มเติม';

  @override
  String get proposalProcessed => 'ข้อเสนอนี้ได้รับการประมวลผลแล้ว';

  @override
  String get supported => 'สนับสนุน';

  @override
  String get opposed => 'คัดค้าน';

  @override
  String get approved => 'อนุมัติ';

  @override
  String get rejected => 'ปฏิเสธ';

  @override
  String get completed => 'เสร็จสมบูรณ์';

  @override
  String get pending => 'รอดำเนินการ';

  @override
  String get critical => 'วิกฤต';

  @override
  String get oppose => 'คัดค้าน';

  @override
  String get veryLow => 'ต่ำมาก';

  @override
  String get deletionProposals => 'ข้อเสนอการลบ';

  @override
  String get deletionProposalNotificationDescription =>
      'การแจ้งเตือนเกี่ยวกับผลการโหวตข้อเสนอการลบและการอัปเดต';

  @override
  String get deletionProposalCreated => 'สร้างข้อเสนอการลบแล้ว';

  @override
  String deletionProposalCreatedBody(String phoneNumber) {
    return 'ข้อเสนอการลบหมายเลข $phoneNumber ของคุณได้รับการส่งเพื่อชุมชนตรวจสอบแล้ว';
  }

  @override
  String get proposalApproved => 'ข้อเสนอได้รับการอนุมัติแล้ว ✅';

  @override
  String proposalApprovedBody(
    String phoneNumber,
    int supportPercentage,
    int totalVotes,
  ) {
    return 'ข้อเสนอการลบหมายเลข $phoneNumber ได้รับการอนุมัติจากชุมชนแล้ว ($supportPercentage% การสนับสนุน, $totalVotes โหวต)';
  }

  @override
  String get proposalRejected => 'ข้อเสนอถูกปฏิเสธแล้ว ❌';

  @override
  String proposalRejectedBody(
    String phoneNumber,
    int supportPercentage,
    int totalVotes,
  ) {
    return 'ข้อเสนอการลบหมายเลข $phoneNumber ถูกปฏิเสธโดยชุมชนแล้ว ($supportPercentage% การสนับสนุน, $totalVotes โหวต)';
  }

  @override
  String get communityVotingStarted => 'เริ่มการโหวตของชุมชนแล้ว';

  @override
  String communityVotingStartedBody(String phoneNumber) {
    return 'ข้อเสนอการลบหมายเลข $phoneNumber ใหม่พร้อมให้ชุมชนโหวตแล้ว';
  }

  @override
  String get votingCompleted => 'การโหวตเสร็จสิ้นแล้ว';

  @override
  String votingCompletedBody(
    String phoneNumber,
    String result,
    int supportPercentage,
  ) {
    return 'การโหวตของชุมชนสำหรับหมายเลข $phoneNumber สิ้นสุดลงแล้ว ผลลัพธ์: $result ($supportPercentage% การสนับสนุน)';
  }

  @override
  String get newVoteReceived => 'ได้รับโหวตใหม่แล้ว';

  @override
  String newVoteReceivedBody(
    String voteType,
    String phoneNumber,
    int totalVotes,
  ) {
    return 'มีคนโหวต $voteType การลบหมายเลข $phoneNumber แล้ว โหวตปัจจุบัน: $totalVotes';
  }

  @override
  String get voteCount => 'จำนวนโหวต';

  @override
  String get deletionProposalDescription =>
      'เสนอหมายเลขเพื่อลบซึ่งละเมิดแนวทางชุมชน การมีส่วนร่วมของคุณช่วยให้แพลตฟอร์มปลอดภัย';

  @override
  String get searchProposals => 'ค้นหาข้อเสนอ';

  @override
  String get defaultNotifications => 'การแจ้งเตือนเริ่มต้น';

  @override
  String get defaultNotificationsDescription =>
      'ช่องทางการแจ้งเตือนเริ่มต้นสำหรับแอป';

  @override
  String get blockedCallNotifications => 'การแจ้งเตือนสายที่ถูกบล็อก';

  @override
  String get blockedCallNotificationsDescription =>
      'แสดงข้อมูลเกี่ยวกับสายเรียกเข้าที่ถูกบล็อก';

  @override
  String get stirVerification => 'การยืนยัน STIR/SHAKEN';

  @override
  String get stirVerificationDescription =>
      'แสดงผลการยืนยัน STIR/SHAKEN สำหรับหมายเลข';

  @override
  String get fraudAlerts => 'การแจ้งเตือนการฉ้อโกง';

  @override
  String get fraudAlertsDescription =>
      'แสดงคำเตือนสำหรับสายเรียกเข้าที่อาจเป็นการฉ้อโกง';

  @override
  String get notificationMode => 'โหมดการแจ้งเตือน';

  @override
  String get pendingProposals => 'ข้อเสนอที่รอดำเนินการ';

  @override
  String pendingProposalsBody(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ข้อเสนอที่รอดำเนินการ',
      one: '1 ข้อเสนอที่รอดำเนินการ',
      zero: 'ไม่มีข้อเสนอที่รอดำเนินการ',
    );
    return 'คุณมี $_temp0';
  }

  @override
  String get guidelinesLabel => 'แนวทางปฏิบัติ';

  @override
  String get riskLevelLabel => 'ระดับความเสี่ยง';

  @override
  String get phoneNumberMinDigits => 'หมายเลขโทรศัพท์ต้องมีอย่างน้อย 7 หลัก';

  @override
  String get provideDetailedExplanation =>
      'ให้คำอธิบายโดยละเอียด (อย่างน้อย 10 ตัวอักษร)';

  @override
  String get reasonMinCharacters => 'เหตุผลต้องมีอย่างน้อย 10 ตัวอักษร';

  @override
  String get countryCodeTwoLetters => 'รหัสประเทศ (ISO 3166-1 alpha-2) *';

  @override
  String get countryCodeLabel => 'รหัสประเทศ (ISO 3166-1 alpha-2) *';

  @override
  String get countryCodeHint => 'เช่น US, CN, GB';

  @override
  String get countryCodeRequired => 'ต้องระบุรหัสประเทศ';

  @override
  String get phoneNumberHint => 'ป้อนหมายเลขโทรศัพท์';

  @override
  String get phoneNumberRequired => 'ต้องมีหมายเลขโทรศัพท์';

  @override
  String get reasonRequired => 'ต้องระบุเหตุผล';

  @override
  String get riskLevelCritical => 'วิกฤต';

  @override
  String get riskLevelMedium => 'ปานกลาง';

  @override
  String get riskLevelVeryLow => 'ต่ำมาก';

  @override
  String get notificationFrequencyTitle => 'ความถี่ในการแจ้งเตือน';

  @override
  String errorMessage(String error) {
    return 'ข้อผิดพลาด: $error';
  }

  @override
  String get reportingGuidelines =>
      '• รายงานเฉพาะหมายเลขที่เป็นปัญหาอย่างแท้จริงเท่านั้น\n• ให้เหตุผลที่ถูกต้องและละเอียด\n• เลือกระดับความเสี่ยงที่เหมาะสมตามความรุนแรง\n• การรายงานที่ไม่ถูกต้องอาจส่งผลให้บัญชีถูกจำกัด';

  @override
  String get notificationFrequencyHours => 'ความถี่ในการแจ้งเตือน (ชั่วโมง)';

  @override
  String supportCount(int supportCount) {
    return 'สนับสนุน ($supportCount)';
  }

  @override
  String opposeCount(int opposeCount) {
    return 'คัดค้าน ($opposeCount)';
  }

  @override
  String votesWithPercentage(int totalVotes, int supportPercentage) {
    return '$totalVotes โหวต ($supportPercentage% การสนับสนุน)';
  }

  @override
  String hoursDuration(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมง',
      one: '1 ชั่วโมง',
      zero: '0 ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String get importantNoticeTitle => 'ประกาศสำคัญ';

  @override
  String get dataSourceDisclaimer =>
      'หมายเลขถูกดึงมาจากอินเทอร์เน็ตและการส่งของผู้ใช้ เราไม่สามารถรับประกันได้ว่าหมายเลขที่ถูกลบไปแล้วจะไม่ถูกส่งเข้ามาอีกโดยผู้ใช้อื่นหรือแหล่งข้อมูลอื่น โปรดค้นหาและตรวจสอบข้อมูลอย่างแข็งขัน';

  @override
  String get avatar => 'อวาตาร์';

  @override
  String get location => 'สถานที่';

  @override
  String get simCardTitle => 'ซิมการ์ด';

  @override
  String get liveActivitiesSettingsTitle => 'การตั้งค่ากิจกรรมสด';

  @override
  String get elementsSettingsTitle => 'การตั้งค่าองค์ประกอบ';

  @override
  String get liveActivityMode => 'กิจกรรมสด';

  @override
  String get liveActivityModeDescription =>
      'แสดงข้อมูลสายเรียกเข้าเป็นการแจ้งเตือนที่คงอยู่บนหน้าจอล็อกและใน Dynamic Island (iOS)';

  @override
  String get phoneNumberType => 'ประเภทหมายเลขโทรศัพท์';

  @override
  String get liveActivitiesTestEndActivity => 'สิ้นสุดกิจกรรม';

  @override
  String get liveActivitiesTestSendNewActivity => 'ส่งกิจกรรมใหม่';

  @override
  String get liveActivitiesTestUpdateActivity => 'อัปเดตกิจกรรม';

  @override
  String get liveActivityControlsTitle => 'การควบคุมกิจกรรมสด';

  @override
  String get liveActivitiesTestTitle => 'ทดสอบกิจกรรมสด';

  @override
  String get liveNotificationCustomizationTitle => 'การปรับแต่งการแจ้งเตือนสด';

  @override
  String get liveNotificationCustomizationSubtitle =>
      'ปรับแต่งรูปลักษณ์ของการแจ้งเตือนสด';

  @override
  String get notification_instructions =>
      'คำแนะนำ:\n1. แตะ \"ส่ง\" เพื่อสร้างหรืออัปเดตการแจ้งเตือน\n2. ไปที่หน้าจอหลักของคุณหรือดึงถาดการแจ้งเตือนลงเพื่อดูผลลัพธ์\n3. แตะ \"สิ้นสุด\" เพื่อยกเลิกการแจ้งเตือน';

  @override
  String get autoCancelNotification => 'ยกเลิกการแจ้งเตือนอัตโนมัติ';

  @override
  String get autoCancelNotificationDescription =>
      'หากเลือก การแจ้งเตือนจะถูกยกเลิกโดยอัตโนมัติเมื่อผู้ใช้แตะ';

  @override
  String get setDelayTime => 'ตั้งเวลาหน่วง';

  @override
  String get proposalDetails => 'รายละเอียดข้อเสนอ';

  @override
  String get proposalNotFound => 'ไม่พบข้อเสนอ';

  @override
  String get processed => 'ดำเนินการแล้ว';

  @override
  String get filterAndSortTitle => 'กรองและเรียงลำดับ';

  @override
  String get filterVerifiedOwner => 'กรองเจ้าของที่ยืนยันแล้ว';

  @override
  String get filterBy => 'กรองด้วย';

  @override
  String get sortOldest => 'เรียงลำดับเก่าสุด';

  @override
  String get sortNewest => 'เรียงลำดับใหม่สุด';

  @override
  String get sortMostPopular => 'เรียงลำดับยอดนิยมสูงสุด';

  @override
  String get sortLeastPopular => 'เรียงลำดับยอดนิยมน้อยที่สุด';

  @override
  String get sortBy => 'เรียงลำดับด้วย';

  @override
  String get simRulesNotFound => 'ไม่พบกฎ SIM';

  @override
  String get simSlotRules => 'กฎช่อง SIM';

  @override
  String get noSimCardDetected => 'ไม่พบซิมการ์ด';

  @override
  String get invalidSimData => 'ข้อมูล SIM ไม่ถูกต้อง';

  @override
  String get simSlot => 'ช่อง SIM';

  @override
  String get enableFiltering => 'เปิดใช้งานการกรอง';

  @override
  String get detailedSettingsTitle => 'การตั้งค่าโดยละเอียด';

  @override
  String get entryPointViewTitle => 'หน้าจอจุดเริ่มต้น';

  @override
  String get callTypeRejected => 'ปฏิเสธ';

  @override
  String get callTypeSilenced => 'ปิดเสียง';

  @override
  String andMoreItems(int count) {
    return 'และอีก $count รายการ';
  }

  @override
  String get ruleType => 'ประเภทกฎ';

  @override
  String get localDatabaseSyncTitle => 'ซิงค์ฐานข้อมูลท้องถิ่น';

  @override
  String get localDatabaseSyncSubtitle => 'ซิงค์ข้อมูลระหว่างอุปกรณ์';

  @override
  String get supabaseProjectUrl => 'URL โครงการ Supabase';

  @override
  String get supabaseAnonKey => 'คีย์ Anon';

  @override
  String get supabaseAnonKeyHint => 'API Key, คีย์สาธารณะไม่ระบุชื่อ';

  @override
  String get connectionString => 'สตริงการเชื่อมต่อ (URI)';

  @override
  String get connectionStringHelper =>
      'จำเป็นเฉพาะเมื่อ \'เริ่มใช้งานฐานข้อมูล\'';

  @override
  String get syncCallHistory => 'ซิงค์ประวัติการโทร';

  @override
  String get syncCallHistorySubtitle => 'รวมบันทึกการโทรส่วนตัวในการซิงค์';

  @override
  String get requiredField => 'จำเป็น';

  @override
  String get requiredInitField => 'จำเป็นสำหรับการเริ่มต้น';

  @override
  String get initDbButton => 'เริ่มใช้งานฐานข้อมูล';

  @override
  String get dbInitSuccess => 'เริ่มต้นฐานข้อมูลสำเร็จ!';

  @override
  String syncSuccess(int pushed, int pulled) {
    return 'ซิงค์เสร็จสมบูรณ์ ส่ง: $pushed, รับ: $pulled';
  }

  @override
  String get errorPrefix => 'ข้อผิดพลาด';

  @override
  String get errorLoadingSettings => 'ข้อผิดพลาดในการโหลดการตั้งค่า';

  @override
  String get statusLabel => 'สถานะ';

  @override
  String get statusConnected => 'เชื่อมต่อแล้ว / กำหนดค่าแล้ว';

  @override
  String get statusNotConfigured => 'ยังไม่ได้กำหนดค่า';

  @override
  String get configSaved => 'บันทึกการกำหนดค่าแล้ว!';

  @override
  String get masterDeviceLabel => 'อุปกรณ์หลัก (ผู้ดูแลระบบ)';

  @override
  String get masterDeviceHelp =>
      'เฉพาะอุปกรณ์หลักเท่านั้นที่สามารถเริ่มต้นโครงสร้างฐานข้อมูลได้';

  @override
  String get syncIntervalLabel => 'ช่วงเวลาซิงค์อัตโนมัติ';

  @override
  String syncIntervalValue(int hours) {
    return 'ทุกๆ $hours ชั่วโมง';
  }

  @override
  String get leaveEmptyToUseDefault => 'เว้นว่างไว้เพื่อใช้ค่าเริ่มต้น';

  @override
  String get vipAccessSubtitle => 'ชมโฆษณาฟรีหรือซื้อ VIP';

  @override
  String failedToLoadSettingsSchema(String error) {
    return 'การโหลดเค้าโครง การตั้งค่าล้มเหลว: $error';
  }

  @override
  String get fieldIsRequired => 'จำเป็นต้องกรอกฟิลด์นี้';

  @override
  String get answerThenHangupDescription => 'รับสายก่อน จากนั้นวางสายทันที';

  @override
  String get initialSetupTitle => 'ตั้งค่าฐานข้อมูลกฎ';

  @override
  String get initialSetupDesc =>
      'โปรดเลือกฐานข้อมูลกฎระดับภูมิภาคที่คุณต้องการบล็อก กฎเหล่านี้จะช่วยบล็อกสายขายของและสายฉ้อโกงโดยอัตโนมัติ';

  @override
  String get initialSetupRetry => 'ลองใหม่';

  @override
  String get initialSetupSkip => 'ข้าม';

  @override
  String get initialSetupSave => 'บันทึกกฎที่เลือก';

  @override
  String get initialSetupSaving => 'กำลังบันทึก...';

  @override
  String get initialSetupSaveSuccess => '✅ บันทึกการกำหนดค่าสำเร็จ';

  @override
  String initialSetupSaveFailed(String error) {
    return 'บันทึกการกำหนดค่าล้มเหลว: $error';
  }

  @override
  String get initialSetupGetFailed => 'รับการกำหนดค่าล้มเหลว';

  @override
  String get initialSetupSourceTitle => 'แหล่งฐานข้อมูลกฎ';

  @override
  String get initialSetupSourceGithub => 'แหล่งทางการของ GitHub';

  @override
  String get initialSetupSourceCdn => 'แหล่งเร่งความเร็ว CDN มิเรอร์';

  @override
  String get initialSetupSourceCustom => 'แหล่งมิเรอร์ที่โฮสต์เอง';

  @override
  String get initialSetupCustomUrlHint =>
      'ป้อน URL กำหนดค่า JSON มิเรอร์ที่โฮสต์เอง';

  @override
  String get initialSetupCustomUrlLoad => 'โหลดการกำหนดค่า';

  @override
  String get initialSetupSearchHint => 'ค้นหาชุดกฎหรือประเทศ...';

  @override
  String get initialSetupSelectAll => 'เลือกทั้งหมด';

  @override
  String get initialSetupDeselectAll => 'ล้างการเลือก';

  @override
  String initialSetupSelectedCount(int count) {
    return 'เลือกแล้ว $count รายการ';
  }

  @override
  String get initialSetupDetectedLocation => 'ตำแหน่งที่ตรวจพบ';

  @override
  String deepLinkImportTitle(String type) {
    return 'นำเข้าการกำหนดค่า';
  }

  @override
  String get deepLinkTypePlugin => 'ปลั๊กอิน';

  @override
  String get deepLinkTypeSubscription => 'การสมัครรับ';

  @override
  String get deepLinkDefaultPluginName => 'ปลั๊กอินที่นำเข้า';

  @override
  String get deepLinkDefaultSubName => 'การสมัครรับที่นำเข้า';

  @override
  String get deepLinkDetectedTitle => 'ตรวจพบดิปลิงก์';

  @override
  String deepLinkNameLabel(String name) {
    return 'ชื่อ';
  }

  @override
  String deepLinkTypeLabel(String type) {
    return 'ประเภท';
  }

  @override
  String deepLinkUrlLabel(String url) {
    return 'URL';
  }

  @override
  String get deepLinkConfirmButton => 'ยืนยันการนำเข้า';

  @override
  String get deepLinkEmptyUrlError => 'URL ต้องไม่ว่างเปล่า';

  @override
  String deepLinkPluginDownloadFailed(Object error) {
    return 'ดาวน์โหลดปลั๊กอินล้มเหลว: $error';
  }

  @override
  String get deepLinkImportSuccess => 'นำเข้าสำเร็จ';

  @override
  String deepLinkImportFailed(String error) {
    return 'นำเข้าล้มเหลว: $error';
  }

  @override
  String get initialSetupSettingsHint =>
      'คำแนะนำ: คุณสามารถเปิดหน้าการตั้งค่านี้อีกครั้งได้ตลอดเวลาในการตั้งค่า';

  @override
  String get initialSetupGoToSettings => 'ไปที่การตั้งค่า';

  @override
  String get separateSims => 'ซิมการ์ดแยกกัน';

  @override
  String get separateSimsDesc =>
      'เปิดใช้งานกฎการกรองแยกกันสำหรับซิมการ์ดแต่ละใบ';

  @override
  String get masterAndOverrides => 'การควบคุมหลัก';

  @override
  String get masterAndOverridesDesc => 'การตั้งค่ากฎส่วนกลาง';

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
