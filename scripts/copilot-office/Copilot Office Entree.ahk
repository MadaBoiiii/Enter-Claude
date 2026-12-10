#Requires AutoHotkey v2.0
#SingleInstance Force

; Copilot dans Word / Excel / PowerPoint / Outlook :
; Entree = saut de ligne, Maj+Entree = envoyer (inversion simple).
; Actif SEULEMENT quand le curseur est dans le volet Copilot (fenetre "Chrome_..."),
; le document, les cellules Excel, etc. gardent la touche Entree normale.
; Diagnostic : Ctrl+Alt+F affiche la classe de la zone ou se trouve le curseur.

GroupAdd "Office", "ahk_exe WINWORD.EXE"
GroupAdd "Office", "ahk_exe EXCEL.EXE"
GroupAdd "Office", "ahk_exe POWERPNT.EXE"
GroupAdd "Office", "ahk_exe OUTLOOK.EXE"

; Classe de la fenetre qui a le focus clavier (meme si elle appartient a un autre processus, comme WebView2)
ClasseFocus() {
    cb := 24 + 6 * A_PtrSize                      ; taille de GUITHREADINFO
    info := Buffer(cb, 0)
    NumPut("UInt", cb, info, 0)
    if DllCall("GetGUIThreadInfo", "UInt", 0, "Ptr", info) {
        h := NumGet(info, 8 + A_PtrSize, "Ptr")   ; hwndFocus
        if h
            try return WinGetClass(h)
    }
    try return ControlGetClassNN(ControlGetFocus("A"))
    return ""
}

DansCopilot() {
    return WinActive("ahk_group Office") && InStr(ClasseFocus(), "Chrome_")
}

^!f::ToolTip("Classe : " ClasseFocus() "`nCopilot detecte : " (DansCopilot() ? "OUI" : "NON")), SetTimer(() => ToolTip(), -4000)

#HotIf DansCopilot()

$Enter::Send "+{Enter}"          ; Entree -> nouvelle ligne
$NumpadEnter::Send "+{Enter}"
+Enter::Send "{Enter}"           ; Maj+Entree -> envoyer
+NumpadEnter::Send "{Enter}"

#HotIf
