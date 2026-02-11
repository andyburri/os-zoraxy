#!/bin/sh

# installs plugin on remote OPNsense using scp

OPNSENSE_IP="192.168.0.1"

install() {
    scp -r src/opnsense/mvc/app/controllers/OPNsense/Zoraxy root@${OPNSENSE_IP}:/usr/local/opnsense/mvc/app/controllers/OPNsense/
    scp -r src/opnsense/mvc/app/models/OPNsense/Zoraxy root@${OPNSENSE_IP}:/usr/local/opnsense/mvc/app/models/OPNsense/
    scp -r src/opnsense/mvc/app/views/OPNsense/Zoraxy root@${OPNSENSE_IP}:/usr/local/opnsense/mvc/app/views/OPNsense/

    scp src/opnsense/service/conf/actions.d/actions_zoraxy.conf root@${OPNSENSE_IP}:/usr/local/opnsense/service/conf/actions.d/

    scp -r src/opnsense/service/templates/OPNsense/Zoraxy root@${OPNSENSE_IP}:/usr/local/opnsense/service/templates/OPNsense/
    scp src/etc/inc/plugins.inc.d/zoraxy.inc root@${OPNSENSE_IP}:/usr/local/etc/inc/plugins.inc.d/zoraxy.inc

    chmod +x Zoraxy.sh
    scp Zoraxy.sh root@${OPNSENSE_IP}:/root/zoraxy/
}

uninstall() {
    # Remove the plugin files from OPNsense
    echo "removing controllers"
    ssh root@$OPNSENSE_IP "rm -r /usr/local/opnsense/mvc/app/controllers/OPNsense/Zoraxy"

    echo "removing models"
    ssh root@$OPNSENSE_IP "rm -r /usr/local/opnsense/mvc/app/models/OPNsense/Zoraxy"

    echo "removing views"
    ssh root@$OPNSENSE_IP "rm -r /usr/local/opnsense/mvc/app/views/OPNsense/Zoraxy"

    echo "removing actions"
    ssh root@$OPNSENSE_IP "rm /usr/local/opnsense/service/conf/actions.d/actions_zoraxy.conf"

    echo "removing templates"
    ssh root@$OPNSENSE_IP "rm -r /usr/local/opnsense/service/templates/OPNsense/Zoraxy"

    echo "removing plugin inc"
    ssh root@$OPNSENSE_IP "rm /usr/local/etc/inc/plugins.inc.d/zoraxy.inc"
}

case "$1" in
install)
    install
    ;;
uninstall)
    uninstall
    ;;
*)
    echo "Usage: $0 {install|uninstall}"
    exit 1
    ;;
esac
