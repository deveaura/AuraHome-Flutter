import 'package:easy_localization/easy_localization.dart';

///
/// Constant string variables that store the `string_key` for localization
///
class AppStrings {
  // Login strings
  static String get loginSlogan => "loginSlogan".tr();
  static String get loginDisclaimer => "loginDisclaimer".tr();
  static String get invalidLoginCredentials => "invalidLoginCredentials".tr();
  static String get email => "email".tr();
  static String get phone => "phone".tr();
  static String get address => "address".tr();
  static String get accountCreated => "accountCreated".tr();
  static String get invalidEmailError => "invalidEmailError".tr();
  static String get password => "password".tr();
  static String get forgotPassword => "forgotPassword".tr();
  static String get login => "login".tr();
  static String get dontHaveAccount => "dontHaveAccount".tr();
  static String get contactAdministrator => "contactAdministrator".tr();
  static String get errorPasswordLength => "errorPasswordLength".tr();
  static String get errorPasswordMismatch => "errorPasswordMismatch".tr();
  static String get continueText => "continueText".tr();

  // Forgot Password strings
  static String get forgotPasswordTitle => "forgotPasswordTitle".tr();
  static String get forgotPasswordSubtitle => "forgotPasswordSubtitle".tr();
  static String get forgotPasswordAlert => "forgotPasswordAlert".tr();
  static String get emailAddress => "emailAddress".tr();
  static String get emailPlaceholder => "emailPlaceholder".tr();
  static String get sendResetInstructions => "sendResetInstructions".tr();
  static String get backToLogin => "backToLogin".tr();
  static String get needHelpContactAdmin => "needHelpContactAdmin".tr();

  // Reset Password strings
  static String get resetPasswordTitle => "resetPasswordTitle".tr();
  static String get resetPasswordSubtitle => "resetPasswordSubtitle".tr();
  static String get newPassword => "newPassword".tr();
  static String get confirmPassword => "confirmPassword".tr();
  static String get enterNewPassword => "enterNewPassword".tr();
  static String get reEnterNewPassword => "reEnterNewPassword".tr();
  static String get passwordMustContain => "passwordMustContain".tr();
  static String get atLeast8Characters => "atLeast8Characters".tr();
  static String get uppercaseAndLowercaseLetters =>
      "uppercaseAndLowercaseLetters".tr();
  static String get atLeastOneNumber => "atLeastOneNumber".tr();
  static String get atLeastOneSpecialCharacter =>
      "atLeastOneSpecialCharacter".tr();
  static String get resetPasswordAlert => "resetPasswordAlert".tr();
  static String get resetPassword => "resetPassword".tr();

  // Settings strings
  static String get faq => "faq".tr();
  static String get frequentlyAskedQuestions => "frequentlyAskedQuestions".tr();
  static String get termsOfService => "termsOfService".tr();
  static String get readOurTerms => "readOurTerms".tr();
  static String get faqContent => "faqContent".tr();
  static String get tosContent => "tosContent".tr();
  static String get passwordResetSuccessMessage =>
      "passwordResetSuccessMessage".tr();

  // Change Password strings
  static String get changePasswordTitle => "changePasswordTitle".tr();
  static String get changePasswordSubtitle => "changePasswordSubtitle".tr();
  static String get changePasswordAlert => "changePasswordAlert".tr();
  static String get changePassword => "changePassword".tr();
  static String get passwordChangedSuccessMessage =>
      "passwordChangedSuccessMessage".tr();

