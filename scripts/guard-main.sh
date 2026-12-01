#!/bin/sh
# Blocks commits on main for every agent or person committing through git.
if [ "$(git branch --show-current)" = "main" ]; then
  echo "Không commit trực tiếp lên main. Tạo nhánh trước." >&2
  exit 1
fi
