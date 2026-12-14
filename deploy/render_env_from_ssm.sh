set -euo pipefail

PREFIX="${SSM_PREFIX:-/wallet-platform/prod}"
OUT="${1:-.env}"

umask 077
aws ssm get-parameters-by-path --path "$PREFIX" --recursive --with-decryption \
  --query 'Parameters[].[Name,Value]' --output text \
  | while IFS=$'\t' read -r name value; do
      printf '%s=%s\n' "${name##*/}" "$value"
    done > "$OUT"
chmod 600 "$OUT"

count="$(wc -l < "$OUT")"
[ "$count" -gt 0 ] || { echo "No parameters found under $PREFIX" >&2; rm -f "$OUT"; exit 1; }
echo "Wrote $OUT with $count variables (names only: $(cut -d= -f1 "$OUT" | tr '\n' ' '))"
