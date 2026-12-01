#!/bin/sh
# Blocks secret files and obvious key material from being committed.
names=$(git diff --cached --name-only --diff-filter=ACMR |
  grep -E '(^|/)(\.env($|\.)|google-services\.json$|GoogleService-Info\.plist$|key\.properties$)|\.(jks|keystore|p12|pem)$|service-account[^/]*\.json$' |
  grep -vE '(^|/)\.env\.example$')
if [ -n "$names" ]; then
  echo "File bí mật, không được commit:" >&2
  echo "$names" >&2
  exit 1
fi

# Only file names are printed, never the matching line.
pattern='-----BEGIN [A-Z ]*PRIVATE KEY-----|sk-[A-Za-z0-9_-]{24,}|AIza[0-9A-Za-z_-]{35}|gh[pousr]_[A-Za-z0-9]{36}'
hits=$(git diff --cached --name-only --diff-filter=ACMR -G"$pattern")
if [ -n "$hits" ]; then
  echo "Nghi có khóa bí mật trong:" >&2
  echo "$hits" >&2
  exit 1
fi
exit 0
