///
/// Constant string variables that store the `string_key` for localization
///
class AppStrings {
  // Login strings
  static const loginSlogan = "Secure. Private. Local.";
  static const loginDisclaimer =
      "Admin-created accounts only. Contact your home administrator for access.";
  static const invalidLoginCredentials =
      "The username or password is incorrect.";
  static const email = "Email";
  static const phone = "Phone";
  static const address = "Address";
  static const accountCreated = "Account Created";
  static const invalidEmailError = "Email format is invalid";
  static const password = "Password";
  static const forgotPassword = "Forgot password?";
  static const login = "Login";
  static const dontHaveAccount = "Don't have an account?";
  static const contactAdministrator = "Contact Administrator.";
  static const errorPasswordLength = "Password must be at least 12 characters";
  static const errorPasswordMismatch = "Passwords do not match";
  static const continueText = "Continue";

  // Forgot Password strings
  static const forgotPasswordTitle = "Forgot Your Password?";
  static const forgotPasswordSubtitle =
      "No worries! Enter your email address and we'll send you instructions to reset your password.";
  static const forgotPasswordAlert =
      "Only accounts created by your home administrator can reset passwords. Contact your admin if you need assistance.";
  static const emailAddress = "Email Address";
  static const emailPlaceholder = "your.email@example.com";
  static const sendResetInstructions = "Send Reset Instructions";
  static const backToLogin = "Back to Login";
  static const needHelpContactAdmin =
      "Need help? Contact your home administrator";

  // Reset Password strings
  static const resetPasswordTitle = "Reset Password";
  static const resetPasswordSubtitle =
      "Create a new secure password for your AuraHome account.";
  static const newPassword = "New Password";
  static const confirmPassword = "Confirm Password";
  static const enterNewPassword = "Enter new password";
  static const reEnterNewPassword = "Re-enter new password";
  static const passwordMustContain = "Password must contain:";
  static const atLeast8Characters = "At least 8 characters";
  static const uppercaseAndLowercaseLetters = "Uppercase and lowercase letters";
  static const atLeastOneNumber = "At least one number";
  static const atLeastOneSpecialCharacter = "At least one special character";
  static const resetPasswordAlert =
      "Your password is encrypted and stored securely. AuraHome will never share your password.";
  static const resetPassword = "Reset Password";

  // Settings strings
  static const faq = "FAQ";
  static const frequentlyAskedQuestions = "Frequently Asked Questions";
  static const termsOfService = "Terms of Service";
  static const readOurTerms = "Read our terms and conditions";
  static const faqContent =
      "Here you can find answers to the most frequently asked questions about AuraHome.";
  static const tosContent =
      "By using AuraHome, you agree to our Terms of Service. Please read them carefully.";
  static const passwordResetSuccessMessage =
      "Password reset successfully. Please log in with your new password.";

  // Change Password strings
  static const changePasswordTitle = "Change Password";
  static const changePasswordSubtitle =
      "Your administrator requires you to change your password before continuing.";
  static const changePasswordAlert =
      "Your password is encrypted and stored securely. Choose a strong password that you haven't used before.";
  static const changePassword = "Change Password";
  static const passwordChangedSuccessMessage =
      "Password changed successfully. Welcome to AuraHome!";

