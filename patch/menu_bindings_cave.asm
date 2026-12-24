; Extra menu bindings. Runs once the game has filled its menu action set
; (menu only: gameplay, text entry and the controls screen use other sets) and
; adds what a gamepad sends:
;  - the keys Steam Input's keyboard layouts put on the pad, which are the
;    game's default gameplay keys: A=Space, B=Left Alt, left stick=WASD,
;    D-pad=G/T/Q/E
;  - the left stick of a pad the game reads itself
; A, B and the D-pad of such a pad are bound by the game already.
; Replaces `mov ecx,[0x845f18]` at 0x5f94d5; clobbers eax/edx like the
; bind calls around it.
bits 32
org 0x634200
%define MENU_SET 0x845538
%define bind     0x66fd70           ; thiscall(action, slot, device, code)

    push esi
    mov  esi, table
.next:
    movzx eax, byte [esi+3]         ; code
    push eax
    movzx eax, byte [esi+2]         ; device: 1 = keyboard, 3 = gamepad
    push eax
    movzx eax, byte [esi+1]         ; slot (0-5; the game uses 0 and 1)
    push eax
    movzx eax, byte [esi]           ; action
    push eax
    mov  ecx, [MENU_SET]
    add  ecx, 0x18
    call bind
    add  esi, 4
    cmp  esi, table.end
    jb   .next
    pop  esi
    mov  ecx, [0x845f18]            ; the replaced instruction
    ret

; actions: 5 = B/back, 18-1b = up/down/left/right (hex)
; (A=Space is patched in place, over the game's own Space=Start)
table:
    db 0x05, 2, 1, 0x38             ; Left Alt
    db 0x18, 2, 1, 0x11             ; W
    db 0x19, 2, 1, 0x1f             ; S
    db 0x1a, 2, 1, 0x1e             ; A
    db 0x1b, 2, 1, 0x20             ; D
    db 0x18, 3, 1, 0x22             ; G
    db 0x19, 3, 1, 0x14             ; T
    db 0x1a, 3, 1, 0x10             ; Q
    db 0x1b, 3, 1, 0x12             ; E
    db 0x18, 4, 3, 0x04             ; left stick up
    db 0x19, 4, 3, 0x03             ; left stick down
    db 0x1a, 4, 3, 0x02             ; left stick left
    db 0x1b, 4, 3, 0x01             ; left stick right
.end:
