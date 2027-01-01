#!/bin/bash

STATE=$(jack_control status | grep -Po '(?<=JACK server is ).*')

if [ "$STATE" = "running" ]; then
    notify-send "Stopping JACK and restarting PulseAudio..."
    jack_control stop
    systemctl --user restart pulseaudio
else
    notify-send "Starting JACK and stopping PulseAudio..."
    systemctl --user stop pulseaudio
    jack_control start
    # Optional: auto-load Pulse bridge
    pactl load-module module-jack-sink channels=2
    pactl load-module module-jack-source channels=2
fi
