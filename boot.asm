bits 16
org 0x7C00

cli
xor ax, ax
mov ds, ax
mov es, ax
mov ss, ax
mov sp, 0x7C00
mov [boot_drive], DL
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
call read_sector
mov si, 0x8000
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

compare_strings:
	lodsb
	cmp al, [di]
	jne compare_done
	test al,al
	jz compare_done
	inc di
	jmp compare_strings

compare_done:
	ret

keyboard_input:
	mov ah, 0x00
	int 0x16

	cmp al, 0x0D
	je new_line

	cmp al, 0x08
	je handle_backspace

	cmp di, input_buffer + 31
	jae keyboard_input

	mov [di], al
	inc di
	mov ah, 0x0E
	mov bx, 0x0007
	int 0x10
	jmp keyboard_input

handle_backspace:
    cmp di, input_buffer
    je keyboard_input

    dec di
    mov byte [di], 0

    mov ah, 0x0E
    mov al, 0x08
    mov bx, 0x0007
    int 0x10

    mov al, 0x20
    int 0x10

    mov al, 0x08
    int 0x10

    jmp keyboard_input

new_line:
	mov byte [di], 0
	mov si, message_newline
	call print_string
	call execute_command
	mov si, message_newline
	call print_string
	mov si, message_command_line
	call print_string
	mov di, input_buffer
	jmp keyboard_input

execute_command:
	mov si, input_buffer
	mov di, command_help
	call compare_strings
	je execute_help

	mov si, input_buffer
	mov di, command_version
	call compare_strings
	je execute_version

	mov si, message_unknown
	call print_string
	ret

execute_help:
	mov si, message_help
	call print_string
	ret

execute_version:
	mov si, message_version
	call print_string
	ret

read_sector:
	mov AH, 0x02
	mov AL, 1
	mov DH, 0
	mov CH, 0
	mov CL, 2
	mov DL, [boot_drive]
	mov BX, 0x8000
	int 0x13
	jc disk_error
	ret

disk_error:
	mov si, message_diskerror
	call print_string
	jmp hang


message_newline:
	db 13,10,0

message_boot:
	db 'BentonOS v0.0.10', 13,10,0

message_senator: 
	db 'The Senator is online',13,10,0

message_albus:
	db 'Albus is online',13,10,0

message_frenchie:
	db 'Frenchie is online',13,10,0

message_command_line:
	db 'BentonOS>',0

command_help:
	db 'help', 0

command_version:
	db 'version', 0

message_help:
	db 'Available commands: help, version', 0

message_version:
	db 'v0.0.10', 0

message_unknown:
	db 'Unknown command', 0

message_diskerror:
	db "Disk read failed", 0

input_buffer:
	times 32 db 0

boot_drive:
	db 0

times 510 - ($ - $$) db 0
dw 0xAA55
