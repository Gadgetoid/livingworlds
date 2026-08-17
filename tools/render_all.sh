#!/bin/sh
# Renders the proof set. Jobs are independent, so they run in parallel.
#
#   video/monthNN.mp4   a whole month at one minute of video per scene day, which
#                       is 24 seconds of scene time per frame at 60fps. A 31-day
#                       month is 31 minutes.
#
#                       Each frame is an exposure, not an instant: six sub-samples
#                       across the 24 seconds are averaged, so a one-second
#                       lightning flash reads as a faint brightening rather than a
#                       full-strength frame, and a ninety-second cloud does not
#                       strobe on for exactly one frame.
#
#                       This used to be 5 minutes of scene time per frame, and at
#                       that compression anything that moves averages itself away.
#                       Measured on August's school of fish, comparing a lapse
#                       frame against the same moment with the overlay layer off:
#                       at 300s the fish peaked 34 levels above the background,
#                       at 24s it peaks 66 across half again as many pixels. The
#                       sub-samples are 4 seconds apart instead of 50, so a fish
#                       leaves six overlapping ghosts rather than six unrelated
#                       positions.
#   clips/NN-name.mp4   one moment from the almanac, framed by tools/artplan and
#                       configured by tools/clips.tsv.
#
# Clips play at the engine's own rate. cArt::Idle accepts a frame every 62ms, so
# feeding 16.129 frames per second of video is 1x with none duplicated and none
# dropped, and artplan's step multiplier is then the speed outright: step 1 is
# realtime, step 60 puts half an hour into half a minute.
#
# Jobs are emitted as complete command lines. An earlier version passed the
# fields through xargs and lost the start time, so every clip silently rendered
# midnight on the first: the moon, the snow and the aurora were all correct and
# none of them were ever asked for.
ART="${1:?usage: render_all.sh /path/to/LVNGWRLD.ART [outdir] [jobs]}"
OUT="${2:-out}"
JOBS="${3:-$(sysctl -n hw.logicalcpu 2>/dev/null || nproc || echo 8)}"
mkdir -p "$OUT/video" "$OUT/clips" "$OUT/titles"
JOBFILE="$OUT/.jobs"
: > "$JOBFILE"

RATE=16.129            # 1000/62, the rate the engine accepted frames at
W=345
H=454
OW=690
OH=908

emit() {  # emit <outfile> <log> <fps> <month> <mode-and-args...>
  outf=$1; log=$2; fps=$3; shift 3
  printf './build/artrender "%s" %s 2>"%s" | ffmpeg -hide_banner -loglevel error -y -f rawvideo -pix_fmt rgb24 -s %sx%s -r %s -i - -vf scale=%s:%s:flags=neighbor -c:v libx264 -preset veryfast -crf 18 -pix_fmt yuv420p "%s" && echo "ok   %s" || echo "FAIL %s"\n' \
    "$ART" "$*" "$log" "$W" "$H" "$fps" "$OW" "$OH" "$outf" "$outf" "$outf" >> "$JOBFILE"
}

emit_clip() {  # emit_clip <outfile> <log> <month> <start> <dur> <step> <samples> <crop> <title>
  outf=$1; log=$2; m=$3; start=$4; dur=$5; step=$6; samples=$7; crop=$8; card=$9
  if [ "$crop" = "-" ]; then
    chain="scale=$OW:$OH:flags=neighbor"
  else
    chain="crop=$crop,scale=$OW:$OH:flags=neighbor:force_original_aspect_ratio=decrease,pad=$OW:$OH:(ow-iw)/2:(oh-ih)/2"
  fi
  # The card fades in over the first frames and out at three seconds, so a reel
  # of these reads as captions rather than as a wall of permanent text.
  fade="format=rgba,fade=in:st=0:d=0.4:alpha=1,fade=out:st=3:d=0.6:alpha=1"
  printf './build/artrender "%s" %s clip %s %s %s %s 2>"%s" | ffmpeg -hide_banner -loglevel error -y -f rawvideo -pix_fmt rgb24 -s %sx%s -r %s -i - -loop 1 -i "%s" -filter_complex "[0:v]%s[v];[1:v]%s[t];[v][t]overlay=0:0:shortest=1[o]" -map "[o]" -r 60 -c:v libx264 -preset veryfast -crf 18 -pix_fmt yuv420p "%s" && echo "ok   %s" || echo "FAIL %s"\n' \
    "$ART" "$m" "$start" "$dur" "$step" "$samples" "$log" "$W" "$H" "$RATE" "$card" \
    "$chain" "$fade" "$outf" "$outf" "$outf" >> "$JOBFILE"
}

# The twelve month timelapses are off by default. At one minute of video per
# scene day they are 111,600 frames each and they are an end product, not a
# diagnostic: the clips are what you iterate on. WITH=months turns them on.
if [ "${WITH:-clips}" = "months" ] || [ "${WITH:-clips}" = "all" ]; then
  for m in 1 2 3 4 5 6 7 8 9 10 11 12; do
    n=$(printf %02d "$m")
    emit "$OUT/video/month$n.mp4" "$OUT/video/month$n.log" 60 "$m" lapse 24 6
  done
fi

# One row per almanac moment. artplan measures where to point the camera and
# where the scene loops; the config says whether the moment is a traverse to
# compress or an effect to show at 1x, which is not something the scene can be
# asked.
tail -n +2 tools/clips.tsv | while IFS="$(printf '\t')" read -r m start end mode loop crop at step title event; do
  [ -n "$m" ] || continue
  n=$(printf %02d "$m")
  slug=$(printf '%s' "$event" | tr 'A-Z ' 'a-z-' | tr -cd 'a-z0-9-')
  slug="$n-$slug-d$((start / 86400 + 1))"
  log="$OUT/clips/$slug.log"
  named=0
  [ "$end" != "-" ] && named=$end
  plan=$(./build/artplan "$ART" "$m" "$start" "$named" "$mode" 2>"$log")
  set -- $plan
  # A pinned row wins over the plan. July's lights come on three minutes before
  # the first shell and thirty seconds at 1x cannot hold both.
  [ "$at" != "-" ] && set -- "$at" "$2" "$3" "$4" "$5"
  [ "$step" != "-" ] && set -- "$1" 484 "$step" "$4" \
                              "$(( step / 4 < 1 ? 1 : (step / 4 > 8 ? 8 : step / 4) ))"
  emit_clip "$OUT/clips/$slug.mp4" "$log" "$m" "$1" "$2" "$3" "$5" "$crop" \
            "$OUT/titles/$slug.png"
  python3 tools/titlecard.py "$OUT/titles/$slug.png" "$OW" "$OH" "$title" "$event"
  printf '%-44s start %-8s %4s frames at %2sx%s\n' "$slug" "$1" "$2" "$3" \
         "$([ "$4" = 1 ] && echo ' (loops)')"
done

# One job per line; xargs -I has a small line limit, so feed a runner instead.
awk '{print NR}' "$JOBFILE" | xargs -P "$JOBS" -I@ sh -c 'sed -n "@p" "'"$JOBFILE"'" | sh'
rm -f "$JOBFILE"
echo "done"
