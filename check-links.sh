#!/bin/sh
# Prints every link in README.md that does not return HTTP 200 after redirects.
grep -o '](http[^)]*)' README.md | sed 's/^](//; s/)$//' | sort -u | \
xargs -P 10 -I{} sh -c 'c=$(curl -s -o /dev/null -L -m 30 -A "Mozilla/5.0" -w "%{http_code}" "{}"); [ "$c" = 200 ] || echo "$c {}"'
