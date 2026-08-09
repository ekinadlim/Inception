#!/bin/bash
set -e

catch_error_on_term() {
    mariadb-admin shutdown &
    wait $!
    echo "MariaDB shut down successfully."
}

trap "catch_error_on_term" SIGTERM

if [ "$REQUEST" == "run" ]; then
    echo "Starting MariaDB..."
    exec mariadbd

    wait $!
    exit 1
fi

if [ "$REQUEST" == "initialize" ]; then
    initialize_status="MariaDB is already initialized."
    if [ ! -f "$DIR_DATA/ibdata1"]; then
        initialize_status="MariaDB initialization done." 
        exec mariadb-install-db --user=$USER --datadir=$DIR_DATA --auth-root-authentication-method=socket &

        wait $!
    fi

    echo "$initialize_status"
fi

