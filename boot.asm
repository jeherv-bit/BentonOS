bits 16
org 0x7C00

cli
xor ax, ax
mov ds, ax
mov ss, ax
mov sp, 0x7C00
sti

cld
mov si, message

print:
	lodsb
	test al,al
	jz done

	mov ah, 0x0E
	mov bx, 0x0007
	int 0x10
	jmp print

done:
	cli
hang:
	hlt
	jmp hang

message:
	db 'BentonOS v0.0.2', 13, 10 
	db 'The Senator is online',13,10,0

times 510 - ($ - $$) db 0
dw 0xAA55
