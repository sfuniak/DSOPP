#!/bin/bash

./save_random_track && \
uv run python read_and_save.py && \
./compare_two_tracks && \
rm "track.bin" "track_python.bin"
