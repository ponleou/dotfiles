#!/bin/zsh

[[ -z "$LLAMA_CACHE" ]] && exit 1

log_file="$LLAMA_CACHE/$(basename "$0").log"    
pid_file="$LLAMA_CACHE/pid"

[[ -s "$pid_file" ]] && exit 1

nohup pyroclast-engine serve --model /opt/llama.cpp/models--ISTA-DASLab--NemoChonk-Nano-95B-A7B-Preview-GSQ-RCO-GGUF/snapshots/e91443894077fb5c48c426c242fe05e277bf9137/NemoChonk-Nano-95B-A7B-Preview-GSQ-RCO-IQ2_XXS.gguf --ctx 102400 --draft off --card 7.8 --reserve 0.1 --ram 9 --guess 0 --ssd auto --threads 8 --kv k6v4 --temp 1.0 --top-p 1.0 --min-p 0.005 --port 10541 > >(awk '{ print strftime("[%Y-%m-%d %H:%M:%S]"), $0; fflush() }' >> "$log_file") 2>&1 &

echo $! > "$pid_file"
