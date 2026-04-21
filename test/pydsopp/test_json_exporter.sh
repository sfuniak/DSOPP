#!/bin/bash

set -eu

if [ "$#" -ne 2 ]; then
  echo "usage: $0 <track.bin> <expected.json>" >&2
  exit 2
fi

track_bin="$1"
track_json="$2"
out_track="output_small_track.json"

rm -f "$out_track"

uv run track2json --track "$track_bin" --output "$out_track"
diff "$track_json" "$out_track"
