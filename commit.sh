#!/bin/bash

VERSION=$(env TZ="Asia/Shanghai" date +0.%y.%m%d%H)
git switch -c "v$VERSION" || git switch "v$VERSION"

git reset --mixed $(git rev-list --max-parents=0 HEAD)
git add -A
git commit -m "v$VERSION"
