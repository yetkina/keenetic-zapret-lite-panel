#!/bin/sh
# KZLP panel kullanici adi / parolasi belirle (router uzerinde, etkilesimli)
set -e
export PATH="/opt/sbin:/opt/bin:/opt/usr/sbin:/opt/usr/bin:/sbin:/bin:/usr/sbin:/usr/bin"

FILE="/opt/etc/kzlp/htdigest"
REALM="KZLP" # kzlp.conf icindeki realm ile ayni olmali

[ -t 0 ] || { echo "HATA: Etkilesimli terminal gerekli (ssh -t ...)"; exit 1; }
trap 'stty echo 2>/dev/null; echo' INT TERM

printf 'Kullanici adi [admin]: '
read -r user
[ -n "$user" ] || user="admin"
case "$user" in
  *[!A-Za-z0-9._-]*) echo "HATA: Kullanici adinda yalnizca harf, rakam, . _ - kullanin"; exit 1 ;;
esac

printf 'Parola (en az 10 karakter): '
read -r -s p1
echo
printf 'Parola (tekrar): '
read -r -s p2
echo

[ "$p1" = "$p2" ] || { echo "HATA: Parolalar eslesmiyor"; exit 1; }
[ "${#p1}" -ge 10 ] || { echo "HATA: Parola en az 10 karakter olmali"; exit 1; }

hash=$(printf '%s:%s:%s' "$user" "$REALM" "$p1" | md5sum | cut -d' ' -f1)
umask 077
mkdir -p "$(dirname "$FILE")"
printf '%s:%s:%s\n' "$user" "$REALM" "$hash" > "$FILE"
chmod 600 "$FILE"

echo "Tamam. '$user' kullanicisi kaydedildi (lighttpd yeniden baslatmaya gerek yok)."
