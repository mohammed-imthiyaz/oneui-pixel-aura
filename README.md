# One UI Pixel Aura

A clean, minimalist Pixel lockscreen aesthetic for Galaxy Watch & Wear OS.

<img width="1000" height="520" alt="image" src="https://github.com/user-attachments/assets/1d5cbe65-8cec-49ed-b5b5-923c9a7e468f" />

*(looks muted here, but looks crazy good in OLED on wrist)*

The aura glides with your wrist tilt via **gyroscope** (since you can't see motion in a static picture 🙃).

---

### 🚀 1-Click Install

1. Turn on **Wireless Debugging** on your watch (*Settings > Developer options*).
2. Note your **IP address & Port**:

<p align="center">
  <img width="260" alt="Watch Wireless Debugging" src="https://github.com/user-attachments/assets/f288a79e-0898-4228-a54d-65a1a19927c0" />
</p>

3. Run the command for your OS:

#### 🍏 Mac / Linux
```bash
curl -sSL https://raw.githubusercontent.com/mohammed-imthiyaz/oneui-pixel-aura/main/install.sh | bash
```
*(Need ADB on Mac? Run `brew install android-platform-tools`)*

#### 🪟 Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/mohammed-imthiyaz/oneui-pixel-aura/main/install.ps1 | iex
```
*(Need ADB on Windows? Run `winget install Google.PlatformTools`)*

---

### 📦 Manual Sideload
If you prefer doing it manually:
1. Grab the APK from **[Releases](https://github.com/mohammed-imthiyaz/oneui-pixel-aura/releases)**.
2. Run `adb connect <WATCH_IP>:<PORT>`
3. Run `adb install -r com.watchfacestudio.oneuipixelaura.apk`
