#!/bin/sh
# Drop-in entrypoint for dgcosenza/valkey (compatible with official valkey/valkey:9).
# Runs non-root by default (USER valkey). If explicitly started as root (e.g.
# with `--user 0` to repair volume permissions), fixes /data ownership and
# drops privileges via Debian util-linux `setpriv` (no Go dependency).
set -e

# First arg is `-f` or `--some-option`, or `something.conf`
if [ "${1#-}" != "$1" ] || [ "${1%.conf}" != "$1" ]; then
  set -- valkey-server "$@"
fi

# Drop privileges if started as root for valkey-server / valkey-sentinel
if [ "$(id -u)" = "0" ] && [ -z "${SKIP_DROP_PRIVS:-}" ]; then
  case "$1" in
    valkey-server|valkey-sentinel|redis-server|redis-sentinel|/usr/local/bin/valkey-server|/usr/local/bin/valkey-sentinel)
      if [ -z "${SKIP_FIX_PERMS:-}" ] && [ -d /data ]; then
        find /data \! -user valkey -exec chown valkey:valkey '{}' + 2>/dev/null || true
      fi
      exec /usr/bin/setpriv --reuid=valkey --regid=valkey --clear-groups --no-new-privs -- "$0" "$@"
      ;;
  esac
fi

# Restrict default umask for RDB/AOF files
um="$(umask)"
if [ "$um" = "0022" ]; then
  umask 0077
fi

exec "$@"
