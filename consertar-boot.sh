#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Conserta o boot de um PC com Birfree a partir de um sistema live (Linux Lite,
# Zorin...). Não formata nada. Uso: sudo bash consertar-boot.sh
set -euo pipefail

M=/mnt/birfree
LOG=/tmp/consertar-boot.log
parar() { echo; echo "PAREI: $*"; echo "Mande uma foto desta tela ou o arquivo $LOG"; exit 1; }
limpar() {
    rm -f "$M/root/.conserto.sh" 2>/dev/null || true
    mountpoint -q "$M" && umount -R "$M" 2>/dev/null || true
}

[ "$(id -u)" = 0 ] || { echo "Rode com: sudo bash $0"; exit 1; }
exec > >(tee "$LOG") 2>&1
trap limpar EXIT
[ -d /sys/firmware/efi ] || parar "o pendrive iniciou em modo antigo (BIOS/CSM). Reinicie e escolha a entrada UEFI dele no menu de boot."

echo "== Discos"
lsblk -o NAME,SIZE,FSTYPE,LABEL
mkdir -p "$M"
ACHOU=()
while read -r part tipo; do
    case $tipo in
        btrfs) opcoes=("ro,subvol=@" "ro") ;;
        ext4|xfs) opcoes=("ro") ;;
        crypto_LUKS) echo "aviso: $part é criptografada, não vou abrir"; continue ;;
        *) continue ;;
    esac
    for o in "${opcoes[@]}"; do
        mount -o "$o" "$part" "$M" 2>/dev/null || continue
        if [ -e "$M/etc/arch-release" ] && compgen -G "$M/var/lib/pacman/local/birfree-[0-9]*" >/dev/null; then
            ACHOU+=("$part ${o#ro}")
            umount "$M"
            break
        fi
        umount "$M"
    done
done < <(lsblk -lnpo NAME,FSTYPE)

[ ${#ACHOU[@]} = 1 ] || parar "esperava achar 1 sistema com Birfree e achei ${#ACHOU[@]}."
read -r PART OPCAO <<<"${ACHOU[0]}"
OPCAO=${OPCAO#,}

echo
echo "Birfree encontrado em $PART."
echo "Vou atualizar o sistema, reinstalar o kernel e recriar o boot."
read -rp "Digite sim para continuar: " r </dev/tty
[ "$r" = sim ] || parar "cancelado."
ping -c1 -W5 archlinux.org >/dev/null 2>&1 || parar "sem internet."

mount ${OPCAO:+-o "$OPCAO"} "$PART" "$M"
for d in dev proc sys run; do
    mount --rbind "/$d" "$M/$d"
    mount --make-rslave "$M/$d"
done
# DNS: se o resolv.conf de lá é um arquivo, usa o daqui só durante o conserto
if [ ! -L "$M/etc/resolv.conf" ]; then
    mount --bind "$(readlink -f /etc/resolv.conf)" "$M/etc/resolv.conf"
fi

cat > "$M/root/.conserto.sh" <<'DENTRO'
set -euo pipefail
mount -a
for p in /boot /efi /boot/efi; do
    if findmnt --fstab "$p" >/dev/null 2>&1; then
        mountpoint -q "$p" || { echo "a partição $p não montou"; exit 1; }
    fi
done
kernels=()
for k in linux linux-lts linux-zen linux-hardened; do
    pacman -Qq "$k" >/dev/null 2>&1 && kernels+=("$k")
done
[ ${#kernels[@]} -gt 0 ] || kernels=(linux)
rm -f /var/lib/pacman/db.lck
echo "== Atualizando e reinstalando: ${kernels[*]}"
pacman -Syu "${kernels[@]}"
echo "== Recriando o initramfs"
mkinitcpio -P
echo "== Recriando a entrada de boot"
if bootctl is-installed >/dev/null 2>&1 || [ -d /boot/loader ] || [ -d /efi/loader ]; then
    bootctl install
elif [ -d /boot/grub ]; then
    esp=
    for p in /boot/efi /efi /boot; do
        if [ "$(findmnt -no FSTYPE "$p" 2>/dev/null)" = vfat ]; then esp=$p; break; fi
    done
    [ -n "$esp" ] || { echo "não achei a partição EFI"; exit 1; }
    grub-install --target=x86_64-efi --efi-directory="$esp" --bootloader-id=GRUB
    grub-mkconfig -o /boot/grub/grub.cfg
else
    echo "não reconheci o carregador de boot"; exit 1
fi
DENTRO

chroot "$M" /usr/bin/env PATH=/usr/bin /bin/bash /root/.conserto.sh </dev/tty || parar "um comando falhou (veja acima)."

echo
echo "Pronto. Reinicie (comando: reboot) e tire o pendrive."
