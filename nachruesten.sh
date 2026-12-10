#!/bin/bash
# Kids-OS: Update-Funktion auf einem schon installierten Kids-OS-PC einmalig nachrüsten.
# Aufruf (im Eltern-Desktop, Terminal):
#   wget -qO- https://raw.githubusercontent.com/Ladival/Kids-OS/main/nachruesten.sh | sudo bash
set -e
QUELLE="${KIDSOS_UPDATE_QUELLE:-https://raw.githubusercontent.com/Ladival/Kids-OS/main/update}"
[ "$(id -u)" = 0 ] || { echo "Bitte mit sudo starten."; exit 1; }
[ -d /usr/share/kinder-os ] || { echo "Das ist kein Kids-OS-PC."; exit 1; }
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
echo "mDMEaxq4JBYJKwYBBAHaRw8BAQdA/Z3mv2QiT4Xk9rlhbnccFCSvgaldNKtondE8JqJkfJC0D0tpZHMtT1MgVXBkYXRlc4iTBBMWCgA7FiEE99JdQ5A/amSM3Gi7XwZCmSI3PkIFAmsauCQCGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQXwZCmSI3PkKSvwEA6RHrHURz3IC7WfffCKPb7goCowNYxNtEE8srhQAhx6oA/RiQfiKNaOgsvFleECsKMQOto0vbsljlYX5UrabXM88F" | base64 -d > "$T/schluessel.gpg"
echo "Lade Update-Verzeichnis …"
wget -q -O "$T/manifest" "$QUELLE/manifest"; wget -q -O "$T/manifest.sig" "$QUELLE/manifest.sig"
gpgv --keyring "$T/schluessel.gpg" "$T/manifest.sig" "$T/manifest" 2>/dev/null || { echo "Unterschrift falsch – Abbruch."; exit 1; }
set -- $(awk '$1=="paket" && $2=="kern" {print $3, $4}' "$T/manifest")
wget -q -O "$T/kern.tar.gz" "$QUELLE/$2"
echo "$1  $T/kern.tar.gz" | sha256sum -c --quiet -
mkdir -p "$T/kern" && tar -xzf "$T/kern.tar.gz" -C "$T/kern"
install -m 755 "$T/kern/bin/kids-os-update" /usr/local/bin/kids-os-update
install -m 644 "$T/schluessel.gpg" /usr/share/kinder-os/kids-os-update.gpg
mkdir -p /etc/kinder-os /var/lib/kinder-os
echo "Installiere Kids-OS-Update (das dauert ein paar Minuten) …"
/usr/local/bin/kids-os-update installieren
echo
echo "Fertig! Ab jetzt kommen Updates über das Eltern-Menü („Kids-OS aktualisieren“)."
