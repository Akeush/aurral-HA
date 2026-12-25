#!/bin/sh
# Turns Home Assistant options into Aurral environment variables,
# then hands over to the upstream entrypoint.
set -e

OPTIONS_FILE="${OPTIONS_FILE:-/data/options.json}"

exports="$(node -e '
const o = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"));
const q = (v) => "\x27" + String(v).replace(/\x27/g, "\x27\\\x27\x27") + "\x27";
const set = (k, v) => {
  if (v !== undefined && v !== null && v !== "") console.log(`export ${k}=${q(v)}`);
};
for (const { name, value } of o.env_vars || []) {
  if (/^[A-Z][A-Z0-9_]*$/.test(name)) set(name, value);
}
set("PUID", o.puid);
set("PGID", o.pgid);
set("LIBRARY_FOLDER", o.library_folder);
set("AURRAL_PUBLIC_URL", o.public_url);
set("TRUST_PROXY", o.trust_proxy);
set("PATH_MAPPINGS", o.path_mappings);
set("AURRAL_VERBOSE_LOGS", o.verbose_logs ? "true" : "");
' "$OPTIONS_FILE")"
eval "$exports"

# Database and settings live in the app's persistent, backed-up volume.
export AURRAL_DATA_DIR="${DATA_DIR_OVERRIDE:-/data/aurral}"

# Anything outside /media or /share is lost when the container is rebuilt.
case "$LIBRARY_FOLDER" in
  *..*) echo "library_folder must not contain '..'" >&2; exit 1 ;;
  /media/?*|/share/?*) ;;
  *) echo "library_folder must be inside /media or /share" >&2; exit 1 ;;
esac

if [ -z "${DRY_RUN:-}" ] && [ ! -d "$LIBRARY_FOLDER" ]; then
  mkdir -p "$LIBRARY_FOLDER"
  chown "${PUID:-0}:${PGID:-0}" "$LIBRARY_FOLDER"
fi

exec "${UPSTREAM_ENTRYPOINT:-docker-entrypoint.sh}" "$@"
