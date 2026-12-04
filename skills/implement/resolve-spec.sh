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
if [ -d "$root/$name" ]; then
  printf "%s\n" "$root/$name"
  exit 0
fi
printf "no directory %s/%s\n" "$root" "$name" >&2
exit 2
