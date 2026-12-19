#!/usr/bin/env bash

read -r b0 b1 b2 b3 < <(od -An -tu1 -j10 -N4 "sys/boot/i386/images/LOGO/OEMLOGO.BMP")
offset=$((b0 + (b1 << 8) + (b2 << 16) + (b3 << 24)))

dd if="sys/boot/i386/images/LOGO/OEMLOGO.BMP" of="sys/boot/i386/images/LOGO/OEMLOGO.RGB" bs=1 skip="$offset" status=none

echo Tamanho total de OEMLOGO:
stat -c '%s bytes' "sys/boot/i386/images/LOGO/OEMLOGO.RGB"
echo  
echo NOTA: A imagem esta configurada para o modo do VGA.