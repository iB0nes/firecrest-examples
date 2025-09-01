#!/bin/bash
# -----------------------------------------------------------------------------
usage="$0 <file_name> [size in MB]"
# -----------------------------------------------------------------------------
if [[ "$1" == "" ]];
then
    >&2 echo "Error: missing argument."
    >&2 echo "Usage: $usage"
    exit 1
else
    FILE_NAME=$1
fi
#
if [[ "$2" == "" ]];
then
    # Default size
    FILE_SIZE=1024
else
    FILE_SIZE=$2
fi
#
# Generate random file (block size 1MB)
echo "dumping ${FILE_SIZE}MB of random data into file ${FILE_NAME}."
dd if=/dev/urandom of=$FILE_NAME bs=1048576 count=$FILE_SIZE status=none
# -----------------------------------------------------------------------------
