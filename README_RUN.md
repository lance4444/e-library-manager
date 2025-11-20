# How to Run E-Library Manager

## ✅ EASY METHOD (Recommended)

### Just double-click this file:
```
run.bat
```

That's it! The server will start automatically on port 8080.

Then open your browser and go to: **http://localhost:8080**

---

## 🔧 Manual Method (If you prefer)

Open PowerShell or Command Prompt in this folder and run:

```bash
flutter run -d web-server --web-port=8080
```

Then open: **http://localhost:8080**

---

## 🚫 Why Chrome Launch Fails

The error you're seeing happens because:
1. Chrome has permission issues with Flutter's temp folders
2. Chrome is already running with different settings
3. Windows security/antivirus blocking

**Solution:** Use web-server mode instead (which is what `run.bat` does)

---

## 🔄 Hot Reload

When the server is running, you can make changes to the code and:
- Press `r` in the terminal for hot reload
- Press `R` for hot restart
- Or just refresh your browser (F5)

---

## 🛑 Stop the Server

Press `Ctrl + C` in the terminal window

---

## 📝 Quick Commands

| Action | Command |
|--------|---------|
| Start server | Double-click `run.bat` |
| Open app | http://localhost:8080 |
| Hot reload | Press `r` in terminal |
| Hot restart | Press `R` in terminal |
| Stop server | Press `Ctrl + C` |

---

## ✨ No More Chrome Launch Errors!

Using web-server mode means:
- ✅ No Chrome launch issues
- ✅ Works with any browser
- ✅ Faster startup
- ✅ More reliable
- ✅ Easy to debug

Just run `run.bat` and open the URL in your favorite browser!
