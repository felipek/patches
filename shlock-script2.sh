function func_a {
	printf "função a: %s - lock\n" "$(date)"
	exec 3<>~/meulock
	printf "função a: %s - área protegida\n" "$(date)"
	sleep 2
	printf "função a: %s - unlock\n" "$(date)"
	exec 3<&-
}

function func_b {
	printf "função b: %s - lock\n" "$(date)"
	exec 4<>~/meulock
	printf "função b: %s - área protegida\n" "$(date)"
	sleep 2
	printf "função b: %s - unlock\n" "$(date)"
	exec 4<&-
}

shopt -s exlock
func_a &
func_b

wait
rm -f ~/meulock
