bits 16
org 0x7c00

jmp start

msg: db "Hello, World!", 0x0a, 0x0d, 0x00

start:
	xor ax, ax

	mov ds, ax
	mov ss, ax
	mov es, ax
	
	lea si, [msg] 
	call puts
		
	jmp $		; Halt

puts:
	push si
	push bx
	push ax

.loop:
	lodsb		; Load n-th byte of the string	
	or al, al	; Check if is the null byte to stop the function
	jz .done

	mov ah, 0x0e
	mov bh, 0x00
	int 0x10
	jmp .loop

.done:
	pop ax
	pop bx
	pop si
	ret	


; Bootloader has 512 bytes and ends with a signature of 2 bytes (0xAA55)
times 510 - ($ - $$) db 0
dw 0xAA55
