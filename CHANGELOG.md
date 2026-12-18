# Changelog

## 1.0.0 (first public release)

* Basic: aims like Advanced, with the height flipped (towards goal = low, back = high).
* Advanced: unchanged.
* Manual: Advanced side aim; height from our Manual profile (stick idle = high centre, deflection towards goal lowers the shot, sideways stays high).
* Manual height is always read directly from the left stick.
* In-game page in the Sider overlay: plain-English status per Shot Type (ON / OFF - original game) with F6 / F7 / F8, your current Shot Type (from your last shot, marked with >), clear NOT ACTIVE reason on errors; technical details only with "debug": true in profile.json.
* INSTALL.bat / UNINSTALL.bat: automatic install into the FL folder (sider.ini backup, line added once, LuaJIT extensions on).
* Version guard: runs only on SP Football Life 2027 v1.2 (27.1.2); refuses to start on other EXEs or when the code is already patched by another mod.
* Licence: MIT (file `LICENSE`).
