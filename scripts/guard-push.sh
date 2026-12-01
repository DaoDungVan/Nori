#!/bin/sh
# pre-push: blocks updating or deleting an existing remote main.
# Creating main on an empty repository is allowed (remote sha is all zeros).
while read -r _local_ref _local_sha remote_ref remote_sha; do
  if [ "$remote_ref" = "refs/heads/main" ] && [ -n "$(printf '%s' "$remote_sha" | tr -d 0)" ]; then
    echo "Không push vào main. Mở PR." >&2
    exit 1
  fi
done
exit 0