  // OTP strings
  static const resend = "Resend";
  static const verifyYourEmail = "Verify Your Email";
  static const enterTheCodeSentToYourEmail =
      "Enter the code sent to your email";
  static const twoFactorAuth = "Two-Factor Authentication";
  static const choose2FAMethod = "Choose 2FA Method";
  static const select2FAMethodDescription =
      "Select how you'd like to receive your verification codes";
  static const emailMethod = "Email";
  static const emailMethodEasiestBadge = "Easiest";
  static const emailMethodDescription = "Receive verification codes at";
  static const noSetupRequired = "No setup required";
  static const authenticatorMethod = "Authenticator";
  static const authenticatorMethodMostSecureBadge = "Most Secure";
  static const authenticatorMethodDescription =
      "Use Google Authenticator, Authy, or similar apps";
  static const worksOffline = "Works offline";
  static const timeBasedCodesTotp = "Time-based codes (TOTP)";
  static const twoFactorInfoNote =
      "You can change your 2FA method anytime from Settings. We recommend using an authenticator app for the highest level of security.";
  static const twoFactorSecurityInfo =
      "Two-factor authentication adds an extra layer of security to your account by requiring a second form of verification.";
  static const verifyYourPassword = "Verify Your Password";
  static const verifyPasswordDescription =
      "For security, please confirm your password before enabling 2FA.";
  static const currentPassword = "Current Password";
  static const enterYourPassword = "Enter your password";
  static const emailVerification = "Email Verification";
  static const email2FAReady = "Email 2FA Ready";
  static const email2FAReadyDescription =
      "You're all set! No additional setup is required for email-based two-factor authentication.";
  static const emailAddressVerified = "Email Address Verified";
  static const howItWorks = "How It Works";
  static const howItWorksStep1 =
      "When you sign in, we'll send a verification code to your email";
  static const howItWorksStep2 =
      "Enter the code in the app to complete your login";
  static const howItWorksStep3 = "Codes expire after 10 minutes for security";
  static const important = "Important";
  static const email2FAImportantNote =
      "Make sure you have access to {email}. You won't be able to sign in without it.";
  static const enableEmail2FA = "Enable Email 2FA";
  static const authenticatorApp = "Authenticator App";
  static const scanQRCode = "Scan QR Code";
  static const scanQRCodeDescription =
      "Use your authenticator app to scan this code";
  static const cantScan = "Can't scan?";
  static const manualEntry = "Manual entry";
  static const manualEntryDescription =
      "Enter this setup key manually in your authenticator app:";
  static const setupInstructions = "Setup Instructions";
  static const authenticatorStep1 =
      "Install an authenticator app like Google Authenticator or Authy";
  static const authenticatorStep2 =
      "Scan the QR code above or enter the setup key manually";
  static const authenticatorStep3 =
      "Your app will display a 6-digit code that changes every 30 seconds";
  static const iveScannedTheCode = "I've Scanned the Code";
  static const verifySetup = "Verify Setup";
  static const enterThe6DigitCode =
      "Enter the 6-digit code from your authenticator app";
  static const verificationCode = "Verification Code";
  static const enterCodeFromGoogleAuthenticator =
      "Enter the 6-digit code from Google Authenticator";
  static const verifyAndEnable = "Verify and Enable";
  static const cantSeeACode =
      "Can't see a code? Make sure your device's time is set correctly. TOTP codes are time-based and require accurate system time.";
  static const authenticatorCode = "Authenticator Code";
  static const enterTheCodeFromYourAuthenticatorApp =
      "Enter the code from your authenticator app";
  static const didNotGetIt = "Didn't get it?";
  static const verifyAndContinue = "Verify & Continue";
  static const youMustEnter6Digits = "You must enter 6 digits";
  static const useBackupCodeInstead = "Use backup code instead";
  static const backupCode = "Backup Code";
  static const enterYourBackupCode = "Enter your backup code";
  static const useBackupCode = "Use Backup Code";
  static const enterOneOfYourBackupCodes =
      "Enter one of your backup codes to sign in. Each code can only be used once.";
  static const backupCodeFormat = "Format: XXXX-XXXX (8 characters)";
  static const backupCodePlaceholder = "XXXX-XXXX";
  static const oneTimeUse = "One-Time Use";
  static const onceUsedThisBackupCodeWillBeInvalidated =
      "Once used, this backup code will be invalidated. Make sure you have other backup codes or can access your authenticator app.";
  static const otpEmailSentSuccessfully = "OTP email sent successfully";
  static const resendAvailableIn = "Resend available in";
  static const emailVerifiedSuccessfullyPleaseLogin =
      "Email verified successfully. Please log in.";

  // 2FA Success strings
  static const twoFactorEnabled = "Two-Factor Authentication Enabled";
  static const email2FAEnabledDescription =
      "Your account is now protected with email verification. You'll receive a code at your email each time you sign in.";
  static const authenticator2FAEnabledDescription =
      "Your account is now protected with authenticator app verification. Use your authenticator app to generate codes when signing in.";
  static const saveYourRecoveryCodes = "Save Your Recovery Codes";
  static const recoveryCodesDescription =
      "Store these codes safely. You can use them to access your account if you lose your authenticator device.";
  static const copyAllCodes = "Copy All Codes";
  static const codesCopied = "Recovery codes copied to clipboard";
  static const done = "Done";

