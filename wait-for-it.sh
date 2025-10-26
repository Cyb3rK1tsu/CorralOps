#!/bin/sh
# wait-for-it.sh: wait for a host and port to be available before executing a command

set -e

host="$1"
shift
cmd="$@"

until nc -z "$host" 1433; do
  >&2 echo "SQL Server is unavailable - sleeping"
  sleep 1
done

>&2 echo "SQL Server is up - executing command"
exec $cmd 