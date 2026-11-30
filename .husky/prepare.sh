#!/bin/sh

[ -n "$CI" ] && exit 0

npx husky install .husky