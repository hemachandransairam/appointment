# 📱 How to Run This App on Your Phone

## For Android Phone

### Step 1: Enable Developer Mode
1. Open **Settings** on your Android phone
2. Go to **About Phone**
3. Tap **Build Number** 7 times
4. You'll see "You are now a developer!"

### Step 2: Enable USB Debugging
1. Go to **Settings** → **Developer Options**
2. Turn on **USB Debugging**
3. Tap **OK** when prompted

### Step 3: Connect Phone to Computer
1. Connect your Android phone to computer with USB cable
2. On phone, tap **Allow USB Debugging** when prompted
3. Select **File Transfer** mode

### Step 4: Run the App
Open terminal and run:
```bash
# Check if phone is connected
flutter devices

# You should see your phone listed
# Then run:
flutter run
```

The app will install and open on your phone automatically!

---

## For iPhone (iOS)

### Requirements:
- Mac computer (required for iOS development)
- Apple Developer Account (free or paid)
- Xcode installed

### Steps:
1. Open project in Xcode
2. Connect iPhone with cable
3. Select your iPhone as target device
4. Click Run button
5. Trust developer certificate on iPhone

---

## 🚀 Build APK (Android Installation File)

To create an APK file you can share:

```bash
# Build APK
flutter build apk --release

# APK will be created at:
# build/app/outputs/flutter-apk/app-release.apk
```

Then:
1. Copy APK to your phone
2. Open APK file on phone
3. Tap "Install"
4. App is installed!

---

## 📦 Build App Bundle (For Google Play Store)

```bash
# Build for Play Store
flutter build appbundle --release

# File created at:
# build/app/outputs/bundle/release/app-release.aab
```

Upload this to Google Play Console to publish on Play Store!

---

## 🍎 Build for App Store (iOS)

```bash
# On Mac, run:
flutter build ios --release

# Then open in Xcode and upload to App Store Connect
```

---

## ⚡ Quick Test on Phone (Right Now!)

If you have Android phone connected:

```bash
flutter run -d <device-id>
```

The app will launch on your phone in ~2 minutes!
