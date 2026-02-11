#!/bin/sh

# Configd action handler for Zoraxy service management.
# Called by OPNsense configd via actions_zoraxy.conf.

PROGRAM_NAME="zoraxy"
PROGRAM_CMD="/usr/local/sbin/zoraxy"
WORK_DIR="/var/db/zoraxy"
GITHUB_API="https://api.github.com/repos/tobychui/zoraxy/releases/latest"
ASSET_NAME="zoraxy_freebsd_amd64"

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

version() {
    if [ -x "${PROGRAM_CMD}" ]; then
        ${PROGRAM_CMD} -version 2>&1
    else
        echo "Zoraxy binary not found at ${PROGRAM_CMD}"
        return 1
    fi
}

update_binary() {
    echo "Fetching latest Zoraxy release info from GitHub..."

    DOWNLOAD_URL=$(fetch -qo - "${GITHUB_API}" | \
        /usr/local/bin/php -r '
            $json = json_decode(file_get_contents("php://stdin"), true);
            foreach ($json["assets"] as $asset) {
                if ($asset["name"] === "'"${ASSET_NAME}"'") {
                    echo $asset["browser_download_url"];
                    break;
                }
            }
        ')

    if [ -z "${DOWNLOAD_URL}" ]; then
        echo "ERROR: Could not find ${ASSET_NAME} in latest release."
        return 1
    fi

    # Stop the service before replacing the binary
    /usr/sbin/service opnsense-zoraxy stop 2>/dev/null

    echo "Downloading Zoraxy from ${DOWNLOAD_URL}..."
    fetch -o "${PROGRAM_CMD}" "${DOWNLOAD_URL}"

    if [ $? -eq 0 ]; then
        chmod +x "${PROGRAM_CMD}"
        echo "Zoraxy binary updated at ${PROGRAM_CMD}"
        # Restart the service with the new binary
        /usr/sbin/service opnsense-zoraxy start
        NEW_VERSION=$(${PROGRAM_CMD} -version 2>&1)
        echo "Now running: ${NEW_VERSION}"
        return 0
    else
        echo "ERROR: Failed to download Zoraxy binary."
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
version)
    version
    exit $?
    ;;
update_binary)
    update_binary
    exit $?
    ;;
*)
    echo "Usage: $0 {start|stop|restart|status|update_geoip|version|update_binary}"
    exit 1
    ;;
esac
