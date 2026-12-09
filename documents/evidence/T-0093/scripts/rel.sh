#!/bin/bash
# Release notes snippets (archive_override, integrity) for the given tags; public API, no credentials.
for t in "$@"; do
  curl -s -A "generic-client" "https://api.github.com/repos/Mivr/ai_rules_dart/releases/tags/$t" | python3 -I -c "
import json,sys
d=json.load(sys.stdin)
print(d.get('tag_name'), d.get('published_at'))
b=d.get('body','')
print(b[:b.find('## ')][:1800])
"
done
