#!/bin/sh

DIRS="$@"
[ $# -gt 0 ] || DIRS="dwm slstatus"

PREFIX=${PREFIX:-${HOME}/local}
MAKE_CMD="make PREFIX=${PREFIX} install"

for d in ${DIRS}; do
  [ -d "${d}" ] && (cd $d && ${MAKE_CMD})
done