  // OTP strings
  static String get resend => "resend".tr();
  static String get verifyYourEmail => "verifyYourEmail".tr();
  static String get enterTheCodeSentToYourEmail =>
      "enterTheCodeSentToYourEmail".tr();
  static String get twoFactorAuth => "twoFactorAuth".tr();
  static String get choose2FAMethod => "choose2FAMethod".tr();
  static String get select2FAMethodDescription =>
      "select2FAMethodDescription".tr();
  static String get emailMethod => "emailMethod".tr();
  static String get emailMethodEasiestBadge => "emailMethodEasiestBadge".tr();
  static String get emailMethodDescription => "emailMethodDescription".tr();
  static String get noSetupRequired => "noSetupRequired".tr();
  static String get authenticatorMethod => "authenticatorMethod".tr();
  static String get authenticatorMethodMostSecureBadge =>
      "authenticatorMethodMostSecureBadge".tr();
  static String get authenticatorMethodDescription =>
      "authenticatorMethodDescription".tr();
  static String get worksOffline => "worksOffline".tr();
  static String get timeBasedCodesTotp => "timeBasedCodesTotp".tr();
  static String get twoFactorInfoNote => "twoFactorInfoNote".tr();
  static String get twoFactorSecurityInfo => "twoFactorSecurityInfo".tr();
  static String get verifyYourPassword => "verifyYourPassword".tr();
  static String get verifyPasswordDescription =>
      "verifyPasswordDescription".tr();
  static String get currentPassword => "currentPassword".tr();
  static String get enterYourPassword => "enterYourPassword".tr();
  static String get emailVerification => "emailVerification".tr();
  static String get email2FAReady => "email2FAReady".tr();
  static String get email2FAReadyDescription => "email2FAReadyDescription".tr();
  static String get emailAddressVerified => "emailAddressVerified".tr();
  static String get howItWorks => "howItWorks".tr();
  static String get howItWorksStep1 => "howItWorksStep1".tr();
  static String get howItWorksStep2 => "howItWorksStep2".tr();
  static String get howItWorksStep3 => "howItWorksStep3".tr();
  static String get important => "important".tr();
  static String get email2FAImportantNote => "email2FAImportantNote".tr();
  static String get enableEmail2FA => "enableEmail2FA".tr();
  static String get authenticatorApp => "authenticatorApp".tr();
  static String get scanQRCode => "scanQRCode".tr();
  static String get scanQRCodeDescription => "scanQRCodeDescription".tr();
  static String get cantScan => "cantScan".tr();
  static String get manualEntry => "manualEntry".tr();
  static String get manualEntryDescription => "manualEntryDescription".tr();
  static String get setupInstructions => "setupInstructions".tr();
  static String get authenticatorStep1 => "authenticatorStep1".tr();
  static String get authenticatorStep2 => "authenticatorStep2".tr();
  static String get authenticatorStep3 => "authenticatorStep3".tr();
  static String get iveScannedTheCode => "iveScannedTheCode".tr();
  static String get verifySetup => "verifySetup".tr();
  static String get enterThe6DigitCode => "enterThe6DigitCode".tr();
  static String get verificationCode => "verificationCode".tr();
  static String get enterCodeFromGoogleAuthenticator =>
      "enterCodeFromGoogleAuthenticator".tr();
  static String get verifyAndEnable => "verifyAndEnable".tr();
  static String get cantSeeACode => "cantSeeACode".tr();
  static String get authenticatorCode => "authenticatorCode".tr();
  static String get enterTheCodeFromYourAuthenticatorApp =>
      "enterTheCodeFromYourAuthenticatorApp".tr();
  static String get didNotGetIt => "didNotGetIt".tr();
  static String get verifyAndContinue => "verifyAndContinue".tr();
  static String get youMustEnter6Digits => "youMustEnter6Digits".tr();
  static String get useBackupCodeInstead => "useBackupCodeInstead".tr();
  static String get backupCode => "backupCode".tr();
  static String get enterYourBackupCode => "enterYourBackupCode".tr();
  static String get useBackupCode => "useBackupCode".tr();
  static String get enterOneOfYourBackupCodes =>
      "enterOneOfYourBackupCodes".tr();
  static String get backupCodeFormat => "backupCodeFormat".tr();
  static String get backupCodePlaceholder => "backupCodePlaceholder".tr();
  static String get oneTimeUse => "oneTimeUse".tr();
  static String get onceUsedThisBackupCodeWillBeInvalidated =>
      "onceUsedThisBackupCodeWillBeInvalidated".tr();
  static String get otpEmailSentSuccessfully => "otpEmailSentSuccessfully".tr();
  static String get resendAvailableIn => "resendAvailableIn".tr();
  static String get emailVerifiedSuccessfullyPleaseLogin =>
      "emailVerifiedSuccessfullyPleaseLogin".tr();

