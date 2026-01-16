# 📘 App Support Guide

## 🏠 Getting Started

### Q1: What does this app do?
AuraHome is a comprehensive smart home management application that serves as your centralized control hub for all connected devices and security systems.

**Main Features:**
*   **Real-Time Monitoring:** Track environmental conditions like weather, temperature, and gas levels
*   **Device Control:** Manage security devices including door locks, gate protection systems, and emergency triggers
*   **Instant Notifications:** Receive real-time alerts about safety events and device status changes
*   **Location Management:** Organize devices by room or area with custom location names
*   **Account Management:** View subscription details, manage 2FA, and configure account settings

**The Hub Dashboard:**
When you open the app, you'll land on the **Hub** page, which displays:
*   **Weather Widget** (top-left corner): Shows current temperature (°C), weather condition (sunny, cloudy, etc.), and location icon
*   **Security Status:** "All Secure" indicator showing how many devices are online
*   **Device List:** All your registered devices organized by type with color-coded icons
*   **Navigation Tabs:** Quick access to Notifications, Subscription, and Settings

### Q1a: How can I change the device layout on the Hub page?
You can switch between **List** and **Grid** views using the small toggle in the top-right of the **Devices** section on the Hub page. The app defaults to **List View**. Use **Grid View** for a compact tile layout that shows more devices at once, or **List View** to see larger cards with additional details. The selection takes effect immediately for your current session.

### Q1b: What can I do from the Profile page?
The **Profile** page shows your account information (name, username, email, phone, address, and account creation date) with a header that displays your avatar initial. Most fields are view-only—if you need to update personal details (phone, address, etc.), please contact your system administrator. The **Security** section shows your Two-Factor Authentication status and includes a link to manage 2FA settings.

### Q1c: How do I switch between Dark and Light themes?
Open the **Settings** tab from the Hub page and scroll to the **Appearance** section. Use the **Dark Mode** toggle to switch between **Light** and **Dark** themes; the change takes effect immediately and is saved for future sessions so your preference persists across app restarts. The setting is also labeled to help reduce eye strain when enabled.

### Q1d: Where can I find answers to common questions (FAQ)?
Open the **Settings** tab and tap **FAQ**. The FAQ page gathers frequently asked questions and concise answers (for example: password reset policy, how to add devices, data security, contacting support, and compatible devices). Each FAQ item expands to show more details and helpful links.

### Q1e: Where can I read the Terms of Service?
Open the **Settings** tab and choose **Terms of Service**. The Terms page presents the official service agreement split into clearly labeled sections (privacy, usage rules, liability, and notices) that you can expand to read in full. If you have questions about the terms, contact support for clarification.

### Q1f: How do I view and manage notifications?
Tap the **Notifications** bell from the Hub page to open the Notifications list. Use the filter chips at the top to switch between **All**, **Device**, or **System** notifications. Unread notifications show a small green dot; tapping a notification marks it as read and opens a detailed bottom sheet where you can read the full message. The detail sheet includes context-specific information: device alerts show measured value, threshold, and a severity badge; subscription alerts show plan and expiry details. Tap the **Close** button to dismiss the sheet.

You can also **swipe a notification to the left to delete it**. When swiping, a red background with a trash icon appears to indicate deletion; the notification will be removed immediately from the list. Use the filter chips to view remaining notifications. If you would like an undo option (snackbar) or a confirmation dialog added when deleting, let us know and we can implement that behavior.

---

## 📱 Device Management

### Q2: How do I add more devices/products to the app?
**Important:** Users cannot add devices manually through the app interface. All device provisioning is handled by the system administrator for security reasons.

**Steps to Add a New Device:**
1.  **Contact** your system administrator via email or support channel.
2.  **Request** the specific device type you need (DLP, DGP, TEP, or GTP).
3.  **Provide** any required information (such as installation location).
4.  **Wait** for the administrator to initialize the device with your account credentials.
5.  **Check** your app - the device will automatically appear in the **"Devices"** section on the Hub page once provisioned.

**Why This Process?**
This centralized approach ensures proper device configuration, security credentials, and network integration before devices appear in your app.

### Q3: What are the available device types?
AuraHome supports **four** specific device types, each designed for different smart home and security functions. Each device has a unique color-coded icon for easy identification.

