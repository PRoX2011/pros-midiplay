; ==================================================================
; x16-PRos -- MIDIPLAY. Midi player.
;
; Made by Leo-ono and PRoX-dev
; ==================================================================
	cpu 8086
	bits 16

	org 8000h

start: ; entry point
	mov [filename_ptr], si

	mov ah, 0x01
	mov si, loading_msg
	int 0x21

	; load midi file
	mov ah, 0x02
    mov si, [filename_ptr]
    mov cx, music
    int 22h

	mov ah, 0x01
	mov si, playing_msg
	int 0x21

	mov ah, 0x03
	mov si, any_key_msg
	int 0x21

	; get correct ct_midi far pointer
	mov bx, ct_midi
	mov cl, 4
	shr bx, cl
	mov ax, cs
	add ax, bx
	mov [ctmidi_far_ptr + 2], ax

	; Get Environment Settings
	mov bx, 2
	mov dx, cs ; enviroment
	mov ax, blaster
	call far [ctmidi_far_ptr] 

	; Initialize Driver
	mov bx, 3
	call far [ctmidi_far_ptr] 

	; Prepare MIDI Start
	mov bx, 8
	mov dx, cs
	mov ax, music
	call far [ctmidi_far_ptr] 

	; Play MIDI Music
	mov bx, 9
	call far [ctmidi_far_ptr] 

	; wait for keypress
	mov ah, 0
	int 16h

	; Terminate Driver
	mov bx, 4
	call far [ctmidi_far_ptr] 

	; return to OS
	ret

ctmidi_far_ptr:
	dw 0
	dw 0

	times 256 - ($ - $$) db 0   ; org 8000h + 256

ct_midi:
	incbin "drivers/CTMIDI.DRV"

cfg_file_ptr dw cfg_filename
cfg_filename db "scr/MIDI.CFG", 0

last_time    dw 0	
music_length dw 0	
filename_ptr dw 0

loading_msg      db '  Loading MID file...', 10, 13, 0
playing_msg      db '  Playing MID file...', 10, 13, 0
any_key_msg      db 'Press any key to stop.', 10, 13, 0

blaster:
	db "A220 I7 D1 H5 T6"

music:
	times 32768 - ($ - $$) db 0
