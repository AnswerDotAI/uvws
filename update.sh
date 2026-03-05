#!/usr/bin/env bash
grep -q github.com ~/.ssh/known_hosts 2>/dev/null || ssh-keyscan github.com >> ~/.ssh/known_hosts
cat repos.txt | xargs -P 16 -I+ bash -c 'cd "$(basename +)" && git pull -q --stat upstream main 2>/dev/null || git pull -q --stat'
