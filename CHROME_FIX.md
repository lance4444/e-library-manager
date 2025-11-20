# Fix Chrome Launch Issue

## The Problem
Flutter cannot launch Chrome automatically due to Windows permissions or Chrome being locked.

## ✅ SOLUTION: Use Web-Server Mode (Recommended)

This is the **BEST** solution and what professional developers use:

### Option 1: Use the batch file
```
Double-click: run.bat
```

### Option 2: Command line
```bash
flutter run -d web-server --web-port=8080
```

Then open **http://localhost:8080** in ANY browser (Chrome, Edge, Firefox, etc.)

---

## 🔧 If You MUST Fix Chrome Launch

Try these steps in order:

### Step 1: Run as Administrator
1. Right-click on PowerShell or CMD
2. Select "Run as Administrator"
3. Navigate to your project folder
4. Run: `flutter run -d chrome`

### Step 2: Disable Antivirus Temporarily
- Some antivirus software blocks Flutter from launching Chrome
- Temporarily disable it and try again

### Step 3: Add Flutter to Windows Defender Exclusions
1. Open Windows Security
2. Go to "Virus & threat protection"
3. Click "Manage settings"
4. Scroll to "Exclusions"
5. Add these folders:
   - `C:\Users\lance\AppData\Local\Temp\flutter_tools.*`
   - Your Flutter SDK folder
   - Your project folder

### Step 4: Close ALL Chrome Instances
```bash
taskkill /F /IM chrome.exe
```
Then try: `flutter run -d chrome`

### Step 5: Use Chrome Canary
Install Chrome Canary (development version) and run:
```bash
flutter run -d chrome
```

---

## 🎯 Why Web-Server Mode is Better

| Web-Server Mode | Chrome Mode |
|-----------------|-------------|
| ✅ Always works | ❌ Often fails |
| ✅ Any browser | ❌ Only Chrome |
| ✅ Faster | ❌ Slower |
| ✅ No permissions needed | ❌ Needs permissions |
| ✅ Professional | ❌ Development only |

---

## 💡 Recommendation

**Just use web-server mode!** It's what I use, and it's what most Flutter web developers use in production.

```bash
flutter run -d web-server --web-port=8080
```

Then open http://localhost:8080 in your browser.

**Hot reload still works** - just press `r` in the terminal!