  // 2FA Success strings
  static String get twoFactorEnabled => "twoFactorEnabled".tr();
  static String get email2FAEnabledDescription =>
      "email2FAEnabledDescription".tr();
  static String get authenticator2FAEnabledDescription =>
      "authenticator2FAEnabledDescription".tr();
  static String get saveYourRecoveryCodes => "saveYourRecoveryCodes".tr();
  static String get recoveryCodesDescription => "recoveryCodesDescription".tr();
  static String get copyAllCodes => "copyAllCodes".tr();
  static String get codesCopied => "codesCopied".tr();
  static String get done => "done".tr();

  // 2FA Disable strings
  static String get twoFactorCurrentlyEnabled =>
      "twoFactorCurrentlyEnabled".tr();
  static String get currentMethod2FA => "currentMethod2FA".tr();
  static String get disable2FA => "disable2FA".tr();
  static String get disable2FADescription => "disable2FADescription".tr();
  static String get enterPasswordToDisable => "enterPasswordToDisable".tr();
  static String get disabling2FA => "disabling2FA".tr();
  static String get twoFactorDisabled => "twoFactorDisabled".tr();
  static String get twoFactorDisabledDescription =>
      "twoFactorDisabledDescription".tr();
  static String get enableNow => "enableNow".tr();

  // Home strings
  static String get goodEvening => "goodEvening".tr();
  static String get allSecure => "allSecure".tr();
  static String get devicesOnline => "devicesOnline".tr();
  static String get devices => "devices".tr();
  static String get noDevicesRegistered => "noDevicesRegistered".tr();
  static String get deviceTypeDLP => "deviceTypeDLP".tr();
  static String get deviceTypeDGP => "deviceTypeDGP".tr();
  static String get deviceTypeTEP => "deviceTypeTEP".tr();
  static String get deviceTypeGTP => "deviceTypeGTP".tr();

  // Settings strings
  static String get settings => "settings".tr();
  static String get account => "account".tr();
  static String get appearance => "appearance".tr();
  static String get signOut => "signOut".tr();
  static String get firebaseTopics => "firebaseTopics".tr();
  static String get testFirebaseIntegration => "testFirebaseIntegration".tr();
  static String get topicName => "topicName".tr();
  static String get add => "add".tr();
  static String get subscribedTopics => "subscribedTopics".tr();
  static String get deleteAll => "deleteAll".tr();
  static String get unsubscribeAllConfirmation =>
      "unsubscribeAllConfirmation".tr();
  static String get subscribedAt => "subscribedAt".tr();
  static String get unsubscribeConfirmation => "unsubscribeConfirmation".tr();
  static String get delete => "delete".tr();
  static String get enterTopicName => "enterTopicName".tr();
  static String get topicSubscribedSuccessfully =>
      "topicSubscribedSuccessfully".tr();
  static String get topicUnsubscribedSuccessfully =>
      "topicUnsubscribedSuccessfully".tr();
  static String get allTopicsDeleted => "allTopicsDeleted".tr();
  static String get topicAlreadyExists => "topicAlreadyExists".tr();
  static String get darkMode => "darkMode".tr();
  static String get reduceEyeStrain => "reduceEyeStrain".tr();
  static String get language => "language".tr();
  static String get english => "english".tr();
  static String get arabic => "arabic".tr();
  static String get selectLanguage => "selectLanguage".tr();
  static String get user => "user".tr();
  static String get privacyAndSecurity => "privacyAndSecurity".tr();
  static String get enableForAddedSecurity => "enableForAddedSecurity".tr();
  static String get aiModelSensitivity => "aiModelSensitivity".tr();
  static String get adjustDetectionThresholds =>
      "adjustDetectionThresholds".tr();
  static String get dataRetention => "dataRetention".tr();
  static String get manageLocalStorage => "manageLocalStorage".tr();

  // Logout Dialog strings
  static String get chooseHowYouWantToSignOut =>
      "chooseHowYouWantToSignOut".tr();
  static String get signOutFromThisDevice => "signOutFromThisDevice".tr();
  static String get youWillRemainSignedInOnOtherDevices =>
      "youWillRemainSignedInOnOtherDevices".tr();
  static String get signOutFromOtherDevices => "signOutFromOtherDevices".tr();
  static String get youWillRemainSignedInOnThisDevice =>
      "youWillRemainSignedInOnThisDevice".tr();
  static String get signOutFromAllDevices => "signOutFromAllDevices".tr();
  static String get youWillBeSignedOutEverywhere =>
      "youWillBeSignedOutEverywhere".tr();
  static String get cancel => "cancel".tr();

