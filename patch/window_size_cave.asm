; Windowed-mode SetWindowPos replacement (stdcall, same 7 args as SetWindowPos).
; Treats cx/cy as the wanted *client* size, grows it by the window frame of
; GUN's windowed style, and resizes without moving.
bits 32
org 0x634100
    sub  esp, 16                    ; RECT r
    mov  dword [esp], 0             ; left
    mov  dword [esp+4], 0           ; top
    mov  eax, [esp+16+4+16]         ; cx
    mov  [esp+8], eax               ; right
    mov  eax, [esp+16+4+20]         ; cy
    mov  [esp+12], eax              ; bottom
    push 0                          ; dwExStyle
    push 0                          ; bMenu
    push 0x80c80000                 ; WS_POPUP|WS_CAPTION|WS_SYSMENU
    lea  eax, [esp+12]
    push eax                        ; &r
    call [0x67b22c]                 ; AdjustWindowRectEx
    mov  eax, [esp+8]
    sub  eax, [esp]                 ; width
    mov  ecx, [esp+12]
    sub  ecx, [esp+4]               ; height
    push 0x16                       ; SWP_NOMOVE|SWP_NOZORDER|SWP_NOACTIVATE
    push ecx
    push eax
    push 0
    push 0
    push 0                          ; hWndInsertAfter
    push dword [esp+24+16+4]        ; hWnd
    call [0x67b25c]                 ; SetWindowPos
    add  esp, 16
    ret  0x1c
