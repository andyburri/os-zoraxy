#!/bin/sh

# Define the program name (replace with your program)
PROGRAM_NAME="zoraxy"
PROGRAM_CMD="/root/zoraxy/zoraxy"
WORK_DIR="/root/zoraxy"
PROGRAM_ARGS="$(cat /usr/local/etc/zoraxy.conf)"
PID_FILE="/var/run/zoraxy.pid"

# Function to start the program
start() {
    # Check if a PID file exists
    if [ -f /var/run/zoraxy.pid ]; then
        echo "$PROGRAM_NAME is already running. Delete $PID_FILE if this is an error."
        return 1
    fi

    mkdir -p /tmp/zoraxy

    cd $WORK_DIR

    # Start the program in the background and redirect output to /dev/null
    $PROGRAM_CMD $PROGRAM_ARGS >/dev/null 2>&1 &
    # Capture the PID of the program
    PROGRAM_PID=$!
    # Wait for up to 3 seconds for the program to start
    sleep 1

    # Check if the program is running
    if ps -p $PROGRAM_PID >/dev/null; then
        echo "$PROGRAM_NAME started with PID $PROGRAM_PID."
        echo "$PROGRAM_PID" >$PID_FILE
        return 0
    else
        echo "Failed to start $PROGRAM_NAME."
        return 1
    fi
}

# Function to stop the program
stop() {
    # Check if a PID file exists
    if [ ! -f $PID_FILE ]; then
        echo "$PROGRAM_NAME is not running."
        # pkill -f $PROGRAM_NAME
        return 1
    fi

    # Use pkill to kill the program by name
    kill $(cat $PID_FILE)

    # Check if kill was successful
    if [ $? -eq 0 ]; then
        echo "$PROGRAM_NAME stopped."
        rm /var/run/zoraxy.pid
        return 0
    else
        echo "Failed to stop $PROGRAM_NAME."
        return 1
    fi
}

# Function to restart the program
restart() {
    # Stop the program first
    stop

    # Then start the program again
    start

    return 0
}

status() {
    # Check if the program is running
    if [ -f $PID_FILE ]; then
        echo "Zoraxy is running as pid $(cat /var/run/zoraxy.pid)"
        return 0
    else
        echo "Zoraxy is not running."
        return 1
    fi
}

update_geoip() {
    cd $WORK_DIR

    $PROGRAM_CMD -update_geoip
    if [ $? -eq 0 ]; then
        echo "GeoIP database updated successfully."
        return 0
    else
        echo "Failed to update GeoIP database."
        return 1
    fi
}

# Check for command-line arguments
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
