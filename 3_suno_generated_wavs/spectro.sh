# !/bin/bash
# This script generates spectrogram images from all .wav files in the current directory.
for f in *.wav; do
    output="suno_${f%.wav}_spectrum.png"
    ffmpeg -y -i "$f" -lavfi showspectrumpic=s=4096x2048:legend=1:scale=log "$output"
done