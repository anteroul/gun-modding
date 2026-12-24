; Open any gamepad when the saved one isn't connected.
; The game only opens the pad whose instance GUID is stored under
; Controls\Gamepads in the registry, so another pad (or the same one behind
; Steam Input) is ignored. Wraps the pad scan 0x66f330 at 0x5f929b: if the
; scan for the saved GUID leaves slot 0 empty, scan again in the game's own
; "assign whatever is there" mode. The saved GUID isn't changed.
; thiscall(ecx = input manager, byte assign)
bits 32
org 0x6342a0
%define scan 0x66f330

    push esi
    mov  esi, ecx
    push dword [esp+8]
    call scan
    cmp  byte [esi+0x4ec], 0        ; slot 0 has a pad?
    jne  .done
    push 1
    mov  ecx, esi
    call scan
.done:
    pop  esi
    ret  4