**1. DLP (Door Lock Product)** 🔒
*   **Visual Identifier:** Lock icon
*   **Purpose:** Smart door lock with remote access control
*   **Key Features:**
    *   Remote lock/unlock capability
    *   Real-time lock status ("Locked" or "Unlocked") through notifications
    *   Cooldown timer (10 seconds) after unlocking to prevent accidental repeated commands
    *   Recent event history
*   **Where to Find:** Hub page → Devices section (lock icon)

**2. DGP (Door Guard Product)** 🛡️
*   **Visual Identifier:** Shield icon
*   **Purpose:** Intelligent security system with AI-powered threat detection
*   **Key Features:**
    *   Active detection modules: Weapon Detection, Mask Detection
    *   Automated protection schedule (set start/end times in 24-hour format)
    *   Real-time security alerts
    *   Recent event history
*   **Where to Find:** Hub page → Devices section (shield icon)

**3. TEP (Trigger Emergency Product)** 🚨
*   **Visual Identifier:** Siren icon
*   **Purpose:** Voice-activated emergency alert system
*   **Key Features:**
    *   Manual emergency alert button (red "Send Emergency Alert")
    *   Recent event history
*   **Where to Find:** Hub page → Devices section (siren icon)

**4. GTP (Gas & Temperature Product)** 🌡️
*   **Visual Identifier:** Thermometer icon
*   **Purpose:** Environmental safety monitoring
*   **Key Features:**
    *   Real-time gas level readings (ppm)
    *   Real-time temperature readings (°C)
    *   Color-coded safety badges ("Safe", "Warning", etc.)
    *   Automatic alerts when thresholds are exceeded
    *   MQTT-based live updates (no refresh needed)
*   **Where to Find:** Hub page → Devices section (thermometer icon)

### Q4: Can I change the location name of a device?
Yes, you can customize the location label for any device to help organize your smart home by room or area.

**Steps:**
1.  From the **Hub** page, tap on any device card in the **Devices** section.
2.  The device details page will open.
3.  Look at the **top App Bar** where the current location name is displayed (e.g., "Living Room", "Front Door").
4.  Tap the **Edit Icon** 🖊️ (pen tool) in the top-right corner of the App Bar.
5.  A dialog will appear with a text input field.
6.  Enter your new location name (e.g., "Master Bedroom", "Main Entrance").
7.  Tap **"Save"** to apply the change immediately.

The updated location name will now appear on both the device card and the device details page.

---

## 🌡️ GTP Device (Gas & Temperature Product)

### Q5: What is the GTP device?
**GTP** stands for **Gas & Temperature Product**. It is a sensor-focused environmental monitoring device designed to track air quality and thermal conditions in real-time.

**Technical Details:**
*   **Communication:** Connects via MQTT protocol for instant updates
*   **Live Data:** Readings update automatically without needing to refresh the screen
*   **Safety Monitoring:** Automatically triggers alerts when gas or temperature levels exceed safe thresholds

**Where to Find:** Hub page → Devices section → Look for the **thermometer icon** 🌡️

### Q6: What can I do with the GTP device in the app?
**Accessing the GTP Device:**
1.  Go to the **Hub** page (Home screen).
2.  In the **Devices** section, tap on any GTP device card (thermometer icon).

**Available Features:**

**1. Real-Time Monitoring:**
*   **Gas Levels:** Large display showing current gas concentration in **ppm** (parts per million)
*   **Temperature:** Large display showing current temperature in **°C** (Celsius)
*   **Auto-Updates:** Readings refresh automatically via MQTT - no manual refresh needed

**2. Safety Status Indicators:**
*   **Color-Coded Badges:** Visual indicators (green, yellow, red) show if readings are safe
*   **Status Labels:** Text displays like "Safe", "Warning", or "Danger" based on configured thresholds

**3. Recent Events History:**
*   **Event List:** View the latest notifications triggered by this device
*   **Examples:** "High Temp Alert", "Gas Level Warning"
*   **Location:** Scroll down to the **"Recent Events"** section on the device details page

---

## 🔒 DLP Device (Door Lock Product)

### Q7: What is the DLP device?
**DLP** stands for **Door Lock Product**. It is a smart access control device that enables remote locking and unlocking of doors through the AuraHome app.

**Key Benefits:**
*   Control your door locks from anywhere
*   Get notified about lock status in real-time
*   View access history and events
*   Built-in cooldown protection to prevent accidental commands

**Where to Find:** Hub page → Devices section → Look for the **lock icon** 🔒

### Q8: What can I do with the DLP device in the app?
**Accessing the DLP Device:**
1.  Go to the **Hub** page (Home screen).
2.  In the **Devices** section, tap on any DLP device card (lock icon).

**Available Features:**

**1. View Lock Status:**
*   **Visual Indicator:** Large lock icon shows current state
*   **Status Text:** Displays "Locked" or "Unlocked"
*   **Real-Time Updates:** Status updates through notifications automatically when the lock state changes

**2. Remote Unlock:**
1.  Tap the **"Unlock Door"** button on the device screen.
2.  The lock will unlock remotely via network command.
3.  The door will automatically get locked again within 10 seconds.

**3. Cooldown Protection:**
*   After unlocking, the **"Unlock Door"** button enters a **10-second cooldown** period
*   During cooldown, the button displays a countdown timer (e.g., "9s", "8s", "7s"...)
*   This prevents accidental repeated unlock commands
*   The door will lock automatically after the cooldown period

**4. Recent Events History:**
*   **Location:** Scroll down to the **"Recent Events"** section
*   **Information Shown:** Device-specific notifications such as:
    *   "Door unlocked remotely"
    *   "Door locked manually"
    *   "Lock status changed"

---

## 🛡️ DGP Device (Door Guard Product)

### Q9: What is the DGP device?
**DGP** stands for **Door Guard Product**. It is an intelligent security system equipped with AI-powered threat detection capabilities using computer vision technology.

**Core Technology:**
*   **Face & Threat Recognition:** AI-based visual analysis of door area
*   **Real-Time Detection:** Continuous monitoring when enabled
*   **Manual Scheduling:** Adjust active hours to suit your needs
*   **Multiple Detection Modules:** Weapon detection and mask detection

**Where to Find:** Hub page → Devices section → Look for the **shield icon** 🛡️

### Q10: What can I do with the DGP device in the app?
**Accessing the DGP Device:**
1.  Go to the **Hub** page (Home screen).
2.  In the **Devices** section, tap on any DGP device card (shield icon).

**Available Features:**

**2. Active Detection Modules:**
When AI Detection is enabled, you can see the active modules:
*   **Weapon Detection:** Identifies potential weapons (guns, rifles, etc.) in the monitored area
*   **Mask Detection:** Detects if individuals are wearing face masks

**3. Automated Protection Schedule:**
Set specific hours for automatic AI monitoring to save power and reduce false alerts:

1.  Scroll to the **"Schedule Settings"** section.
2.  **Start Time:**
    *   Tap the **"Start Time"** field.
    *   Enter the hour when protection should begin (24-hour format: 0-23).
    *   Example: Enter `18` for 6:00 PM.
3.  **End Time:**
    *   Tap the **"End Time"** field.
    *   Enter the hour when protection should end (24-hour format: 0-23).
    *   Example: Enter `6` for 6:00 AM.
4.  Tap the **"Set"** button to activate the schedule.
5.  The schedule is sent to the device via MQTT and takes effect immediately.

**Example Schedule:** Set Start Time to `22` and End Time to `7` to enable AI monitoring from 10:00 PM to 7:00 AM (overnight protection).

**4. Recent Events History:**
*   **Location:** Scroll down to the **"Recent Events"** section
*   **Information Shown:** Security-related notifications such as:
    *   "Weapon detected at front door"
    *   "Unrecognized face detected"
    *   "Masked individual detected"
    *   "AI Detection enabled/disabled"

---

## 🚨 TEP Device (Trigger Emergency Product)

### Q11: What is the TEP device?
**TEP** stands for **Trigger Emergency Product**. It is a voice-activated emergency alert system designed to provide quick access to help in critical situations.

**How It Works:**
*   Continuously listens for a wake word 
*   When the wake word is spoken, start recording audio to detect the emotional state (e.g., distress, fear, anger)
*   Triggers instant emergency notifications and informs the user about the emotion detected
*   Includes a manual emergency alert button for immediate activation

**Where to Find:** Hub page → Devices section → Look for the **siren icon** 🚨

### Q12: What can I do with the TEP device in the app?
**Accessing the TEP Device:**
1.  Go to the **Hub** page (Home screen).
2.  In the **Devices** section, tap on any TEP device card (siren icon).

**Available Features:**

**1. Voice Detection Status:**
*   **Active Listening Indicator:** When voice detection is ON, you'll see:
    *   A **green microphone icon** 🎤
    *   A **"Detection Active"** badge
