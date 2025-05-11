#!/bin/sh

# Define the program name (replace with your program)
PROGRAM_NAME="zoraxy"
PROGRAM_CMD="/root/zoraxy/zoraxy"
WORK_DIR="/root/zoraxy"
PROGRAM_ARGS="$(cat /usr/local/etc/zoraxy.conf)"

# Function to start the program
start() {
    # Check if a PID file exists
    if [ -f /var/run/zoraxy.pid ]; then
        echo "$PROGRAM_NAME is already running. Delete /var/run/zoraxy.pid if this is an error."
        exit 1
    fi

    cd $WORK_DIR

    # Start the program in the background and redirect output to /dev/null
    $PROGRAM_CMD $PROGRAM_ARGS >/dev/null 2>&1 &
    # Capture the PID of the program
    PROGRAM_PID=$!
    # Wait for up to 3 seconds for the program to start
    sleep 3

    # Check if the program is running
    if ps -p $PROGRAM_PID >/dev/null; then
        echo "$PROGRAM_NAME started with PID $PROGRAM_PID."
        echo "$PROGRAM_PID" >/var/run/zoraxy.pid
        exit 0
    else
        echo "Failed to start $PROGRAM_NAME."
        exit 1
    fi
}

# Function to stop the program
stop() {
    PROGRAM_PID=$(cat /var/run/zoraxy.pid)

    # Check if a PID file exists
    if [ ! -f /var/run/zoraxy.pid ]; then
        echo "$PROGRAM_NAME is not running."
        # pkill -f $PROGRAM_NAME
        exit 1
    fi

    # Use pkill to kill the program by name
    kill $PROGRAM_PID

    # Check if kill was successful
    if [ $? -eq 0 ]; then
        echo "$PROGRAM_NAME stopped."
        rm /var/run/zoraxy.pid
        exit 0
    else
        echo "Failed to stop $PROGRAM_NAME."
        exit 1
    fi
}

# Function to restart the program
restart() {
    # Stop the program first
    stop
    # Then start the program again
    start
}

update_geoip() {
    $PROGRAM_CMD -update_geoip
    if [ $? -eq 0 ]; then
        echo "GeoIP database updated successfully."
    else
        echo "Failed to update GeoIP database."
    fi
}

# Check for command-line arguments
case "$1" in
start)
    start
    ;;
stop)
    stop
    ;;
restart)
    restart
    ;;
*)
    echo "Usage: $0 {start|stop|restart}"
    exit 1
    ;;
esac
