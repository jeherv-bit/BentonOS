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
mov si, message_command_line
call print_string
mov di, input_buffer
jmp keyboard_input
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

keyboard_input:
	mov ah, 0x00
	int 0x16
	cmp al, 0x0D
	je new_line
	cmp di, input_buffer + 31
	jae keyboard_input

	mov [di], al
	inc di
	mov ah, 0x0E
	mov bx, 0x0007
	int 0x10
	jmp keyboard_input

new_line:
	mov byte [di], 0
	mov si, message_newline
	call print_string
	mov si, input_buffer
	call print_string
	mov si, message_newline
	call print_string
	mov si, message_command_line
	call print_string
	mov di, input_buffer
	jmp keyboard_input

message_newline:
	db 13,10,0

message_boot:
	db 'BentonOS v0.0.6', 13,10,0

message_senator: 
	db 'The Senator is online',13,10,0

message_albus:
	db 'Albus is online',13,10,0

message_frenchie:
	db 'Frenchie is online',13,10,0

message_command_line:
	db 'BentonOS>',0

input_buffer:
	times 32 db 0

times 510 - ($ - $$) db 0
dw 0xAA55