  // 2FA Disable strings
  static const twoFactorCurrentlyEnabled =
      "Two-factor authentication is currently enabled";
  static const currentMethod2FA = "Current method:";
  static const disable2FA = "Disable 2FA";
  static const disable2FADescription =
      "Disabling 2FA will make your account less secure. You can re-enable it at any time.";
  static const enterPasswordToDisable =
      "Enter your password to disable two-factor authentication";
  static const disabling2FA = "Disabling...";
  static const twoFactorDisabled = "Two-Factor Authentication Disabled";
  static const twoFactorDisabledDescription =
      "Your account is no longer protected with two-factor authentication. We recommend enabling it again for better security.";
  static const enableNow = "Enable Now";

  // Home strings
  static const goodEvening = "Good Evening";
  static const allSecure = "All Secure";
  static const devicesOnline = "devices online";
  static const devices = "Devices";
  static const noDevicesRegistered = "No Devices Registered";
  static const deviceTypeDLP = "Door Lock";
  static const deviceTypeDGP = "Door Guard";
  static const deviceTypeTEP = "Trigger Emergency";
  static const deviceTypeGTP = "Gas & Temperature";

  // Settings strings
  static const settings = "Settings";
  static const account = "Account";
  static const appearance = "Appearance";
  static const signOut = "Sign Out";
  static const firebaseTopics = "Firebase Topics";
  static const testFirebaseIntegration = "Test Firebase integration";
  static const topicName = "Topic Name";
  static const add = "Add";
  static const subscribedTopics = "Subscribed Topics";
  static const deleteAll = "Delete All";
  static const unsubscribeAllConfirmation =
      "Are you sure you want to unsubscribe from all topics?";
  static const subscribedAt = "Subscribed at:";
  static const unsubscribeConfirmation =
      "Are you sure you want to unsubscribe from \"{topic}\"?";
  static const delete = "Delete";
  static const enterTopicName = "Enter topic name";
  static const topicSubscribedSuccessfully = "Topic subscribed successfully";
  static const topicUnsubscribedSuccessfully =
      "Topic unsubscribed successfully";
  static const allTopicsDeleted = "All topics deleted";
  static const topicAlreadyExists = "Topic already exists";
  static const darkMode = "Dark Mode";
  static const reduceEyeStrain = "Reduce eye strain";
  static const language = "Language";
  static const user = "User";
  static const privacyAndSecurity = "Privacy & Security";
  static const enableForAddedSecurity = "Enable for added security";
  static const aiModelSensitivity = "AI Model Sensitivity";
  static const adjustDetectionThresholds = "Adjust detection thresholds";
  static const dataRetention = "Data Retention";
  static const manageLocalStorage = "Manage local storage";

  // Logout Dialog strings
  static const chooseHowYouWantToSignOut = "Choose how you want to sign out";
  static const signOutFromThisDevice = "Sign out from this device";
  static const youWillRemainSignedInOnOtherDevices =
      "You'll remain signed in on other devices";
  static const signOutFromOtherDevices = "Sign out from other devices";
  static const youWillRemainSignedInOnThisDevice =
      "You'll remain signed in on this device";
  static const signOutFromAllDevices = "Sign out from all devices";
  static const youWillBeSignedOutEverywhere = "You'll be signed out everywhere";
  static const cancel = "Cancel";

  // Error & Status strings
  static const success = "Success!";
  static const errorOccurred = "An error occurred!";
  static const note = "Note!";
  static const warning = "Warning!";
  static const tryAgain = "Try again";
  static const contactTechnicalSupport = "Please contact technical support";
  static const retry = "Retry";
  static const close = "Close";
  static const sessionExpired = "Session expired";
  static const youHaveToLoginAgain = "You need to log in again";
  static const serverConnectionError = "Unable to connect to the server";
  static const serverError = "Server error";
  static const networkError = "Network error";
  static const dataParsingError = "Data parsing error";
  static const unexpectedError = "An unexpected error occurred";
  static const unauthorizedError =
      "You do not have permission to perform this action";
  static const forbiddenError = "You are not allowed to perform this action";
  static const notFoundError = "The requested content was not found";
  static const locationServiceDisabled = "Location service is turned off";
  static const locationPermissionDenied = "Location permission is required";
  static const locationPermissionDeniedForever =
      "Location permission permanently denied";
  static const somethingWentWrong = "Something went wrong";
  static const nothingToShow = "Nothing to show";

