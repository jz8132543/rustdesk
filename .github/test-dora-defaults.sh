#!/usr/bin/env bash
set -euo pipefail
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
grep -Fq 'apply_dora_defaults(&mut config::DEFAULT_SETTINGS.write().unwrap());' src/common.rs
grep -Fq 'fn dora_defaults_preserve_overrides_and_relay_discovery()' src/common.rs
{
  echo 'use std::collections::HashMap;'
  sed -n '/^fn apply_dora_defaults(/,/^pub fn load_custom_client()/ { /^pub fn load_custom_client()/!p; }' src/common.rs
} | rustc --edition=2021 --test - -o "$scratch/defaults"
"$scratch/defaults"
