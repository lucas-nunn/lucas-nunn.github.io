#!/bin/sh
# Install the locked Jekyll gems and build the site.
# The publish host runs this script for both install and build. The first run
# writes a Bundler wrapper into vendor/bin. That wrapper treats the version
# switch _2.5.23_ as a command name, so the second run must call the Bundler
# executable that gem install wrote, by absolute path.
set -eu

cd "$(dirname "$0")/.."

api=$(ruby -e 'print Gem.ruby_api_version')
gem_home="$PWD/vendor/bundle/ruby/$api"
export GEM_HOME="$gem_home"
export GEM_PATH="$gem_home"
mkdir -p "$gem_home"

if ! gem list -i bundler -v 2.5.23 >/dev/null 2>&1; then
  gem install bundler -v 2.5.23 --no-document
fi

bundler="$gem_home/bin/bundle"
if [ ! -x "$bundler" ]; then
  echo "bundler 2.5.23 executable missing at $bundler" >&2
  exit 1
fi

export PATH="$gem_home/bin:$PATH"

"$bundler" _2.5.23_ config set --local path vendor/bundle
"$bundler" _2.5.23_ install
"$bundler" _2.5.23_ exec jekyll build