*   **Inactive Status:** When OFF, indicators are gray/disabled

**2. Manual Emergency Alert:**
1.  Scroll to find the large red **"Send Emergency Alert"** button.
2.  Tap the button to **immediately** trigger an emergency notification.
3.  This works even when voice detection is disabled.
4.  Use this when you can't speak or need instant activation.

**Warning:** Only use this button during real emergencies. False alarms may trigger emergency response protocols.

**3. Recent Events History:**
*   **Location:** Scroll down to the **"Recent Events"** section
*   **Information Shown:** All alerts triggered by this device:
    *   "Emergency alert triggered by voice"
    *   "Manual emergency alert sent"
    *   "Wake word detected"
    *   "Voice detection enabled/disabled"

---

## 💳 Subscription & Billing

### Q13: What are the available subscription plans and pricing?
AuraHome offers flexible subscription plans to accommodate different smart home sizes, with both monthly and annual billing options.

**Accessing Subscription Information:**
1.  Go to the **Hub** page (Home screen).
2.  Tap the **"Subscription"** tab in the bottom navigation.
3.  View your current plan, device usage, limits, and billing history.

**Monthly Plans:**

| Plan | Price | Device Limit | Best For |
|------|-------|--------------|----------|
| **Basic** | $9.99/month | Up to 5 devices | Small apartments, getting started |
| **Standard** | $19.99/month | Up to 15 devices | Medium-sized homes, families |
| **Premium** | $39.99/month | Up to 50 devices | Large homes, advanced setups |

**Annual Plans** (Save 2 months - equivalent to 10 months):

| Plan | Price | Device Limit | Monthly Equivalent | Savings |
|------|-------|--------------|-------------------|---------|
| **Basic Annual** | $99.99/year | Up to 5 devices | $8.33/month | $19.89/year |
| **Standard Annual** | $199.99/year | Up to 15 devices | $16.67/month | $39.89/year |
| **Premium Annual** | $399.99/year | Up to 50 devices | $33.33/month | $79.89/year |

**What's Included in All Plans:**
*   Real-time device monitoring and control
*   Instant push notifications and alerts
*   MQTT-based live updates
*   Recent events history for all devices
*   Access to all device types (DLP, DGP, TEP, GTP)

**Choosing the Right Plan:**
*   **Count Your Devices:** Check how many smart devices you currently have or plan to add
*   **Consider Growth:** Choose a plan with headroom for future device additions
*   **Annual Savings:** If you're committed to AuraHome, annual plans offer significant savings (2 free months)

**Note:** Device limits are strictly enforced. If you reach your limit, you'll need to upgrade to add more devices.

---

## 🔐 Account Security

### New accounts and first-time login
Since user accounts are provisioned by the system administrator, the admin will send your initial account credentials (email and temporary password) to you directly. When you sign in for the first time, **if the administrator has enabled the "Require Password Change" flag**, the app will redirect you to a **Change Password** screen and require you to set a new password before you can access the app. If Two-Factor Authentication (2FA) is enabled for your account, you may be asked to complete OTP/email verification during this flow. If the admin has not set the flag, you will be able to sign in normally with the provided credentials until the administrator requests a change.

### Q14: How can I change my account password?
For enhanced security, **users cannot reset or change their password directly from the app settings**. Both password resets via the **"Forgot Password"** page and forced password changes after login require a system administrator to enable the appropriate flag on the user's account before they can proceed.

**Methods (admin-controlled)**

1. **Password reset via the "Forgot Password" page**

**When to Use:** You've forgotten your password and can't log in.

**Steps:**
1.  On the **Login** page, tap the **"Forgot Password?"** link below the login button.
2.  Enter your registered **email address** and tap **"Send Reset Link"**.
3.  If the administrator has **not** enabled the forgot-password toggle for your account, you will receive an error message: **"Users cannot reset their password directly from the app settings."**
4.  If the administrator **has** enabled the toggle, you will see: **"Verification code sent to your email. Valid for 10 minutes."**
5.  Check your email for the verification code or reset link (check spam/junk folder if not found).
6.  Follow the instructions in the email to set a new password.

2. **Forced change password after login (Require Password Change flag)**

**When to Use:** The administrator requires you to change your password (for example, after an admin-initiated security action or policy change).

