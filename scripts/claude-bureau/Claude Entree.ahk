#Requires AutoHotkey v2.0
#SingleInstance Force

; Claude (app de bureau) : Entree = saut de ligne, Maj gauche+Entree = envoyer
; Actif uniquement quand la fenetre Claude est au premier plan.

#HotIf WinActive("ahk_exe claude.exe")

$Enter::Send "+{Enter}"          ; Entree -> nouvelle ligne
$NumpadEnter::Send "+{Enter}"    ; Entree du pave numerique -> nouvelle ligne
<+Enter::Send "{Enter}"          ; Maj gauche+Entree -> envoyer
<+NumpadEnter::Send "{Enter}"

#HotIf