  // Error & Status strings
  static String get success => "success".tr();
  static String get errorOccurred => "errorOccurred".tr();
  static String get note => "note".tr();
  static String get warning => "warning".tr();
  static String get tryAgain => "tryAgain".tr();
  static String get contactTechnicalSupport => "contactTechnicalSupport".tr();
  static String get retry => "retry".tr();
  static String get close => "close".tr();
  static String get sessionExpired => "sessionExpired".tr();
  static String get youHaveToLoginAgain => "youHaveToLoginAgain".tr();
  static String get serverConnectionError => "serverConnectionError".tr();
  static String get serverError => "serverError".tr();
  static String get networkError => "networkError".tr();
  static String get dataParsingError => "dataParsingError".tr();
  static String get unexpectedError => "unexpectedError".tr();
  static String get unauthorizedError => "unauthorizedError".tr();
  static String get forbiddenError => "forbiddenError".tr();
  static String get notFoundError => "notFoundError".tr();
  static String get locationServiceDisabled => "locationServiceDisabled".tr();
  static String get locationPermissionDenied => "locationPermissionDenied".tr();
  static String get locationPermissionDeniedForever =>
      "locationPermissionDeniedForever".tr();
  static String get somethingWentWrong => "somethingWentWrong".tr();
  static String get nothingToShow => "nothingToShow".tr();

  // Hub & Weather strings
  static String get loadingWeather => "loadingWeather".tr();
  static String get weatherRetry => "weatherRetry".tr();
  static String get weatherError => "weatherError".tr();
  static String get locationPermissionPermanentlyDenied =>
      "locationPermissionPermanentlyDenied".tr();
  static String get enableLocationService => "enableLocationService".tr();
  static String get openSettings => "openSettings".tr();
  static String get grantPermission => "grantPermission".tr();
  static String get profileTitle => "profileTitle".tr();
  static String get accountInfo => "accountInfo".tr();
  static String get username => "username".tr();
  static String get roles => "roles".tr();
  static String get permissions => "permissions".tr();
  static String get mqttCredentials => "mqttCredentials".tr();
  static String get enabled => "enabled".tr();
  static String get disabled => "disabled".tr();

  // General strings
  static String get errorEmpty => "errorEmpty".tr();
  static String get tabAgainToQuit => "tabAgainToQuit".tr();
  static String get loading => "loading".tr();
  static String get couldNotLaunchUrl => "couldNotLaunchUrl".tr();
  static String get genericErrorMessage => "genericErrorMessage".tr();

  // Backup Codes strings
  static String get twoFAEnabled => "twoFAEnabled".tr();
  static String get saveYourBackupCodes => "saveYourBackupCodes".tr();
  static String get backupCodesPdfTitle => "backupCodesPdfTitle".tr();
  static String get backupCodesPdfSubtitle => "backupCodesPdfSubtitle".tr();
  static String get backupCodesYourBackupCodes =>
      "backupCodesYourBackupCodes".tr();
  static String get backupCodesHowToUseTitle => "backupCodesHowToUseTitle".tr();
  static String get backupCodesDescription => "backupCodesDescription".tr();
  static String get eachCodeCanOnlyBeUsedOnce =>
      "eachCodeCanOnlyBeUsedOnce".tr();
  static String get theseCodesWontBeShownAgain =>
      "theseCodesWontBeShownAgain".tr();
  static String get keepThemAsSecureAsPassword =>
      "keepThemAsSecureAsPassword".tr();
  static String get copyAll => "copyAll".tr();
  static String get download => "download".tr();
  static String get howToUseBackupCodes => "howToUseBackupCodes".tr();
  static String get backupCodesStep1 => "backupCodesStep1".tr();
  static String get backupCodesStep2 => "backupCodesStep2".tr();
  static String get backupCodesStep3 => "backupCodesStep3".tr();
  static String get backupCodesConfirmation => "backupCodesConfirmation".tr();
  static String get continueToSettings => "continueToSettings".tr();
  static String get backupCodesCopied => "backupCodesCopied".tr();
  static String get backupCodesDownloaded => "backupCodesDownloaded".tr();