**Steps:**
1.  **Contact** your system administrator via email or support channel to request the action (or they will contact you).
2.  The admin will enable the **"Require Password Change"** flag on your account.
3.  The next time you sign in with your current credentials, you'll be automatically redirected to a **"Change Password"** screen.
4.  Enter your new password (must meet security requirements), confirm it, and tap **"Change Password"** to complete the process.

**Password Security Requirements:**
*   Minimum 8 characters (recommended: 12+ characters)
*   Mix of uppercase and lowercase letters
*   At least one number
*   At least one special character
*   Should not match previously used passwords

**Important Notes:**
*   Your password is encrypted and stored securely
*   Choose a strong, unique password you haven't used elsewhere
*   Enable 2FA (see Q15-Q23) for maximum account protection
*   Never share your password with anyone, including support staff

### Q14a: What sign out options are available?
Open the **Settings** tab and tap **Sign Out**; the app will show a dialog with three sign-out options:

* **Sign out from this device** — ends your session only on the current device.
* **Sign out from other devices** — signs you out from all other devices except the one you're using now.
* **Sign out from all devices** — signs you out from every device, including the current one.

All sign-out options unsubscribe your device from notifications and clear local session data; when you choose to sign out from other devices or all devices, the server revokes the corresponding sessions so those devices will need to re-authenticate.

---

## 🔐 Two-Factor Authentication (2FA)

### Q15: What is Two-Factor Authentication and why should I use it?
Two-Factor Authentication (2FA) adds an extra layer of security to your account by requiring a second form of verification in addition to your password. This means that even if someone steals your password, they still cannot access your account without the second factor (a code sent to your email or generated by an authenticator app).

**We strongly recommend enabling 2FA** to protect your smart home devices and personal data from unauthorized access.

### Q16: What 2FA methods are available?
AuraHome offers **two** methods for two-factor authentication:

1.  **Email Verification** (Easiest)
    *   Verification codes are sent to your registered email address
    *   No additional setup required
    *   Each code expires after 10 minutes
    *   Best for users who want simple, quick setup

2.  **Authenticator App** (Most Secure)
    *   Uses apps like Google Authenticator, Authy, or Microsoft Authenticator
    *   Generates time-based codes (TOTP) that change every 30 seconds
    *   Works offline (no internet connection needed)
    *   More secure than email-based codes
    *   Recommended for maximum account protection

### Q17: How do I enable Email 2FA?
**Steps:**
1.  Open the **Settings** tab from the Hub page.
2.  Tap on **"Two-Factor Authentication"**.
3.  Select **"Email"** as your preferred method (marked with "Easiest" badge).
4.  Enter your **current password** to verify your identity.
5.  Tap **"Verify and Enable"**.
6.  Done! Email 2FA is now active on your account.

**How It Works After Enabling:**
*   Every time you log in, a 6-digit verification code will be sent to your email.
*   Enter this code in the app to complete your sign-in.
*   Codes expire after 10 minutes for security.
*   Make sure you have access to your email at all times, as you won't be able to sign in without it.

