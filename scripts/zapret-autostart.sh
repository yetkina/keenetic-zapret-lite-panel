#!/bin/sh
# KZLP — /opt/etc/init.d/S90-zapret
# Paneldeki son secimi korur: panelden "Durdur" denildiyse acilista, firewall
# yenilemede ve dahili yeniden baslatmalarda zapret calistirilmaz.
FLAG="/opt/etc/kzlp/zapret.disabled"
REAL="/opt/zapret/init.d/sysv/zapret"

case "$1" in
  start|restart|start-fw|start_fw|restart-fw|restart_fw|start-daemons|start_daemons|restart-daemons|restart_daemons)
    if [ -f "$FLAG" ]; then
      echo "Zapret panelden kapatilmis; '$1' atlandi. Acmak icin panelden Baslat."
      exit 0
    fi
    ;;
esac

exec "$REAL" "$@"
