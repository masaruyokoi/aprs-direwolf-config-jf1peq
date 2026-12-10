#!/bin/bash

# -l : squelch level
# -g : tuner gain
thisdir="$(dirname $0)"
direwolf_conf="$thisdir/direwolf.conf"
direwolf1_conf="$thisdir/direwolf1.conf"
direwolf9_conf="$thisdir/direwolf9.conf"
pcm_rate=48000
[ -z "$squelch_level" ] && squelch_level=90

(
  rtl_fm -M fm -f 144.64M -f 144.66M  -p 36 -s $pcm_rate  -l $squelch_level -  | \
  direwolf -c "$direwolf_conf" -r $pcm_rate -D 1 -t 0 - | logger -t direwolf 
)  &
