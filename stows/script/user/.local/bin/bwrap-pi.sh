#!/bin/bash

home=$HOME
pi_home="/home"

# NOTE: can fail if theres no .json files
json_ro_binds=()
for f in "$home"/.pi/agent/*.json; do
    json_ro_binds+=(--ro-bind "$f" "$pi_home/.pi/agent/${f##*/}")
done

bwrap \
    --ro-bind /usr /usr \
    --symlink usr/bin /bin \
    --symlink usr/lib /lib \
    --symlink usr/lib64 /lib64 \
    --symlink usr/sbin /sbin \
    --proc /proc \
    --dev /dev \
    --bind "$home"/.pi/tmp /tmp \
    --unshare-all --share-net \
    --ro-bind /etc/resolv.conf /etc/resolv.conf \
    --ro-bind /etc/hosts /etc/hosts \
    --ro-bind /etc/nsswitch.conf /etc/nsswitch.conf \
    --ro-bind /run/systemd/resolve/io.systemd.Resolve /run/systemd/resolve/io.systemd.Resolve \
    --ro-bind "$home"/.gitconfig "$pi_home"/.gitconfig \
    --bind "$home"/.pi-lens "$pi_home"/.pi-lens \
    --ro-bind "$home"/.pi "$pi_home"/.pi \
    --bind "$home"/.pi/agent "$pi_home"/.pi/agent \
    --ro-bind "$home"/.pi/agent/AGENTS.md "$pi_home"/.pi/agent/AGENTS.md \
    "${json_ro_binds[@]}" \
    --bind "$(pwd)" "/workspace/$(basename $(pwd))" \
    --clearenv \
    --setenv HOME "$pi_home" \
    --setenv PATH /usr/bin:/bin \
    --setenv COLORTERM truecolor \
    --die-with-parent \
    --chdir "/workspace/$(basename "$(pwd)")" \
    pi
