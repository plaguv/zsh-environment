#!/usr/bin/env bash
#MISE description="Build a PEM bundle from local CA certificates"

set -euo pipefail

CA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/ca-certificates"
CERT_DIR="$CA_DIR/certs"
BUNDLE="$CA_DIR/ca-bundle.pem"

append_certificate() {
  local certificate=$1

  if grep -aq '^-----BEGIN CERTIFICATE-----' "$certificate"; then
    # Read all certificates in the file; pkcs7 also prints subject and issuer lines.
    openssl crl2pkcs7 -nocrl -certfile "$certificate" |
      openssl pkcs7 -print_certs |
      awk '
        /^-----BEGIN CERTIFICATE-----$/ { in_cert = 1 }
        in_cert { print }
        /^-----END CERTIFICATE-----$/ { in_cert = 0; count++ }
        END { if (!count || in_cert) exit 1 }
      '
  else
    openssl x509 -inform DER -in "$certificate" -outform PEM
  fi
}

if ! command -v openssl >/dev/null 2>&1; then
  printf 'ERROR: openssl was not found in PATH\n' >&2
  exit 1
fi

mkdir -p "$CERT_DIR"
if [[ ! -r "$CERT_DIR" || ! -x "$CERT_DIR" ]]; then
  printf 'ERROR: Cannot read certificate directory %s\n' "$CERT_DIR" >&2
  exit 1
fi
if [[ -d "$BUNDLE" ]]; then
  printf 'ERROR: Bundle path is a directory: %s\n' "$BUNDLE" >&2
  exit 1
fi

temp_bundle=$(mktemp "$BUNDLE.XXXXXX")
trap 'rm -f "$temp_bundle"' EXIT

shopt -s nullglob
for certificate in "$CERT_DIR"/*.crt "$CERT_DIR"/*.cer "$CERT_DIR"/*.pem "$CERT_DIR"/*.der; do
  [[ -f "$certificate" ]] || continue
  if ! append_certificate "$certificate" >> "$temp_bundle"; then
    printf 'ERROR: Could not read certificates from %s\n' "$certificate" >&2
    exit 1
  fi
done

mv -f "$temp_bundle" "$BUNDLE"
trap - EXIT
printf 'Wrote CA bundle to %s\n' "$BUNDLE"
