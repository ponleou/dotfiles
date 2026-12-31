#!/bin/zsh

[[ -z "$LLAMA_CACHE" ]] && exit 1

log_file="$LLAMA_CACHE/$(basename "$0").log"    
pid_file="$LLAMA_CACHE/pid"

[[ -s "$pid_file" ]] && exit 1

slots=${1:-1}
kv_args=()

if [ "$slots" -eq 1 ]; then
    kv_args=(--kv-spill 0.77 --kv-window 8)
fi

nohup pyroclast-engine serve --model /opt/clankers/models--ukisai--Swift-Qwen4-35B-A3B-GSQ-RCO-GGUF/snapshots/e7d39139c8de44ba535ae9b10c56bfa34870f160/Swift-Qwen4-35B-A3B-GSQ-RCO-IQ3_XXS-00001-of-00002.gguf --ctx 131072 --draft off --card 7.85 --reserve 0.1 --ram 8 --guess 0 --ssd auto --table disk --threads 8 --kv nvfp4 "${kv_args[@]}" --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 --presence 0.0 --repeat 1.0 --slots "$slots" --port 10541 > >(awk '{ print strftime("[%Y-%m-%d %H:%M:%S]"), $0; fflush() }' >> "$log_file") 2>&1 &

echo $! > "$pid_file"