### Q18: How do I enable Authenticator App 2FA?
**Steps:**
1.  Open the **Settings** tab from the Hub page.
2.  Tap on **"Two-Factor Authentication"**.
3.  Select **"Authenticator"** as your preferred method (marked with "Most Secure" badge).
4.  Enter your **current password** to verify your identity.
5.  **Install an Authenticator App** (if you don't have one):
    *   Google Authenticator (iOS/Android)
    *   Microsoft Authenticator (iOS/Android)
    *   Authy (iOS/Android/Desktop)
6.  **Scan the QR Code** displayed on the screen using your authenticator app, OR
    *   Tap "Can't scan?" to view the **manual setup key** and enter it manually in your app.
7.  Tap **"I've Scanned the Code"** to proceed.
8.  Enter the **6-digit code** shown in your authenticator app to verify the setup.
9.  Tap **"Verify and Enable"**.
10. **IMPORTANT:** You will be shown **10 backup codes**. Save these immediately (see Q19 below).
11. Tap **"Done"** to complete setup.

**How It Works After Enabling:**
*   Every time you log in, open your authenticator app to view the current 6-digit code.
*   Enter this code in the app to complete your sign-in.
*   Codes change every 30 seconds.
*   The authenticator app works offline, so you can access codes even without internet.

**Important Notes:**
*   Make sure your device's time is set correctly. TOTP codes are time-based and require accurate system time.
*   If you can't see a code in your authenticator app, check your device's clock settings.

### Q19: What are backup codes and how should I handle them?
**Backup codes** are **emergency access codes** provided when you enable Authenticator App 2FA. They allow you to sign in to your account if you lose access to your authenticator device (e.g., lost phone, app uninstalled, device broken).

**Key Facts:**
*   You receive **10 backup codes** when enabling authenticator 2FA.
*   Each code is **8 characters** in the format `XXXX-XXXX`.
*   **Each code can only be used once.** Once used, it becomes invalid.
*   **These codes will NOT be shown again** after the initial setup screen.

**How to Save Them:**
1.  **Copy All Codes:** Tap the "Copy All" button to copy all codes to your clipboard, then paste them into a secure password manager or encrypted note.
2.  **Download PDF:** Tap the "Download" button to save the codes as a PDF file to your device. Store this file securely.
3.  **Write Them Down:** Print or write the codes on paper and store them in a safe, physical location (e.g., a locked drawer or safe).

**How to Use a Backup Code:**
1.  When logging in, if you cannot access your authenticator app, tap **"Use backup code instead"** on the verification screen.
2.  Enter one of your saved backup codes in the format `XXXX-XXXX`.
3.  Tap **"Verify & Continue"**.
4.  Once used, that specific code is permanently invalidated.

**Security Warning:**
*   Keep backup codes as secure as your password. Anyone with a backup code can access your account.
*   If you run out of backup codes or lose them, you will need to contact the system administrator to regain access.

### Q20: How do I use 2FA when logging in?
**Login Flow with 2FA Enabled:**

1.  **Enter Email and Password** on the login screen and tap "Sign In".
2.  **Verification Screen Appears:**
    *   **If Email 2FA is enabled:**
        *   Check your email inbox for a message from AuraHome.
        *   Find the 6-digit verification code.
        *   Enter the code in the app.
        *   Tap "Verify & Continue".
        *   If you didn't receive the code, tap "Resend" (available after a cooldown period).
    *   **If Authenticator App 2FA is enabled:**
        *   Open your authenticator app (e.g., Google Authenticator).
        *   Find the AuraHome entry and view the current 6-digit code.
        *   Enter the code in the app before it expires (codes change every 30 seconds).
        *   Tap "Verify & Continue".
        *   **Alternative:** If you lost access to your authenticator app, tap "Use backup code instead" and enter one of your saved backup codes.
3.  **Access Granted:** After successful verification, you will be signed in to your account.

**Troubleshooting:**
*   **Email Code Not Arriving?** Check your spam/junk folder, or tap "Resend" to request a new code.
*   **Authenticator Code Not Working?** Ensure your device's time is set to automatic. TOTP codes require accurate system time.
*   **Lost Authenticator Access?** Use a backup code. If you don't have backup codes, contact the system administrator.

### Q21: When is 2FA required?
2FA verification is required **every time you sign in** to the app with your email and password. This includes:
*   Signing in from a new device
*   Signing in after logging out
*   Signing in after your session expires

**Note:** Once signed in, you won't be asked for 2FA codes again until you log out or your session expires.

### Q22: How do I disable 2FA?
**Steps:**
1.  Open the **Settings** tab from the Hub page.
2.  Tap on **"Two-Factor Authentication"**.
3.  You will see a green status card indicating "Two-factor authentication is currently enabled" with your current method (Email or Authenticator App).
4.  Scroll down to the **"Disable 2FA"** section.
5.  Tap the **"Disable 2FA"** button.
6.  Enter your **current password** to confirm.
7.  Tap **"Disable"**.
8.  2FA is now disabled. You will see a confirmation message.

**Important Notes:**
*   Disabling 2FA makes your account **less secure**. We recommend keeping it enabled.
*   You can re-enable 2FA at any time by following the setup steps again (Q17 or Q18).
*   If you disable Authenticator App 2FA, your saved backup codes will no longer work. You will receive **new backup codes** if you re-enable authenticator 2FA in the future.

### Q23: Can I switch between Email and Authenticator 2FA methods?
Yes, you can change your 2FA method at any time.

**Process:**
1.  **Disable your current 2FA method** following the steps in Q22.
2.  **Enable the new method** following the setup steps in Q17 (for Email) or Q18 (for Authenticator App).

**Important:** If you switch from Authenticator App to Email, your old backup codes will no longer work. If you later switch back to Authenticator App, you will receive a **new set of backup codes**.
