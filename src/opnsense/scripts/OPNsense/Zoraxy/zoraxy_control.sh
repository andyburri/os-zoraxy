#!/bin/sh

# Configd action handler for Zoraxy service management.
# Called by OPNsense configd via actions_zoraxy.conf.

PROGRAM_NAME="zoraxy"
PROGRAM_CMD="/usr/local/sbin/zoraxy"
WORK_DIR="/var/db/zoraxy"

start() {
    /usr/sbin/service opnsense-zoraxy start
    return $?
}

stop() {
    /usr/sbin/service opnsense-zoraxy stop
    return $?
}

restart() {
    /usr/sbin/service opnsense-zoraxy restart
    return $?
}

status() {
    /usr/sbin/service opnsense-zoraxy status
    return $?
}

update_geoip() {
    cd "${WORK_DIR}"
    ${PROGRAM_CMD} -update_geoip
    if [ $? -eq 0 ]; then
        echo "GeoIP database updated successfully."
        return 0
    else
        echo "Failed to update GeoIP database."
        return 1
    fi
}

case "$1" in
start)
    start
    exit $?
    ;;
stop)
    stop
    exit $?
    ;;
restart)
    restart
    exit $?
    ;;
status)
    status
    exit $?
    ;;
update_geoip)
    update_geoip
    exit $?
    ;;
*)
    echo "Usage: $0 {start|stop|restart|status|update_geoip}"
    exit 1
    ;;
esac
