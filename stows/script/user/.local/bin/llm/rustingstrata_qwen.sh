#!/bin/zsh

[[ -z "$LLAMA_CACHE" ]] && exit 1

log_file="$LLAMA_CACHE/$(basename "$0").log"    
pid_file="$LLAMA_CACHE/pid"

[[ -s "$pid_file" ]] && exit 1

slots=${1:-1}

nohup rustingstrata serve --model /opt/llama.cpp/models--ukisai--Swift-Qwen4-35B-A3B-GSQ-RCO-GGUF/snapshots/e7d39139c8de44ba535ae9b10c56bfa34870f160/Swift-Qwen4-35B-A3B-GSQ-RCO-IQ3_XXS-00001-of-00002.gguf --gpu --backend hip --ctx 131072 --prefill-cpu --pin --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 --presence-penalty 0.0 --repeat-penalty 1.0 --force-sampling --threads 8 --kv q4 --kv-host all --parallel "$slots" --addr 127.0.0.1:10541 --jinja > >(awk '{ print strftime("[%Y-%m-%d %H:%M:%S]"), $0; fflush() }' >> "$log_file") 2>&1 &

echo $! > "$pid_file"
