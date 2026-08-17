#!/usr/bin/env bash
set -e
mkdir -p assets/{tiles,ore,materials,hazards,surface,miner,fx,audio,icons}

make_tile(){
  n=$1; bg=$2; fleck=$3
  c="/tmp/dc-$n.json"
  printf '{"width":80,"height":80,"background":"transparent","actions":"/tmp/dc-%s.log","preview":"/tmp/dc-%s.png"}\n' "$n" "$n" > "$c"
  draw init --config "$c" >/dev/null
  draw fill-background --config "$c" --color "$bg" >/dev/null
  for i in 1 2 3 4 5 6 7 8 9 10 11 12; do
    x=$(( (i*17 + ${#n}) % 74 + 3 )); y=$(( (i*29 + ${#n}*3) % 74 + 3 ));
    draw fill-circle --config "$c" --cx "$x" --cy "$y" --r "$((i%3+1))" --color "$fleck" >/dev/null
  done
  draw stroke-rect --config "$c" --x 1 --y 1 --width 78 --height 78 --color "#ffffff20" >/dev/null
  draw render --config "$c" --actions "/tmp/dc-$n.log" --out "assets/tiles/$n.png" --width 80 --height 80 --background transparent >/dev/null
}
make_tile topsoil-1 '#3a2c1f' '#80613d'; make_tile topsoil-2 '#3a2c1f' '#6a4c31'; make_tile topsoil-3 '#3a2c1f' '#a07748'
make_tile rockbed-1 '#3a3d44' '#59616b'; make_tile rockbed-2 '#3a3d44' '#68717b'; make_tile rockbed-3 '#3a3d44' '#4d545d'
make_tile deepstone-1 '#20242c' '#38404d'; make_tile deepstone-2 '#20242c' '#46505e'; make_tile deepstone-3 '#20242c' '#303844'
make_tile coreshell-1 '#3a1512' '#73251d'; make_tile coreshell-2 '#3a1512' '#9d3522'; make_tile coreshell-3 '#3a1512' '#5a1b17'
make_tile bedrock-1 '#10131a' '#303744'; make_tile boulder '#171d26' '#5c6875'

make_ore(){
  n=$1; c="/tmp/dc-ore-$n.json"; printf '{"width":80,"height":80,"background":"transparent","actions":"/tmp/dc-ore-%s.log","preview":"/tmp/dc-ore-%s.png"}\n' "$n" "$n" > "$c"; draw init --config "$c" >/dev/null
  draw line --config "$c" --x0 0 --y0 42 --x1 79 --y1 26 --color "$2cc" >/dev/null
  draw line --config "$c" --x0 8 --y0 51 --x1 70 --y1 17 --color "$2aa" >/dev/null
  draw line --config "$c" --x0 18 --y0 57 --x1 62 --y1 35 --color "$2ff" >/dev/null
  draw fill-circle --config "$c" --cx 38 --cy 35 --r 4 --color "$2ff" >/dev/null
  draw render --config "$c" --actions "/tmp/dc-ore-$n.log" --out "assets/ore/$n.png" --width 80 --height 80 --background transparent >/dev/null
}
make_ore ferron '#c56b38'; make_ore marlite '#d8aa47'; make_ore cuprite '#ed704e'; make_ore argenite '#c8d4da'; make_ore cobaltine '#6878db'; make_ore voltite '#54d5e8'; make_ore halcite '#b8e35a'; make_ore pyronium '#ff873c'; make_ore cindrite '#e84c38'; make_ore adamite '#fff2a0'

make_miner(){
  st=$1; frame=$2; c="/tmp/dc-miner-$st.json"; printf '{"width":64,"height":80,"background":"transparent","actions":"/tmp/dc-miner-%s.log","preview":"/tmp/dc-miner-%s.png"}\n' "$st" "$st" > "$c"; draw init --config "$c" >/dev/null
  # helmet, visor, suit, legs, backpack, drill; frame shifts limbs and lamp
  draw fill-circle --config "$c" --cx 31 --cy 20 --r 11 --color '#f0b35b' >/dev/null
  draw fill-rect --config "$c" --x 20 --y 17 --width 23 --height 11 --color '#d9e4e7' >/dev/null
  draw fill-rect --config "$c" --x 25 --y 19 --width 18 --height 7 --color '#162331' >/dev/null
  draw fill-circle --config "$c" --cx 38 --cy 21 --r 2 --color '#bff6e8' >/dev/null
  draw fill-rect --config "$c" --x 22 --y 29 --width 20 --height 27 --color '#3f9ba5' >/dev/null
  draw stroke-rect --config "$c" --x 22 --y 29 --width 20 --height 27 --color '#b6e3d4' >/dev/null
  draw fill-rect --config "$c" --x 15 --y 33 --width 7 --height 19 --color '#27616f' >/dev/null
  draw fill-rect --config "$c" --x 42 --y 31 --width 7 --height 22 --color '#27616f' >/dev/null
  draw fill-rect --config "$c" --x 24 --y $((54-frame*2)) --width 7 --height 19 --color '#d9e4e7' >/dev/null
  draw fill-rect --config "$c" --x 34 --y $((54+frame*2)) --width 7 --height 19 --color '#d9e4e7' >/dev/null
  draw fill-rect --config "$c" --x 13 --y 29 --width 8 --height 17 --color '#172733' >/dev/null
  draw fill-rect --config "$c" --x 47 --y 31 --width 11 --height 5 --color '#f0b35b' >/dev/null
  draw line --config "$c" --x0 54 --y0 28 --x1 62 --y1 14 --color '#cfe7e4' >/dev/null
  draw line --config "$c" --x0 54 --y0 28 --x1 62 --y1 31 --color '#cfe7e4' >/dev/null
  if [ "$st" = jetpack ] || [ "$st" = fall ]; then draw fill-circle --config "$c" --cx 17 --cy 55 --r 5 --color '#ff873c' >/dev/null; draw fill-circle --config "$c" --cx 17 --cy 64 --r 3 --color '#ffd23a' >/dev/null; fi
  draw render --config "$c" --actions "/tmp/dc-miner-$st.log" --out "assets/miner/$st-$frame.png" --width 64 --height 80 --background transparent >/dev/null
}
for st in idle walk drill-down drill-side jetpack fall hurt fuel-out; do mkdir -p "assets/miner/$st"; for f in 0 1 2; do make_miner "$st" "$f"; mv "assets/miner/$st-$f.png" "assets/miner/$st/$f.png"; done; done

# Draw-sheet authored cycles for the headline animation (one PNG per frame, grouped by state above).
for st in lava cracks rocket; do mkdir -p "assets/$([ "$st" = rocket ] && echo surface || echo hazards)/$st"; done
for f in 0 1 2; do c="/tmp/dc-lava.json"; printf '{"width":80,"height":80,"background":"transparent","actions":"/tmp/dc-lava.log","preview":"/tmp/dc-lava.png"}\n' > "$c"; draw init --config "$c" >/dev/null; draw fill-rect --config "$c" --x 7 --y 7 --width 66 --height 66 --color "#$([ $f = 0 ] && echo e95a24 || ([ $f = 1 ] && echo ff873c || echo ffc24a))" >/dev/null; draw line --config "$c" --x0 12 --y0 $((24+f*8)) --x1 68 --y1 $((36-f*5)) --color '#ffd23a' >/dev/null; draw render --config "$c" --actions /tmp/dc-lava.log --out "assets/hazards/lava/$f.png" --width 80 --height 80 --background transparent >/dev/null; done

# Particle systems
for fx in drill-debris jetpack-exhaust gas-seep ore-sparkle material-shimmer gas-explosion lava-embers impact-dust core-extraction core-detonation launch-exhaust death-burst; do
  c="/tmp/dc-fx-$fx.json"; printf '{"width":160,"height":160,"duration_ms":900,"fps":30,"log":"/tmp/dc-fx-%s.log","preview":"assets/fx/%s.gif","system":"assets/fx/%s.json"}\n' "$fx" "$fx" "$fx" > "$c"; particle-2d init --config "$c" >/dev/null; particle-2d add-emitter --config "$c" --name burst --shape point --x 80 --y 80 --burst 24 --lifetime 650 --speed 90 --speed-spread 60 --dir-x 0 --dir-y -1 --cone-angle 140 --seed 42 >/dev/null; particle-2d set-forces --config "$c" --name burst --gravity-y 80 >/dev/null 2>&1 || true; particle-2d render --config "$c" >/dev/null; done

# Synth and music cues
make_sfx(){ n=$1; freq=$2; c="/tmp/dc-sfx-$n.json"; printf '{"sample_rate":22050,"channels":"mono","max_duration_ms":1200,"seed":9,"log":"/tmp/dc-sfx-%s.log","preview":"/tmp/dc-sfx-%s.png","wav":"assets/audio/%s.wav"}\n' "$n" "$n" "$n" > "$c"; sfx-synth init --config "$c" >/dev/null; sfx-synth add-voice --config "$c" --name tone --wave saw --freq "$freq" --gain -12 --dur 260 >/dev/null; sfx-synth set-envelope --config "$c" --voice tone --env pluck >/dev/null 2>&1 || true; sfx-synth render --config "$c" >/dev/null; }
make_sfx drill 180; make_sfx thrust 90; make_sfx pickup 660; make_sfx explosion 55; make_sfx alarm 440
c=/tmp/dc-music.json; printf '{"sample_rate":22050,"channels":"mono","max_duration_ms":10000,"seed":3,"instrument_bank":"default","log":"/tmp/dc-music.log","preview":"/tmp/dc-music.png","wav":"assets/audio/descent.wav","mid":"assets/audio/descent.mid"}\n' > "$c"; music init --config "$c" >/dev/null; music set-tempo --config "$c" --bpm 72 >/dev/null; music define-track --config "$c" --name bed --instrument triangle >/dev/null; for p in D2 A2 F2 C2; do music add-note --config "$c" --track bed --pitch "$p" --t 0 --dur 4 >/dev/null; done; music render --config "$c" >/dev/null
echo 'assets generated'
