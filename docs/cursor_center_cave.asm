; Gameplay cursor lock: warp the cursor to the centre of the game window's
; client area. Replaces SetCursorPos(width/2, height/2), which uses screen
; coordinates and is only the window centre in fullscreen.
; Called with no arguments; preserves everything but eax/ecx/edx.
bits 32
org 0x634180
    sub  esp, 16                    ; RECT (reused as POINT)
    push esp                        ; &rect
    push dword [0x848c14]           ; game hwnd
    call [0x67b24c]                 ; GetClientRect
    mov  eax, [esp+8]
    sar  eax, 1
    mov  ecx, [esp+12]
    sar  ecx, 1
    mov  [esp], eax                 ; POINT { right/2, bottom/2 }
    mov  [esp+4], ecx
    push esp                        ; &pt
    push dword [0x848c14]
    call [0x67b220]                 ; ClientToScreen
    push dword [esp+4]              ; y
    push dword [esp+4]              ; x
    call [0x67b254]                 ; SetCursorPos
    add  esp, 16
    ret
