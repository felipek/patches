#!/bin/sh

lock=lock-$$

function proc_a {
	lockfile $lock
	printf " processo a: %s\n" "$(date)"
	printf "  coisas do processo a...\n"
	sleep 3
	rm -f $lock
	printf " processo a: %s\n" "$(date)"
}

function proc_b {
	lockfile $lock
	printf " processo b: %s\n" "$(date)"
	printf "  coisas do processo b...\n"
	sleep 1
	rm -f $lock
	printf " processo b: %s\n" "$(date)"
}

printf "lock: %s\n" $lock
proc_a &
proc_b &

wait
