# !/bin/bash
# Decode all mp3 files in the current directory to wav format
for f in *.mp3; do
  mpg123 -w "${f%.mp3}.wav" "$f"
done