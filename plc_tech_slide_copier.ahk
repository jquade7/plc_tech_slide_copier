#SingleInstance Force

#HotIf WinActive("ahk_exe PLCTech.exe")
~LButton::
{
    MouseGetPos &MouseX, &MouseY
    ControlGetPos &ButtonX, &ButtonY, &ButtonW, &ButtonH, "ThunderRT6CommandButton9", "ahk_exe PLCTech.exe"

    ButtonX2 := ButtonX + ButtonW
    ButtonY2 := ButtonY + ButtonH

    if (MouseX >= ButtonX && MouseX <= ButtonX2
     && MouseY >= ButtonY && MouseY <= ButtonY2)
    {
        Sleep 1000
        CopyPLCText()
    }
}
return
#HotIf


CopyPLCText()
{
    MouseMove(500, 470)
    Sleep(10)
    
    ; Right-click and open Properties
    Click("Right")
    Sleep(10)
    Send("p")  ; Select "Properties"
    Sleep(100)
    ; Wait for Properties window
    if !WinWait("Properties",, 3) {
        MsgBox("Properties window did not open.")
        return
    }

    ; Move cursor to the specific position (e.g., 130, 277)
    MouseMove(130, 250)
    Sleep(10)
    Click("Left")
    Sleep(200)
    ; Select all text and copy
    Send("^a")  ; Ctrl+A (select all)
    Sleep(10)
    Send("^c")  ; Ctrl+C (copy)
    Sleep(500)
    ; Use clipboard content directly as the URL
    if (A_Clipboard != "") {
        Run(A_Clipboard)  ; Open in browser
    } else {
        MsgBox("Clipboard is empty. No URL found.")
    }

    ; Close Properties window
    WinClose("Properties")
    Sleep(600)

    ; Select all text and copy
    Send("^a")  ; Ctrl+A (select all)
    Sleep(10)
    Send("^c")  ; Ctrl+C (copy)
    Sleep(500)
    ; Wait for LibreOffice Writer window
    if !WinWait("LibreOffice Writer",, 3) {
        MsgBox("LibreOffice Writer window did not open.")
        return
    }
    Send("^w")

    ; Activate LibreOffice Writer window
    WinActivate("LibreOffice Writer")
    Sleep(300)
    Send("^v")  ; Ctrl+V (paste)
}
