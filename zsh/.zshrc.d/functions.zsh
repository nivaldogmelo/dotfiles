change_audio () {
    local current_sink
    local -a sinks
    local i next

    current_sink=$(pactl get-default-sink) || return 1

    sinks=("${(@f)$(pactl list short sinks | awk '{print $2}')}")

    if ((${#sinks[@]} <= 1)); then
	echo "Only one sink available. No change needed."
	return 0
    fi

    echo "Current sink: $current_sink"

    for ((i=1; i<${#sinks[@]}; i++)); do
	if [[ "${sinks[i]}" == "$current_sink" ]]; then
	    next=$(( (i) % ${#sinks} + 1))
	    echo "Switching to sink: ${sinks[next]}"
	    pactl set-default-sink "${sinks[next]}"
	    return $?
	fi
    done

    echo "Current sink not found in the list. Switching to first sink: ${sinks[1]}"
    pactl set-default-sink "${sinks[1]}"
}