  // Notifications strings
  static String get notifications => "notifications".tr();
  static String get all => "all".tr();
  static String get security => "security".tr();
  static String get sensors => "sensors".tr();
  static String get system => "system".tr();
  static String get subscription => "subscription".tr();
  static String get systemNotification => "systemNotification".tr();
  static String get hoursAgo => "hoursAgo".tr();
  static String get hourAgo => "hourAgo".tr();
  static String get daysAgo => "daysAgo".tr();
  static String get dayAgo => "dayAgo".tr();
  static String get minutesAgo => "minutesAgo".tr();
  static String get minuteAgo => "minuteAgo".tr();
  static String get justNow => "justNow".tr();
  static String get noNotifications => "noNotifications".tr();

  // Alert & Severity strings
  static String get alertGas => "alertGas".tr();
  static String get alertTemperature => "alertTemperature".tr();
  static String get alertDoor => "alertDoor".tr();
  static String get alertFaceRecognition => "alertFaceRecognition".tr();
  static String get alertThreat => "alertThreat".tr();
  static String get alertMotion => "alertMotion".tr();
  static String get alertGeneral => "alertGeneral".tr();

  // Notification value strings
  static String get notificationLocked => "notificationLocked".tr();
  static String get notificationUnlocked => "notificationUnlocked".tr();
  static String get notificationFaceReal => "notificationFaceReal".tr();
  static String get notificationFaceUnknown => "notificationFaceUnknown".tr();
  static String get notificationFaceSpoof => "notificationFaceSpoof".tr();
  static String get notificationArmedMasked => "notificationArmedMasked".tr();
  static String get notificationArmed => "notificationArmed".tr();
  static String get notificationMasked => "notificationMasked".tr();
  static String get notificationMovementDetected =>
      "notificationMovementDetected".tr();
  static String get notificationFear => "notificationFear".tr();
  static String get notificationEmotionDisgust =>
      "notificationEmotionDisgust".tr();
  static String get notificationEmotionNeutral =>
      "notificationEmotionNeutral".tr();
  static String get notificationEmotionSad => "notificationEmotionSad".tr();
  static String get notificationEmotionHappy => "notificationEmotionHappy".tr();
  static String get notificationEmotionAngry => "notificationEmotionAngry".tr();
  static String get notificationEmotionSurprise =>
      "notificationEmotionSurprise".tr();
  static String get notificationEmergency => "notificationEmergency".tr();

  // Severity labels
  static String get severityCritical => "severityCritical".tr();
  static String get severityHigh => "severityHigh".tr();
  static String get severityMedium => "severityMedium".tr();
  static String get severityLow => "severityLow".tr();

  // Symbols
  static String get degreeSymbol => "degreeSymbol".tr();

