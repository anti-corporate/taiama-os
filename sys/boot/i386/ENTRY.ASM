; carregador pro sistema operativo.
;
; ele acha o carregador de sistemas
; e carrega-o.

org 0x7c5A
bits 16

; colocar um novo partition table ia confundir os tamanhos de valores.

_start: ; carregue no final dela.
	cli
	mov [Disco], dl ; ele contem o numero da partição.
	xor eax, eax
	mov ebx, eax
	mov es, ax
	mov ds, ax
	mov ss, ax
	mov sp, 0x7c00
	sti ; já arrumamos a memória.
	
	mov ax, 0x0003 ; iniciar vídeo pro carregador de sistemas.
	mov bx, 0x0000
	int 0x10
	
	mov si, DAP             ; aqui tem uma tal'de Disk Address Packet.
        mov dl, [Disco]
	mov ah, 0x42            ; ler em LBA ('tou com medo; o LBA quase nunca funcionou antes)
    	int 0x13
	jc @AhDrogaErro
	
	jmp 0x0000:0x8000
	
@AhDrogaErro: ; printa string em erro.
	mov si, MensagemErro
	call @PrintaString
	
	jmp $
@PrintaString:
	push si

	lodsb
	test al, al
	jz .ChegouEmNulo
	
	mov ah, 0x0E
	mov bh, 0x00
	 
	int 0x10

	pop si

	jmp @PrintaString
.ChegouEmNulo:
	pop si

	ret ; ir pra rotina inicial.

Disco db 0
MensagemErro db "O carregador de sistemas esta perdido!", 13, 10, 0

DAP: ; para carregar!
	db 0x10               
    db 0                   
    dw 127                    
    dw 0x8000             
    dw 0x0000             
    ;dq 537 ; onde o primeiro byte do carregador fica.     
    dq 2392 ; onde o primeiro byte do carregador fica.     

times 420-($-$$) db 0
dw 0AA55h
