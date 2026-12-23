#!/bin/sh
# Install the locked Jekyll gems and build the site.
# The publish host runs this script for both install and build. bundle install
# can replace bin/bundle with a Bundler wrapper, and that wrapper treats the
# version switch _2.5.23_ as a command name. Call the Bundler gem executable
# with ruby so a second run does not depend on bin/bundle.
set -eu

cd "$(dirname "$0")/.."

api=$(ruby -e 'print Gem.ruby_api_version')
gem_home="$PWD/vendor/bundle/ruby/$api"
export GEM_HOME="$gem_home"
export GEM_PATH="$gem_home"
mkdir -p "$gem_home"

bundle_exe="$gem_home/gems/bundler-2.5.23/exe/bundle"
if [ ! -f "$bundle_exe" ]; then
  gem install bundler -v 2.5.23 --no-document
fi

if [ ! -f "$bundle_exe" ]; then
  echo "bundler 2.5.23 executable missing at $bundle_exe" >&2
  exit 1
fi

ruby "$bundle_exe" config set --local path vendor/bundle
ruby "$bundle_exe" install
ruby "$bundle_exe" exec jekyll build
