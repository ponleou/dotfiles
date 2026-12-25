#!/bin/zsh

[[ -z "$LLAMA_CACHE" ]] && exit 1

log_file="$LLAMA_CACHE/$(basename "$0").log"    
pid_file="$LLAMA_CACHE/pid"

[[ -s "$pid_file" ]] && exit 1

nohup rustingstrata serve --model /opt/llama.cpp/models--ISTA-DASLab--NemoChonk-Nano-95B-A7B-Preview-GSQ-RCO-GGUF/snapshots/e91443894077fb5c48c426c242fe05e277bf9137/NemoChonk-Nano-95B-A7B-Preview-GSQ-RCO-IQ2_XXS.gguf --gpu --host-share 3 --backend hip --ctx 131072 --prefill-cpu --pin --temp 1.0 --top-p 1.0 --min-p 0.005 --force-sampling --threads 8 --k q8 --v q4 --kv-host all --addr 127.0.0.1:9931 --jinja > >(awk '{ print strftime("[%Y-%m-%d %H:%M:%S]"), $0; fflush() }' >> "$log_file") 2>&1 &

echo $! > "$pid_file"