  // Device Details strings
  static String get currentReading => "currentReading".tr();
  static String get temperatureReading => "temperatureReading".tr();
  static String get recentEvents => "recentEvents".tr();
  static String get deviceLocation => "deviceLocation".tr();
  static String get customizeDeviceLocationDescription =>
      "customizeDeviceLocationDescription".tr();
  static String get sensorStatusNormal => "sensorStatusNormal".tr();
  static String get sensorStatusWarning => "sensorStatusWarning".tr();
  static String get sensorStatusCritical => "sensorStatusCritical".tr();
  static String get update => "update".tr();
  static String get ppm => "ppm".tr();
  static String get celsiusDegree => "celsiusDegree".tr();
  static String get doorLock => "doorLock".tr();
  static String get locked => "locked".tr();
  static String get unlocked => "unlocked".tr();
  static String get unlockDoor => "unlockDoor".tr();
  static String get lockDoor => "lockDoor".tr();
  static String get errorSendingCommand => "errorSendingCommand".tr();
  static String get voiceDetection => "voiceDetection".tr();
  static String get listeningForWakeWord => "listeningForWakeWord".tr();
  static String get detectionActive => "detectionActive".tr();
  static String get wakeWordConfiguration => "wakeWordConfiguration".tr();
  static String get wakeWord => "wakeWord".tr();
  static String get emergency => "emergency".tr();
  static String get chooseEasyWakeWord => "chooseEasyWakeWord".tr();
  static String get testWakeWordDescription => "testWakeWordDescription".tr();
  static String get testWakeWord => "testWakeWord".tr();
  static String get detectionSensitivity => "detectionSensitivity".tr();
  static String get microphoneSensitivity => "microphoneSensitivity".tr();
  static String get lessSensitive => "lessSensitive".tr();
  static String get moreSensitive => "moreSensitive".tr();
  static String get sensitivityWarning => "sensitivityWarning".tr();
  static String get manualEmergencyAlert => "manualEmergencyAlert".tr();
  static String get sendEmergencyAlertDescription =>
      "sendEmergencyAlertDescription".tr();
  static String get sendEmergencyAlert => "sendEmergencyAlert".tr();
  static String get aiDetection => "aiDetection".tr();
  static String get faceAndThreatRecognition => "faceAndThreatRecognition".tr();
  static String get faceRecognition => "faceRecognition".tr();
  static String get weaponDetection => "weaponDetection".tr();
  static String get maskDetection => "maskDetection".tr();
  static String get active => "active".tr();
  static String get detectionSchedule => "detectionSchedule".tr();
  static String get setActiveHoursForAI => "setActiveHoursForAI".tr();
  static String get startTime => "startTime".tr();
  static String get endTime => "endTime".tr();
  static String get aiModulesAutoActivate => "aiModulesAutoActivate".tr();

  // Weather strings
  static String get weatherLoadingError => "weatherLoadingError".tr();
  static String get weatherLocationPermissionDenied =>
      "weatherLocationPermissionDenied".tr();
  static String get weatherLocationPermissionDeniedForever =>
      "weatherLocationPermissionDeniedForever".tr();
  static String get weatherServiceDisabled => "weatherServiceDisabled".tr();
  static String get weatherUnknownError => "weatherUnknownError".tr();
  static String get feelsLike => "feelsLike".tr();
  static String get humidity => "humidity".tr();
  static String get wind => "wind".tr();

  // Permission strings
  static String get permissionRequiredTitle => "permissionRequiredTitle".tr();
  static String get permissionRequiredMessage =>
      "permissionRequiredMessage".tr();
  static String get permissionDeniedTitle => "permissionDeniedTitle".tr();
  static String get permissionDeniedMessage => "permissionDeniedMessage".tr();
  static String get ok => "ok".tr();

  // DGP View strings
  static String get dgpPleaseSetBothStartAndEndTime =>
      "dgpPleaseSetBothStartAndEndTime".tr();
  static String get dgpInvalidTimeFormat => "dgpInvalidTimeFormat".tr();
  static String get dgpTimeScheduleSet => "dgpTimeScheduleSet".tr();
  static String get dgpSet => "dgpSet".tr();
  static String get dgpSelectHourTitle => "dgpSelectHourTitle".tr();
  static String get dgpSelectHourDescription => "dgpSelectHourDescription".tr();
  static String get dgpHourHintRange => "dgpHourHintRange".tr();
  static String get dgpHourHint => "dgpHourHint".tr();

  // Subscription strings
  static String get subscriptionPeriod => "subscriptionPeriod".tr();
  static String get cancelSubscriptionTitle => "cancelSubscriptionTitle".tr();
  static String get cancelSubscriptionSubtitle =>
      "cancelSubscriptionSubtitle".tr();
  static String get cancelSubscriptionConfirmMessage =>
      "cancelSubscriptionConfirmMessage".tr();
  static String get confirm => "confirm".tr();
  static String get subscriptionReadyTitle => "subscriptionReadyTitle".tr();
  static String get contactSupportSubscribeDescription =>
      "contactSupportSubscribeDescription".tr();
  static String get contactSupportToSubscribe =>
      "contactSupportToSubscribe".tr();
  static String get subscriptionExpiresToday => "subscriptionExpiresToday".tr();
  static String get daysRemaining => "daysRemaining".tr();
  static String get yearly => "yearly".tr();
  static String get year => "year".tr();
  static String get monthly => "monthly".tr();
  static String get month => "month".tr();