  // Hub & Weather strings
  static const loadingWeather = "Loading weather";
  static const weatherRetry = "Retry";
  static const weatherError = "Unable to fetch weather";
  static const locationPermissionPermanentlyDenied =
      "Location permission permanently denied";
  static const enableLocationService = "Enable Location";
  static const openSettings = "Open Settings";
  static const grantPermission = "Grant Permission";
  static const profileTitle = "Profile";
  static const accountInfo = "Account Information";
  static const username = "Username";
  static const roles = "Roles";
  static const permissions = "Permissions";
  static const mqttCredentials = "MQTT Credentials";
  static const enabled = "Enabled";
  static const disabled = "Disabled";

  // General strings
  static const errorEmpty = "This field cannot be empty";
  static const tabAgainToQuit = "Tap again to quit";
  static const loading = "Loading...";
  static const couldNotLaunchUrl = "Could not launch URL";
  static const genericErrorMessage =
      "An error occurred, please try again later";

  // Backup Codes strings
  static const twoFAEnabled = "2FA Enabled";
  static const saveYourBackupCodes = "Save Your Backup Codes";
  static const backupCodesDescription =
      "Store these codes in a safe place. You can use them to access your account if you lose your authenticator device.";
  static const eachCodeCanOnlyBeUsedOnce = "• Each code can only be used once";
  static const theseCodesWontBeShownAgain =
      "• These codes won't be shown again";
  static const keepThemAsSecureAsPassword =
      "• Keep them as secure as your password";
  static const copyAll = "Copy All";
  static const download = "Download";
  static const howToUseBackupCodes = "How to Use Backup Codes";
  static const backupCodesStep1 =
      "When signing in, you'll be asked for your authenticator code";
  static const backupCodesStep2 =
      "If you can't access your authenticator, tap \"Use backup code\"";
  static const backupCodesStep3 =
      "Enter one of these codes to sign in (each code works once)";
  static const backupCodesConfirmation =
      "I have saved my backup codes in a secure location and understand they won't be shown again";
  static const continueToSettings = "Continue to Settings";
  static const backupCodesCopied = "Backup codes copied to clipboard";
  static const backupCodesDownloaded = "Backup codes PDF saved";

  // Notifications strings
  static const notifications = "Notifications";
  static const all = "All";
  static const security = "Security";
  static const sensors = "Sensors";
  static const system = "System";
  static const subscription = "Subscription";
  static const systemNotification = "System";
  static const hoursAgo = "hours ago";
  static const hourAgo = "hour ago";
  static const daysAgo = "days ago";
  static const dayAgo = "day ago";
  static const minutesAgo = "minutes ago";
  static const minuteAgo = "minute ago";
  static const justNow = "Just now";

  // Alert & Severity strings
  static const alertGas = "Gas Leak";
  static const alertTemperature = "Temperature";
  static const alertDoor = "Door";
  static const alertFaceRecognition = "Face Recognition";
  static const alertThreat = "Threat";
  static const alertMotion = "Motion";
  static const alertGeneral = "General";

  // Notification value strings
  static const notificationLocked = "Locked 🔒";
  static const notificationUnlocked = "Unlocked 🔓";
  static const notificationFaceReal = "Real face ✓";
  static const notificationFaceUnknown = "Unknown face ⚠️";
  static const notificationFaceSpoof = "Spoof face ✗";
  static const notificationArmedMasked = "Armed & masked 🔫😷";
  static const notificationArmed = "Armed 🔫";
  static const notificationMasked = "Masked 😷";
  static const notificationMovementDetected = "Movement detected 👁️";
  static const notificationFear = "Fear 😰";
  static const notificationEmergency = "Emergency 🚨";

  // Severity labels
  static const severityCritical = "Critical";
  static const severityHigh = "High";
  static const severityMedium = "Medium";
  static const severityLow = "Low";

