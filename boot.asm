bits 16
org 0x7C00

cli
xor ax, ax
mov ds, ax
mov ss, ax
mov sp, 0x7C00
sti

cld
mov si, message_boot
call print_string
mov si, message_senator
call print_string
mov si, message_albus
call print_string
mov si, message_frenchie
call print_string
mov si, message_senator
call print_string
cli

hang:
	hlt
	jmp hang

print_string:
	lodsb
	test al,al
	jz print_done

	mov ah, 0x0E
	mov bx, 0x0007
	int 0x10
	jmp print_string

print_done:
	ret


message_boot:
	db 'BentonOS v0.0.3', 13,10,0

message_senator: 
	db 'The Senator is online',13,10,0

message_albus:
	db 'Albus is online',13,10,0

message_frenchie:
	db 'Frenchie is online',13,10,0


times 510 - ($ - $$) db 0
dw 0xAA55
