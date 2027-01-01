#!/bin/bash
notify-send "Stopping JACK and restarting PulseAudio..."
jack_control stop
systemctl --user restart pulseaudio
