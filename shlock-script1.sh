# Advisory lock exclusivo nativo em shell.
# - Felipe Kellermann
#
# Este é o primeiro exemplo, que utiliza a modificação
# simples feita para a pdksh 5.2.14#2. Observe que *todas*
# as operações de manipulação de arquivos automaticamente
# fazem um lock do recurso e são sempre bloqueantes.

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

func_a &
func_b

wait
rm -f ~/meulock
