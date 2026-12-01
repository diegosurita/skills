#!/bin/sh
# Resolve the next numbered path, or existing slug matches, under a doc directory.
# Copies of this file live in specify, feature-document, and manage-adr. Keep them identical.
# --new skips slug matching and always prints the next numbered path.
if [ "$1" = "--" ]; then
  shift
fi
root=
kind=
suffix=
new=0
while [ $# -gt 0 ]; do
  case "$1" in
    --root)
      root=$2
      shift 2
      ;;
    --kind)
      kind=$2
      shift 2
      ;;
    --suffix)
      suffix=$2
      shift 2
      ;;
    --new)
      new=1
      shift
      ;;
    --)
      shift
      break
      ;;
    *)
      break
      ;;
  esac
done
name=$1
if [ $# -gt 1 ] || [ -z "$root" ]; then
  printf "invalid arguments\n" >&2
  exit 2
fi
case "$kind" in
  file|dir) ;;
  *)
    printf "invalid arguments\n" >&2
    exit 2
    ;;
esac
case "$name" in
  ""|*/*|.*)
    printf "invalid name\n" >&2
    exit 2
    ;;
esac
case "$name" in
  *'
'*)
    printf "invalid name\n" >&2
    exit 2
    ;;
esac

padded() {
  if [ "$1" -gt 9999 ]; then
    printf "%d" "$1"
  else
    printf "%04d" "$1"
  fi
}

if [ ! -e "$root" ]; then
  list=
elif [ ! -d "$root" ]; then
  printf "cannot list %s\n" "$root" >&2
  exit 1
else
  if [ "$kind" = "file" ]; then
    type=f
  else
    type=d
  fi
  list=$(find "$root" -mindepth 1 -maxdepth 1 -type "$type") || {
    printf "cannot list %s\n" "$root" >&2
    exit 1
  }
fi

max=0
count=0
matches=
if [ -n "$list" ]; then
  tmp=$(mktemp "${TMPDIR:-/tmp}/next-doc.XXXXXX") || {
    printf "cannot list %s\n" "$root" >&2
    exit 1
  }
  printf "%s\n" "$list" > "$tmp"
  while IFS= read -r path; do
    [ -n "$path" ] || continue
    base=$(basename -- "$path")
    num=$(printf "%s\n" "$base" | sed -n "s/^\\([0-9][0-9]*\\)-.*/\\1/p")
    if [ -n "$num" ]; then
      value=$(printf "%s\n" "$num" | sed "s/^0*//")
      [ -n "$value" ] || value=0
      if [ "$value" -gt "$max" ]; then
        max=$value
      fi
    fi
    [ "$new" -eq 0 ] || continue
    stem=$base
    if [ -n "$suffix" ]; then
      stem=${base%"$suffix"}
    fi
    slug=$(printf "%s\n" "$stem" | sed -n "s/^[0-9][0-9]*-//p")
    if [ -n "$slug" ]; then
      [ "$slug" = "$name" ] || continue
    else
      [ "$stem" = "$name" ] || continue
    fi
    count=$((count + 1))
    matches="${matches}${path}
"
  done < "$tmp"
  rm -f "$tmp"
fi

if [ "$count" -eq 0 ]; then
  next=$((max + 1))
  while :; do
    number=$(padded "$next")
    if [ "$kind" = "dir" ]; then
      path="$root/$number-$name"
    else
      path="$root/$number-$name$suffix"
    fi
    if [ -e "$path" ]; then
      next=$((next + 1))
      continue
    fi
    printf "%s\n" "$path"
    exit 0
  done
fi

printf "%s\n" "$matches" | sed "/^$/d" | sort
if [ "$count" -eq 1 ]; then
  exit 3
fi
exit 4
