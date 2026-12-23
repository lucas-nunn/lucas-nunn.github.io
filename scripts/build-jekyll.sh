#!/bin/sh
# Install the locked Jekyll gems and build the site.
# The publish host runs the build with GEM_HOME set to vendor/bundle/ruby/<patch>,
# while Bundler installs into vendor/bundle/ruby/<api version>. This script sets
# both paths itself so `jekyll build` can find the gems.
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

export PATH="$PWD/vendor/bin:$gem_home/bin:$PATH"

bundle _2.5.23_ config set --local path vendor/bundle
bundle _2.5.23_ config set --local bin vendor/bin
bundle _2.5.23_ install
bundle _2.5.23_ exec jekyll build
