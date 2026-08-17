#!/bin/sh
# Stitches the clips into one highlights reel, in calendar order.
#
#   reel.sh [outdir]
#
# Every clip comes out of render_all.sh at the same size, frame rate and codec,
# so the concat demuxer can join them without re-encoding the video. The clips
# are named NN-slug-dDD.mp4 and NN is the month, so a plain sort is the year.
OUT="${1:-out}"
LIST="$OUT/.reel"
: > "$LIST"

for f in $(ls "$OUT"/clips/*.mp4 | sort); do
  printf "file '%s'\n" "$(cd "$(dirname "$f")" && pwd)/$(basename "$f")" >> "$LIST"
done

count=$(wc -l < "$LIST" | tr -d ' ')
ffmpeg -hide_banner -loglevel error -y -f concat -safe 0 -i "$LIST" \
       -c copy "$OUT/highlights.mp4"
rm -f "$LIST"

printf 'highlights.mp4: %s clips, %s\n' "$count" \
  "$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 \
     "$OUT/highlights.mp4" | awk '{printf "%dm%02ds", $1/60, $1%60}')"