  // Symbols
  static const degreeSymbol = "°";

  // Device Details strings
  static const currentReading = "Current Reading";
  static const temperatureReading = "Temperature Reading";
  static const recentEvents = "Recent Events";
  static const deviceLocation = "Device Location";
  static const customizeDeviceLocationDescription =
      "Customize the name and location of this device";
  static const sensorStatusNormal = "normal";
  static const sensorStatusWarning = "warning";
  static const sensorStatusCritical = "critical";
  static const update = "Update";
  static const ppm = "ppm";
  static const celsiusDegree = "°C";
  static const doorLock = "Door Lock";
  static const locked = "Locked";
  static const unlocked = "Unlocked";
  static const unlockDoor = "Unlock Door";
  static const lockDoor = "Lock Door";
  static const errorSendingCommand = "Error sending command";
  static const voiceDetection = "Voice Detection";
  static const listeningForWakeWord = "Listening for wake word";
  static const detectionActive = "Detection Active";
  static const wakeWordConfiguration = "Wake Word Configuration";
  static const wakeWord = "Wake Word";
  static const emergency = "Emergency";
  static const chooseEasyWakeWord =
      "Choose a word that's easy to say in an emergency";
  static const testWakeWordDescription =
      "Test your wake word by speaking clearly into your device";
  static const testWakeWord = "Test Wake Word";
  static const detectionSensitivity = "Detection Sensitivity";
  static const microphoneSensitivity = "Microphone Sensitivity";
  static const lessSensitive = "Less sensitive";
  static const moreSensitive = "More sensitive";
  static const sensitivityWarning =
      "Higher sensitivity may increase false positives. Test your settings regularly.";
  static const manualEmergencyAlert = "Manual Emergency Alert";
  static const sendEmergencyAlertDescription =
      "Send an immediate emergency notification to all administrators and emergency contacts";
  static const sendEmergencyAlert = "Send Emergency Alert";
  static const aiDetection = "AI Detection";
  static const faceAndThreatRecognition = "Face & threat recognition";
  static const faceRecognition = "Face Recognition";
  static const weaponDetection = "Weapon Detection";
  static const maskDetection = "Mask Detection";
  static const active = "Active";
  static const detectionSchedule = "Detection Schedule";
  static const setActiveHoursForAI = "Set active hours for AI modules";
  static const startTime = "Start Time";
  static const endTime = "End Time";
  static const aiModulesAutoActivate =
      "AI modules will automatically activate during scheduled hours. Processing happens locally on your Raspberry Pi 5.";

  // Weather strings
  static const weatherLoadingError = "Unable to load weather";
  static const weatherLocationPermissionDenied =
      "Location permission denied. Enable location access in settings to view local weather.";
  static const weatherLocationPermissionDeniedForever =
      "Location permission permanently denied. Go to app settings to enable location access.";
  static const weatherServiceDisabled =
      "Location services are disabled. Enable location services to view weather.";
  static const weatherUnknownError = "Failed to fetch weather data";
  static const feelsLike = "Feels like";
  static const humidity = "Humidity";
  static const wind = "Wind";

  // Permission strings
  static const permissionRequiredTitle = "Permission required";
  static const permissionRequiredMessage =
      "The app needs {permissionName} permission. Please enable it in Settings.";
  static const permissionDeniedTitle = "Permission denied";
  static const permissionDeniedMessage =
      "The app cannot continue without {permissionName} permission.";
  static const ok = "OK";

  // DGP View strings
  static const dgpPleaseSetBothStartAndEndTime =
      "Please set both start and end time";
  static const dgpInvalidTimeFormat = "Invalid time format";
  static const dgpTimeScheduleSet =
      "Time schedule set: Start {start}h, Duration {duration}h";
  static const dgpSet = "Set";
  static const dgpSelectHourTitle = "Select Hour";
  static const dgpSelectHourDescription = "Enter hour in 24-hour format (0-23)";
  static const dgpHourHintRange = "0-23";
  static const dgpHourHint = "HH";

