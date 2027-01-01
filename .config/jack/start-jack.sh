#!/bin/bash
notify-send "Starting JACK and stopping PulseAudio..."
systemctl --user stop pulseaudio
jack_control start
sleep 1
pactl load-module module-jack-sink channels=2
pactl load-module module-jack-source channels=2