  // UI strings for subscription screens
  static String get subscriptionCurrentPlan => "subscriptionCurrentPlan".tr();
  static String get subscriptionUsageThisMonth =>
      "subscriptionUsageThisMonth".tr();
  static String get manageSubscription => "manageSubscription".tr();
  static String get subscriptionAvailablePlans =>
      "subscriptionAvailablePlans".tr();
  static String get billingHistory => "billingHistory".tr();
  static String get noBillingHistoryAvailable =>
      "noBillingHistoryAvailable".tr();
  static String get viewAll => "viewAll".tr();
  static String get subscriptionNextBillingDate =>
      "subscriptionNextBillingDate".tr();
  static String get activeDevices => "activeDevices".tr();
  static String get subscriptionNoBillingHistoryTitle =>
      "subscriptionNoBillingHistoryTitle".tr();
  static String get billingHistoryEmptyMessage =>
      "billingHistoryEmptyMessage".tr();
  static String get subscriptionMaxDevices => "subscriptionMaxDevices".tr();
  static String get subscriptionPaymentMethod =>
      "subscriptionPaymentMethod".tr();

  // FAQ strings
  static String get faqQuestionResetPassword => "faqQuestionResetPassword".tr();
  static String get faqAnswerResetPassword => "faqAnswerResetPassword".tr();
  static String get faqQuestionAddDevice => "faqQuestionAddDevice".tr();
  static String get faqAnswerAddDevice => "faqAnswerAddDevice".tr();
  static String get faqQuestionDataSecure => "faqQuestionDataSecure".tr();
  static String get faqAnswerDataSecure => "faqAnswerDataSecure".tr();
  static String get faqQuestionContactSupport =>
      "faqQuestionContactSupport".tr();
  static String get faqAnswerContactSupport => "faqAnswerContactSupport".tr();
  static String get faqQuestionCompatibleDevices =>
      "faqQuestionCompatibleDevices".tr();
  static String get faqAnswerCompatibleDevices =>
      "faqAnswerCompatibleDevices".tr();

  // Terms of Service strings
  static String get tosSection1Title => "tosSection1Title".tr();
  static String get tosSection1Content => "tosSection1Content".tr();
  static String get tosSection2Title => "tosSection2Title".tr();
  static String get tosSection2Content => "tosSection2Content".tr();
  static String get tosSection3Title => "tosSection3Title".tr();
  static String get tosSection3Content => "tosSection3Content".tr();
  static String get tosSection4Title => "tosSection4Title".tr();
  static String get tosSection4Content => "tosSection4Content".tr();
  static String get tosSection5Title => "tosSection5Title".tr();
  static String get tosSection5Content => "tosSection5Content".tr();

  // AI Support strings
  static String get aiAssistantTitle => "aiAssistantTitle".tr();
  static String get newBadgeLabel => "newBadgeLabel".tr();
  static String get aiAssistantDescription => "aiAssistantDescription".tr();
  static String get askAIAssistant => "askAIAssistant".tr();

  // Notification Detail strings
  static String get yesterday => "yesterday".tr();

  // Hub Navigation strings
  static String get navHome => "navHome".tr();
  static String get navProfile => "navProfile".tr();
  static String get navSubscription => "navSubscription".tr();

  // Subscription Plan strings
  static String get subscriptionPlanCurrent => "subscriptionPlanCurrent".tr();
  static String get subscriptionPlanSubscribe =>
      "subscriptionPlanSubscribe".tr();
  static String get subscriptionPlanYear => "subscriptionPlanYear".tr();
  static String get subscriptionPlanMonth => "subscriptionPlanMonth".tr();
  static String get subscriptionPlanUpToDevices =>
      "subscriptionPlanUpToDevices".tr();
  static String get noActiveSubscriptionTitle =>
      "noActiveSubscriptionTitle".tr();
  static String get noActiveSubscriptionDescription =>
      "noActiveSubscriptionDescription".tr();
  static String get choosePlanBelow => "choosePlanBelow".tr();

  // Notification Detail (Arabic) strings
  static String get notificationDetailValue => "notificationDetailValue".tr();
  static String get notificationDetailThreshold =>
      "notificationDetailThreshold".tr();
  static String get notificationDetailTime => "notificationDetailTime".tr();
  static String get notificationDetailClose => "notificationDetailClose".tr();
}