  // Subscription strings
  static const subscriptionPeriod = "Subscription Period";
  static const cancelSubscriptionTitle = "Cancel Subscription";
  static const cancelSubscriptionSubtitle = "End your subscription";
  static const cancelSubscriptionConfirmMessage =
      "Please enter your password to confirm cancellation.";
  static const confirm = "Confirm";
  static const subscriptionReadyTitle = "Ready to subscribe?";
  static const contactSupportSubscribeDescription =
      "Contact our support team to purchase a subscription plan or get assistance with billing questions.";
  static const contactSupportToSubscribe = "Contact Support to Subscribe";
  static const subscriptionExpiresToday = "Expires today";
  static const daysRemaining = "days remaining";
  static const yearly = "Yearly";
  static const year = "year";
  static const monthly = "Monthly";
  static const month = "month";

  // FAQ strings
  static const faqQuestionResetPassword = "How do I reset my password?";
  static const faqAnswerResetPassword =
      "You can reset your password by going to the login screen and clicking on 'Forgot Password'.";
  static const faqQuestionAddDevice = "How do I add a new device?";
  static const faqAnswerAddDevice =
      "Contact your administrator to add new devices to your AuraHome network.";
  static const faqQuestionDataSecure = "Is my data secure?";
  static const faqAnswerDataSecure =
      "Yes, AuraHome uses end-to-end encryption to ensure your data is safe and private.";
  static const faqQuestionContactSupport = "How do I contact support?";
  static const faqAnswerContactSupport =
      "You can contact support through the settings menu or email us at support@aurahome.com.";
  static const faqQuestionCompatibleDevices = "What devices are compatible?";
  static const faqAnswerCompatibleDevices =
      "AuraHome is compatible with most IoT devices including smart lights, thermostats, and security cameras.";

  // Terms of Service strings
  static const tosSection1Title = "1. Acceptance of Terms";
  static const tosSection1Content =
      "By accessing and using AuraHome, you accept and agree to be bound by the terms and provision of this agreement.";
  static const tosSection2Title = "2. Privacy Policy";
  static const tosSection2Content =
      "We respect your privacy and are committed to protecting it. Our Privacy Policy governs the processing of all personal data collected from you in connection with your use of the app.";
  static const tosSection3Title = "3. User Conduct";
  static const tosSection3Content =
      "You agree to use the app only for lawful purposes. You are prohibited from posting on or transmitting through the app any material that is unlawful, harmful, threatening, abusive, harassing, defamatory, vulgar, obscene, sexually explicit, profane, hateful, racially, ethnically, or otherwise objectionable.";
  static const tosSection4Title = "4. Disclaimer of Warranties";
  static const tosSection4Content =
      "The app is provided on an 'as is' and 'as available' basis. We make no representations or warranties of any kind, express or implied, as to the operation of the app or the information, content, materials, or products included on the app.";
  static const tosSection5Title = "5. Limitation of Liability";
  static const tosSection5Content =
      "In no event shall AuraHome or its suppliers be liable for any damages arising out of the use or inability to use the app.";

  // AI Support strings
  static const aiAssistantTitle = "AI Assistant";
  static const newBadgeLabel = "NEW";
  static const aiAssistantDescription =
      "Need help? Chat with our AI agent for instant answers about app features, troubleshooting, and user guides.";
  static const askAIAssistant = "Ask AI Assistant";

  // Notification Detail strings
  static const yesterday = "Yesterday";

  // Hub Navigation strings
  static const navHome = "Home";
  static const navProfile = "Profile";
  static const navSubscription = "Subscription";

  // Subscription Plan strings
  static const subscriptionPlanCurrent = "Current";
  static const subscriptionPlanSubscribe = "Subscribe";
  static const subscriptionPlanYear = "year";
  static const subscriptionPlanMonth = "month";
  static const subscriptionPlanUpToDevices = "Up to {count} devices";
  static const noActiveSubscriptionTitle = "No Active Subscription";
  static const noActiveSubscriptionDescription =
      "You don't have an active subscription yet. Choose a plan below to unlock the full app experience and enjoy all premium features.";
  static const choosePlanBelow = "Choose a plan below";

  // Notification Detail (Arabic) strings
  static const notificationDetailValue = "Value";
  static const notificationDetailThreshold = "Maximum";
  static const notificationDetailTime = "Time";
  static const notificationDetailClose = "Close";
}
