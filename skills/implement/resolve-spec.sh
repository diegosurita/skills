#!/bin/sh
if [ "$1" = "--" ]; then
  shift
fi
root=.docs/specs
name=$1
case "$name" in
  ""|*/*|.*)
    printf "invalid spec name\n" >&2
    exit 2
    ;;
esac
if [ ! -d "$root" ]; then
  printf "cannot list %s\n" "$root" >&2
  exit 1
fi
if printf "%s\n" "$name" | grep -Eq "^[0-9]+-"; then
  if [ -d "$root/$name" ]; then
    printf "%s\n" "$root/$name"
    exit 0
  fi
  printf "no directory %s/%s\n" "$root" "$name" >&2
  exit 2
fi
list=$(find "$root" -mindepth 1 -maxdepth 1 -type d) || {
  printf "cannot list %s\n" "$root" >&2
  exit 1
}
found=$(
  printf "%s\n" "$list" | while IFS= read -r path; do
    [ -n "$path" ] || continue
    base=$(basename -- "$path")
    slug=$(printf "%s\n" "$base" | sed -n "s/^[0-9][0-9]*-//p")
    if [ "$base" = "$name" ] || [ "$slug" = "$name" ]; then
      printf "%s\n" "$path"
    fi
  done | sort
)
if [ -z "$found" ]; then
  printf "no directory for %s\n" "$name" >&2
  exit 2
fi
count=$(printf "%s\n" "$found" | grep -c "[^[:space:]]")
printf "%s\n" "$found"
if [ "$count" -eq 1 ]; then
  exit 0
fi
exit 3
