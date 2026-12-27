# Umbrel OS reads this before it starts the app (ForgeNX doesn't: it hands the
# app its settings itself, from the app's .env). It hands the app the settings
# saved in its Settings: the ForgeNX Engine keeps them in its own data folder
# (see hooks/pre-start). Only ForgeBCH2's own settings (BCH2_...) are taken, each
# as it's written: nothing in the file is run.
_forgenx_root="${UMBREL_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." 2>/dev/null && pwd)}"
_forgenx_env="${_forgenx_root}/app-data/forgenx-engine/data/forgenx-apps/forgebch2/.env"
if [[ -f "${_forgenx_env}" ]]; then
  while IFS= read -r _forgenx_line || [[ -n "${_forgenx_line}" ]]; do
    _forgenx_line="${_forgenx_line%$'\r'}"
    [[ "${_forgenx_line}" =~ ^(BCH2_[A-Z0-9_]+)=(.*)$ ]] || continue
    export "${BASH_REMATCH[1]}=${BASH_REMATCH[2]}"
  done < "${_forgenx_env}"
fi
unset _forgenx_root _forgenx_env _forgenx_line
