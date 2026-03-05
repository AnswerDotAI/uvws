#!/usr/bin/env bash
grep -q github.com ~/.ssh/known_hosts 2>/dev/null || ssh-keyscan github.com >> ~/.ssh/known_hosts
cat repos.txt | xargs -P 16 -I + bash -c '[ -d "$(basename "$0")" ] || git clone git@github.com:$0.git' +
