#!/var/jb/bin/sh
# Script de inicializacao do ambiente rootless apos montagem

export PATH="/var/jb/usr/bin:/var/jb/usr/sbin:/var/jb/bin:/var/jb/sbin:$PATH"

echo "[jbinit] Iniciando servicos do BaseBin..."

# Exemplo: Carregar daemons instalados em /var/jb/Library/LaunchDaemons
if [ -d "/var/jb/Library/LaunchDaemons" ]; then
    for plist in /var/jb/Library/LaunchDaemons/*.plist; do
        [ -e "$plist" ] || continue
        launchctl load "$plist"
    done
fi

# Exemplo: Iniciar injetor de tweaks (ElleKit)
if [ -x "/var/jb/basebin/ellekit/loader" ]; then
    /var/jb/basebin/ellekit/loader
fi

echo "[jbinit] Ambiente pronto. Reiniciando SpringBoard (userspace reboot)..."
# launchctl reboot userspace
