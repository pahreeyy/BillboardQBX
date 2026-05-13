# 🏙️ Motion Line Media Billboard (v1.0.0)
**Dynamic 3D Web Billboard with Proximity Audio for FiveM**

> 🔒 **EXCLUSIVE SCRIPT:** This script is custom-built and exclusively designed for **Motion Line Media**. Unauthorized use, distribution, modification, or resale of this resource outside of the intended server is strictly prohibited.

An advanced Direct User Interface (DUI) system that projects the official **Motion Line Media** website directly onto an in-game 3D cinema screen prop. Features a highly optimized, real-time 3D proximity audio system for an immersive in-city media broadcasting experience without straining server resources.

---

## 🏆 Credits
- **Original Feature by:** Motion Line Media
- **Developed by:** [pahreeyy#2747](https://discord.com/users/583934747097563148)
- **Dependencies:** ox_lib (QBOX Standard)

---

## ✨ Features
- **🌐 Seamless DUI Projection:** Renders live web pages onto the `vw_prop_vw_cinema_tv_01` prop using native render targets for crisp, HD visuals.
- **🔊 Smart 3D Proximity Audio:** Calculates player distance locally to dynamically adjust the volume of embedded web media (like YouTube Live) in real-time via `SendDuiMessage`.
- **⚡ Extreme FPS Optimization:** Utilizes `ox_lib` points and `cache.ped` to spawn objects and DUIs *only* when players are nearby. Automatically destroys resources upon exit to prevent memory leaks and game crashes.
- **📡 Zero Network Overhead:** All distance calculations and browser communications happen 100% locally on the client's machine, causing zero traffic spikes to the FiveM server or the web host.
- **⚙️ Independent Radiuses:** Configure different distances for visual rendering (`radius`) and audio fading (`audioRadius`) to perfectly fit the city environment.

---

## ⚙️ Configuration
You can easily customize the billboard locations and behavior by editing `config.lua`:
- **Web URL:** Change `Config.BillboardURL` to point to your hosted website.
- **Locations & Placement:** Add as many billboards as you want by defining `coords` (X, Y, Z) and `rotation` (Pitch, Roll, Yaw).
- **Radiuses:** Adjust `radius` for when the TV screen physically appears, and `audioRadius` for when the sound starts fading in.

---

## 🛠 Installation
1. Download the `pahreeyy-billboard` folder.
2. Place it into your server's `resources` folder.
3. Ensure your file structure looks like this:
   ```text
   /pahreeyy-billboard
   ├── client.lua
   ├── config.lua
   └── fxmanifest.lua