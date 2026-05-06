#Requires AutoHotkey v2.0

A_HotkeyInterval := 0


; 当窗口名称包含此标题时激活按键映射
#HotIf WinActive("Notepad")


BindScanKey(src, dst) {
    sc_code := Format("SC{:03X}", GetKeySC(src))
    Hotkey sc_code,  (*) => SendInput("{" dst " down}")
    Hotkey sc_code " up",    (*) => SendInput("{" dst " up}")
}

w::Up
s::Down
a::Left
d::Right

BindScanKey("Numpad4", "z")
BindScanKey("Numpad5", "x")
BindScanKey("Numpad6", "c")
