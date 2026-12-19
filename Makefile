# Este é um arquivo que compila todo
# o sistema, ele faz isto arquivo por
# arquivo, até chegar no final.
#
# Mas isto usa a shell Bash, e por favor,
# evite usar "rm -rf /"!
#
# Se tu não queres que todos os teus arquivos
# forem apagados junto com o teu computador
# virando inoperativo.
#
# Copyright (C) 2026-2027
# Miguel Roberto Arruda de Azevedo.

ASSEMBLER = nasm
ASSEMBLE = -f bin
LINKER = ld
COMBINE = cat
CLEAR = rm -f
COPY = cp
# não cabes na partição d'o código fonte que estou usando; podes alterar.
OUTPUT = /mnt/f/TAIAMA-X86-64-DEFAULT.ISO
WINOUTPUT = F:/TAIAMA-X86-64-DEFAULT.ISO
# Versão que usa caminho tipo NTFS.
BFORMAT = .SYS
KFORMAT = .KO
UFORMAT = .EXE
BOOT = qemu-system-x86_64 -m 1G -drive file="$(WINOUTPUT)",format=raw,index=0,media=disk -vga std -display gtk
BOOTLOADER = btsct
COMPILER = gcc
COMPILERC = g++
RESOURCER = windres

init_mbr:
	$(CLEAR) "mnt/0/*"
	$(ASSEMBLER) $(ASSEMBLE) "sys/boot/i386/ENTRY.ASM" -o "mbr/ENTRY.MBR"
	$(ASSEMBLER) $(ASSEMBLE) "sys/boot/i386/bootldr/START.ASM" -o "mnt/0/$(BOOTLOADER)"
	$(COPY) "sys/boot/i386/config/btcfg.ini" "mnt/0/btcfg.ini"

init_disk:
	#rm -f "mnt/0/install/Sistema/Fonte/mnt/*.*"
	#rm -f "mnt/0/install/Sistema/Fonte/raw/*.*"
	# o src dá erro de primeira.
	$(CLEAR) "$(OUTPUT)"
	sudo mkfs.fat -C -F 32 "$(OUTPUT)" 555862
	mkdir -p /tmp/disk1
	sudo mount -o loop "$(OUTPUT)" /tmp/disk1
	sudo cp -r "mnt/0/." /tmp/disk1/
	sync
	sudo umount /tmp/disk1

	printf 'TAIAMA  ' | dd of=$(OUTPUT) bs=1 seek=3 conv=notrunc
	# assinatura para não destruir a tabela.

	sudo fatlabel $(OUTPUT) 'TAIAMA     '

	dd if=mbr/ENTRY.MBR of=$(OUTPUT) bs=1 seek=90 count=420 conv=notrunc
	# anexar codigo que criei.
	$(CLEAR) "tmp/*"

init_boot:
	$(BOOT)

image_make:
	sed -i 's/\r$$//' "sys/boot/i386/images/CONVERT.SH"
	bash "sys/boot/i386/images/CONVERT.SH"
	# converte logo bitmap para imagem pura.
